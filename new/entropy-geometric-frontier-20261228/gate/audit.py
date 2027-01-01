from collections import Counter,defaultdict
from itertools import product,combinations
W=[]
def leg(n,w='',x=5,X=[5]):
 if len(w)==2*n:
    if x==5: W.append((w,X,sum(i>j for p,i in enumerate(w) for j in w[p+1:])%2))
    return
 for i,a in enumerate("ABCDEFGHIJ"[:n]):
    if w.count(a)<2 and ((x>>i&1) if len(w)%2==0 else not(x>>i&1)):
        leg(n,w+a,x^1<<i,X+[x^1<<i])
leg(4)
D=[w for w in W if len(set(w[0][:4]))==4]
def group(V,f):
 d=defaultdict(list)
 for w in V:d[f(w)].append(w)
 return d

from pathlib import Path
from math import comb,factorial,prod
import json,csv,sys
assert __debug__
rows=[22,41,73,134,97,146,148,104]
H=[36,67,96,99,100]
M=[sum(((r&x).bit_count()%2)<<i for i,r in enumerate(rows)) for x in range(256)]
def B(a,b):return (M[a]&b).bit_count()%2
def rank(xs):
    v={}
    for x in xs:
        while x:
            i=x.bit_length()
            if i not in v:v[i]=x;break
            x^=v[i]
    return len(v)
def lin(h,m):
    u=0
    for i,a in enumerate(h):
        if m>>i&1:u^=a
    return u
def check(n):
    start=len(W)
    leg(n);data=W[start:];del W[start:]
    counts=Counter()
    odd=Counter()
    even=Counter()
    for word,V,z in data:
        a=tuple(sorted(V[1::2]))
        b=tuple(sorted(V[2::2]))
        odd[a]+=1;even[b]+=1
        k=len(set(a))
        counts[k]+=1
        assert z==k%2
        assert all(sum(bool(x>>j&1) for x in b)==a.count(1<<j)+1 for j in range(n))
    assert counts=={k:2*factorial(n-2)*comb(n,k) for k in range(2,n+1)}
    for a,l in odd.items():
        k=len(set(a));both=1 in a and 4 in a
        assert both or (1 in a or 4 in a)
        assert l==(2*factorial(k-2)*factorial(n-k) if both else
             (a.count(1)+a.count(4)-1)*factorial(k-1)*factorial(n-k-1))
    for b,l in even.items():
        t=[sum(bool(x>>j&1) for x in b)-1 for j in range(n)]
        k=sum(u>0 for u in t)
        assert l==(2 if k>2 else 1)*b.count(5)*prod(factorial(u-1) for u in t if u)
    print('actors',n,'histories',sum(counts.values()),'odd/even bags',len(odd),len(even),'max fibres',max(odd.values()),max(even.values()))
def profile(T,f):
    p=Counter((len(R)-sum(w[2] for w in R),sum(w[2] for w in R))for R in group(T,f).values())
    L=max(a+b for a,b in p)
    return dict(fibres=[[a,b,k]for (a,b),k in sorted(p.items())],
       ops=[sum(p.values()),L,(L-1).bit_length(),sum(k for (a,b),k in p.items() if a*b),len(T)-sum(p.values())])
def summaries(T):
    funcs={'endpoint':lambda w:0,'counts':lambda w:tuple(map(w[0].count,'ABCD')),
        'refusal':lambda w:(4,False),'distinct':lambda w:len(set(w[0][:4]))==4,
        'middle':lambda w:w[1][4],
        'first4':lambda w:w[0][:4],'last4':lambda w:w[0][4:],
        'twoMiddle':lambda w:(w[1][2],w[1][6]),
        'oddBag':lambda w:tuple(sorted(w[1][1::2])),
        'oddChron':lambda w:tuple(w[1][1::2]),
        'evenBag':lambda w:tuple(sorted(w[1][2::2])),
        'evenChron':lambda w:tuple(w[1][2::2]),
        'gradeBag':lambda w:tuple(sorted(w[1][1:])),
        'attemptBag':lambda w:tuple(sorted(w[1][1:]+[w[1][4]])),
        'trace':lambda w:tuple(w[1]),'word':lambda w:w[0],
        'sign':lambda w:w[2]}
    for k in range(9):
        funcs['cut'+str(k)]=lambda w,k=k:w[1][k]
        funcs['prefix'+str(k)]=lambda w,k=k:w[0][:k]
    out={name:profile(T,f) for name,f in funcs.items()}
    out['cuts']=[profile(T,lambda w:tuple(w[1][i+1] for i in range(7) if j>>i&1))for j in range(128)]
    return out
