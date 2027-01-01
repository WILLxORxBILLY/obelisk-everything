"""No two-product repack from Report 22 chart, public grade and the two least taps."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from verify import *
def subspaces(n,k):
    if k==0:yield []
    else:
        for r in subspaces(n,k-1):
            for x in range(1<<(r[-1].bit_length()if r else 0),1<<n):
                if all(not x&(1<<(y.bit_length()-1))for y in r):yield r+[x]
rows=[]
for j in range(3):
    X=[states[F[i]]['z'][j]+16*M[i]+64*states[F[i]]['o'] for i in I]
    assert len(set(X))==121
    for k in [3,2]:
        allr=list(subspaces(6,k))
        K=[r for r in allr if max(Counter((x>>6,name(x,r))for x in X).values())<=1<<(4-k)]
        print('chart',j,k,'linear outputs',len(allr),'candidates',K)
        if k==3:assert not K
        rows.extend([j,*r,*X] for r in K)
assert len(rows)==4
with tempfile.TemporaryDirectory()as tmp:
    path=pathlib.Path(tmp)/'test'
    subprocess.run(['g++','-std=c++17','-O3','two.cpp','-o',path],check=True)
    s=''.join(' '.join(map(str,r))+'\n'for r in rows)
    reply=subprocess.check_output([path],input=s.encode()).decode()
    print(reply,end='')
    assert 'win'not in reply and reply.count('tested 2788016 ')==4
