"""Sharp point-matching cost. Small complete slice and disclosed gate controls."""
from pathlib import Path
from itertools import product
from collections import Counter
import sys,json
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'replace'))
from examples import Bank,bits,sizes

def build(r):
    n=2*r+4
    f=Bank(n)
    g=f.gate
    p=0
    z,b,d=1,2,3
    q=n
    for i in range(r):q=f.xor(q,g(4+i,4+i+r))
    hi=f.either(g(f.xor(q,z)),g(b,d))
    lo=g(z)
    en=f.either(g(p,hi),g(g(p),lo))
    def good(j):
        a=list(map(int,bits(j,n)))
        return int(a[1]==0) if not a[0] else int(a[1]==sum(a[4+i]*a[4+r+i] for i in range(r))%2 or a[2]*a[3])
    ix=range(1<<n) if r<=2 else [0,1,(1<<n)-1]
    fixture=f.encode(en,[(list(map(int,bits(j,n))),good(j)) for j in ix])
    assert fixture['A']==4*r+8 and fixture['T']==4*r+13,(fixture['A'],fixture['T'])
    return fixture

def test(r):
    # Enumerate all affine images of the losing halfspace.
    h=2*r+3
    mask=(1<<r)-1
    holes=[]
    for x in range(1<<h):
        dot=((x&mask)&(x>>r)).bit_count()%2
        z=x>>(2*r+2)
        if dot!=z and (x>>(2*r))&3!=3:holes.append(x)
    freq=Counter()
    for a in range(1,1<<h):
        k=sum((x&a).bit_count()%2 for x in holes)
        freq[k]+=1
        freq[len(holes)-k]+=1
    assert min(freq)>=(1<<(h-4))
    err=[]
    for s in range(r+1):
        miss=0
        for x in holes:
            z=x>>(2*r+2)
            part=((x&((1<<s)-1))&(x>>r)).bit_count()%2
            miss+=z==part
        err.append(miss)
    assert err[-1]==0 and min(err[:-1])>=(1<<(h-4))
    print("r, all affine images, minimum, partial shears",r,sum(freq.values()),min(freq),err)
    return dict(r=r,h=h,dist=sorted(freq.items()),partial=err,bound=1<<(h-4))
data=dict(family=[test(r) for r in (1,2,3,4)],cost=[],fixtures=[])
for r in (1,2,3,4,8,16,32,64,128):
    full=build(r)
    if r<3:data['fixtures'].append(full)
    data['cost'].append(dict(r=r,**{k:v for k,v in full.items() if type(v)==int}))
    print("r N A T H c L",r,*[full[k] for k in ['N','A','T','H','c','L']])
f=root/'align.json'
s=json.dumps(data,separators=(',',':'))+'\n'
if '--write' in sys.argv:f.write_text(s)
assert f.read_text()==s
print('PASS',len(s),'bytes')
