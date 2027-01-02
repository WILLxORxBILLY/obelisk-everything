# Items one by one (as counts): word, sign, and the start item each descends from as TARGET. Every positive ordered pair is performed once.
import random
from collections import Counter
import numpy as np
rnd=random.Random(4)
pc=lambda v:bin(v).count('1')&1
class Dihedral:                                   # real words on r pairs, sign of crossing z.x
    def __init__(s,r): s.r=r; s.M=[(x,z) for x in range(2**r) for z in range(2**r)]
    def c(s,u,v): return pc(u[1]&v[0])
class Quaternion:                                 # one pair, no preferred axis: all three square to -1
    r=1; M=[(0,0),(1,0),(0,1),(1,1)]
    def c(s,u,v):
        if (0,0) in (u,v): return 0
        return 1 if u==v or (u,v) in (((0,1),(1,0)),((1,1),(0,1)),((1,0),(1,1))) else 0
def mul(L,p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+L.c(p[:2],q[:2]))&1)
def B(p,q): return pc(p[0]&q[1])^pc(p[1]&q[0])
def run(L,start,n,keep='target'):
    cur=Counter(start); out=[cur]
    for _ in range(n):
        new=Counter(start)
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if B(p,q): new[(mul(L,p,q),b if keep=='target' else a)]+=k*l
        cur=new; out.append(cur)
    return out
def tot(L,c,a=None):
    d={m:0 for m in L.M}
    for (p,b),k in c.items():
        if a is None or a==b: d[p[:2]]+=-k if p[2] else k
    return d
def half_bracket(L,S,D):                          # half of SD - DS, from the word product alone
    out={m:0 for m in L.M}
    for u,s in S.items():
        for v,d in D.items():
            if s and d and B(u,v): out[(u[0]^v[0],u[1]^v[1])]+=s*d*(-1 if L.c(u,v) else 1)
    return out
minus=lambda a,b:{m:a[m]-b[m] for m in a}
def square(L,S): return sum(s*s*(-1 if L.c(m,m) else 1) for m,s in S.items() if m!=(0,0))
def trial(L,rounds,keep='target'):
    n=rnd.randint(2,4); st=[((rnd.randrange(2**L.r),rnd.randrange(2**L.r),rnd.randrange(2)),a) for a in range(n)]
    st=[s for s in st if s[0][:2]!=(0,0)]
    R=run(L,st,rounds,keep); S=tot(L,R[0]); res=dict(total=all(tot(L,x)==S for x in R),drive=True,two=True)
    for a in range(n):
        T=[tot(L,x,a) for x in R]; D=[minus(T[i+1],T[i]) for i in range(rounds)]
        for i in range(rounds-1):
            e=half_bracket(L,S,D[i]); e=e if keep=='target' else {m:-v for m,v in e.items()}
            res['drive']&= D[i+1]==e
            if i+2<rounds and L.r==1: res['two']&= D[i+2]=={m:square(L,S)*v for m,v in D[i].items()}
    return res
for name,L,rd in (('one pair, real signs',Dihedral(1),5),('one pair, no preferred axis',Quaternion(),5),('two pairs',Dihedral(2),4),('three pairs',Dihedral(3),3)):
    for keep in ('target','actor'):
        t=[trial(L,rd,keep) for _ in range(60 if L.r<3 else 25)]
        print(f'{name}, trace stays with the {keep}: {len(t)} random starts | total kept: {all(x["total"] for x in t)} | new traces = total acting on the last new traces: {all(x["drive"] for x in t)}'+(f' | two rounds = times the square of the total: {all(x["two"] for x in t)}' if L.r==1 else ''))
print("\nObelisk's own start {is, isn't}, following what descends from 'is':")
for name,L in (('real signs',Dihedral(1)),('no preferred axis',Quaternion())):
    R=run(L,[((1,0,0),0),((0,1,0),1)],9); T=[tot(L,x,0) for x in R]; D=[minus(T[i+1],T[i]) for i in range(9)]
    print(' ',name,'| square of total',square(L,tot(L,R[0])),'| new (is, isnt, both) by round:',[(d[(1,0)],d[(0,1)],d[(1,1)]) for d in D])
# spread the rounds over a continuous time t: round n gets weight t^n/n!. Is that the physicist's evolution exp(tH/2) A exp(-tH/2)?
from math import factorial
I2=np.eye(2); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex)
q=[1j*X,1j*Y,1j*Z]; assert np.allclose(q[0]@q[1],-1j*Z)   # i sigma: sign of k fixed below
i,j=1j*X,1j*Y; k=i@j
S=2*i+1*j-1*k; A=i+0*j; D=A.copy(); out=np.zeros((2,2),complex); t=.37
for n in range(40): out+=t**n/factorial(n)*D; D=(S@D-D@S)/2
w,V=np.linalg.eig(S*t/2); U=V@np.diag(np.exp(w))@np.linalg.inv(V)
print('\nrounds spread over time t = exact quantum evolution under the total:',np.allclose(out,U@A@np.linalg.inv(U)),'| evolution is reversible and size-keeping:',np.allclose(U@U.conj().T,I2))
