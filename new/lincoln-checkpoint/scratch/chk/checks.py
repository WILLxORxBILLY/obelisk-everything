import itertools, numpy as np, sympy as sp
from fractions import Fraction as F
from collections import Counter
print("== A. XOR span of K_n rows, and the constant")
for n in range(2,9):
    rows=[tuple(0 if i==j else 1 for j in range(n)) for i in range(n)]
    span={tuple([0]*n)}
    for r in rows: span|={tuple(a^b for a,b in zip(s,r)) for s in span}
    even={w for w in itertools.product((0,1),repeat=n) if sum(w)%2==0}
    one=tuple([1]*n)
    print(n,'span',len(span),'= even words:',span==even,'| 1 in span:',one in span,'| even words closed under complement:',all(tuple(1-a for a in w) in even for w in even))
print("== B. the 16 even words of 5 as one generation (3 colour bits, 2 weak bits)")
W=[w for w in itertools.product((0,1),repeat=5) if sum(w)%2==0]
Y=lambda w: -F(1,3)*sum(w[:3])+F(1,2)*sum(w[3:])
T=lambda w: F(w[3]-w[4],2)
Q=lambda w: T(w)+Y(w)
name={}
tab=Counter((sum(w[:3]),abs(T(w)),Q(w)) for w in W)
for k,v in sorted(tab.items()): print('colour letters',k[0],'|T3|',k[1],'Q',k[2],'count',v)
print('Q == -N/3 + w1:',all(Q(w)==-F(sum(w[:3]),3)+w[3] for w in W))
print('sum Y',sum(map(Y,W)),'sum Y^3',sum(Y(w)**3 for w in W),'SU2^2 Y',sum(Y(w) for w in W if T(w)!=0),'SU3^2 Y',sum(Y(w) for w in W if sum(w[:3]) in(1,2)))
print('sin^2 theta at equal couplings = sum T3^2/sum Q^2 =',sum(T(w)**2 for w in W)/sum(Q(w)**2 for w in W))
print('each 3-letter word has exactly 2 completions:',set(Counter(w[:3] for w in W).values()))
print('3-letter preon words, charge N/3:',sorted(Counter(F(sum(w),3) for w in itertools.product((0,1),repeat=3)).items()))
for (a,b) in [(3,2),(2,3),(4,1),(1,4)]:
    # other ways to split five items
    pass
print("== C. exchange-closed word sets on two cells")
B=lambda a,b: bin((a&3)&(b>>2)).count('1')+bin((a>>2)&(b&3)).count('1')&1
words=range(1,16)
def close(S):
    S=set(S); ch=True
    while ch:
        ch=False
        for a in list(S):
            for b in list(S):
                if B(a,b) and (a^b) not in S: S.add(a^b); ch=True
    return frozenset(S)
closed=set()
for m in range(1<<15):
    S=[i+1 for i in range(15) if m>>i&1]
    ok=True
    ss=set(S)
    for a in S:
        for b in S:
            if a<b and B(a,b) and (a^b) not in ss: ok=False;break
        if not ok:break
    if ok: closed.add(frozenset(S))
def conn(S):
    S=set(S)
    if not S: return False
    st=[next(iter(S))];seen=set(st)
    while st:
        a=st.pop()
        for b in S:
            if b not in seen and B(a,b): seen.add(b);st.append(b)
    return seen==S
print('closed sets',len(closed),'sizes of connected ones (dimension of a simple block):',sorted(Counter(len(S) for S in closed if conn(S)).items()))
print("== C2. three cells: closures of random connected generating sets")
def B3(a,b): return (bin((a&7)&(b>>3)).count('1')+bin((a>>3)&(b&7)).count('1'))&1
import random; random.seed(1); sz=Counter()
for _ in range(4000):
    S=set(random.sample(range(1,64),random.randint(2,7))); ch=True
    while ch:
        new={a^b for a in S for b in S if B3(a,b)}-S; ch=bool(new); S|=new
    st=[next(iter(S))];seen=set(st)
    while st:
        a=st.pop()
        for b in S:
            if b not in seen and B3(a,b): seen.add(b);st.append(b)
    if seen==S: sz[len(S)]+=1
