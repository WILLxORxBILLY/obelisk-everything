"""Cross-check inverse transforms by evaluating uneliminated tables forward."""
from audit import *
def check(q,r):
    p=1000003
    row=json.load(open('data/proof-%d-%d.json'%(q,r)))['row']
    terms=json.load(open('certificates/cut-%d-%d.json'%(q,r)))
    h=np.random.default_rng(37).integers(0,p,N)
    z=0
    for w in range(3):
        F=groups(q,r,w)
        A=raw(F,h[labels].astype(float),p).astype(np.int64)
        mats={str(w)+b[0]:b for b in atoms(F)}
        for k,t,v in terms:
            if k not in mats:continue
            B=block(A,mats[k])[np.ix_(t,t)]
            u=np.array([x%p for x in v],dtype=np.int64)
            assert len(u)*p*p<2**62
            z+=int(((B@u)%p)@u)
    assert (z-sum(c*int(y) for c,y in zip(row,h)))%p==0
    print('forward control',q,r,z%p)
if __name__=='__main__':
    for box in [(32,8),(32,9),(32,28),(26,20)]:check(*box)
