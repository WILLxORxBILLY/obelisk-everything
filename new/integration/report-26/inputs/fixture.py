"""Direct grade paths, complete left/right response matrix and recovery with no reverse letter."""
from compiler import *
from collections import defaultdict
from fractions import Fraction
from itertools import product
from hashlib import sha256
import subprocess
def bit(x,y):
    return sum((y&r).bit_count() for j,r in enumerate([22,41,73,134,97,146,148,104]) if x>>j&1)%2
def roots(tag):
    g=[[1,2,4,8],[14,13,11,7]][tag]+[16,32,64,128]
    assert bit(g[0],g[1])
    g.append(g[0]^g[1]);assert not bit(g[8],g[6])
    g[8]^=g[6]
    for x in ['85 01 51 12 26','85 53 36 01 51'][tag].split():
        i,j=map(int,x);assert bit(g[i],g[j]);g[j]^=g[i]
    return tuple(g[i]for i in [6,1,8,5,2+tag,7])
A=roots(0)
assert A==roots(1) and all(bit(x,y)==(x!=y) for x in A[:-1] for y in A[:-1])
P={j for j,x in enumerate(A[:-2]) if bit(x,A[-1])}
def spells(w):return ''.join(chr(65+j) for j in w)
def letters(w):return tuple(ord(x)-65 for x in w)
def generate(w='',x=A[-1],p=0):
    if len(w)==9:
        assert x==128
        yield w,p
    elif len(w)==4:
        assert not bit(x,A[4])
        yield from generate(w+'E',x,p)
    else:
        for j,c in enumerate('ABCD'):
            if w.count(c)<2 and bit(x,A[j]):
                yield from generate(w+c,x^A[j],p^sum(c<v<'E' for v in w)%2)
bank=dict(generate())
def table(words):
    rows=defaultdict(dict)
    for w,p in words.items():
        for i in range(len(w)+1):
            for j in range(i,len(w)+1):
                rows[w[i:j]][w[:i],w[j:]]=p
    F=sorted(rows,key=lambda x:(len(x),x))
    seen={};I={};S={};U=[]
    for w in F:
        support=tuple(sorted(rows[w]))
        if support not in seen:
            seen[support]=len(U);U.append(dict(test=list(support[0]),volume=len(support),words=[[],[]]))
        i=seen[support];I[w]=i
        p=rows[w][support[0]]
        U[i]['words'][p].append(w);S[w]=(i,p)
    owner={}
    for w in F:
        i,p=S[w]
        r=U[i]['words'][p][0]
        assert rows[r]==rows[w]
        for ctx,val in rows[w].items():
            assert owner.setdefault(ctx,i)==i
            assert val^p==rows[next(b[0] for b in U[i]['words'] if b)][ctx]^next(k for k,b in enumerate(U[i]['words'])if b)
    return rows,F,I,S,U
rows,F,I,S,U=table(bank)
def structural():
    for i,y in enumerate(U):
        for p,sub in enumerate(y['words']):
            for w in sub:
                raw=letters(w.replace('E',''));key=signature(raw,4)
                t=w.find('E');attr=(key,t);z=parity(raw)
                assert unsigned.setdefault(attr,i)==i
                assert back.setdefault(i,attr)==attr
                assert counts(key)[z]==len(sub)
                l,r=witness(key,P,4,t)
                assert spells(l)+w+spells(r) in bank
                rank=address(key,z,w=raw)
                assert address(key,z,j=rank)==raw
def allocation(B):
    sizes=[];groups=[]
    for y in U:
        a,b=sorted(y['words'],key=len,reverse=True)
        groups.append([a,b]);sizes.append((1,len(a),len(b)))
    h=Counter((c,d)for n,c,d in sizes);m=metrics(h);k=K(m,B)
    comp=compress(pattern(sizes,B,k),B,k)
    labels={}; panels=[]
    for label in range(k):
        row=packets(comp,label)
        assert row and max(row)<=B
        calls=[];fall=None;lookup={}
        for j,(i,pick) in sorted(row.items()):
            if j:calls.append(i)
            for s,r in pick:
                assert encode(comp,i,s,r)==label
                w=groups[i][s][r];assert w not in labels
                if not j:fall=w
                labels[w]=label
        for i,pick in row.values():
            for s,r in pick:
                w=groups[i][s][r]
                response=tuple(rows[w].get(tuple(U[b]['test']),-1)for b in calls)
                assert response not in lookup
                lookup[response]=w
                if all(u<0 for u in response):assert w==fall
                else:assert calls[next(i for i,a in enumerate(response) if a>=0)]==I[w]
        panels.append([fall,calls])
    assert set(labels)==set(F)
    return dict(B=B,K=k,fixed=fixed(h,B),labels=[labels[w]for w in F],panels=panels)
