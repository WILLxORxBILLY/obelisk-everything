"""Noisy paired translation validation on the rank-eight complement of the selected square."""
from square import *
def test():
    Z=[z for z in range(256) if all(not dot(B(x),z) for x in G)]
    def Q(x):return dot(B(x[0]),x[1])
    def pol(a,b):return dot(B(a[0]),b[1])^dot(B(a[1]),b[0])
    V=list(itertools.product(Z,repeat=2))
    def find(L,R):
        if len(L)==8:return L
        for v in R:
            a=find(L+[v],[w for w in R if pol(v,w)])
            if a:return a
    Y=find([],[v for v in V if Q(v)])
    assert all(pol(v,w)==(i!=j) for i,v in enumerate(Y)for j,w in enumerate(Y))
    T=(total(v[0]for v in Y),total(v[1]for v in Y))
    dual=[(x^T[0],y^T[1]) for x,y in Y]+[(0,0)]
    words=[]
    for x,y in V:
        q=[dot(B(x^a),y^b)^Q((a,b)) for a,b in dual]
        assert q==[Q((x,y))^pol((x,y),d) for d in dual]
        assert total((a|(b<<8)) for i,(a,b) in enumerate(Y) if q[i]^q[-1])==x|(y<<8)
        words.append(q)
    hist=Counter(map(sum,words))
    assert sorted(hist)[0:2]==[0,3] and hist[0]==1
    for t in range(3):
        n=7+t
        assert min(sum(a[:n]) for a in words[1:])==t+1
        peak=0
        for a in words:
            for k in range(t+1):
                for I in itertools.combinations(range(n+t),k):
                    i=j=miss=0
                    while i<n and miss<=t:
                        z=a[i]^(j in I)
                        i+=1-z;miss+=z;j+=1
                    assert (i==n)==(a==words[0])
                    peak=max(peak,j)
        assert peak==n+t
    # Table of 256 generated input pairs. Each cell is a real comparison.
    def val(v):
        if not v:return 'zero'
        h=list(bits(v));s='p'+str(h[0])
        for i in h[1:]:s='other('+s+',p'+str(i)+')'
        return s
    src=['model Translations {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = '+json.dumps([[int(bool(b&j)) for j in A] for b in M[8]]),'}','zero = other(p0,p0)']
    # Use the original star p,q,r,s. Form the translation by subtracting the projection.
    for z in Z:
        src.extend([f'z{z} = {val(z)}',f'pp{z} = {val(3^z)}',f'qq{z} = {val(35^z)}',
            f'rr{z} = {val(4^z)}',f'ss{z} = {val(68^z)}',f'x{z} = other(pp{z},pp0)',f'y{z} = other(rr{z},rr0)'])
    log=[];expected=[]
    for (x,y),word in zip(V,words):
        for (a,b),bit in zip(dual,word):
            log.append(f'compare(other(x{x},z{a}),other(y{y},z{b}))')
            expected.append(bit^Q((a,b)))
        for k in range(8):
            for l,r,v in [('pp'+str(x),'qq'+str(x),32),('rr'+str(y),'ss'+str(y),64)]:
                log.append(f'compare(other({l},{r}),p{k})');expected.append(B(v)>>k&1)
    for i in range(0,len(log),360):
        L=log[i:i+360];a=expected[i:i+360]
        src.extend([f'read row{i} = ['+','.join(L)+']',f'prove force('+json.dumps([0]*len(L))+f',0,other(row{i},'+json.dumps(a)+'),0)'])
    Path('native/Translation.obl').write_text('\n'.join(src)+'\n')
    print('paired rank-eight zero test, distances 1 2 3, depths 7 9 11, weight histogram',sorted(hist.items()))
    Path('data/translation.json').write_text(json.dumps(dict(Z=Z,Y=Y,dual=dual,hist=sorted(hist.items()),pairs=V,words=words),separators=(',',':'))+'\n')
if __name__=='__main__':test()
