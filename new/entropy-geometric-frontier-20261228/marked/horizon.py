"""Exact lag certificates for channels out of the rank-six ingress or the retained tag."""
from collections import Counter
from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError('enable assertions')
p=json.loads(Path('data.json').read_text())
X,h,tags=p['X'],p['h'],p['tags']
def corr(z,a):
    return sum(v*(-1)**(z&x).bit_count()for x,v in enumerate(a))
def run(X,n):
    mat=[]
    for lag in range(512):
        arr=[0]*n
        for i,x in enumerate(X):arr[x]+=1-2*h[(i+lag)%512]
        assert not sum(arr)
        mat.append(arr)
    b={};piv=[];p=1009
    for lag,row in enumerate(mat[:n-1]):
        for j in b:row=[(x-row[j]*z)%p for x,z in zip(row,b[j])]
        j=next(i for i,x in enumerate(row) if x%p)
        piv.append([j,row[j]%p])
        b[j]=[x*pow(row[j],-1,p)%p for x in row]
    assert len(piv)==n-1
    print(n,'initial independent rows',len(b),'pivots modulo',p,piv)
    mask=[[corr(z,a) for z in range(n)] for a in mat]
    F=[z for z in range(1,n)if mask[0][z]==0]
    dual=[[z for z in F if mask[t][z]==0]for t in range(512)]
    print(n,'linear initial',len(F),'occasions 0 and 1',dual[1],'first complete pair with 0',dual.index([]))
    if n==64:
        assert dual.index([])==15 and dual[1]==[43,57] and set(dual[1]).isdisjoint(dual[2])
    else:
        S=list(range(1,32768));j=0
        while S:
            S=[m for m in S if not sum(v for x,v in enumerate(mat[j])if m>>x&1)]
            print('tag binary events kept through',j,len(S),'sample',S[:3])
            j+=1
    return dict(piv=piv,corr=mask,dual=dual)
data=json.dumps([run(X,64),run([tags[x] for x in X],16)],separators=(',',':'))+'\n'
if '--build' in sys.argv:Path('horizon.json').write_text(data)
assert Path('horizon.json').read_text()==data
