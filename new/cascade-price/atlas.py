"""Exact chart incidence, local control, sign transport and Rust replay of the joint files."""
from machine import *
import csv,re,subprocess,hashlib,os,functools
from itertools import combinations
from fractions import Fraction as Fr
def parity(n):return n.bit_count()%2
def word(chart,a):return sum(parity(a&x)<<i for i,x in enumerate(chart))
E=[1<<i for i in range(8)];U=[14,13,11,7,*E[4:]]
R=[22,41,73,134,97,146,148,104]
def B(x,y):return sum(parity(r&y)for i,r in enumerate(R)if x>>i&1)%2
def rank(v):
    p={}
    for u in v:
        while u:
            j=u.bit_length()
            if j not in p:p[j]=u;break
            u^=p[j]
    return len(p)
def strong(q):
    return rank([sum(B(x,y)<<i for i,x in enumerate(q))for y in q])==4 and all(any(B(i,j) for i in s for j in q if j not in s)for s in combinations(q,2))
def price():
    charts=[tuple(map(int,x[:10]))for x in list(csv.reader(open('peer/charts.csv')))[1:]]
    assert len(set(charts))==len(charts)==12096
    c=charts[0]
    assert sorted(c)==sorted([24,205,242,132,96,144,72,88,152,219])
    W=[word(c,x)for x in range(256)]
    charged=[x for x,w in enumerate(W) if w.bit_count()%4==2]
    vec=[sum(B(y,x)<<i for i,y in enumerate(E))for x in charged]
    assert len(charged)==120
    # Independent group orbit by the actual eight. All 8 transitions computed on each chart.
    seen={c};q=[c]
    for v in q:
        for i,j in enumerate(R):
            u=tuple(sorted(x^(j if x>>i&1 else 0)for x in v))
            if u not in seen:seen.add(u);q.append(u)
    assert seen==set(charts)
    support={a:0 for a in charged};local=[];stats=Counter();keys=[[],[]]
    # Rebuild all local actor sets directly from case support, then check chart incidence.
    for idx,t in enumerate(charts):
        loc=[a for a in charged if sum(parity(x&a)for x in t)==2]
        assert len(loc)==20
        for a in loc:support[a]|=1<<idx
        local.append(set(loc))
        for j,bank in enumerate((E,U)):
            f=[a for a in bank if a in loc];stats[j,len(f)]+=1
            if len(f)>=4 and any(map(strong,combinations(f,4))):keys[j].append(idx)
    hist={}
    for k in range(1,5):
        h=Counter()
        for group in combinations(sorted(local[0]),k):
            n=functools.reduce(int.__and__,[support[x]for x in group]).bit_count()
            h[n]+=1
            if k<=3:assert n>1
            if k==4 and strong(group):assert n==1
        hist[k]=dict(sorted(h.items()))
    assert all(m.bit_count()==2016 for m in support.values())
    # All charged questions, signs allowed, of depth at most three at chart zero.
    total=(1<<len(charts))-1
    same={x:(s if s&1 else total^s)for x,s in support.items()}
    least=[min(functools.reduce(int.__and__,v).bit_count()for v in combinations(same.values(),k))for k in (1,2,3)]
    assert min(least)>1
    # Number of connected full-rank four-element families in a local cell
    opt=[g for g in combinations(sorted(local[0]),4)if strong(g)]
    assert len(opt)==250 and len(set(map(frozenset,local)))==len(charts)
    for j in (0,1):
        print('EU'[j], 'local actor histogram', [stats[j,k]for k in range(5)],'universal',len(keys[j]))
    print('Charts',len(q),'support histogram',hist,'arbitrary 1,2,3 local tests minimum fibre',least)
    # Static path, on the actual witness, including checks of all 256 dual actions.
    p=[4,1,2,32]
    assert all(B(a,b)==(abs(i-j)==1)for i,a in enumerate(p)for j,b in enumerate(p))
    for a in local[0]:
        beta=sum(B(x,a)<<i for i,x in enumerate(E))
        for x in c:
            y=x^(beta if parity(x&a)else 0)
            assert y in c
            for v in range(256):
                assert parity(y&(v^(a if B(a,v)else 0)))==parity(x&v)
    # Recover chart by orthogonal splitting. The zero-sum vertex of each implied edge star.
    recovered=[]
    P=[x for x in range(256)if rank(p+[x])==4]
    Q=[x for x in range(256)if not any(B(x,z)for z in p)]
    for side in [P,Q]:
        roots=[x for x in side if x in charged]
        assert len(roots)==10
        for u in combinations(roots,4):
            if all(B(a,b)for a,b in combinations(u,2)):
                # Four edges at one vertex. Their xor, followed by B, is the missing column.
                a=functools.reduce(int.__xor__,u)
                recovered.append(sum(B(a,x)<<i for i,x in enumerate(E)))
    assert sorted(recovered)==sorted(c)
    emit('atlas',dict(c=c,path=p,local=sorted(local[0]),words=W,keys=keys,
         census=hist,least=least,stats=[[stats[j,k]for k in range(5)]for j in (0,1)]))
def rust():
    receipts={}
    for fil in ('MovingAtlas','PortConcordance','Concordance'):
        raw=Path('peer/'+fil+'.obl').read_text()
        parts=[raw]if fil!='Concordance'else re.split(r'(?m)(?=^model )',raw)[1:]
        for part in parts:
            def run(code):return subprocess.run([os.environ['B'],'run','/dev/stdin'],input=code.encode(),capture_output=True)
            tag=re.search(r'model (\w+) \{',part)[1]
            def fold(m):return functools.reduce(lambda a,b:f'enact({a},{b})',m[1].split(','))
            code=re.sub(r'enact\((g\d+(?:,g\d+){2,})\)',fold,part)
            code=re.sub(r'enact\((w\d+,w\d+),(enact\(w\d+,"inv"\),enact\(w\d+,"inv"\))\)',r'enact(enact(\1),enact(\2))',code)
            code=code.replace('refute derive(lp,lq)','refute derive([lp],lq)').replace('refute perp(lp)','refute perp([lp])')
            if part!=code:assert run(part).returncode==2
            r=run(code)
            assert r.returncode==0,(tag,r.stderr[:180])
            data=json.loads(r.stdout)['payload']['result']
            assert data['all_satisfied']
            if fil=='Concordance':Path('native/'+tag+'.obl').write_text(code)
            receipts[tag]=[len(data['judgments']),hashlib.sha256(code.encode()).hexdigest(),part!=code]
        if fil=='Concordance':assert run(raw).returncode==2
    print('Rust peer judgments',[(k,v[0])for k,v in receipts.items()],'total',sum(x[0]for x in receipts.values()))
    emit('joint',receipts)
if __name__=='__main__':rust();price()
