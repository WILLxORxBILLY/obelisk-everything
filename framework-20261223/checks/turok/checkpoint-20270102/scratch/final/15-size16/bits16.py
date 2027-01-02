"""The two bit spaces of size 16, e8 e8 and d16.  Exact: which is more mixed after noise, at every order of entropy?"""
import numpy as np, sympy as sp
from collections import Counter
from fractions import Fraction as F
from mpmath import mp, mpf
mp.dps=60
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
G={'e8 e8':[b<<(8*i) for i in range(2) for b in h8],'d16':[0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))]}
x=np.arange(1<<16); pc=np.array([bin(i).count('1') for i in range(1<<16)]); T={}
for n,B in G.items():
    s=np.zeros(1<<16,int)
    for j,b in enumerate(B): s|=(pc[x&b]&1)<<j
    T[n]=np.bincount(s*17+pc,minlength=256*17).reshape(256,17); assert len(set(map(int,s)))==256
    print(n,'kinds of coset (how many, weights 0..16):'); [print('   ',c,list(k)) for k,c in sorted(Counter(tuple(map(int,r)) for r in T[n]).items(),reverse=True)]
u=sp.symbols('u'); a,b=(1+u)/2,(1-u)/2     # u = 1-2p
pol={n:[(c,sp.Poly(sp.expand(sum(int(k[i])*a**(16-i)*b**i for i in range(17))),u)) for k,c in Counter(tuple(map(int,r)) for r in T[n]).items()] for n in G}
P=lambda n,m:sum((c*q**m for c,q in pol[n]),sp.Poly(0,u))
for m in range(1,8): print('order',m,': (e8 e8) - (d16) of the sum of powers =',sp.factor((P('e8 e8',m)-P('d16',m)).as_expr()))
ps=[mpf(q) for q in ('.001','.01','.05','.1','.2','.3','.4','.49')]
def Q(n,p): return [(c,mpf(0)+sum(int(k[i])*(1-p)**(16-i)*p**i for i in range(17))) for k,c in Counter(tuple(map(int,r)) for r in T[n]).items()]
def H(q,al):
    if al==1: return -sum(c*v*mp.log(v,2) for c,v in q)
    if al=='inf': return -mp.log(max(v for _,v in q),2)
    return mp.log(sum(c*v**mpf(al) for c,v in q),2)/(1-mpf(al))
print('entropy of d16 minus entropy of e8 e8, in bits; + means d16 is more mixed'); print('order      '+' '.join('p=%-8s'%mp.nstr(p,3) for p in ps))
for al in (.1,.5,.9,1,1.5,1.9,2,2.1,2.5,2.9,3,3.1,4,6,10,'inf'):
    print('%-9s'%al,' '.join('%-10s'%(mp.nstr(d,2) if abs(d:=H(Q('d16',p),al)-H(Q('e8 e8',p),al))>mpf(10)**-50 else '0') for p in ps))
print('changes of sign in the sorted list of coset chances (bounds the number of orders where they can tie):')
for p in ps+[mpf(k)/200 for k in range(1,100)]:
    d=Counter()
    for n,s in (('e8 e8',1),('d16',-1)):
        for c,v in Q(n,p): d[mp.nstr(v,40)]+=s*c
    L=[c for v,c in sorted(d.items(),key=lambda t:-mpf(t[0])) if c]; ch=sum(1 for i in range(len(L)-1) if L[i]*L[i+1]<0)
    if p in ps: print('   p=%s'%mp.nstr(p,3),L,'changes',ch)
    assert ch==4 or print('   other number of changes at p',mp.nstr(p,4),ch,L)
