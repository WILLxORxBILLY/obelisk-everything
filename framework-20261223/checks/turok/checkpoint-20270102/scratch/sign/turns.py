"""The turn's lift on one cell.  A loop state has a whole number n.  Only its parity matters for the phase a turn gives: i^(n^2) = 1 (even) or i (odd).
A = sum over even n, B = sum over odd n.  One turn: (A,B) -> (A, iB).  The other: (A,B) -> (A+B, A-B)/sqrt2.  What stays unchanged under both?"""
import numpy as np, sympy as sp, itertools
r=np.sqrt(.5); P=np.diag([1,1j]); H=r*np.array([[1,1],[1,-1]]); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); z8=np.exp(1j*np.pi/4)
Uz=r*(np.eye(2)+1j*Z); Ux=r*(np.eye(2)+1j*X)                     # the record's gates (CHAIN step 25): U = (1+iW)/sqrt2
print('1. the phase turn is the record\'s gate along Z, up to one phase:',np.allclose(P,z8*Uz.conj().T),'; the other is a product of three gates:',np.allclose(H,-1j*Ux@Uz@Ux) or np.allclose(H,1j*Ux@Uz@Ux))
print('2. three rounds of (other turn, phase turn) = one eighth root of unity:',np.allclose(np.linalg.matrix_power(H@P,3),z8*np.eye(2)))
G=[np.eye(2,dtype=complex)]; key=lambda m:tuple(np.round(m.ravel(),6)+0.); seen={key(G[0])}; i=0
while i<len(G):
    for g in (H,P):
        m=g@G[i]
        if key(m) not in seen: seen.add(key(m)); G.append(m)
    i+=1
print('3. elements in all:',len(G))
def mol(d): # invariants of degree d
    s=0
    for g in G:
        a,b=np.linalg.eigvals(g); s+=sum(a**k*b**(d-k) for k in range(d+1))
    return round((s/len(G)).real,6)
print('   unchanged polynomials by degree:',{d:int(mol(d)) for d in range(0,49) if mol(d)>.5})
x,y=sp.symbols('x y'); p=x**8+14*x**4*y**4+y**8
print('4. degree 8, the only one: x^8+14x^4y^4+y^8, unchanged under both:',sp.expand(p.subs(y,sp.I*y)-p)==0,sp.expand(p.subs({x:x+y,y:x-y},simultaneous=True)-16*p)==0)
# with A=sum q^(n^2), n even etc: counts vectors of length^2=2k in the lattice
K=12; A=[0]*(4*K);B=[0]*(4*K)
for n in range(-20,21):
    if n*n<4*K: (A if n%2==0 else B)[n*n]+=1
mul=lambda a,b:[sum(a[j]*b[i-j] for j in range(i+1)) for i in range(4*K)]
def pw(a,k):
    o=[1]+[0]*(4*K-1)
    for _ in range(k): o=mul(o,a)
    return o
t=[u+14*v+w for u,v,w in zip(pw(A,8),mul(pw(A,4),pw(B,4)),pw(B,8))]; print('   read as a count of vectors:',[t[4*k] for k in range(5)],' (E8: 1, 240, 2160, 6720, 17520)')
t2=mul(t,t); print('5. degree 16 has one unchanged polynomial, the square; its count:',[t2[4*k] for k in range(4)],' (both twins of section 7e: 1, 480, 61920, 1050240)')
print('6. phase that one turn gives to the spinor rule, by number of fermions:',{4*m:str(sp.simplify(sp.I**m)) for m in (1,2,3,4,6)})