def projection(recs,ids,pr,weights):
    blocks=defaultdict(list);ids={w:ids[w]for w in recs}
    for w in recs:blocks[ids[w]].append(w)
    mass={q:sum(weights[w]for w in seq)for q,seq in blocks.items()}
    f=Counter();mx=0;parents={};parts=defaultdict(int);pred=defaultdict(list)
    for q,seq in blocks.items():
        for a in 'ABCDE':
            t={ids.get(w+a)for w in seq}
            assert len(t)==1
            k=t.pop()
            if k is None:continue
            assert parents.setdefault((k,a),q)==q
            if pr:assert len({parity(w.replace('E',''))^parity((w+a).replace('E',''))for w in seq})==1
            ratios={Fraction(weights[w+a],weights[w]) for w in seq}
            assert len(ratios)==1
            u=sum(weights[w+a]for w in seq);d=1-Fraction(u,mass[k])
            parts[k]+=u;f[str(d)]+=1;mx=max(mx,d)
            pred[k].append([a,q,u])
    assert all(mass[k]==v for k,v in parts.items())and len(parts)==len(blocks)-1
    for w in recs:
        x=w;gain=Fraction(1)
        while x:
            a=x[-1];k=ids[x]
            [(q,n)]=[(q,n)for b,q,n in pred[k]if b==a]
            assert q==ids[x[:-1]]
            gain*=Fraction(n,mass[k]);x=x[:-1]
        assert gain==Fraction(weights[w],mass[ids[w]])
    return dict(keys=len(blocks),edges=sum(f.values()),defects=f,maximum=str(mx))
def act(w,i):
    v=w+chr(65+i)
    return S.get(v)
def peers():
    for name in ['forward-backward-rank','fragment-equivalence']:
        raw=subprocess.check_output(['node','inputs/'+name+'.cjs'],text=True)
        decoder=json.JSONDecoder();out=[]
        while raw.strip():
            a,j=decoder.raw_decode(raw.lstrip());out.append(a);raw=raw.lstrip()[j:]
        data=json.loads(Path('inputs/'+name+'-replay.json').read_text())
        assert out==(list(data.values()) if isinstance(data,dict)else data)
    print('Peer JS scripts reproduced both outputs')
if __name__=='__main__':
    peers();unsigned={};back={};structural()
    hist=Counter(tuple(sorted(map(len,y['words']),reverse=True))for y in U)
    assert hist==census(2,2,4)[0]
    prof={w:tuple(w.count(c)for c in 'ABCDE')for w in F}
    pref=sorted({w[:i]for w in bank for i in range(10)})
    checks={}
    for name,V,Q in [('prefix',pref,prof),('fragment',F,I),('signed',F,S)]:
        checks[name]=projection(V,Q,True,dict.fromkeys(V,1))
        checks[name+'Weighted']=projection(V,Q,True,{w:2**sum(k%3 for k,c in enumerate(w)if c=='A') for w in V})
    print(checks['prefix'],checks['fragment'],checks['signed'])
    assert checks['prefix']['maximum']=='10/11'
    schedules=[allocation(b)for b in range(metrics(hist)['B']+1)]
    print('Exact panels',[(x['B'],x['K'],x['fixed'])for x in schedules])
    O=sorted((y['volume']for y in U),reverse=True)
    assert sum(O)==len({k for w in F for k in rows[w]})
    assert sum(len(w)for y in U for w in y['test'])==1559
    largest=next(i for i,y in enumerate(U)if max(map(len,y['words']))==28)
    z=U[largest]['words'][0][0]
    walk=[]
    for i in range(len(z)+1):
        r=z[:i];g=I[r];u=U[g];s=sum(map(len,u['words']))
        prev=[]
        for a in 'ABCDE':
            vv={I[x[:-1]] for v in u['words'] for x in v if x.endswith(a)}
            if vv:
                [b]=vv
                prev.append([a,b,sum(map(len,U[b]['words']))])
        assert not i or sum(v[-1]for v in prev)==s
        walk.append([r,g,s,prev])
    print('Terminal path',walk)
    print('Distinct successful contexts',sum(O))
    emit('fixture',dict(words=F,groups=U,index=[S[w]for w in F],checks=checks,panels=schedules,
                        fixed=[fixed(hist,b)for b in range(len(U)+1)],volumes=O,walk=walk,totals=metrics(hist)))
