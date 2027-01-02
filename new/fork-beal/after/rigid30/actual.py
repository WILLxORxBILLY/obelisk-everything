"""Find the fibres on the historical six cells and audit the signed record."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path('.').resolve()))
from forms import *
sys.path.insert(0,str(Path('../force29').resolve()))
from program import Model,row,array
sys.path.insert(0,str(Path('../price25').resolve()))
from price import star,cell,section,A
assert tuple(star)==(0,5,13,12,14,10)
assert [cell['signs'][x]for x in star]==[0,0,1,0,0,0]
assert set(span([63]+[section(a)for a in A]))=={i for i in range(64)if i.bit_count()%2==0}
def checkfile(name,data):
    path=Path(name)
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data
out=[];blocks=[]
for name,k,g in shapes():
    d=build(name,k,g)
    H=2*k+2
    L=d['free']^pack([13]*k)
    # indicator at zero XOR indicator at 2 is 1 + parity(13 & label)
    for z,i in zip(G,star):assert int(z==0)^cell['signs'][i]==1^dot(13,z)
    W={t:y for t,y,*_ in d['words']}
    def read(x):return add(w for b,w in enumerate(d['pins'])if x>>b&1)
    def hard(x):return sum(cell['signs'][star[G.index(x>>(4*i)&15)]]for i in range(k))%2
    X=[pack(t)for t in product(G,repeat=k)]
    assert all(W[read(x)]==hard(x)^dot(L,x)^(k%2)for x in X)
    # Derive the record support by adding rows, then remove a coordinate,
    # find a literal collision and certify minimal one-bit repair.
    groups={}
    for x in X:groups.setdefault(read(x)>>1,{}).setdefault(W[read(x)],x)
    bad=next(v for v in groups.values()if len(v)==2)
    assert max(map(len,groups.values()))==2
    d.update(star=star,correct=L,split=[bad[0],bad[1]],conflicts=sum(len(v)>1 for v in groups.values()))
    # Run complete blocks in native code. The sign is a comparison product
    # of two even columns, supports {1,2} and {2,4} on the six labels.
    m=Model(name,[row(x,4*k)for x in X])
    g0=[m.mul(m.linear(m.raw,3<<(4*i)),m.linear(m.raw,6<<(4*i))) for i in range(k)]
    # The individual linear forms both vanish at 15 as well as at zero.
    paid=m.fold(g0,m.add)
    assert m.labels([paid])==list(map(hard,X))
    q=m.add(paid,m.linear(m.raw,L))
    if k%2:q=m.add(q,m.const)
    rec=[m.linear(m.raw,sum(((p>>i)&1)<<b for b,p in enumerate(d['pins'])))for i in range(H)]
    assert m.labels(rec)==list(map(read,X))
    assert m.labels([q])==[W[read(x)]for x in X]
    m.table('collision',[int(read(x)>>1==read(bad[0])>>1)for x in X])
    m.table('repaired',[int(read(x)==read(bad[1]))for x in X])
    m.src+=['prove derive('+array(rec)+','+q+')',
            'refute derive('+array(rec[1:])+','+q+')',
            'prove force(collision,1,'+q+',"free")','prove force(repaired,1,'+q+',1)']
    d['native']=m.check()
    assert m.cost()==k
    print(name,len(X),len(W),d['conflicts'],len(d['shifts']),d['native']['receipt']['cost'],flush=True)
    blocks.append(d)
    if k==4:
        out.append(f'1024 {len(W)}\n')
        out.extend(f'{x} {y}\n'for x,y in W.items())
checkfile('records.json',json.dumps(blocks,sort_keys=True,separators=(',',':'))+'\n')
checkfile('peel.data',''.join(out))
