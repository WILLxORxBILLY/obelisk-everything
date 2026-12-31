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
from cubic import G,F as false,atoms,echo,R,act,decode
from guard import check
# Calibrated scalar questions on 32 distinct latent frames.
bits=[]
for t in G:
    f=atoms(t)
    calls=0
    def ask(r):
        global calls
        calls+=1
        return echo(f,r)^(calls==3)
    identified=decode(ask)
    assert identified==t
    bits.append([1. if act(R,identified)>>i&1 else -1. for i in range(5)])
Z=torch.tensor(bits)
I=torch.eye(6)
S=I[:,:5]-torch.outer(I[:,5]-torch.ones(6)/6**.5,(I[:,5]-torch.ones(6)/6**.5)[:5])/(1-6**-.5)
S=S*(6/5)**.5
torch.testing.assert_close(S.T@S,torch.eye(5)*1.2)
# Common held-out synthetic regression task on a continuous context.
def target(z):
    return (z+.015*z.roll(1,1)+.003*F.silu(z))@S.T+.012
def call(net,z):
    a,b,o=net
    u=I[0].expand(len(z),-1)[:,:,None,None]
    v=F.pad(z,(1,0))[:,:,None,None]
    return o(a(u),b(v)).flatten(1)
def init(name):
    a,b,o=make('panel' if name=='panel' else 'repeat')
    with torch.no_grad():
        W=o.proj_.weight[:,:,0,0]
        if name=='panel':
            W.zero_();W[:,:5]=S
        if name=='cycle':
            # (roll - I) B = S
            b.weight.zero_()
            b.weight[:,1:,0,0]=torch.linalg.pinv(I.roll(1,0)-I)@S
            W.zero_();W[:,:6]=I
        if name=='repeat-coded':
            W.zero_()
            for j in range(1,6):W[:,6+(j+1)%6]=S[:,j-1]
    return a,b,o
def export(name,net):
    return dict(name=name,data=[p.detach().reshape(6,-1).tolist() for m in net for p in m.parameters()])
def split(name,net):
    a,b,o=net
    x=a.weight[:,0,0,0]
    B=b.weight[:,1:,0,0]
    W=o.proj_.weight[:,:,0,0]
    i,j=(o.a,o.b) if name=='panel' else (torch.arange(6),torch.arange(6).roll(1))
    D=x[i,None]*B[j]-x[j,None]*B[i]
    C=x[:,None]*(B if name=='panel' else B[j])
    return W[:,:6]@D,C,W[:,6:],o.proj_.bias
def fibres(name,net,z):
    y=call(net,z)
    def count(t):
        # Exact on identical IEEE values only. Unique values alone give no margin.
        return len(set(map(tuple,t.detach().tolist())))
    return [count(y),min(count(y[:,I[k]==0]) for k in range(6))]
train=torch.rand(256,5)*4-2
test=torch.rand(128,5)*6-3
stats={}
for name in ['repeat','repeat-coded','panel','cycle']:
    net=init(name)
    a,b,o=net
    hidden=Z[:1].expand_as(Z)
    print(name,'full/minus one',fibres(name,net,Z),'hidden or fixed copy',fibres(name,net,hidden))
    if name.startswith('repeat'):
        assert fibres(name,net,Z)==[32,16 if name=='repeat' else 32]
        # For each erased axis the coded baseline is invertible on signs.
        if name=='repeat-coded':
            for k in range(6):
                keep=I[k]==0
                pred=call(net,Z)[:,keep]@torch.linalg.inv(S[keep]).T
                assert torch.equal(pred.sign(),Z)
        continue
    torch.testing.assert_close(call(net,test),test@S.T)
    # Activate the extra branch with the same small initialization for both architectures.
    with torch.no_grad():o.proj_.weight[:,6:,0,0]=.001*I
    assert check(export(name,net))
    pars=[p for m in net for p in m.parameters()]
    initial=[p.detach().clone() for p in pars]
    opt=torch.optim.SGD(pars,lr=.07)
    def loss(z):return F.mse_loss(call(net,z),target(z))
    trace=[]
    assert check(export(name,net))
    for step in range(81):
        if step%10==0:trace.append(float(loss(test).detach()))
        if step==80:break
        opt.zero_grad()
        loss(train).backward()
        old=[p.detach().clone() for p in pars]
        opt.step()
        if not check(export(name,net)):
            with torch.no_grad():
                for p,t in zip(pars,old):p.copy_(t)
            raise AssertionError('proposal rejected')
    assert trace[-1]<trace[0] and all(not torch.equal(x,y) for x,y in zip(initial,pars))
    with torch.no_grad():
        H,C,V,bias=split(name,net)
        rho=2*torch.linalg.matrix_norm(C)*torch.linalg.matrix_norm(V)
        z=torch.cat([Z.roll(k,1) for k in range(5)]+[test])
        y=call(net,z)
        torch.testing.assert_close(y,z@H.T+F.silu(z@C.T)@V.T+bias)
        worst=clean=0.
        s=10.
        for k in range(6):
            keep=I[k]==0
            s=min(s,torch.linalg.svdvals(H[keep])[-1].item())
            L=torch.linalg.inv(H[keep])
            for amp in [0.,.2]:
                noise=F.normalize(torch.randn(len(z),5),dim=1)*amp
                val=y[:,keep]-bias[keep]+noise
                h=torch.zeros_like(z)
                for j in range(16):h=(val-F.silu(h@C.T)@V[keep].T)@L.T
                error=torch.linalg.vector_norm(h-z,dim=1).max().item()
                if amp:worst=max(worst,error)
                else:clean=max(clean,error)
                assert torch.equal(h[:160].sign(),z[:160])
                assert error<=amp/.21+1e-10
        params=export(name,net)
        stats[name]=params
        print(name,'MSE',*[format(t,'.6g') for t in trace])
        print('min linear sigma / residual upper / max clean and noisy errors',*[format(t,'.6g') for t in (s,rho,clean,worst)])
        # Negative controls.
        params2=export(name,net)
        params2['data'][1]=[[0]*6 for _ in range(6)]
        assert not check(params2)
file=Path('trained.json')
if '--write' in sys.argv:file.write_text(json.dumps(stats,sort_keys=True)+'\n')
assert stats==json.loads(file.read_text())
# One fixed unknown orthogonal input projection, visible trained weights.
# Four pilots agree, yet paired inputs differ by reflection.
P=torch.eye(5);P[-1,-1]=-1
assert torch.equal(call(net,P[:4]),call(net,torch.eye(5)[:4]))
assert torch.equal(call(net,Z@P@P),call(net,Z))
assert (Z@P!=Z).any(1).all()
# A single pilot orbit under a visible cyclic shift spans five coordinates.
U=torch.stack([P[0].roll(k) for k in range(5)])
torch.testing.assert_close(torch.linalg.solve(U,U@P),P)
print('hidden reflection agrees on 4 pilots, collides all 32 pairs. One known cyclic pilot trajectory resolves it.')
