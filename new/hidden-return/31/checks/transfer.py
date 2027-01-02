"""Export only the 15 starting matrices and the primitive motion and suffix budgets."""
import sys
sys.path.insert(0,'.')
from solver import *
m,ids,meta,dens=allrows()
def row(v):return ' '.join(str(int(t))for t in v)
with open('data/seeds.txt','w') as fout:
    for a in L:print(row(roots[O.index(a)]),file=fout)
    n=0
    for q in meta:
        x=q['seed']
        assert E[ids[n]]==x
        b=m[n,:1225].reshape(35,35)
        k=m[n,1225:].reshape(35,35)
        print(x,h[x],*dens[n],file=fout)
        print(row(b[np.triu_indices(35)]),file=fout)
        print(row(k[np.triu_indices(35,1)]),file=fout)
        n+=q['count']
    assert n==396
    for w in json.loads(Path("data/words.json").read_text()):print(len(w),*w,file=fout)
