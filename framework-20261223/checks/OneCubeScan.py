"""One cube: a step, a mass, a charge and a hand (CHAIN step 546). Agent-written, Jan 2, 2027. Proof: OneCube.lean.
1. All ways to take each of the eight points of a cell to one other, with signs by odd and even, that can be made of links. By what each goes along (an edge, a face, the cube): what does it do to the three steps, and to the mass of step 542?
2. A closed net with that mass: does the charge, across the faces square to the mass, pass the round itself, for all waves? And the hand, across the cube, with the mass and without?
3. A lump of one sign of charge, and one of the other, let go on that net: the charge in all, round after round, and how much of it is still where it began.
4. Turns of which is which (step 534): the charges on the three kinds of faces. Are they each two other? Does a quarter turn of the net take the one to the other?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from WhyTwoScan import steps
from PairOffScan import net
KIND={1:'along an edge',2:'across a face',3:'across the cube'}
def table(C,delta,a):
    M=np.zeros((8,8))
    for i,c in enumerate(C): M[i,C.index(tuple(x^y for x,y in zip(c,delta)))]=(-1)**sum(x*y for x,y in zip(a,c))
    return M
def spread(L,delta,a): # the same on a closed net: to all the corners that lie so, in equal parts. All the way round turns the sign
    P=list(itertools.product(range(L),repeat=3)); at={p:i for i,p in enumerate(P)}; M=np.zeros((L**3,)*2); ways=list(itertools.product(*[(1,-1) if d else (0,) for d in delta]))
    for p in P:
        for w in ways:
            q=[x+y for x,y in zip(p,w)]; s=(-1)**sum(x*y for x,y in zip(a,p))
            for d in range(3):
                if not 0<=q[d]<L: q[d]%=L; s=-s
            M[at[p],at[tuple(q)]]+=s/len(ways)
    return M
if __name__=='__main__':
    C,G=steps(3); mass=table(C,(0,0,1),(1,1,1)); rel=lambda A,B: 'passes' if np.allclose(A@B,B@A) else 'other' if np.allclose(A@B,-B@A) else 'neither'; found={}
    for delta in C[1:]:
        for a in C:
            M=table(C,delta,a)
            if (M==-M.T).all():
                k=tuple(rel(M,g) for g in G); k='passes all steps' if set(k)=={'passes'} else 'other to all steps' if set(k)=={'other'} else None
                if k: found.setdefault((KIND[sum(delta)],k),[]).append((delta,rel(M,mass)))
    for k,v in sorted(found.items()): print('1.',k[0],',',k[1],': (which directions, to the mass in the third direction)',v)
    L=6; E=np.eye(L**3); Q=spread(L,(1,1,0),(0,1,0)); H=spread(L,(1,1,1),(0,1,0)); out=[]
    for m in (0,.3): A=net((L,)*3,m); R=np.linalg.solve(E-A,E+A); out.append((m,bool(abs(R@Q-Q@R).max()<1e-12),bool(abs(R@H-H@R).max()<1e-12)))
    print('2. (m, the charge passes the round, the hand passes the round)',out)
    L=8; A=net((L,)*3,.3); E=np.eye(L**3); R=np.linalg.solve(E-A,E+A); Q=spread(L,(1,1,0),(0,1,0)); P=np.array(list(itertools.product(range(L),repeat=3))); near=(np.abs(P-3.5)<=1.5).all(1); w=np.where(near,1.,0); out=[]
    for sign in (1,-1):
        v=w*(1+0j); v=v-sign*1j*(Q@v); v/=np.linalg.norm(v); row=[]
        for r in range(13):
            d=(v.conj()*(1j*(Q@v))).real
            if r in (0,1,3,12): row.append((r,round(float(d.sum()),6),round(float(d[near].sum()),3)))
            v=R@v
        out.append(row)
    print('3. (round, charge in all, charge where it began) for a lump of the one sign, and of the other',out)
    faces=[table(C,d,a) for d,a in (((1,1,0),(0,1,0)),((1,0,1),(0,1,1)),((0,1,1),(0,0,1)))]; print('4. charges on the three kinds of faces : each two other',[rel(x,y) for x,y in itertools.combinations(faces,2)],', all pass the steps',all(rel(x,g)=='passes' for x in faces for g in G))
