"""Three exact directions on the 27-ring host. Inputs are integral densities."""
from itertools import product
from residual import make
from slowbasis import inverse
from impulse import wanted
from wedge import H,slow,np,here,json

n=27
a=n.bit_length()-1
bits=a+8
m=2**bits
h=H.Cone3D(n)
L,B,D,U,v,_=make(n,12)
S,G,X,order=slow(n,bits+1,True)
# wedge.slow uses diagonal coordinates. Convert both sheets to free endpoints.
indices={u:i for i,u in enumerate(order)}
J=np.vstack([np.eye(2*n,dtype='int64'),X])%m
free=[indices[s,i,0 if s=='E' else n-1] for s,i,_ in order[:2*n]]
Z=J@inverse(J[free],m)%m
E=Z[:,::2]
I=Z[:,1::2]
Y=np.zeros((n,len(order)),dtype='int64')
for c,u in enumerate(order):
    for k in u[1:]:Y[k,c]+=int(4*n*h.vol[u])
Y//=2
assert not np.any((Y@I-B)%m)
# Cancel the low read after clearing exterior cut denominators.
cuts=np.vstack([np.diff(np.eye(n,dtype='int64'),axis=0),np.eye(n,dtype='int64')[-1:]])
k=np.arange(1,n+1)[:,None]
w=k&-k
# Recompute the endpoint graph with guard digits for the cut division.
_,_,X,_=slow(n,bits+a+1,True)
mm=m<<a
J=np.vstack([np.eye(2*n,dtype='int64'),X])%mm
Z=J@inverse(J[free],mm)%mm
C=cuts@Y@Z[:,::2]%mm
assert not np.any(C%w)
e=-inverse(C//w,m)@((1<<a)*cuts@B@v//w)%m
u=(E@e+(1<<a)*I@v)%m
pos={x:j for j,x in enumerate(h.sites)}
u=u[[indices[x] for x in h.sites]]
def red(v):return v.numerator*pow(v.denominator,-1,m)%m
def step(x):
    y=np.zeros_like(x)
    for (r,s),f in h.links.items():
        i,j=pos[r],pos[s]
        y[i]+=red(f/h.vol[r])*(x[j]-x[i])
        y[j]+=red(f/h.vol[s])*(x[i]-x[j])
    return y%m
def read(x):
    y=np.zeros((n,x.shape[1]),dtype='int64')
    for site,i in pos.items():
        for k in site[1:]:y[k]+=int(4*n*h.vol[site])*x[i]
    return y//2%m

x=np.hstack([step(step(u)),step(u),u])
record=[]
z=x
for j in range(n+3):
    y=read(z)
    target=np.zeros_like(y)
    if j<3:target[:,j]=(m//2)*wanted(n)
    assert np.array_equal(y,target),j
    record.append(y[:,j].tolist() if j<3 else [])
    z=step(z)
cases=np.array(list(product((0,1),repeat=3)))
data=dict(n=n,modulus=m,baseline=m,sites=h.sites,directions=x.tolist(),support=np.flatnonzero(wanted(n)).tolist(),
          through=n+2,bin=1,selected=(m//2*cases).tolist())
(here/'pulse_data.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
lines=['model WallImpulse { case ['+','.join('c'+str(i) for i in range(8))+'] }']
def field(name,col):
    lines.append('read '+name+' = ['+','.join(map(str,col))+']')
names=['value','slope','curvature']
for j,name in enumerate(names):field(name,cases[:,j])
field('opposite',[0]*8)
field('late',[0]*8)
field('identity',range(8))
for j,name in enumerate(names):
    field('bit'+str(j),cases[:,j])
    lines.append('prove covers(['+','.join(names[:j+1])+'],bit'+str(j)+')')
    lines.append('refute covers(['+','.join([a for a in names if a!=name]+['opposite','late'])+'],identity)')
lines+=['prove covers([value,slope,curvature],identity)','refute covers([opposite,late],curvature)',
        'prove force([value,slope],0,bit2,"free")']
(here/'pulse.obl').write_text('\n'.join(lines)+'\n')
print('27 rings, three shifts, one bit in each of orders 0, 1, 2 in bin 1, modulus',m)
