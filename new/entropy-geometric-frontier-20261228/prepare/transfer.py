"""Compile the Boolean bank to reusable profile expressions with existing listeners."""
from pathlib import Path
import runpy,os,json
os.chdir(Path(__file__).resolve().parent)
globals().update({k:v for k,v in runpy.run_path('install.py').items() if not k.startswith('_')})
def turn(a,x):return x^(a if bit(form(a)&x) else 0)
def transform(x,node):
    target,left,right=node
    u=x if not left else left^turn(x,left)
    return x^turn(u,right)^turn(u^target,right)
def run(x,code):
    for g0 in code:x=transform(x,g0)
    return x
def compile_loader(chart):
    D=json.load(open(chart+'.json'))
    if chart=='install':
        Z=json.load(open('support/upper.json'))
        formula=list(map(lambda x:int(x,16),Z['private']))
        gates=Z['gates']
        excess=3
    else:
        gates=D['gates']
        formula=[1<<i for i in range(10,265) if i!=D['omit']]+[int(D['g'],16)]
        excess=0
    # First columns cover raw XORs, then auxiliary bits, then all 255 payload directions.
    C=trans(formula,10+len(gates))
    L=10+excess
    A=C[L:]
    assert len(A)==rank(A)==255
    inv=[express(basis(A),x) for x in unit(255)]
    reader=[1<<(d+12+i) for i in range(254)]+[T]
    probes=[b]+[probe(1<<i) for i in range(9)]+[1<<(12+i) for i in range(excess)]
    probes+=[linear(reader,v) for v in trans(inv,255)]
    temp=[1<<(d+12+i) for i in range(excess)]
    targets=temp+list(map(lift,A))
    assert rank(targets)==len(gates)
    for j,v in enumerate(targets):
        assert [i for i,x in enumerate(probes) if bit(form(x)&v)]==[j+10]
    nodes=[]
    for i,(left,right,*_) in enumerate(gates):
        a1,a2=int(left,16),int(right,16)
        assert 0<a1<1<<(10+i) and 0<a2<1<<(10+i)
        if i<excess:assert (a1|a2)<1024
        nodes.append((targets[i],linear(probes,a1),linear(probes,a2)))
    code=nodes+[(lift(c),0,probes[i]) for i,c in enumerate(C[:L]) if c]+nodes[:excess][::-1]
    offsets=[public(0,a) for a in range(8)]
    for v,l,h in code:
        assert v and h and not (form(v)&PUBLIC)
        assert not bit(form(l)&v) and not bit(form(h)&v)
        assert all(not bit(form(x)&a) for x in (l,h) for a in offsets)
    code.append((T,0,b))
    for i,q in enumerate(D['phase']):
        start=hub|public(q,0)
        w=pose(q,0,int(D['private'][i],16))
        assert run(start,code)==w
        assert run(w,reversed(code))==start
        if i==0:
            for delta in offsets:assert run(start^delta,code)==w^delta
    # Zero also remains zero under the terminal placement, controlled by the public hub.
    assert run(0,code)==0
    print(chart,len(nodes),'forward products,',len(code)-len(nodes)-excess,'affine transfers including t,',excess,'product undos, all 512 plus address covariance')
    return [[hex(x) for x in row] for row in code]
data={s:compile_loader(s) for s in ('install','design')}
package('transfer',data)
print('PASS')
