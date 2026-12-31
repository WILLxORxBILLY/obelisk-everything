"""Independent direct Gram search on the mark and five subsequent words."""
from collections import defaultdict
from functools import reduce,lru_cache
from itertools import combinations
from operator import xor
from pathlib import Path
from math import comb
import sys,json

axes=(1,2,4,8,16,32)
target=[axes,(7,11,13,14,16,32)]
B=[36,20,11,4,2,1]
def add(xs):return reduce(xor,xs,0)
def dot(x,y):return (x&y).bit_count()%2
def L(x):return add(b for a,b in zip(axes,B)if a&x)
j=list(map(L,range(64)))
def q(x):return (x.bit_count()+sum(dot(x&(a-1),b)for a,b in zip(axes,B)if x&a))%2
P=[x for x in range(1,64)if q(x)]
def b(x,y):return dot(x,j[y])
def Y(f,x,y):return add(z for z in f if b(z,x) and b(z,y))
def words(f):
    u,v=7,39
    s,c,l=Y(f,u,u),Y(f,u,v),Y(f,v,v)
    h,t=Y(f,s,s),Y(f,l,l)
    return [u,v,s,c,l,h,t,Y(f,h,t)]
names='xySCLHTY'
pairs=[''.join(i) for i in combinations(names,2)][1:][::-1]
probe='TY HT LY LT LH CY CH CL SY SH SC yY yC'.split()
def tag(word):
    a=dict(zip(names,word))
    return sum(b(a[x],a[y])<<i for i,(x,y) in enumerate(pairs))
def bits(d):return ''.join(str(d>>pairs.index(i)&1) for i in probe)
def labels(mask):return [t for k,t in enumerate(pairs)if mask>>k&1]
def signature(f):return tag(words(f))
split=1<<pairs.index('SC')
def audit(Pop,goals,forced):
    # Every differential must be hit. Inclusion-minimal differentials suffice.
    allrows={p^v for p in goals for v in Pop if v!=p}
    small=[]
    for x in sorted(allrows,key=lambda k:(k.bit_count(),k)):
        if not x&forced and not any((v&x)==v for v in small):small.append(x)
    @lru_cache(None)
    def solve(rows):
        if not rows:return 0
        pivot=rows[0];out=(1<<28)-1
        while pivot:
            z=pivot&-pivot;pivot^=z
            sol=z|solve(tuple(x for x in rows if not x&z))
            if sol.bit_count()<out.bit_count():out=sol
        return out
    hit=forced|solve(tuple(small))
    assert all(hit&x for x in allrows)
    return dict(count=hit.bit_count(),panel=labels(hit),minimal=len(small)),small
def rank(vs):
    p={}
    for x in vs:
        while x:
            t=x.bit_length()
            if t not in p:p[t]=x;break
            x^=p[t]
    return len(p)
def moments():
    masks=[i for i in range(1,64)if i.bit_count()<=3]
    columns=[sum(((m&v)==m)<<j for j,m in enumerate(masks))for v in P]
    assert len(P)==36 and add(columns)==0 and rank(columns)==35
    return dict(positive=len(P),rank=35,complement=30)
