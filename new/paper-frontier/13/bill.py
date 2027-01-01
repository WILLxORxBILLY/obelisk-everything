"""Resource units and extra dual probes for the displayed family."""
import re,sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from signed import *
def price(s):return 12+2*s+2*max(1,(10-s)//2)
out={}
for f in ['Joint.obl','tape/Tape.obl']:
    src=Path(f).read_text()
    out[f]=[src.count(' = ')]+[src.count(m+'(') for m in 'produce turn other change compare force covers'.split()]
assert list(out.values())==[[258,33,114,725,72,133,26,3],[65,0,56,3063,8,16,25,1]]
out['network']=[]
for k in [4,6,8,10,12,14]:
    A=[[p^q for p,q in data(i,k)] for i in range(k)]
    E=[[v>>6 for v in row] for row in A]
    assert rank(sum(E,[]))==k+4 and rank(gram(E))==6
    assert all([v&63 for v in row]==[v&63 for v in five] for row in A)
    H=[24,16,16,1,7];U=[30,1,1,1,1]
    for i,j in product(range(k),repeat=2):
        block=[sum(hit(x,y)<<a for a,x in enumerate(E[i])) for y in E[j]]
        assert block==(U if (i==k-1)^(j==k-1) else H)
    T=tags(k)[1:-1]
    assert [sum(B(y<<1,x)<<i for i,x in enumerate(T)) for y in T]==base(k-2)
    assert all(not B(a,t) for a in sum(A,[]) for t in T)
    out['network'].append([k,2*k,k-2,12+2*(k-2),price(k-2)])
assert [price(i) for i in range(4)]==[22,22,24,24]
print(json.dumps(out,indent=1))