two=[row for row in D if row[0] in ['ABCDDABC','ABCDDCBA']]
assert [len(t) for t in (W,D,two)]==[44,16,2]
def file(n):return json.loads(Path('inputs/'+n+'.json').read_text())
def layouts(peer):
    ref=file('nine')
    records=[]
    cost=Counter()
    for tag in 'EU':
        records.extend((tag,p['seed'],p['path'],p['final'],False) for p in file('all-seeds-shortest-replay')[tag]['paths'])
    records.extend((p['tag'],p['h'],p['ops'],p['final'],True) for p in file('simultaneous-axis-replay')['simultaneous'])
    receipts=[];menus=Counter(); qwords=0
    for idx,(tag,seed,path,bank,special) in enumerate(records):
        init=([1,2,4,8] if tag=='E' else [14,13,11,7])+[16,32,64,128,seed]
        def act(a,i,j):
            assert i!=j and B(a[i],a[j])
            a[j]^=a[i]
            assert rank(a)==8
        v=init.copy()
        assert rank(v)==8
        for i,j in path:act(v,i,j)
        assert v==bank and set(H)<=set(v)
        other=[i for i,g in enumerate(v) if g not in H]
        weight=lambda t:sum(B(v[t],a) for a in H)
        eligible=[i for i in other if weight(i)==2]
        prep=None
        if not eligible:
            assert tag=='E' and seed in [191,248,255] and weight(0)==4
            t=0;prep=36
            act(v,v.index(prep),t)
        else:t=7 if 7 in eligible else eligible[0]
        x=v[t]
        a,c=[h for h in H if B(h,x)]
        b,d,e=[h for h in H if not B(h,x)]
        h=[a,b,c,d,e]
        assert len(set(h))==5 and lin(h,31)==0 and rank(h)==4
        assert all(B(i,j) for i,j in combinations(h,2))
        z=x^a^c
        assert not any(B(z,u) for u in H)
        slots=[v.index(u) for u in h]
        assert t not in slots
        probes=[sum(B(g,u)<<i for i,u in enumerate(h[:4])) if j!=t else -1 for j,g in enumerate(v)]
        menu=sorted({min(m,15^m) for m in probes if m>0 and m!=15})
        assert {1,2,4,7}<=set(menu)
        writes=8+2*(len(path)+int(prep is not None))
        if special:assert t==7 and x==128 and h==[36,96,67,99,100] and writes==18
        else:
            row=ref['all']['results'][idx]
            assert row['tag']==tag and row['seed']==seed
            cost[tag,writes]+=1
            menus[tuple(menu)]+=1
        grades={}
        for u,V,s in W:
            v2=v.copy();actual=[x]
            for k,w in enumerate(u):
                if k==4:assert not B(v2[t],e)
                act(v2,slots[ord(w)-65],t);actual.append(v2[t])
            assert v2==v and actual==[z^lin(h,r) for r in V]
            assert Counter(u)==Counter('AABBCCDD')
            assert [sum(B(g,r) for r in actual[1:]) for g in h]==[5,5,5,5,4]
            if prep:act(v2,v2.index(prep),t)
            for i,j in path[::-1]:act(v2,i,j)
            assert v2==init
            grades[u]=actual
            if (u,V,s) in two:
                if special:
                    test=next(j for j in ref['ten']['runs'] if (j['tag'],j['h'],j['sign'])==(tag,seed,s))
                    assert test['slots']==slots and test['grades']==actual[:5]+actual[4:]
                else:
                    orig=row['negative' if s else 'positive']
                    assert orig==dict(target=t,initial=bank[t],prep=prep,order=h,sign=s,writes=writes,refusals=1,ok=True)
            qwords+=1
        if peer:
            test=peer['all' if not special else 'ten'][idx%270]
            assert test['t']==t and test['h']==h and test['x']==x
            assert all(grades[''.join(chr(65+int(k)) for k in w['word'])]==w['grades'] for w in test['words'])
        receipts.append(dict(tag=tag,seed=seed,init=init,path=path,bank=bank,special=special,target=t,
                         x=x,prep=prep,z=z,h=h,slots=slots,masks=probes,menu=menu,writes=writes))
    print('installed',len(records),'words incl ten',qwords,'cost',sorted(cost.items()))
    print('menus',sorted(menus.items()))
    assert sum(3 in r['menu'] or 6 in r['menu'] for r in receipts[:270])==148
    return receipts
if __name__=='__main__':
    for n in range(3,8):check(n)
    peer=json.load(open(sys.argv[1])) if len(sys.argv)>1 else None
    R=layouts(peer)
    laws={}
    for name,t in zip(('pair','distinct','broad'),(two,D,W)):
        s=summaries(t)
        print(name,[(label,s[label]['fibres']) for label in ('endpoint','middle','oddBag','evenBag','gradeBag','attemptBag','twoMiddle','sign')])
        laws[name]=s
        for G in ('oddBag','evenBag','gradeBag'):
            assert s[G]['ops'][3]==0
        assert s['evenChron']['ops'][1]==1
    assert Counter(r['writes'] for r in R[:270])=={18:12,20:29,22:65,24:79,26:62,28:23}
    Path('routes.json').write_text(json.dumps(dict(layouts=R,words=[dict(w=u,v=x,z=s) for u,x,s in W],profiles=laws),separators=(',',':'))+'\n')
