"""Derive a private recoding from the issued comparisons. Exhaust the full fixed budgets."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
from fractions import Fraction as F
def col(n,L):return f'read {n} = '+line(map(int,L))+'\n'
def add(xs):return functools.reduce(lambda a,b:'other('+a+','+b+')',xs)
def encode(rows):return sum(np.array(x,dtype=np.int64)<<i for i,x in enumerate(rows))
def counts(z,q):return [np.bincount(z[q==d],minlength=max(z)+1) for d in [0,1]]
def balanced(z,q):return all(x.min()==x.max() for x in counts(z,q))
def join(xs):
    r=[0]
    for x in xs:r+= [v^x for v in r]
    return r
charts={}
for k in 'EU':
    v=test('Frames'+k,Path('parity/data/Access'+k+'.obl').read_text())
    rows=np.array(json.loads((dst/('stock'+k+'.json')).read_text())['rows'])
    B=((np.arange(256)[:,None]>>np.arange(8))&1)@rows%2
    H=[B.tolist().index(v[n]) for n in ['d3','d0','d1','d2']+[f'a3g{i}' for i in range(4)]]
    z=H[:4]
    x=[next(g for g in join(H[4:]) if sum(int(B[g,h])<<i for i,h in enumerate(z))==1<<j) for j in range(4)]
    labels=join(x+z)
    assert len(set(labels))==256
    base=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    for i in range(4):
        base+=f'read u{i} = compare(p{z[i]},bank)\nread v{i} = compare(p{x[i]},bank)\n'
    base+='read q = '+add(f'change(u{i},v{i})' for i in range(4))+'\n'
    base+='prove force(u0,0,q,"free")\nprove covers([u0,u1,u2,u3,v0,v1,v2],q)\n'
    menus=[]
    for mask in range(8):
        names=[]
        for i in range(3):
            terms=[f'v{i+1}']+[a for j,a in enumerate([f'u{i}',f'v{i}',f'change(u{i},v{i})']) if mask>>j&1]
            name=f'w{mask}r{i}'
            base+='read '+name+' = '+add(terms)+'\n';names.append(name)
        menus.append(names)
        base+='prove covers('+line(names)+',q)\n'
    raw,tests=panel('Cells'+k,base)
    q=np.array(raw['q'])
    assert (np.flatnonzero(q)==np.array(json.loads((dst/('stock'+k+'.json')).read_text())['charged'])).all()
    assert set(abs((1-2*B)@(1-2*q)))=={16}
    assert all(abs(int(sum((1-2*q)[row==1])))==0 or abs(int(sum((1-2*q)[row==1])))==16 for row in B)
    hist=[encode(raw[j] for j in names) for names in menus]
    ok=[i for i,z0 in enumerate(hist) if balanced(z0,q)]
    assert ok[0]==5
    print(k,'rank-seven twin',tests[1]['evidence']['collision'],'reversible cells',ok,'affine first',counts(hist[0],q)[0].tolist(),'retained',counts(hist[5],q)[0].tolist())
    # Price each option. This tiny bank is built from actual reader histograms.
    src='model Choice'+k+' { case 8 }\n'+col('paid',[i>>2 for i in range(8)])+col('works',[i in ok for i in range(8)])
    src+='prove force(paid,0,works,0)\nprove force(paid,1,works,"free")\n'
    test('Choice'+k,src)
    # Every option has a free value of q behind every retained cell, but biased
    # fibres can still occur. F09 on the support alone would miss the defect.
    assert all(min(c)>0 for h in hist for c in counts(h,q))
    report=[]
    p=np.array([labels.index(i) for i in range(256)])
    masks=json.loads(Path('../matching/data/mask.json').read_text())
    for r in range(4):
        s=8-r
        keep=encode([raw['u'+str(i)] for i in range(4)]+[raw['v0']]+[raw['v'+str(i)] for i in range(r+1,4)])
        y=(hist[ok[0]]%(1<<r))<<s
        Fwd=keep+y
        assert sorted(Fwd)==list(range(256))
        out=(Fwd[None,:]^np.arange(1<<s)[:,None])
        assert all(np.array_equal(np.sort(row),np.arange(256)) for row in out)
        full=np.tile(q,(1<<s,1))
        a,b=counts(out.ravel(),full.ravel())
        assert (a==(17<<(s-5))).all() and (b==(15<<(s-5))).all()
        diff=np.array(labels)[out]^np.arange(256)
        stock=np.array(masks)[diff]
        assert np.all(stock[:,:,0]^stock[:,:,1]==diff)
        # The live correction follows reversal of G in joined.py. Moving an
        # address correction ahead of the word requires the inverse action.
        report.append(dict(signs=s,products=r,perOutput=[int(a[0]),int(b[0])]))
        if r==3:
            assert np.array_equal(p[np.array(labels)],np.arange(256))
            cells=Fwd>>5
            assert all(np.count_nonzero((y0==cells)&(q==0))==17 for y0 in range(8))
            charts[k]=dict(axes=x+z,translation=Fwd.tolist(),q=q.tolist(),budgets=report)
    print(k,'all 122880 input/seed pairs, multiplicities', [v['perOutput'] for v in report])
# Independent, all-seed native inverse verification of the least-sign regime.
# Bank encoded in coordinates, order z*256 + b. No external decoder values.
N=32*256
src='model Inverse { case '+str(N)+' }\n'
for i in range(13):src+=col('d'+str(i),((j>>i)&1 for j in range(N)))
for i in range(5):src+=f'read o{i} = other(d{i},d{i+8})\nread a{i} = other(o{i},d{i+8})\n'
for i in range(3):
    src+=f'read o{i+5} = other(d{i+5},other(d{i},change(d{i},d{i+4})))\n'
    src+=f'read a{i+5} = other(o{i+5},other(a{i},change(a{i},a{i+4})))\n'
for i in range(8):
    src+=f'read e{i} = other(a{i},d{i})\n'
src+=col('all',[1]*N)
for i in range(8):src+=f'prove force(all,1,e{i},0)\n'
out=test('Inverse',src)
Y=encode(out[f'o{i}'] for i in range(8))
for k,z in charts.items():
    labels=join(z['axes'])
    assert (Y==np.tile(np.array(z['translation'])[labels],32)^np.repeat(np.arange(32),256)).all()
# Additional rank checks, direct interference distribution and optimal
# five-sign multiplicities at m=4. s=4 cannot carry the odd denominator.
for m in range(1,9):
    d=1<<m
    b=np.arange(d*d,dtype=np.int64)
    u,v=b%d,b//d
    w=(v>>1)^(u&((d//2)-1)&~v)
    q=np.array([int(x).bit_count()&1 for x in u&v])
    assert all((z==d+1-2*i).all() for i,z in enumerate(counts(w,q)))
    assert sorted(u+d*(v%2)+2*d*w)==list(range(d*d))
print('reversible all-seed inverse PASS, eight ranks m=1..8 PASS')
save('privacy',charts)
save('privacy-receipts',receipts)
