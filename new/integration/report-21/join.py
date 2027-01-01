"""Join Origin 62 with the archive volume test under one ± signed multiplication."""
from experiment import *
E,U=map(set,rosters(8))
b=B[8]
def h(x,y):return gram(b,x,y)
def Q(x):return sum(dot(v,x&((1<<i)-1))for i,v in enumerate(b)if x>>i&1)%2
def run():
    S={7,32,64,35}
    while True:
        t=S|{x^y for x,y in it.combinations(S,2) if h(x,y)}
        if t==S:break
        S=t
    charts={(p,q,r,s)for p,q,r,s in it.permutations(S,4) if p<q and r<s and p^q==32 and r^s==64 and
            all(h(i,j) for i,j in it.combinations([p,q,r,s],2))}
    assert len(S)==10 and charts=={(3,35,4,68)}
    H=list(next(iter(charts)))
    assert 39==35^4 and h(35,4)
    Z=[z for z in range(256)if all(Q(a)==dot(z,a) for a in H)]
    assert len(Z)==16
    support=set(json.loads(Path('data/packet.json').read_text())['phases'])
    results=[]
    for z in Z:
        def f(i):return Q(i)^dot(i,z)
        assert f(39)==f(103)==f(32)==f(64)==1
        cost=sorted(i for i in E|U if f(i))
        ans=dict(mask=z,changed=cost,volume=f(204))
        if not f(204):
            held=(E&U)|set(H)
            eligible={x for x in held if not f(x) and dot(x,51)}
            assert eligible<={35,16} and not h(35,16)
            for p,q,r in it.combinations(sorted(support-held),3):
                s=p^q^r^204
                if s in eligible and all(not f(i)for i in [p,q,r]) and all(h(i,j)for i,j in it.combinations([p,q,r,s],2)):
                    ans['additional']=[p,q,r];ans['reuse']=s;break
            assert ans.get('additional')
        results.append(ans)
    assert Counter(len(d['changed']) for d in results)=={6:4,7:8,8:4}
    assert sum(not d['volume'] for d in results)==8
    print('Compatible star and independent volume at minimum edits', [d for d in results if not d['volume'] and len(d['changed'])==6])
    save('join',dict(closure=sorted(S),star=H,volume=Xor(H),refinements=results))
if __name__=='__main__': run()
