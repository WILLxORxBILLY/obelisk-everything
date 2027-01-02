"""Exact 25-ring comparison of survivors in the actual passive stack."""
from carry import Grid,np,here,json
from itertools import product

g=Grid(25,16)
record,levels=g.run(True)
assert levels[-2][0]==7 and levels[-1][0]==8
X=np.hstack([levels[-1][1],2*levels[-2][1]])%512
h=g.host
idx={v:i for i,v in enumerate(h.sites)}
def red(x):
    return x.numerator*pow(x.denominator,-1,512)%512
# Recompute on raw edges with no matrix powers or pivot routines.
u=X.copy()
readings=[]
for j in range(27):
    y=np.zeros((25,3),dtype='int64')
    for a,i in idx.items():
        for k in a[1:]:y[k]+=red(50*h.vol[a])*u[i] if a[1]!=a[2] else 0
        if a[1]==a[2]:y[a[1]]+=red(100*h.vol[a])*u[i]
    readings.append(y%512)
    v=np.zeros_like(u)
    for (a,b),f in h.links.items():
        v[idx[a]]+=red(f/h.vol[a])*(u[idx[b]]-u[idx[a]])
        v[idx[b]]+=red(f/h.vol[b])*(u[idx[a]]-u[idx[b]])
    u=v%512
Y=np.array(readings)
assert np.array_equal(Y,g.trace(X)%512)
assert not Y[:25].any() and not (Y%256).any()
pairs=[(25,16),(26,21),(26,16)]
assert np.array_equal([Y[a,b] for a,b in pairs],256*np.eye(3))
bits=np.array(list(product([0,1],repeat=3)))
R=Y@bits.T%512
for k,size in [(24,1),(25,2),(26,8)]:
    assert len({tuple(col) for col in R[:k+1].reshape(-1,8).T})==size
model=['model LastCompositeBits { case ['+','.join('s'+str(i) for i in range(8))+'] }']
def field(name,col):
    model.append('read '+name+' = ['+','.join(map(str,col))+']')
field('through24',[0]*8)
names=['a25','b26','c26']
for name,(a,b) in zip(names,pairs):field(name,R[a,b]//256)
field('identity',range(8))
for j,name in enumerate(['first','second','third']):
    field(name,bits[:,j])
    model.append(('prove' if j==0 else 'refute')+' covers([a25],'+name+')')
    model.append('refute covers(['+','.join(x for x in names if x!=names[j])+'],identity)')
model+=['refute covers([through24],first)','prove covers([a25,b26,c26],identity)',
        'prove force([through24,a25],0,third,"free")']
(here/'lastbits.obl').write_text('\n'.join(model)+'\n')
(here/'lastbits_data.json').write_text(json.dumps(dict(n=25,mod=512,sites=h.sites,directions=X.tolist(),
    selected=pairs,nonzero=[[int(a),int(b),list(map(int,Y[a,b]))] for a,b in np.argwhere(Y.any(axis=2))]),separators=(',',':'))+'\n')
print('25 rings, 8 positive preparations, 1 / 2 / 8 attained modular records')
