"""Signed transition compiler. Variables (shift, character, side bit)."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from force import *
def signed(n):
    r=(n-4)//2
    # Anticommuting labels X_i Z_{<i}, X_i Z_{<=i}, then Z_all.
    labels=[(1<<i,(1<<(i+t))-1)for i in range(r)for t in range(2)]+[(0,(1<<r)-1)]
    def cross(v,w):return dot(v[0],w[1])^dot(v[1],w[0])
    assert all(cross(v,w) for v,w in C(labels,2))
    def tag(e):
        i=min(e)
        return (0,0)if i==0 else labels[max(0,min(n-5,i-2))]
    F,S,R,V=check(n)
    defect=[1^cross(tag(a),tag(b))for a,b in F]
    _,I,A,_=lookup(n)
    z=compile_seal(n,{f:defect[I[f]]for f in A})
    tables={e:(*tag(e[0]),t)for e,t in zip(S,z)}
    def step(e,p,rev):
        u,s=p;x,y,k=tables[e]
        return u^x,s^k^dot(y,u^(x if rev else 0))
    trials=0
    for f,(a,b) in enumerate(F):
        sides4=incident(a,b)
        for p in product(range(1<<r),range(2)):
            u=p
            for j in (0,3,1,2):
                e=sides4[j]
                v=step(e,u,j in (1,2))
                assert step(e,v,j not in (1,2))==u
                u=v
            assert u==(p[0],p[1]^1)
            trials+=1
    return dict(n=n,bits=r,table=list(tables.values()),defects=sum(defect),flips=sum(z),trials=trials)
def obstruction():
    # Kneser(8,3). First two adjacent vertices may be assigned fixed colours.
    T=list(map(set,C(range(8),3)))
    adj=[[j for j,t in enumerate(T)if not t&s]for s in T]
    count=[0]*57
    def visit(colors):
        count[len(colors)]+=1
        if len(colors)==56:return True
        L=[({0,1,2}-{colors[j]for j in adj[i]if j in colors},i)
           for i in range(56)if i not in colors]
        free,i=min(L,key=lambda p:(len(p[0]),p[1]))
        return any(visit({**colors,i:c})for c in sorted(free))
    assert not visit({0:0,adj[0][0]:1})
    return sum(count)
if __name__=='__main__':
    print(obstruction(),file=sys.stderr)
    print(json.dumps([signed(i)for i in range(6,14)],separators=(',',':')))