print(sorted(sz.items()))
print("== D. three equal items: symmetric mass matrix")
a,b=sp.symbols('a b'); print(sp.Matrix(3,3,lambda i,j:a if i==j else b).eigenvals())
print("m_mu/m_e",105.6583755/0.51099895,"m_tau/m_mu",1776.93/105.6583755)
print("== E. mixing-matrix loops")
for n in range(1,5): print(n,'E-V+1 =',n*n-2*n+1,' phases that survive unitarity =',(n-1)*(n-2)//2)
rng=np.random.default_rng(0)
def U(n):
    q,r=np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))); return q
mx=0
for _ in range(1000):
    V=U(2); L=V[0,0]*V[1,1]*np.conj(V[0,1]*V[1,0]); mx=max(mx,abs(L.imag)); assert L.real<=1e-12
print('n=2: loop is always real and <=0; max |Im| =',mx)
V=U(3);L=V[0,1]*V[1,2]*np.conj(V[0,2]*V[1,1]); print('n=3 random: Im loop',L.imag)
lam,A,rb,eb=0.22501,0.826,0.1591,0.3523
s12=lam;s23=A*lam**2; x=(rb+1j*eb)
s13d=A*lam**3*x*np.sqrt(1-A**2*lam**4)/(np.sqrt(1-lam**2)*(1-A**2*lam**4*x)); s13=abs(s13d);d=np.angle(s13d)
c12,c23,c13=[np.sqrt(1-s*s) for s in(s12,s23,s13)]
print('J from PDG-style inputs',c12*c23*c13**2*s12*s23*s13*np.sin(d))
print("== F. (sigma.pi)^2 = pi^2 - (q hbar) sigma.B, so g=2")
X=sp.Matrix([[0,1],[1,0]]);Yy=sp.Matrix([[0,-sp.I],[sp.I,0]]);Z=sp.Matrix([[1,0],[0,-1]]);s=[X,Yy,Z]
x=sp.symbols('x y z',real=True);q=sp.symbols('q',real=True);Bz=sp.symbols('B',real=True)
Av=[-Bz*x[1]/2,Bz*x[0]/2,0]
f=sp.Function('f')(*x);g=sp.Function('g')(*x);psi=sp.Matrix([f,g])
P=lambda i,v:(-sp.I*v.diff(x[i])-q*Av[i]*v)
sp1=sp.zeros(2,1)
for i in range(3): sp1+=s[i]*P(i,psi)
sp2=sp.zeros(2,1)
for i in range(3): sp2+=s[i]*P(i,sp1)
p2=sp.zeros(2,1)
for i in range(3): p2+=P(i,P(i,psi))
print(sp.simplify(sp2-p2+q*Bz*Z*psi).T)
print("alpha/2pi",1/137.035999/2/np.pi)
print("== G. one-loop running with only known particles")
aem=1/127.95;a3=0.118;MZ=91.1876
b=[41/10,-19/6,-7]
# 1/a1=3/5(1-s)/aem, 1/a2=s/aem ; unify all three: solve s, L
s2,L=sp.symbols('s2 L')
a1i=sp.Rational(3,5)*(1-s2)/aem;a2i=s2/aem;a3i=1/a3
sol=sp.solve([a1i-b[0]*L/(2*sp.pi)-(a2i-b[1]*L/(2*sp.pi)),a2i-b[1]*L/(2*sp.pi)-(a3i-b[2]*L/(2*sp.pi))],[s2,L])
print('predicted sin2 at M_Z',sp.N(sol[s2]),'scale GeV',sp.N(MZ*sp.exp(sol[L])))
