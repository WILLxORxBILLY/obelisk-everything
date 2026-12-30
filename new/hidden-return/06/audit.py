"""Emit both actual devices for a checker that knows no counter instructions."""
import clock,compiler,json,os,struct,sys
from fractions import Fraction as F
from pathlib import Path
from itertools import product
work=Path(sys.argv[1])
base=Path.cwd()

def dump(name,cols,states,guards):
    # states list (location, public menu, wait target, auxiliary target)
    ref={}
    ids=[[ref.setdefault(t,len(ref)) for t in col] for col in cols]
    n=cols[0][0][0].bit_length()
    assert n%64==0
    with (work/(name+'.bin')).open('wb') as f:
        def write(*values):
            f.write(struct.pack('<%dI'%len(values),*values))
        write(n,len(ref),len(cols),len(states),len(guards))
        for t in ref:
            for x in t:f.write(x.to_bytes(n//8,'little'))
        for L in ids:write(len(L),*L)
        for pos,g,w,q in states:write(pos,list(guards).index(g),w,q)
        for requests in guards.values():
            write(len(requests))
            for a,k,b,d in requests:
                v=F(d)
                write(a,{'':0,'1':1,'W':1,'Q':2,'*':3}[k],b,v.numerator,v.denominator)

def previous():
    copies=[]
    prev=compiler.Pairs.export
    def export(g):
        copies.append(g.col)
        return prev(g)
    dest=work/'old'
    (dest/'data').mkdir(parents=True,exist_ok=True)
    try:
        os.chdir(dest);compiler.Pairs.export=export
        compiler.fixture()
        docs={}
        for key in ('guard','device'):
            doc=Path('data',key+'.json').read_bytes()
            assert doc==(base/'../05/data'/(key+'.json')).read_bytes()
            docs[key]=json.loads(doc)
    finally:os.chdir(base);compiler.Pairs.export=prev
    loc=docs['device']['locations']
    assert len(loc)==len(copies)
    names=[(i,j) for i,j,*_ in loc]
    states=[]
    for i,j,g in docs['device']['reachable']:
        w=names.index(((i+1)%5,0)) if not j else names.index((i,j))
        q=names.index((i,(j+1)%sum(r==i for r,_ in names)))
        states.append((names.index((i,j)),g,w,q))
    dump('old',copies,states,docs['guard'])

def controls():
    # Choosing truth from a triangle. The domains include the third color.
    for x,y,z in product(range(2),repeat=3):
        ok=any(len({u,v,z})==3 and u!=x and v!=y for u,v in product(range(3),repeat=2))
        assert ok==(z in (x,y))
    # Residual controls at depth n. A nonzero false split can pass earlier
    # dyadic tests; this checks scalar inequalities, not a completion claim.
    for n in range(1,33):
        x=F(1,2**n);z=x*x/2
        g=lambda s:(x-s)**2-z*(1-s)**2
        assert all(g(F(1,2**k))>=0 for k in range(n))
        assert g(x)==-z*(1-x)**2<0
        assert g(0)>=0
        # Witness return to an arbitrary encoded start from padded C0.
        for s in (0,F(1,2)):assert (1-s)**2>=(x-2*s)**2/4
    # If the undo may drift, perfect changes are possible even when W=identity.
    # With honest undo, the same probe at offset zero can never change.
    assert all((k+1)%3!=k for k in range(3))
    print('Boolean triangle exhaustive; 32 false splits; 32 padded returns; identity undo diagnostic')
if __name__=='__main__':
    controls();previous()
    G=clock.run()
    guards=json.loads(Path('data/guard.json').read_text())
    states=[(i,'all',(i+1)%4,i) for i in range(4)]+[(0,'initial',1,0)]
    dump('new',[g.col for g in G],states,guards)
