"""Fixed scalar record -> parameterized products -> continuation certificate."""
import sys, json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from acquire import (Rows, total, dot, units, low, frames, combinations, comb, oracle,
                     defect, calibrated, recover)

def signature(F,n):
    return sum((sum(all(dot(x,v) for x in xs) for v in F)%2)<<i
               for i,xs in enumerate(combinations(units(len(F)-1),n)))

def equations(r,probes):
    eq=Rows()
    for x,y,z,t in probes:
        eq.add(defect(r,x,y,z),t^dot(x&y,z))
    return eq

def product_table(r,w):
    if r not in tensor:
        tensor[r]=[[[defect(r,x,y,z) for z in units(r)] for y in units(r)] for x in units(r)]
    return [[(x&y)^sum(z for c,z in zip(coeff,units(r)) if dot(w,c))
             for y,coeff in zip(units(r),row)] for x,row in zip(units(r),tensor[r])]
tensor={}

def residual(r,w):
    """Stack idempotence errors of all basis and pair directions."""
    t=product_table(r,w)
    code=0
    for row in t+[[u^v for u,v in zip(a,b)] for a,b in combinations(t,2)]:
        for x in row:
            code=(code<<r) | (x^total(v for i,v in enumerate(row) if x>>i&1))
    return code

def basis(eq,n):
    w=eq.solve()
    free=[i for i in units(n) if i not in eq.p]
    return w,free,[eq.solve(x)^w for x in free]

def cut(r,eq):
    """Quadratic elimination. Each pivot stores a vector and a provenance row."""
    n=comb(r-1,3)
    trace=[]
    while True:
        w,free,U=basis(eq,n)
        d=len(U)
        ts=[0]+units(d)+[i^j for i,j in combinations(units(d),2)]
        R={t:residual(r,w^total(u for i,u in enumerate(U) if t>>i&1)) for t in ts}
        lin=[R[t]^R[0] for t in units(d)]
        quad=[R[i^j]^R[i]^R[j]^R[0] for i,j in combinations(units(d),2)]
        piv={}
        def post(x,b):
            while x:
                k=low(x)
                if k not in piv:
                    piv[k]=x,b
                    return
                y,c=piv[k];x^=y;b^=c
            return b
        for q in quad: post(q,0)
        qrank=len(piv)
        trace.append([d,qrank])
        if not any(R.values()):return 'closed',w,U,trace
        kernel=[b for i,l in zip(free,lin) if (b:=post(l,i)) is not None]
        anchor=post(R[0],0)
        if anchor is None:return 'empty',None,[],trace
        if len(kernel)==d:return 'unresolved',w,U,trace
        rows=Rows()
        for b in kernel:rows.add(b)
        for i in free:
            if i not in rows.p:
                c=rows.solve(i)
                eq.add(c,dot(c,anchor))

def certify(r,probes):
    try:
        status,w,U,trace=cut(r,equations(r,probes))
    except ValueError:return dict(status='empty',trace=[])
    out=dict(status=status,trace=trace,w=w,U=U)
    if status!='closed':return out
    d=len(U)
    samples=[0]+units(d)+[i^j for i,j in combinations(units(d),2)]
    F={t:recover(r,calibrated(r,w^total(u for i,u in enumerate(U) if t>>i&1)))[0]
       for t in samples}
    # Anchor-containing entries follow from cubic and non-anchor entries.
    P={t:signature(f,4) for t,f in F.items()}
    out.update(d=d,frames=[F[t] for t in samples],params=samples)
    for i,j in combinations(units(d),2):
        mixed=P[0]^P[i]^P[j]^P[i^j]
        if mixed:
            legs=list(combinations(units(r-1),4))[low(mixed).bit_length()-1]
            return dict(out,affine=False,witness=legs,face=[0,i,j,i^j],
                        answers=[dot(P[t],low(mixed)) for t in [0,i,j,i^j]])
    return dict(out,affine=True)

def audit_planes(r):
    atlas={signature(f,3):f for f in frames(r)}
    periods={k:signature(f,4) for k,f in atlas.items()}
    sets={k:sum(1<<v for v in f) for k,f in atlas.items()}
    count=bad=0
    for x in atlas:
        for y in atlas:
            z=x^y
            if 0<x<y<z and z in atlas:
                count+=1
                assert bool(sets[0]^sets[x]^sets[y]^sets[z])==bool(periods[x]^periods[y]^periods[z])
                bad+=int(bool(periods[x]^periods[y]^periods[z]))
    return [r,len(atlas),count,bad]

def pin_plane(r,plane):
    # Construct control inputs. Never called from certify().
    S=Rows();p=[]
    for t in combinations(range(1,1<<(r-1)),3):
        row=defect(r,*t)
        if not any(dot(h,row) for h in plane) and S.add(row):
            p.append([*t,dot(t[0]&t[1],t[2])])
            if len(S.p)==comb(r-1,3)-len(plane):return p
    raise ValueError

def main():
    panel=[[1,2,4],[3,5,8],[3,5,16],[3,9,17],[5,9,17]]
    controls=[]
    def test(r,p,label):
        out=certify(r,p)
        fits=[f for f in frames(r) if all(oracle(f)(a,b,c)==v for a,b,c,v in p)]
        if out['status']=='empty':assert not fits
        if out['status']=='closed':
            assert len(fits)==2**out['d'] and all(f in fits for f in out['frames'])
        if out['status']!='empty':
            rows=Rows()
            for w in out['U']:rows.add(w)
            assert all(not rows.reduce(signature(f,3)^out['w'])[0] for f in fits)
        print(label,out['trace'],out['status'],len(fits),out.get('affine'))
        controls.append(dict(r=r,probes=p,label=label,actual=len(fits),**out))
    for i,f in enumerate(frames(6)):
        test(6,[[*t,oracle(f)(*t)] for t in panel],'panel '+str(i))
    test(6,pin_plane(6,[256,767]),'nonlinear fourth moment')
    assert not controls[-1]['affine']
    axes=list(combinations(units(8),3))
    test(8,[[*t,0] for t in axes if t[0]<16<=t[2]],'disjoint switches')
    assert controls[-1]['affine'] and controls[-1]['d']==2
    test(5,[],'no data')
    test(5,[[*t,(3>>i)&1] for i,t in enumerate(combinations(units(4),3))],'inconsistent')
    test(6,[[*t,0] for t in list(combinations(units(5),3))[:-2]],'two free coordinates')
    census=[audit_planes(r) for r in range(4,9)]
    assert [v[3] for v in census]==[0,0,15,105,4088]
    print('r, frames, planes through identity, nonlinear continuations',census)
    path=Path(__file__).with_name('compiler.json')
    s=json.dumps(dict(controls=controls,census=census),separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS checked against independent exhaustive extension')
if __name__=='__main__':main()
