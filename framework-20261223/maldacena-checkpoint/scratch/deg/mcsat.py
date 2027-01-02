# exact multiplicative complexity (AND count, XOR and constants free) of a Boolean function on n variables, by SAT
from pysat.solvers import Cadical153
from pysat.card import CardEnc
import itertools
def mc_at_most(tt, n, M, timeout_conf=None):
    # tt: list of 2^n bits. circuit: gates g_1..g_M, each = (affine over [x, earlier g]) AND (affine ...); output = affine over [x, all g]
    top=[0]
    def new(): top[0]+=1; return top[0]
    cl=[]
    L=lambda j: n+j      # number of signals before gate j (x_1..x_n, g_1..g_{j-1})
    A=[[new() for _ in range(L(j)+1)] for j in range(M)]   # selectors incl. constant (index 0)
    Bs=[[new() for _ in range(L(j)+1)] for j in range(M)]
    C=[new() for _ in range(n+M+1)]
    def xor_chain(terms, target_val):
        # encode parity(terms) == target (target may be a var or a constant bool); terms are literals
        if not terms:
            return [[ ]] if target_val is True else []
        acc=terms[0]
        for t in terms[1:]:
            z=new(); cl.extend([[-z,acc,t],[-z,-acc,-t],[z,-acc,t],[z,acc,-t]]); acc=z
        return acc
    def andv(a,b):
        z=new(); cl.extend([[-z,a],[-z,b],[z,-a,-b]]); return z
    TRUE=new(); cl.append([TRUE])
    for r in range(1<<n):
        xs=[((r>>i)&1) for i in range(n)]; g=[]
        sig=[]  # literals of signals
        for i in range(n): sig.append(TRUE if xs[i] else -TRUE)
        for j in range(M):
            def aff(sel):
                terms=[sel[0]]+[andv(sel[k+1],sig[k]) if sig[k]!=-TRUE else None for k in range(L(j))]
                terms=[t for t in terms if t is not None]
                return xor_chain(terms,None)
            a=aff(A[j]); b=aff(Bs[j]); gv=andv(a,b); sig.append(gv)
        terms=[C[0]]+[andv(C[k+1],sig[k]) for k in range(n+M) if sig[k]!=-TRUE]
        out=xor_chain(terms,None)
        cl.append([out] if tt[r] else [-out])
    s=Cadical153(bootstrap_with=cl); res=s.solve(); s.delete(); return res
def mc(tt,n,maxM=8):
    for M in range(0,maxM+1):
        if mc_at_most(tt,n,M): return M
    return None
if __name__=="__main__":
    # sanity: AND of 3 = 2, IP2 = 2, majority of 3 = 1
    tt=lambda f,n:[f(*[(r>>i)&1 for i in range(n)]) for r in range(1<<n)]
    print("AND3",mc(tt(lambda a,b,c:a&b&c,3),3),"IP2",mc(tt(lambda a,b,c,d:(a&b)^(c&d),4),4),"MAJ3",mc(tt(lambda a,b,c:(a&b)^(a&c)^(b&c),3),3),"AND4",mc(tt(lambda a,b,c,d:a&b&c&d,4),4))
