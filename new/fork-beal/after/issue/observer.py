"""Five disclosed polar hits. Independent finite checks for Report 13."""
from collections import Counter
from functools import cache
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
OUT = HERE / 'observer.json'
MIX = '910784a0b4295e16e9ff8af03d473c9ba7bada44:new/observer-composition/internal/mixed/'
DICT = '3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78:1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/'
HASH = {
    'tree': '9e6c8a9cdff677f1b951b152c381e91ae4e6f0cd7fbe86898b7247be379da0ce',
    'other': '0c196eb29520ac2fd4b98cac7c9603a44d06e772868f70ea915f97c5947ec4be',
    'patches': '1f2221ce5eefcc07beab09242023e8776f94ad74172793a9b8df5ba90fc31e5d'}
TOKENS = """model port line case word bit read compare other change branch
turn braid produce witness compose compile enact covers force switch perp cancel
derive reuse reversible build encode decide perp_inf prove refute""".split()
PAID = {'change', 'branch', 'compose'}

def read_bytes(pin):
    return subprocess.check_output(['git', 'show', pin], cwd=HERE)

def sources():
    # Optional only. Read data, never execute any script from the archives.
    rust, lean, md = [read_bytes(DICT + f).decode() for f in
                      ('rust/src/dictionary.rs','lean/ForceDictionary.lean','DICTIONARY.md')]
    assert re.findall(r'token: "(\w+)"',rust) == TOKENS
    assert re.findall(r'paid_change_cost: (\d+)',rust) == [str(int(s in PAID)) for s in TOKENS]
    assert re.findall(r'=> "(\w+)"',lean.split('def token : DictWord')[1].split('def intrinsicChangeCost')[0]) == TOKENS
    assert '.change | .branch | .compose => 1' in lean and '| _ => 0' in lean
    assert re.findall(r'^\| \*\*\d+\*\* \| `(\w+)` .*?\| `(\d)` \|$',md,re.M) == [
        (s,str(int(s in PAID))) for s in TOKENS]
    return {k:read_bytes(MIX+k+'.json').decode() for k in HASH}

A = [1,2,4,8,16,32]
E = list(combinations(A,2))

def parity(n):
    return n.bit_count() & 1

def covector(x,y,edges=E):
    return sum((bool(x&a and y&b) ^ bool(x&b and y&a)) << i
               for i,(a,b) in enumerate(edges))

def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            k = x.bit_length()
            if k not in pivots:
                pivots[k] = x
                break
            x ^= pivots[k]
    return len(pivots)

def matrix(h):
    rows=[0]*6
    for i,(a,b) in enumerate(E):
        if h >> i & 1:
            rows[a.bit_length()-1] |= b
            rows[b.bit_length()-1] |= a
    return rows

def orbits():
    four=A[:4]
    pairs=list(combinations(four,2))
    # Coordinate transvections generate GL(4,2).
    gen=[]
    for x in four:
        for y in four:
            if x==y:continue
            change={e:e^y if e==x else e for e in four}
            image=[covector(change[a],change[b],pairs) for a,b in pairs]
            gen.append([sum(parity(k&h)<<i for i,k in enumerate(image)) for h in range(64)])
    inv=[parity(h&1) * (h>>5&1) ^ (h>>1&1) * (h>>4&1) ^ (h>>2&1)*(h>>3&1) for h in range(64)]
    singular=[h for h in range(1,64) if not inv[h]]
    remaining={(a,b,c) for a,b,c in combinations(singular,3) if inv[a^b^c]}
    sizes=[]
    while remaining:
        rep=min(remaining)
        remaining.remove(rep)
        queue=[rep]
        for triple in queue:
            for tau in gen:
                t=tuple(sorted(tau[h] for h in triple))
                if t in remaining:
                    remaining.remove(t)
                    queue.append(t)
        X={covector(u,v,pairs):(u,v) for u,v in combinations(range(1,16),2)}
        good=[row for row in X if all(parity(h&row) for h in rep)]
        sizes.append(len(queue))
        print('residual',rep,'orbit',len(queue),'common positive vectors',len(good),'rank',rank(good))
        if rep==(1,2,16):
            assert rank(good)==4==len(good)
            labels=[(16,32)]+[X[k] for k in sorted(good)]
        else:
            assert rep==(1,32,45) and len(good)==2
    assert sizes==[2520,560]
    return sizes,labels

