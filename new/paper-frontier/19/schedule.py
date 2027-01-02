"""Sharp exact recovery on the actual two graphs. Costs count full edge maps."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from axis import *
def inv(M):
 t=[0]*8
 for i,v in enumerate(M):t[abs(v)-1]=(i+1)*(1 if v>0 else -1)
 return tuple(t)
def mul(u,v):
 return tuple(v[abs(i)-1]*(1 if i>0 else -1)for i in u)
one=tuple(range(1,9));minus=tuple(-x for x in one)
def read(e):
 t,u=e;a=t^u
 return tuple((move(t,a,p,0)[1]+1)*(-1)**move(t,a,p,0)[2]for p in range(8))
def run(q,T0,L,root=None):
 E,I,F=graph(q)
 active={i for f in F for i,s in f}
 assert len(tree([E[i] for i in T0])[0])==len(T0)==len(tree(E)[0])
 assert len(active)-len(T0)-rank(sum(1<<i for i,s in f)for f in F)==len(L)==62+3*q
 # Normalize the original eight-index controller on the selected tree.
 gauge={root if root else min(t for e in E for t in e):one}
 for t in list(range(len(T0))):
    i=next(i for i in T0 if len(set(E[i])&gauge.keys())==1)
    a,b0=E[i];M=read(E[i])
    if a not in gauge:a,b0=b0,a;M=inv(M)
    gauge[b0]=mul(gauge[a],M)
 model=[mul(mul(gauge[a],read((a,b0))),inv(gauge[b0]))for a,b0 in E]
 assert all(model[i]==one for i in T0)
 assert len(set(T0+L))==len(T0+L) and set(T0+L)<=active
 maps={i:model[i] for i in T0+L}
 support={i:0 for i in T0}
 support.update({i:1<<k for k,i in enumerate(L)})
 layer={i:0 for i in maps};recipe={}
 while set(maps)!=active:
    wave={}
    for j,f in enumerate(F):
        gap={i for i,s in f if i not in maps}
        if len(gap)==1:
            i,=gap
            if i not in wave:wave[i]=j
    assert wave
    for i,j in wave.items():
        f=F[j]
        k=next(k for k,(u,s) in enumerate(f)if u==i)
        other=f[k+1:]+f[:k]
        a,b0,c=[maps[u]if s>0 else inv(maps[u])for u,s in other]
        M=mul(mul(a,b0),c)
        maps[i]=tuple(-v for v in (inv(M) if f[k][1]>0 else M))
        assert maps[i]==model[i]
        layer[i]=1+max(layer[u]for u,s in other)
        support[i]=parity(support[u]for u,s in other)
        recipe[i]=j
 for f in F:
    v=one
    for i,s in f:v=mul(v,maps[i]if s>0 else inv(maps[i]))
    assert v==minus and parity(support[i]for i,s in f)==0
 # A one-edge corruption always fails. Coherent sign changes pass every face.
 dist=[sum((x>>i)&1 for x in support.values())for i in range(len(L))]
 assert all(d>1 for d in dist)
 print('charge, tree, reads, forced, test faces',q,len(T0),len(L),len(recipe),len(F)-len(recipe))
 print('depth counts',sorted(collections.Counter(layer.values()).items()),'sign support min/max',min(dist),max(dist))
 # Raw path cost for each fundamental cycle with its own initial base grade.
 paths={}
 for t in gauge:
    paths[t]={t:0}; todo=[t]
    for u in todo:
        for i in T0:
            a,b0=E[i];v=u^a^b0
            if u in (a,b0) and v not in paths[t]:
                paths[t][v]=1+paths[t][u];todo.append(v)
 cost=[1+paths[t][u]for t,u in (E[i]for i in L)]
 fixed=[sum(1+paths[r][t]+paths[r][u]for t,u in (E[i]for i in L))for r in sorted(gauge)]
 print('tree cycles, all fixed-root walks min, grade',sum(cost),min(fixed),sorted(gauge)[fixed.index(min(fixed))])
 return dict(tree=T0,seeds=L,depth=[layer.get(i,-1)for i in range(len(E))],
   masks=[hex(support.get(i,0)) for i in range(len(E))],edges=E,
   recipe=[recipe.get(i,-1) for i in range(len(E))],faces=[[s*(i+1)for i,s in f]for f in F],cost=cost)
if __name__=='__main__':
 data=[run(q,*x)for q,x in enumerate(json.load(open('seeds.json')))]
 Path('schedule.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
