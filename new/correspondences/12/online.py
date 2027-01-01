import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from meter import *
def path(V,i,h):
 loc=[k for k,r in enumerate(V) if k!=i and r not in h]
 s=tuple(V[k] for k in loc)
 Q=deque([(s,[])]);seen={s}
 while Q:
    T,w=Q.popleft()
    if all(sq(v) for v in T):
        for j,k,g in permutations(range(3)):
            if not b(T[j],T[k]) and b(T[k],T[g]) and b(T[j],T[g]):
                return w,[loc[u] for u in (j,k,g)],T
    if len(w)>=6:continue
    for a,y in enumerate(V):
        if a in loc:y=T[loc.index(a)]
        for k,z in enumerate(T):
            if b(y,z):
                N=T[:k]+(y^z,)+T[k+1:]
                if N not in seen:seen.add(N);Q.append((N,w+[(a,loc[k])]))
def steer(p,x,A):
    n=[hit(x,u)^hit(x,A[4])^(i in [0,2]) for i,u in enumerate(A[:4])]
    add=reduce(xor,[n[j] for i in range(4) if not hit(p,A[i]) for j in range(i+1,4)],0)
    return 1^(hit(p,x)&add)
def pulse3(U,idx,d):
    W=[U[j] for j in idx]
    for _ in range(3):cross(W,d)
    for j,x in zip(idx,W):U[j]=x
if __name__=='__main__':
 C=Counter();out=[]
 for name,tag,p,i,prep,V,h in layouts():
    res=path(V,i,h)
    if not res:C['miss',tag,9]+=1;continue
    ops,I,T=res
    C[name,tag,len(ops)]+=1
    U=V[:]
    for a,c in ops:U[c]=step(U[a],U[c])
    j,k,g=I
    t0=tuple(grades(U)[z] for z in I)
    for n in range(3):
        actions=[braid(t0,w) for w in product(range(2),repeat=n)]
        assert (t0[1],t0[0],t0[2]) not in actions or t0 not in actions
    probe=next(a for a,y in enumerate(U) if hit(y,U[j]^U[k]))
    base=hit(U[j],U[probe])
    out.append([name,tag,p.get('h',p.get('seed')),ops,I,probe,base])
    for w,x,s in words(V[i],h):
        R=U[:]
        for t,a in enumerate(w[:4]+[4]+w[4:]):
            d=steer(h[a],R[i],h)
            pulse3(R,I,d)
            R[i]=step(h[a],R[i])
            assert hit(R[i],h[a])==(t!=4)
        m=hit(R[j],R[probe])^base
        assert m==s
        pulse3(R,I,1^m)
        assert R[i]==U[i]^(s<<8)
        if s:
            for a in [0,1,2]*2:R[i]=step(h[a],R[i])
        assert U==R
        rewind(R,ops);assert V==R
 print(sorted(C.items()));print(out[:10])
 data=json.dumps(out,separators=(',',':'))+'\n'
 if '--write' in sys.argv:Path('online.json').write_text(data)
 assert Path('online.json').read_text()==data
