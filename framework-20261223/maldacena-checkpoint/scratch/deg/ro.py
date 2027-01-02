# is a Boolean function (truth table over n vars) read-once over AND / XOR / constants?
import itertools, functools
def sub(tt,n,S):   # restrict to vars in S (others 0) -> truth table over S (in order)
    out=[]
    for r in range(1<<len(S)):
        idx=0
        for j,v in enumerate(S):
            if r>>j&1: idx|=1<<v
        out.append(tt[idx])
    return out
def support(tt,n):
    return [v for v in range(n) if any(tt[r]!=tt[r^(1<<v)] for r in range(1<<n))]
@functools.lru_cache(maxsize=None)
def ro(tt):
    tt=list(tt); n=(len(tt)-1).bit_length()
    sup=support(tt,n)
    if len(sup)<=1: return True
    tt=sub(tt,n,sup); n=len(sup)
    full=(1<<n)-1
    for Smask in range(1,full):
        if not Smask&1: continue
        Tmask=full^Smask
        S=[i for i in range(n) if Smask>>i&1]; T=[i for i in range(n) if Tmask>>i&1]
        def at(s,t): return tt[s|t]
        sv=[sum(1<<S[j] for j in range(len(S)) if r>>j&1) for r in range(1<<len(S))]
        tv=[sum(1<<T[j] for j in range(len(T)) if r>>j&1) for r in range(1<<len(T))]
        I=[[at(s,t)^at(s,0)^at(0,t)^at(0,0) for t in tv] for s in sv]
        A=[at(s,0) for s in sv]; Bv=[at(0,t) for t in tv]
        if all(not any(row) for row in I):
            if ro(tuple(A)) and ro(tuple(Bv)): return True
            continue
        # rank one: I = G (x) H
        rows=[row for row in I if any(row)]
        H=rows[0]
        if not all(row==H or not any(row) for row in I): continue
        G=[1 if any(row) else 0 for row in I]
        def inspan(F,G): Fc=[f^F[0] for f in F]; return Fc==G or not any(Fc)
        if inspan(A,G) and inspan(Bv,H) and ro(tuple(G)) and ro(tuple(H)): return True
    return False
if __name__=="__main__":
    T=lambda f,n: tuple(f(*[(r>>i)&1 for i in range(n)]) for r in range(1<<n))
    print(ro(T(lambda a,b,c:a&b&c,3)), ro(T(lambda a,b,c:(a&b)^(a&c)^(b&c),3)), ro(T(lambda a,b,c,d:(a&b)^(c&d),4)), ro(T(lambda a,b,c:(a&b)^c,3)), ro(T(lambda a,b,c:(a&b)^(b&c),3)))
