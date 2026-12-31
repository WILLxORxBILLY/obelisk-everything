"""Exact one-sided confidence bills. The finite loops check the laws, never select a lucky query."""
from pathlib import Path
from itertools import permutations
from fractions import Fraction as F
import tempfile, subprocess, sys, json
root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root/'native')]
from normal import blocks,active,oracle,triple,span,dot,save,encode,samples
from run import Body,install,digest

def general(q):
    if q<3:return None
    n=2**q
    return F(21*n**3,64*(n-1)*(n-2)*(n-4))

def miss(h,t):
    return F(2**(h-min(h,t))-1,2**h-1) if h else F(0)

def emit(d,axes):
    builder=Body(d)
    def column(x,swap=0):
        return builder.add(*(f'e{i^swap}' for i in range(4*d) if x>>i&1))
    x,y,z=axes
    a=builder.multiply(column(x),column(y))
    z=column(z,1)
    builder.lines.append('answer = compare('+z+','+a+')')
    body='\n'.join(builder.lines)+'\n'
    assert body.count('turn(')==32*d+3 and body.count('compare(')==1
    return body

def run(binary):
    panel=[]
    C=blocks([1,2,4])
    C=samples(12,*encode(C))
    with tempfile.TemporaryDirectory() as w:
        for row in range(1,8):
            axes,b=triple(C,row)
            body=emit(3,axes)
            vals=[]
            for p in range(8):
                s=tuple(dot(i,p) for i in (1,2,4))
                src=(install(s)+body).encode()
                if row==7 and p==7:
                    if '--write' in sys.argv:Path('Parity.obl').write_bytes(src)
                    assert src==Path('Parity.obl').read_bytes()
                Path(w,'Test.obl').write_bytes(src)
                out=json.loads(subprocess.check_output([binary,'run','Test.obl'],cwd=w))['payload']
                assert out['input']['source_sha256']==digest(src)
                val=out['result']['values']['answer']
                assert val==oracle(active(C,p))(*axes)==dot(row,p)^b
                vals.append(val)
            panel.append(dict(row=row,legs=axes,offset=b,values=vals,body=digest(body.encode()),
                              turns=body.count('turn('),other=body.count('other('),bytes=len(body)))
    assert all(sum(c['values'][p] for c in panel)==4 for p in range(1,8))
    # The panel concerns the family. Alter a mixed cubic involving three different block axes
    # with quotient-dual forms vanishing jointly on all displayed triples.
    from acquire import defect
    import itertools
    tests=[defect(12,*c['legs']) for c in panel]
    witness=next((i,t) for i,t in enumerate(itertools.combinations(range(11),3))
                 if not any(q>>i&1 for q in tests))
    print('7 rows x 8 worlds, 99 literal turns + one compare each. Outside-family escape',witness)
    return panel

def check(binary):
    panel=run(binary)
    from normal import units,frame
    mask=1+16+256+8
    wrong=[x^mask if x&mask else x for x in units(12)]
    assert frame(wrong) and oracle(wrong)(1,16,256)==1
    assert all(oracle(wrong)(*c['legs'])==c['values'][0] for c in panel)
    assert all(oracle(active(blocks([1,2,4]),p))(1,16,256)==0 for p in range(8))
    print('wrong valid external frame passes whole panel, differs at 1 16 256')
    census=[]
    for h in range(1,5):
        for t in range(1,h+1):
            error=[0]*(2**h-1)
            n=0
            for q in permutations(range(1,2**h),t):
                if len(span(q).p)!=t:continue
                n+=1
                for p in range(1,2**h):
                    if not any(dot(u,p) for u in q):error[p-1]+=1
            assert set(error)=={miss(h,t)*n}
            census.append(dict(h=h,t=t,trials=n,miss=error[0],fraction=str(miss(h,t))))
    # Count rejecting ordered triples of the first three coordinate determinant independently.
    for q in range(3,7):
        n=2**q
        good=sum(bool(x&7 and (y&7) not in (0,x&7) and (z&7) not in (0,x&7,y&7,(x^y)&7))
                 for x,y,z in permutations(range(1,n),3))
        assert good==general(q)*(n-1)*(n-2)*(n-4)
        print('q',q,'minimum',good,'probability',general(q))
    costs=[dict(h=h,q=4*h-1,prob=str(general(4*h-1)),cert=(4*h-1)*(4*h-2)*(4*h-3)//6,
                miss=[str(miss(h,t)) for t in range(h+1)]) for h in range(1,17)]
    save('bill.json',dict(panel=panel,census=census,costs=costs,external=wrong))
    print('PASS full ordered independent panel frequencies for residual h <= 4')

if __name__=='__main__':check(sys.argv[1])
