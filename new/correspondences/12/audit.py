"""Comparison-only controls, lifts, shifts and wider history counterexample."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from meter import *
def orbit(inputs,gens):
 Q=deque([(inputs,'')]);seen={inputs}
 while Q:
    t,w=Q.popleft()
    yield t,w
    for i,g in enumerate(gens):
        u=tuple(g(r) for r in t)
        if u not in seen:seen.add(u);Q.append((u,w+str(i)))
def braid_checks():
 def gen(i):
    def f(t):
        z=list(t);cross(z,i);return tuple(z)
    return f
 for r in [65,47]:
    cases=[(r,196,16),(16,196,r),(r,163,16),(16,163,r)]
    goal=tuple(t[::-1] if i>=2 else t for i,t in enumerate(cases))
    for signed in [0,1]:
        G=[gen(i) if signed else (lambda t,i=i:act(t,i)) for i in [0,1]]
        n=0
        for u,w in orbit(tuple(cases),G):
            n+=1
            if u==goal:break
        if signed:assert u!=goal
        else:assert u==goal and len(w)==9
        print(r,'signed' if signed else 'grade',n,'none' if u!=goal else w)
    for a,b0,c in product(range(2),repeat=3):
        t=[r^(a<<8),16^(b0<<8),99^(c<<8)]
        for m in (0,1):
            u=[t[m],t[1-m],t[2]]
            for i in '0000100010001':cross(u,int(i)*(1-m))
            assert u==t
def check():
 Z=[z for z in range(256) if all(not b(z,h) for h in H)]
 print('Z',Z)
 for name,tag,p,i,prep,V,h in layouts():
    assert rank(V)==8 and rank(V[:i]+V[i+1:])==7
    X=V[i]
    assert rank([*V,X^h[0]])==8 and b(X,h[0])
    r=words(X,h)
    assert len(r)==44 and sum(s for w,g,s in r)==16
    d=fibre(X,h)
    assert len(d)==16 and sum(s for w,g,s in d)==8
    for w,g,s in r:
        D=X;word=0
        for j in w:word=times(h[j],word);D=step(h[j],D)
        assert word==s<<8 and D==X^word
        witness=times(h[0],X)
        for fault in [0,1]:
            Y=D^(fault<<8)
            residue=times(inverse(witness),times(h[0],Y))
            assert residue==(s^fault)<<8
            if residue:
                for j in [0,1,2]*2:
                    assert hit(h[j],Y)
                    Y=step(h[j],Y)
            assert Y==X
    if name!='ten':continue
    def dual(V,i):
        return [k for k in range(256) if all(((k&r).bit_count()&1)==(i==j) for j,r in enumerate(V))]
    assert dual(V,i)==[128]
    E=[a for a in V if a not in H+[128]]
    for z in Z:
        U=[a^z if a in H else a for a in V]
        assert rank(U)==8 and rank(U[:i]+U[i+1:])==7+int(z>=128)
        assert len(dual(U,i))==int(z<128)
        t=128;ys=[]
        for a in H:
            ys.append(b(a^z,t))
            if not ys[-1]:break
            t^=a^z
        assert ys==([0] if b(128,z) else [1]*4+[0])
        if not b(128,z):
            for v in [[0,1,2,3,3,0,1,2],[0,1,2,3,3,2,1,0]]:
                y=128
                for j in v:assert b(y,H[j]^z);y^=H[j]^z
                assert y==128
        a=reduce(times,[x^z for x in H],0)
        assert a&255==z
        assert all(not hit(a,g^z) for g in H)
        assert (all(not hit(a,k) for k in range(256)))==(z==0)
    assert len({tuple(b(t,z) for t in E+[128])for z in Z})==16
 print('PASS 280 layouts x 44 routes x two phase worlds. 160 shifted charts')
 print('silent to target',[z for z in Z if not b(128,z)])
 block=['AACBBDDC','AACDDBBC','ABCABDDC','ABCDBADC','ADCADBBC','ADCBBADC']
 R=[(g,s) for w,g,s in words() if ''.join('ABCD'[i] for i in w) in block]
 assert len(R)==6 and sum(s for g,s in R)%2
 assert all(all(m%2==0 for m in Counter(v).values()) for v in zip(*(g for g,s in R)))
 print('unary parity obstruction',R)
 # shortest sign correction via admitted H turns
 for n in range(7):
    good=[]
    for w in product(H,repeat=n):
        x=128
        for a in w:
            if not hit(x,a):break
            x=step(a,x)
        else:
            if x==384:good.append(w)
    assert bool(good)==(n==6)
 print('shortest H correction',n,len(good))
 assert all(lift(a)^lift(c)==lift(a^c) for a,c in product(range(256),repeat=2) if b(a,c))
 print('PASS universal rank identity on all hits')
if __name__=='__main__':braid_checks();check()