def batches(H,L):
    # Number of base laws admitting both translated rivals. Each bit is one base law.
    prior=set(H)
    directions={x^y for x in H for y in H}-{0}
    common={d:sum(1<<i for i,x in enumerate(H) if x^d in prior) for d in directions}
    minimum=min((a&b).bit_count() for a,b in combinations(common.values(),2))
    assert len(common)==1023 and minimum==24
    first=[(2,8),(8,16),(8,32),(3,16),(3,32),(5,16),(5,32)]
    last=[(1,2),(1,16),(1,32)]
    delta=[3,1160,2320]
    def row(h,t):
        return sum(parity(h&covector(*p))<<i for i,p in enumerate(t))
    assert rank(covector(*p) for p in L+first+last)==15
    assert [row(d,L+first+last) for d in delta]==[4096,8192,16384]
    # This small proof audit precomputes all starts, including infeasible ones.
    initial=[None]*128
    for h in range(32768):
        if row(h,L)==31 and not row(h,last):
            y=row(h,first)
            assert initial[y] is None
            initial[y]=h
    table=[]
    hist=Counter()
    seen=set()
    for y,h in enumerate(initial):
        assert h is not None
        b=int(rank(matrix(h))==6)
        d=[b^int(rank(matrix(h^z))==6) for z in delta]
        for k in range(8):
            g=h
            for i in range(3):
                if k>>i&1:g^=delta[i]
            assert (g in prior)==bool(b^parity(sum(z<<i for i,z in enumerate(d))&k))
        if not any(d):
            assert not b
            table.append(None)
            continue
        omit=d.index(1)
        hist[omit]+=1
        out=[]
        for r in range(4):
            x=[0,0,0]
            for j,i in enumerate(i for i in range(3) if i!=omit):
                x[i]=r>>j&1
            x[omit]=1^b^(sum(u*v for u,v in zip(d,x))&1)
            result=h
            for i in range(3):
                if x[i]:result^=delta[i]
            assert result in prior and result not in seen
            assert row(result,first)==y and row(result,last[:omit]+last[omit+1:])==r
            seen.add(result)
            out.append(result)
        table.append(dict(omit=omit,base=h,b=b,d=d,answers=out))
    assert seen==prior and len(hist)==3 and sum(hist.values())==106
    print('direction pairs',1023*511,'minimum joint bases',minimum)
    print('7+2 batch schedules by omitted position',sorted(hist.items()),'unattained',table.count(None))
    return dict(first=first,last=last,delta=delta,table=table,minimum=minimum)

def fibre(all_h):
    sizes,L=orbits()
    def read(h,p):
        return parity(h&covector(*p))
    H=[h for h in all_h if all(read(h,p) for p in L)]
    assert len(H)==424 and rank(map(lambda p:covector(*p),L))==5
    assert len({a^b for a in H for b in H})==1024
    cross=[(a,b) for a in A[:4] for b in A[4:]]
    assert [h for h in H if not any(read(h,p) for p in cross)]==[16451]
    target=16451
    remaining=H
    test=[]
    for p in [(32,56),(40,56),(36,56),(37,47),(37,54),(39,60),(28,29)]:
        remaining=[h for h in remaining if read(h,p)]
        assert target in remaining
        test.append([*p,len(remaining)])
    assert len(remaining)==1
    controls=[]
    for p in cross:
        assert target^covector(*p) in H
        controls.append(target^covector(*p))
    fixed=[]
    rows=[covector(*p) for p in L]
    for p in E:
        k=covector(*p)
        if rank(rows+[k])>len(rows):
            fixed.append(p)
            rows.append(k)
    assert len(rows)==15 and len({tuple(read(h,p) for p in fixed) for h in H})==424
    questions={covector(x,y):(x,y) for x,y in combinations(range(1,64),2)}
    assert len(questions)==651
    D={sum(parity(h&v)<<i for i,h in enumerate(H)):p for v,p in questions.items()}
    def build(mask):
        n=mask.bit_count()
        if n==1:return H[mask.bit_length()-1]
        k=min(D,key=lambda v:abs(2*(v&mask).bit_count()-n))
        z=mask&k
        assert 0<z<mask
        x,y=D[k]
        return dict(x=x,y=y,n=n,children=[build(mask^z),build(z)])
    tree=build((1<<len(H))-1)
    hist=Counter()
    for h in H:
        node=tree
        path=[]
        while not isinstance(node,int):
            p=(node['x'],node['y'])
            b=read(h,p)
            node=node['children'][b]
            path.append([*p,b,1 if isinstance(node,int) else node['n']])
        assert node==h
        if h==target:learn=path
        hist[len(path)]+=1
    assert max(hist)==9
    print('424 laws, 1024 differences, 8 one-bit rivals, target',target)
    print('positive check',test)
    print('adaptive histogram',sorted(hist.items()),'fixed',fixed)
    return dict(labels=L,target=target,laws=H,check=test,learn=learn,tree=tree,fixed=fixed,
                costs=[0,7,9,10],orbit_sizes=sizes,rivals=controls,batch=batches(H,L))

