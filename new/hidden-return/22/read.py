from relay import *
F,s=prepare(book['E-63-94'])
labels='XYZUVPQ'
tests=[(i,j) for i,j in combinations(range(7),2) if i<3]
keys=[''.join(labels[i]for i in pair)for pair in tests]
def profile(r):
    v=r+tuple(F[i][0]for i in [0,1,2,4])
    return sum(b(v[i],v[j])<<k for k,(i,j) in enumerate(tests))
gs=[tuple(q[0] for q in trace(F,s,word(t))[-1])for t in [0,1]]
gg=[profile(r)for r in gs]
def calc(V):
    codes=set(map(profile,V))
    assert len(codes)==len(V)
    @lru_cache(None)
    def wins(t,mask):
        return all(v==gg[t] or (v^gg[t]) & mask for v in codes)
    def solve(f):
        for d in range(16):
            o=[]
            for z in combinations(range(15),d):
                mask=sum(1<<i for i in z)
                if f(mask):o.append(mask)
            if o:return d,o
    a,p=solve(lambda m:wins(0,m))
    c,r=solve(lambda m:wins(1,m))
    d,q=solve(lambda m:wins(0,m) and wins(1,m))
    def show(m):return ' '.join(keys[i]for i in range(15)if m>>i&1)
    print(len(V),a,c,d,len(p),len(r),len(q),show(q[0]))
    for x,y in product(p,r):
        via=x&y&(gg[0]^gg[1])
        if via:break
    if not via:
        assert len(V)==273
        a=c=7
        p2=[i for i in range(32768)if i.bit_count()==7 and wins(0,i)]
        r2=[i for i in range(32768)if i.bit_count()==7 and wins(1,i)]
        x,y=next((i,j)for i,j in product(p2,r2)if i&j&(gg[0]^gg[1]))
        via=x&y&(gg[0]^gg[1])
    assert via and a==c and (a,d)=={245:(6,8),273:(7,8),400:(7,9)}[len(V)]
    root=via&-via
    def panel(m):
        return {keys[i]:[(h>>i)&1 for h in gg]for i in range(15) if m>>i&1}
    def classify(code):
        t=int(bool((code^gg[0])&root))
        return t if (code^gg[t])&[x,y][t]==0 else 2
    for u in V:assert classify(profile(u))==(gs.index(u)if u in gs else 2)
    return dict(count=len(V),adaptive=a,fixed=d,panels=[len(p),len(r),len(q)],root=show(root),branches=[panel(x),panel(y)],simultaneous=panel(q[0]))
def test():
    output={}
    for key,m in [('square',small),('diagonals',full)]:
        states,_,dist=closure(F,s,m)
        for cut in [8,14]:
            grades={tuple(j[0] for j in s)for s,d in zip(states,dist)if d<=cut}
            output[key+str(cut)]=calc(grades)
    # B and q restricted to the four generators determine the entire labeled transition graph.
    for rec in book.values():
        actors,entry=prepare(rec)
        w=[entry[0],actors[0],actors[1],actors[2]]
        assert len(span([i[0]for i in w]))==16
        assert [hit(i,j)for i,j in product(w,repeat=2)]==[hit(i,j)for i,j in product([s[0],F[0],F[1],F[2]],repeat=2)]
    dump('reader',output)
if __name__=='__main__':test()
