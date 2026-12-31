"""CPU-only test of the pinned, unedited CAN operator. Pass a CAN checkout path."""
import sys, hashlib, os, json
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import torch
from torch import nn
from torch.nn import functional as F
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panel import schedule
torch.set_num_threads(1)
torch.manual_seed(231)
torch.set_default_dtype(torch.float64)
root=Path(sys.argv[1]).resolve()
for line in Path(__file__).with_name('can.tsv').read_text().splitlines()[1:]:
    name,sha=line.split('\t')
    assert hashlib.sha256((root/name).read_bytes()).hexdigest()==sha,name
sys.path.insert(0,str(root))
import model
assert not model.has_acceleration
CAN=model.CliffordInteraction_PyTorch
d=6

class Panel(nn.Module):
    """Channel order [wedges, SiLU diagonals]."""
    def __init__(self,edges):
        super().__init__()
        self.register_buffer('a',torch.tensor([i for i,j in edges]))
        self.register_buffer('b',torch.tensor([j for i,j in edges]))
        self.proj_=nn.Conv2d(12,6,1)
    def forward(self,u,v):
        w=u[:,self.a]*v[:,self.b]-v[:,self.a]*u[:,self.b]
        return self.proj_(torch.cat([w,F.silu(u*v)],1))

def subspace(u,z,k,diff=False,mode='full'):
    """Paper's group order, k=3 uses 01,12,20. Inputs already aligned."""
    b,n,h,w=u.shape
    v=z-u if diff else z
    u=u.reshape(b,-1,k,h,w);v=v.reshape_as(u)
    ij=[(0,1),(1,2),(2,0)] if k==3 else list(combinations(range(k),2))
    a,b1=zip(*ij)
    wedge=u[:,:,a]*v[:,:,b1]-v[:,:,a]*u[:,:,b1]
    pieces=[wedge,F.silu(u*v)]
    return torch.cat(pieces if mode=='full' else [pieces[int(mode=='inner')]],2).flatten(1,2)

class Group(nn.Module):
    def __init__(self):
        super().__init__();self.proj_=nn.Conv2d(12,6,1)
    def forward(self,u,v):return self.proj_(subspace(u,v,3))

price,names=schedule()
edges=[tuple(map(int,s.split('-'))) for s in names]+[(1,2)]
assert price==5 and edges==[(0,i) for i in range(1,6)]+[(1,2)]

def make(name):
    # Common dense pre-maps, full operator and dense post-map in all cases.
    a,b=nn.Conv2d(6,6,1,bias=False),nn.Conv2d(6,6,1,bias=False)
    alt=name=='repeat'
    op=Panel(edges) if name=='panel' else Group() if name=='group' else CAN(6,'full','abs',[1])
    with torch.no_grad():
        a.weight[:,:,0,0].copy_(torch.eye(6));b.weight.copy_(a.weight)
        if alt:a.weight.zero_();a.weight[:,0]=1
        W=op.proj_.weight[:,:,0,0];W.zero_();op.proj_.bias.zero_()
        if name=='roll':
            W[5,0]=1;W[1,1]=-1
        if name=='group':
            W[0,3]=1;W[1,0]=1;W[2,2]=-1
        if name=='panel':
            W[0,6]=1
            for j in range(1,6):W[j,j-1]=1
        if alt:
            for j in range(6):W[j,6+(j+1)%6]=1
    assert sum(p.numel() for m in (a,b,op) for p in m.parameters())==150
    return a,b,op

