"""CPU-only test of the pinned, unedited CAN operator. Pass a CAN checkout path."""
import sys, hashlib, os, json
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import torch
from torch import nn
from torch.nn import functional as F
sys.path.insert(0,str(Path(__file__).resolve().parent))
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
from guard import bound,check
from acquire import coords,combine
torch.manual_seed(311)
class Tile(nn.Module):
    def __init__(self,name):
        super().__init__()
        self.A=nn.Conv2d(2,2,1,bias=False)
        self.B=nn.Conv2d(2,2,1,bias=False)
        self.op=CAN(2,'full','abs',[1])
        with torch.no_grad():
            self.A.weight[:,:,0,0].copy_(torch.eye(2))
            self.B.weight.copy_(self.A.weight)
            W=self.op.proj_.weight[:,:,0,0]
            W.zero_();self.op.proj_.bias.zero_()
            if name=='pair':
                W[0,2]=1;W[1,3]=1
            if name=='recode':
                W[:,2]=2/3;W[:,3]=4/3
                self.op.proj_.bias.fill_(1-2*F.silu(torch.tensor(1.)).item())
            if name=='guard':
                self.B.weight[0,0]=-2
                W[:,0]=.31
    def forward(self,x):
        def lift(u):return torch.stack([u,torch.ones_like(u)],1).unsqueeze(-1)
        return self.op(self.A(lift(x[:,:,0])),self.B(lift(x[:,:,1]))).squeeze(-1)
    def export(self):return [p.detach().reshape(2,-1).tolist() for p in self.parameters()]
states=torch.tensor(list(product([-1.,1.],repeat=2)))[:,None,:]
def ideal(x):return (x[:,:,0]+2*x[:,:,1])/3
def target(x):
    offset=.012*x[:,:,0]*x[:,:,1]
    return torch.stack([.975*ideal(x)+offset,.972*ideal(x)-offset],1)
def letters(z):return torch.round((z+1)*1.5).long()
def tests(net):
    y=net(states).detach()[:,:,0]
    assert sum(p.numel() for p in net.parameters())==18
    return [len(set(map(tuple,y.tolist()))),*(len(set(x.tolist())) for x in y.T)]
for n in ['pair','recode','guard']:
    model0=Tile(n)
    print(n,tests(model0))
    if n=='pair':assert tests(model0)==[4,2,2]
    else:
        assert tests(model0)==[4,4,4]
        if n=='recode':torch.testing.assert_close(model0(states)[:,0],ideal(states))
net=model0
opt=torch.optim.SGD(net.parameters(),lr=.025)
start=[p.detach().clone() for p in net.parameters()]
trace=[]
for step in range(61):
    assert check(net.export())
    loss=F.mse_loss(net(states),target(states))
    if step%10==0:trace.append(float(loss.detach()))
    if step==60:break
    opt.zero_grad();loss.backward()
    old=[p.detach().clone() for p in net.parameters()]
    opt.step()
    if not check(net.export()):
        with torch.no_grad():
            for x,y in zip(net.parameters(),old):x.copy_(y)
        raise AssertionError('guard rejected candidate')
assert all(not torch.equal(x,y) for x,y in zip(start,net.parameters()))
print('training MSE',*[format(v,'.6g') for v in trace])
print('exact deviation upper bound rounded for display',format(float(bound(net.export())),'.8f'))
assert trace[-1]<trace[0]
weights=Path('weights.json')
if '--write' in sys.argv:weights.write_text(json.dumps(net.export())+'\n')
assert net.export()==json.loads(weights.read_text())
with torch.no_grad():
    # All 4096 ambient input pairs on the natively recovered rank-six frame.
    f=json.loads(Path('native-frame.json').read_text())['recovered']
    pairs=list(product(range(64),repeat=2))
    z=torch.tensor([[[2*((coords(f,x)>>i)&1)-1.,2*((coords(f,y)>>i)&1)-1.] for i in range(6)] for x,y in pairs])
    out=net(z)
    ids=(torch.arange(len(pairs))[:,None]+torch.arange(6)[None,:])%2
    selected=out.gather(1,ids[:,None,:]).squeeze(1)
    for polarity in (-1,1):
        sym=letters(selected+polarity*.24)
        assert torch.equal(sym,letters(ideal(z)))
        for (x,y),row in zip(pairs,sym.tolist()):
            a=sum((t%2)<<j for j,t in enumerate(row))
            b=sum((t//2)<<j for j,t in enumerate(row))
            assert (combine(f,a),combine(f,b))==(x,y)
            assert combine(f,a&b)==combine(f,coords(f,x)&coords(f,y))
            assert combine(f,(a^b)^a)==y
    print('4096 pairs x 6 sites x 2 noise signs; local erasure, both operands, meet and undo passed')
    # Distinct frames at the same aggregate. The canonical product is wrong on some inputs.
    wrong=sum(combine(f,coords(f,x)&coords(f,y))!=(x&y) for x,y in pairs)
    print('wrong meets under identity calibration',wrong,'of 4096')
    assert wrong>0