def audit(source,all_h):
    qlist=[sum(parity(x&q)<<x for x in range(64)) for q in range(64)]
    data={k:json.loads(v) for k,v in source.items()}
    trees=data['tree'],data['other']
    # Omit stored law column. Only the residual reply addresses and sign may index a patch.
    extend={(int(s=='minus'),tuple(sorted(tuple(z) for z in hit))):tail
            for s,_,hit,tail in data['patches']}
    assert len(extend)==90
    @cache
    def local(hits):
        edges=list(combinations(A[:4],2))
        rows=[covector(a,b,edges) for a,b in hits]
        assert len(hits)==rank(rows)==4
        assert rank(z for p in hits for z in p)==4
        good=[k for k in range(64) if all(parity(k&v) for v in rows)]
        assert len(good)==4 and sum(((k&1)*(k>>5)^((k>>1)&1)*(k>>4)^((k>>2)&1)*(k>>3))&1 for k in good)==1
    prior=sum(1<<h for h in all_h)
    @cache
    def compatible(x,y):
        v=covector(x,y)
        m=0
        while v:
            step=v&-v
            v-=step
            m^=(((1<<32768)-1)//((1<<step)+1))<<step
        return m
    projections={}
    cost=Counter()
    actual=None
    for h in all_h:
        row=matrix(h)
        def polar(x,y):
            return parity(pair[x]&y)
        pair=[0]
        chart=0
        for r in row:
            j=len(pair)
            for i in range(j):
                pair.append(pair[i]^r)
                chart|=((chart>>i&1)^parity(i&r))<<(i+j)
        charts=[(q,chart^l) for q,l in enumerate(qlist) if (chart^l).bit_count()==28]
        assert len(charts)==36
        # Reissue the nine initial polar questions in public order.
        first=[(1,y,polar(1,y)) for y in A[1:]]
        c=next(y for _,y,b in first if b)
        rest=[(c,y,polar(c,y)) for y in A[1:] if y!=c]
        basis=[y^(c*b)^u for (x,y,b),(_,z,u) in zip((t for t in first if t[1]!=c),rest) if y==z]
        assert len(basis)==4 and rank(basis+[1,c])==6
        assert all(not (polar(1,y) or polar(c,y)) for y in basis)
        addr=[0]
        for e in basis+[1,c]:
            addr+=[r^e for r in addr]
        for q,Q in charts:
            t=Q>>1&1
            beta=Q>>(c^basis[0])&1
            sign=t*beta
            calls=first+rest+[(1,0,t),(c^basis[0],0,beta)]
            hits=[]
            node=0
            while node>=0:
                assert len(calls)<21
                i,j,left,right=trees[sign][node]
                if j>0:
                    u,v=addr[i],addr[j]
                    answer=polar(u,v)
                    if answer:hits.append((i,j))
                    calls.append((u,v,answer))
                else:
                    k=t^int(j<0)
                    u=addr[i^t]^(k*c)
                    reply=Q>>u&1
                    calls.append((u,0,reply))
                    answer=reply^(k*beta)
                node=(left,right)[answer]
            assert node==-1
            key=tuple(sorted(hits))
            local(key)
            proj=((1,c),)+tuple((addr[i],addr[j]) for i,j in hits)
            if proj not in projections:
                # For each projected message separately, check the equation count.
                alive=prior
                for u,v in proj:
                    alive&=compatible(u,v)
                assert alive.bit_count()==424 and alive>>h&1
                projections[proj]=[h,1]
            else:
                assert projections[proj][0]==h
                projections[proj][1]+=1
            for i,j in extend[sign,key]:
                u,v=addr[i],addr[j]
                assert polar(u,v)
                calls.append((u,v,1))
            cost[len(calls)]+=1
            if actual is None and len(calls)==28:
                actual=dict(law=h,chart=q,labels=proj,calls=calls)
    assert len(projections)==50592 and sum(cost.values())==499968 and max(cost)==28
    chart_sizes=Counter(size for law,size in projections.values())
    assert min(chart_sizes)==2 and max(chart_sizes)==30
    print('actual runs',sum(cost.values()),'attempts',sorted(cost.items()))
    print('projected messages',len(projections),'each leaves 424 laws by equations and one by policy')
    print('chart multiplicity for five labels',sorted(chart_sizes.items()))
    return dict(runs=sum(cost.values()),counts=sorted(cost.items()),messages=len(projections),
                chart_sizes=sorted(chart_sizes.items()),actual=actual)

def main():
    assert __debug__
    src=sources() if '--sources' in sys.argv else json.loads(OUT.read_bytes())['source']
    assert {k:sha256(v.encode()).hexdigest() for k,v in src.items()}==HASH
    assert len(set(TOKENS))==32 and len(PAID)==3
    all_h=[h for h in range(32768) if rank(matrix(h))==6]
    assert len(all_h)==13888
    ans=dict(**fibre(all_h),**audit(src,all_h),source=src,words=TOKENS,paid=sorted(PAID))
    serial=(json.dumps(ans,separators=(',',':'))+'\n').encode()
    if '--write' in sys.argv:OUT.write_bytes(serial)
    assert OUT.read_bytes()==serial
    print('PASS',len(serial),'bytes',sha256(serial).hexdigest())
if __name__=='__main__':
    main()
