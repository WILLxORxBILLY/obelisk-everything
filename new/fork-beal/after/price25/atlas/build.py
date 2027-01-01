"""Derive every input record from the paid four-turn bank, keeping no H input."""
from pathlib import Path
import json,sys,hashlib
old_bank=Path(__file__).resolve().parents[2]/'bank24'
sys.path.insert(0,str(old_bank))
from four import *
sys.path.insert(0,str(old_bank.parent/'price25'))
from price import prices
def source(path):return json.loads((old_bank/path).read_text())
def emit(name,payload):
    b=payload.encode()
    if '--write' in sys.argv:Path(name).write_bytes(b)
    assert Path(name).read_bytes()==b
    print(name,len(b),hashlib.sha256(b).hexdigest())
p=route([(0,1)]*3+[(1,2)]*3)
assert source('defect.json')['twoTriples']==[p,list(bound(p))]
m,ops,cuts=parse(p)
C,R=scan(p)
assert C==[11]*3+[14]*3 and rank(C)==2
assert control(p)==[pack(exchange(p,[(i>>j)&1 for j in range(6)],xor))for i in range(64)]
assert ingest(p,''.join(str(int(u==a))for w in words[:6]for u in w for a in abc))==cell['labels'][:6]
steps=source('core/orbit.json')['words']
assert c==4975 and len(B.cols)==13 and len(steps)==len(F)==60
dec=[B.get(f^F[0])for f in F]
# CODES.md, rank two. Site IDs in left then right order.
groups=[[0,4],[1,5],[2,3],[2,4],[5]]
tags=[1,1,2,3,3]
assert [reduce(xor,(t for g,t in zip(groups,tags)if i in g))for i in range(6)]==[1]*3+[2]*3
assert all(len({C[i]for i in g})==len(g) for g in groups)
for x in range(16):
    w=[x>>i&1 for i in range(4)]
    def v(t):return sum(w[i] for i in indices(t))%2
    for i,j in net:w.append(v(i)&v(j))
    assert w==[f>>x&1 for f in B.cols]
    assert v(c)^((x&1)&(x>>3))==effective(x)
    for word,mask in zip(steps,dec):
        y=x
        for j in word:y=cell['actions'][j][y]
        assert v(mask)^effective(x)==effective(y)
        assert (F[steps.index(word)]>>x&1)==effective(y)
sweep=['larger,smaller,dimension,directions_floor,lower_products,upper_products,width_products,diagonal_slots']
for k in range(1,17):
    for l in range(1,k+1):
        a=k-l//2;b=l//2;d=(l+1)//2
        n=a+b+d
        assert min(a+b,a+d)>=k and b+d==l and n==k+d
        Bdim=(13*k+2)*(13*l+2)
        L=Bdim-1-4*(k+l)
        lo=L+k-1+int(l>=3)
        hi=L+n-2
        tape=route([(0,1)]*k+[(1,2)]*l)
        assert columns(tape)==[11]*k+[14]*l
        b0,_,L0,lower,upper=prices(tape)
        assert (b0,L0,L0+lower,L0+upper)==(Bdim,L,lo,hi)
        assert (lo==hi)==(l<=4)
        assert hi==9*(k+l)+169*k*l+n+13*(k+l)+1
        sweep.append(','.join(map(str,(k,l,Bdim,L,lo,hi,hi-lo,n))))
        assert all(min(u+v,u+y)<k or v+y<l for u in range(n) for v in range(n-u)for y in [n-1-u-v])
cert=json.loads(Path('../certificate.json').read_text())
assert (p,C,groups)==(cert['path'],cert['C'],cert['slots']) and cert['stages']==[54,1521,5,79]
assert cert['native']['sha256']==hashlib.sha256(Path('../TwoTriples.obl').read_bytes()).hexdigest()
P=Span()
pivots=[]
for i in range(4096):
    X=[i>>(4*j)&15 for j in range(3)]
    if P.add(pack([1]+[v>>x&1 for x in X for v in B.cols]+[sum(effective(x) for x in X)%2])):
        pivots.append(i)
assert pivots==cert['pivots'] and len(pivots)==41
data=dict(path=p,pivots=pivots,swaps=ops,cuts=cuts,columns=C,words=words,z=cell['labels'],q=cell['signs'],
          gates=net,basis=B.cols,c=c,groups=groups,tags=tags,acts=cell['actions'],steps=steps,dec=dec,
          hashes={f:hashlib.sha256((old_bank/f).read_bytes()).hexdigest() for f in ['core/cell.json','core/orbit.json','defect.json','four.py','obtain.py']})
emit('bounds.csv','\n'.join(sweep)+'\n')
emit('data.json',json.dumps(data,indent=1)+'\n')
from price import pi,emit as circuit
req=json.loads(Path('../requests.json').read_text())
G,Y,_=circuit(req['path'])
assert len(G)==216 and len(Y)==224
answers=dict(gates=[[indices(x),indices(y)]for x,y in G],out=list(map(indices,Y)),pi=pi,sign=cell['signs'],lists=req['indices'])
emit('answers.json',json.dumps(answers,separators=(',',':'))+'\n')
detail=Path('detail.js').read_text().replace('@ANSWERS@',json.dumps(answers,separators=(',',':')))
emit('index.html',Path('page.html').read_text().replace('@DETAIL@',Path('detail.html').read_text()).replace('@DRILL@',detail).replace('@DATA@',json.dumps(data,separators=(',',':'))))
print('PASS 44 spellings, 16 cell rows, 960 action words on cells, 64 calibrated sign corners and 136 routed bounds and rank-two diagonal counts')
