"""Exact marginal constraint across two different covariant extensions."""
from primal import Mat,Q,eye,build,tensor,tr,red,sign,target,read,upper,T,roots,entropy,arb,product,Path,json
def mixture():
    it=read('certificates/mix32.txt',10**13)
    L=build(16,8,lambda i,j:int(i==j+4*(j//4)))
    frames=[]
    for _ in range(2):
        v=L+T*L*upper(it)
        assert v.transpose()*T*v==Mat(8,8)
        frames.append((v,upper(it)))
    assert not list(it)
    def evaluate(r):
        return [v*(y+tensor(eye(2),r))*v.transpose() for v,y in frames]
    h0,h1=evaluate(Mat(4,4))
    rhs=target(0)/2-red(h0+h1)
    cols=[]
    for e in eye(16).tolist():
        a,b=evaluate(Mat(4,4,e))
        cols.append(red(a+b-h0-h1).entries())
    R=Mat(4,4,Mat(cols).transpose().solve(Mat(16,1,rhs.entries())).entries())
    assert R==R.transpose()
    H=evaluate(R)
    G=[T*h*T.transpose() for h in H]
    for h,g in zip(H,G):
        assert h*g==Mat(16,16) and tr(h)==tr(g)
        assert red(h)!=tr(h)*target(0)
    for a,c in product((1,-1),repeat=2):
        u=sign(a,c)
        assert u*u==eye(16) and T*u==sign(c,a)*T
        for i,blocks in enumerate([H,G]):
            assert 2*red(u*(blocks[0]+blocks[1])*u)==target(i,a,c)
    assert sum(map(tr,H))==Q(1,2)
    return H,G
def average(m):
    return sum((sign(a,c)*m*sign(a,c)/4 for a,c in product((1,-1),repeat=2)),Mat(16,16))
if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    blocks=[]
    total=arb(1)
    for h,g in zip(*mixture()):
        m=h+g
        spectra=[roots(q) for q in [m,average(m)]]
        diff=entropy(spectra[1])-entropy(spectra[0])
        total+=diff
        blocks.append(dict(spectra=[[[str(i),str(j)] for i,j in l] for l in spectra],
                           mass=str(arb(tr(m))),excess=str(diff)))
        print('mass',arb(tr(m)),'conditional cost',1+diff/arb(tr(m)))
    assert total<arb('1.270541822927')
    print('32 dimensions, 8 exact marginals, cost',total)
    Path('certificates/mix.json').write_text(json.dumps(dict(bits=68,blocks=blocks,cost=str(total)),indent=1)+'\n')
