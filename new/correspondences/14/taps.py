"""All actor-preserving panels at the two minimum child counts."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from panels import *
def scan(tag,bad):
    V=enter(tag,0);A=[grades(V).index(a) for a in H[:4]]
    k=2+bad;n=9+k;winners={};counts=Counter()
    def go(V,E,T):
        if any(T[i] not in (0,T[7])for i in A):return
        if len(E)<k:
            for i,j in combinations(range(len(V)),2):
                if hit(V[i],V[j]):
                    Z=T+[1<<len(E)];Z[i]|=Z[-1];Z[j]|=Z[-1]
                    go(V+[mul(V[i],V[j])],E+[(i,j)],Z)
            return
        if T[7]==0:return
        cols=[(c<<1)|int(i<9 and (V[i]&255) in H)for i,c in enumerate(T)]
        # All closed observation spaces of rank k+1 or one less (kernel line).
        for v in range(0,1<<(1+k)):
            r=1+k-int(bool(v))
            if r<3:continue
            project=lambda x:min(x,x^v)
            C=list(map(project,cols));t=C[7]
            if not t:continue
            G={0:[(-1,0)]}
            for i,c in enumerate(C):
                if i==7:continue
                g=min(c,c^t);G.setdefault(g,[]).append((i,int(c!=g)))
            if max(map(len,G.values()))>4 or len(G[0])+2*bad>4:continue
            exact=len(set(C[:7]+C[8:]+[0]))
            assert min(n-len(G),1+n-exact)>=6
            for x in range(4):
                # projected temporal colour = u_i + lambda_i x. Try all local injections.
                from itertools import permutations
                U=[0]*n;U[7]=x
                for g,items in G.items():
                    colors=[0,3] if bad and g==0 else range(4)
                    choices=[[(i,c^(l*x))for (i,l),c in zip(items,Y)]for Y in permutations(colors,len(items))if g or not Y[0]]
                    choices=[p for p in choices if not any(i>=9 and y for i,y in p)]
                    if not choices:break
                    for i,c in min(choices,key=lambda P:sum(bool(y)for j,y in P)):
                        if i>=0:U[i]=c
                if not choices:continue
                s=sum(map(bool,U));counts[r,s]+=1
                tests=[(0,0)]+[(C[i],y)for i,y in enumerate(U)if i!=7]+([(0,1),(0,2)]if bad else [])
                assert len({(a^t*f,b^x*f)for a,b in tests for f in (0,1)})==2*len(tests)
                winners.setdefault((2*s+r,r),(E,v,U))
    go(V,[],[0]*9)
    print(tag,bad,sorted(counts.items()))
    for r in range(3,4+bad):
        key=min(i for i in winners if i[1]==r)
        print('reads, r',key,'edges, discarded direction, temporal colours',winners[key])
for tag,bad in product(tags,range(2)):scan(tag,bad)