def representatives():
    # Independent count of normalized lists with S,C,L,H,T as requested.
    encode={v:(v*b(v,7))|((v*b(v,7)*b(v,39))<<6)for v in range(1,64)}
    left=[defaultdict(list) for _ in range(4)]
    for size in range(4):
        for f in combinations(encode,size):left[size][add(encode[v]for v in f)].append(f)
    out=[];mixed=[]
    for base in target:
        w=words(base);d0=w[2]|(w[3]<<6)
        initial=0;rem=[]
        for n in range(7):
            for key,lo in left[n//2].items():
                for suffix in left[n-n//2].get(d0^key,()):
                    for prefix in lo:
                        if prefix and prefix[-1]>=suffix[0]:continue
                        f=prefix+suffix
                        initial+=1
                        if all(Y(f,x,x)==j[x] for x in (39,59,58)) and f!=base:rem.append(f)
        full=[f for f in rem if all(Y(f,x,x)==j[x] for x in axes)]
        assert initial==52480 and full
        out.append(dict(mark=initial,partial=len(rem),orthogonal=len(full),
                        example=full[0],mounted=sum(32 in f for f in full),
                        charged=sum(all(q(x) for x in f) for f in rem)))
        mixed.append(rem)
    assert [[u['partial'],u['orthogonal'],u['mounted'],u['charged']]for u in out]==[[79,9,2,1],[7,1,0,0]]
    allpairs=[]
    for a,c in combinations(range(1,64),2):
        diffs={Y(f,a,c)^Y(target[k],a,c)for k,A in enumerate(mixed)for f in A}
        if 0 not in diffs:allpairs.append((a,c))
        e={Y(f,a,c)^Y(axes,a,c)for f in mixed[0] if len(f)==6}
        # Even just the six-entry E branch cannot be verified with two linear tests.
        if 0 not in e:assert all(any(not b(u,d)and not b(v,d)for d in e)for u,v in combinations(range(1,64),2))
    assert len(allpairs)==36 and (19,55) in allpairs
    for k,A in enumerate(mixed):
        assert all(any(b(v,Y(f,19,55)^Y(target[k],19,55))for v in (1,2,16)) for f in A)
    return out,allpairs
def main():
    with open(sys.argv[1]) as src:
        a,b0=[list(map(int,next(src).split())) for _ in range(2)]
        assert a==[signature(target[0]),720] and b0==[signature(target[1]),720]
        sizes=list(map(int,next(src).split()))
        assert sizes==[comb(63,t) for t in range(7)]
        pop={};first={}
        for row in src:
            k,v,*f=map(int,row.split())
            assert k==signature(f)
            pop[k]=v;first[k]=f
    goals=[a[0],b0[0]]
    assert len(pop)==22437 and all(pop[x]==255 for x in goals)
    results={};proof={}
    for n,kind in enumerate(('all','marked','positive','both','six','sixMarked','sixPositive','sixBoth')):
        rows=[v for v in pop if pop[v]>>n&1]
        res=dict(words=len(rows))
        for key,G,mandatory in [('fixed',goals,split),('E',goals[:1],split),('U',goals[1:],split),('free',goals,0)]:
            res[key],minimal=audit(rows,G,mandatory)
            if kind=='all':
                # A small stand-alone lower-bound certificate, in physical supports.
                proof[key]=[[i,first[g^r]]for r in minimal for i,g in enumerate(goals)
                            if (g^r) in pop]
                rerun={signature(f) for i,f in proof[key]}
                assert audit(rerun,G,mandatory)[0]['count']==res[key]['count']
        results[kind]=res
    assert [[u[t]['count']for t in ('fixed','E','U')]for u in list(results.values())[:4]]==[[13,11,10],[9,8,8],[11,10,9],[9,8,8]]
    assert results['all']['free']['count']==12
    for a,b0 in zip(list(results.values())[:4],list(results.values())[4:]):
        assert all(a[t]['count']==b0[t]['count'] for t in ('fixed','E','U','free'))
    for f in target:
        w=words(f);base=w[:3]+w[4:7]
        assert tuple(add(v for i,v in enumerate(base) if m>>i&1)for m in (12,62,51,39,18,3))==axes
    lines=['0111111001100','0101110101000']
    for i,g in enumerate(goals):
        assert bits(g)==lines[i] and all(v==g or bits(v)!=lines[i] for v in pop)
    excess=[[5,12,16,32,52,56,58],[11,15,16,18,27,32,33]]
    for i,f in enumerate(excess):
        assert all(map(q,f)) and len(set(f))==7
        assert bits(signature(f))==lines[i]
        assert words(target[i]+(32,32))==words(target[i])
    rem,panels=representatives()
    result=dict(rosters=sum(sizes),codes=lines,grams=goals,targets=list(map(words,target)),
        probes=probe,sizes=sizes,prices=results,excess=excess,normalized=rem,
        mixed=panels,moments=moments(),lower=proof)
    Path('counts.json').write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
    print('Boundary:',sum(sizes),'reduced supports,',len(pop),'Gram records, 720 + 720 full matches, 13 fixed, 11 adaptive.')
if __name__=='__main__':main()
