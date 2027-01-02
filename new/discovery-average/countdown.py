"""Reference online control for exact finite horizons. Initialize world.py with the rebuilt bank."""
from world import *
import gzip,random
from pathlib import Path
folder=Path(__file__).with_name('evidence')
templates={};frames={}
for line in (folder/'opt.txt').read_text().splitlines():
    label,root,p,*cols=line.split()
    if label==root:templates[int(root)]=json.loads(cols[-1])
    mapping=[sum(E[int(p[j])] for j in range(8) if x>>j&1) for x in V]
    frames[tuple(map(int,cols[:10]))]=(int(root),tuple(map(int,p)),mapping)
trees=[json.loads(s) for s in gzip.open(folder/'suffix.trees.gz','rt')]
switches={(n,r):i for n,r,i,_ in (map(int,x.split()) for x in (folder/'switches').read_text().splitlines())}
class Reader:
    def __init__(self):
        self.F=[(v,0) for v in start]
    def identify(self,remaining,move,read):
        assert remaining>=1
        r,p,rename=frames[tuple(sorted(x for x,s in self.F))]
        key=(remaining,r)
        tree=trees[switches[key]] if key in switches else templates[r]
        live=allS;observed=[]
        while tree:
            x=tree[0]
            if x<0:
                actor=p[-1-x];move(actor)
                self.F=step(self.F,actor);tree=tree[1]
            else:
                u=rename[x]
                k=next(j for j,(v,s) in enumerate(self.F) if v==u)
                y=read(k);assert y in (0,1,2)
                if y==1:live&=~hits[u]
                else:
                    observed.append((u,2-y if self.F[k][1] else y))
                    live&=hits[u]
                tree=tree[1+(y!=1)]
        assert live.bit_count()==1 and len(observed)==4
        ans,=[i for i in G[L[live.bit_length()-1]] if all(A[x][i]==y for x,y in observed)]
        return ans
if __name__=='__main__':
    rng=random.Random(184)
    trials=special=0
    for horizon in list(range(1,57))+[100]*50:
        R=Reader();device=[(v,0) for v in start]
        for n in range(horizon,0,-1):
            hidden=rng.randrange(4320);b=t=0
            def move(a):
                global device,t
                actor=E[a];t+=1
                device=[(T(actor,x),s^(B(actor,x)&coc(actor,x))) for x,s in device]
            def read(k):
                global b
                b+=1
                x,s=device[k]
                return 2-A[x][hidden] if s else A[x][hidden]
            r=frames[tuple(sorted(x for x,s in device))][0]
            special+=(n,r) in switches
            assert R.identify(n,move,read)==hidden and R.F==device
            assert b<=19 and t<=5+(n==horizon)
            trials+=1
    print('countdown',trials,'identifications',special,'replacements')