def run(name,scale):
    a,b,op=make(name)
    states=list(product((-1,1),repeat=6))
    u=torch.eye(6)[0].repeat(64,1).reshape(-1,6,1,1)
    v=torch.tensor(states,dtype=u.dtype).reshape_as(u)*scale
    buf=[]
    hook=op.proj_.register_forward_pre_hook(lambda _,args:buf.append(args[0].detach().flatten(1)))
    y=op(a(u),b(v)).detach().flatten(1)
    hook.remove()
    raw=buf[0]
    assert raw.shape==(64,12)
    pred=torch.where(y>=0,1,-1)
    labels=torch.tensor(states)
    # Best possible whole-answer decoder on each observed raw fibre.
    def correct(cols):
        buckets={}
        for x,t in zip(raw.tolist(),states):
            buckets.setdefault(tuple(x),Counter())[tuple(t[i] for i in cols)]+=1
        return sum(max(h.values()) for h in buckets.values())
    tasks=[[0],[1],[3],list(range(1,6)),list(range(6))]
    counts=[int((pred[:,q]==labels[:,q]).all(1).sum()) for q in tasks]
    assert counts==list(map(correct,tasks))
    rec=pred[:,[0,2,3,4,5,1]]
    assert torch.equal(rec[:,[0,5,1,2,3,4]],pred)
    z=op(a(u),b(v[:,[0,2,3,4,5,1]])).detach().flatten(1)
    # Can continuation through the rotation be implemented on this record?
    def desc(xs,ys):
        return len(set(zip(map(tuple,xs.tolist()),map(tuple,ys.tolist()))))==len(set(map(tuple,xs.tolist())))
    legal=desc(y,z)
    assert legal==(name in ('panel','repeat'))
    if legal:assert torch.equal(z,y[:,[0,2,3,4,5,1]])
    return [name,len(set(map(tuple,raw.tolist()))),*counts,legal]

for scale in (1.,0.125,8.):
    rows=[run(n,scale) for n in ('roll','group','panel','repeat')]
    if scale==1.:base=rows
    assert rows==base
print(json.dumps(base))
# Exact index comparison, multiple shifts, arbitrary spatial positions, differential and absolute.
for mode,diff in product(('full','inner','wedge'),(0,1)):
    u,v=[torch.randn(3,6,2,3,requires_grad=True) for _ in range(2)]
    op=CAN(6,mode,'diff' if diff else 'abs',[1,2])
    c=v-diff*u
    items=[]
    for s in (1,2):
        j=[(i-s)%6 for i in range(6)]
        if mode!='inner':items.append(u*c[:,j]-c*u[:,j])
        if mode!='wedge':items.append(F.silu(u*c[:,j]))
    expected=op.proj_(torch.cat(items,1))
    real=op(u,v)
    torch.testing.assert_close(real,expected,atol=0,rtol=0)
    grads=lambda x:torch.autograd.grad(x.square().sum(),(u,v),retain_graph=True)
    for a,b in zip(grads(real),grads(expected)):torch.testing.assert_close(a,b)
    for k in (2,3,4):
        xy=tuple(torch.randn(1,k,1,1,requires_grad=True) for _ in range(2))
        assert torch.autograd.gradcheck(lambda x,y:subspace(x,y,k,diff,mode),xy)
print('6 unmodified forward and gradient matches, 18 grouped gradchecks')
# A fixed full CAN block stack is equivariant to channel-common spatial offsets.
net=model.CliffordNet(embed_dim=6,depth=3,patch_size=2).eval()
x=torch.randn(2,6,5,4)
offset=torch.randn(2,1,5,4)
f,g=x,x+offset
for layer in net.blocks:
    f,g=layer(f),layer(g)
    torch.testing.assert_close(g-f,offset.expand_as(f),rtol=1e-12,atol=1e-12)
head=lambda a:net.head(net.norm(a.mean((-2,-1))))
torch.testing.assert_close(head(f),head(g),rtol=1e-12,atol=1e-12)
print('3 actual blocks retain channel-common offsets, final norm erases them')
from adaptive import acquire,recover,pair
for n in (3,6,32):
    x=torch.randn(5,3,n)
    x[0]=0;x[1,:,1:]=0
    x.requires_grad_()
    y=torch.randn_like(x,requires_grad=True)
    rec=acquire(x,y)
    r,en=recover(x,rec)
    w=x.unsqueeze(-1)*y.unsqueeze(-2)-y.unsqueeze(-1)*x.unsqueeze(-2)
    exact=w.square().sum((-1,-2))/2
    torch.testing.assert_close(en.squeeze(-1),exact,rtol=1e-11,atol=1e-11)
    for i,j in combinations(range(n),2):
        torch.testing.assert_close(pair(x,rec,i,j),w[...,i,j],rtol=1e-11,atol=1e-11)
    for a,b in zip(torch.autograd.grad(en.sum(),(x,y)),torch.autograd.grad(exact.sum(),(x,y))):
        torch.testing.assert_close(a,b,rtol=1e-10,atol=1e-10)
print('adaptive pivots at 45 sites, including zeros, every pair and energy gradients match dense')
