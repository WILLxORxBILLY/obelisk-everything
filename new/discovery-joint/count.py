from audit import *
def measure(key):
    d=json.load(open(D/(key+'.json')))
    ws=json.load(open(D/'single.json'))
    assert set(d)==set(ws)
    prices={}
    for x,tree in d.items():
        a=int(x)
        R=[execute(i,tree,E+[a]) for i in range(4320)]
        p,w,tr=zip(*R)
        assert len(set(p))==4320
        h=Counter((len(y),len(z),z.count(8)) for y,z in zip(p,w))
        assert sum(map(len,p))==49680 and max(map(len,p))==19
        assert max(b+c for b,c,k in h)==24
        assert max(k for b,c,k in h)==1
        t=max(map(len,w))
        assert t<=6 if key=='limited' else t<=5
        count=sum(k*n for (b,c,k),n in h.items())
        lo=min(blind(v[:v.index(a)]).bit_count() for v in ws[x])
        assert count==16*lo if key=='limited' else count>=16*lo
        assert all(k==1 for b,c,k in h if b==19 and c==5)
        print(key,x,t,count,sum(map(len,w)),sum(n for (b,c,k),n in h.items() if b+c==24),flush=True)
        prices[x]=[[*z,n] for z,n in sorted(h.items())]
    save(key+'-costs.json',prices)
for name in ['limited','five']:measure(name)
