"""Derive the unique extremal service from the success question, without a supplied word."""
from raw import *
def minval(M):
    return tuple(min(r.bit_count() for j,r in enumerate(M) if row>>j&1)for row in M)
def inspect(g,w):
    d=[];xt=g;history=[];conflicts=[];events=[];ds=[];ids=[];branch=[]
    for h in range(len(w)+1):
        M=gram(xt);v,p=idx(M);sym=list(isos(M,M));ids.append(v)
        fw=sorted({move(a,w[h])for a in sym})if h<len(w)else []
        events.append(dict(g=xt,M=M,aut=len(sym),fw=list(map(show,fw)),val=minval(M),id=v,dist=dist(M,w[0])))
        if h:
            off={(s,a,s[a]) for s in sym for a in R if s[a]!=a}
            vals=minval(prev)
            xy=sorted({tuple(sorted((vals[a],vals[b])))for s,a,b in off if vals[a]!=vals[b]})
            degrees=sorted({tuple(sorted((prev[a].bit_count(),prev[b].bit_count())))for s,a,b in off if prev[a].bit_count()!=prev[b].bit_count()})
            if xy:
                s,a,b=next(z for z in sorted(off)if vals[z[1]]!=vals[z[2]])
                conflicts.append(dict(cut=h,vals=xy,pair=(a,b),perm=s))
            if degrees:ds.append((h,degrees))
            if any(move(s,w[h-1])!=w[h-1]for s in sym):history.append(h)
        if h<len(w):
            assert w[h] in positive(M)
            xt=hit(xt,*w[h]);prev=M
    assert len(set(ids))==len(ids)==9 and events[-1]['dist']==6
    return dict(bank='E' if g==E else 'U',word=fmt(w),events=events,loss=conflicts,degree=ds,undo=history)
def tests(traces):
    reps=[];seen=set()
    for g,w,L in traces:
        if L in seen:continue
        seen.add(L)
        x=inspect(g,w);reps.append(x)
        copies={tuple(move(p,e) for e in w)for p in isos(gram(g),gram(g))}
        assert {t for b,t,K in traces if K==L}=={t for t in copies if t[0]==w[0]}
        x['copies']=len(copies)
    assert len(reps)==13 and sum(x['copies']for x in reps)==1424
    champ,=[x for x in reps if not x['loss']]
    assert not champ['undo'] and champ['copies']==128
    assert all(x['undo'] for x in reps if x!=champ)
    # All unary predicates of a positive integer from 1..7.
    def lost(x,m):
        return {z['cut']for z in x['loss'] if any((m>>(a-1)^m>>(b-1))&1 for a,b in z['vals'])}
    masks=[m for m in range(128) if all(lost(x,m) for x in reps if x!=champ)]
    assert masks==[m for m in range(128) if (m>>1)&15 in (5,10)]
    assert any(not x['degree'] for x in reps if x!=champ)
    for m in masks:
        L=[lost(x,m)for x in reps if x!=champ]
        hits=[k for k in range(256)if all(any((k>>(h-1))&1 for h in T)for T in L)]
        assert hits==[k for k in range(256) if k&226==226]
    print('13 classes, 1424 labelled words. Successful parity masks',masks)
    print('indispensable verification cuts 2 6 7 8')
    for x in reps:
        print(x['bank'],x['word'],'copies',x['copies'],'lost',[(c['cut'],c['vals'])for c in x['loss']])
    return reps,reps.index(champ)
def signature(M,e,k=3):
    i,j=e;x=walks(M)[k-1]
    return x[i]%128,x[j]%128,((M[i]&M[j]).bit_count()>>1)&1
def enumerate_winner(w):
    samples=[];families=[];menu={};allprev={}
    for h in range(9):
        M=gram(apply(U,w[:h]));sym=list(isos(M,M))
        for perm in isos(gram(U),gram(U)):
            q=tuple(move(perm,e)for e in w[:h])
            N=gram(apply(U,q));assert (N not in allprev or allprev[N]==q);allprev[N]=q
        f={move(p,w[h]) for p in sym} if h<8 else set()
        b={w[h-1]} if h else set()
        if h:assert all({move(p,w[h-1])}==b for p in sym)
        for e in positive(M):
            y=int(e in f)+2*int(e in b);assert y<=2
            samples.append((M,e,y))
            assert menu.setdefault(signature(M,e),y)==y
    for k in range(1,4):
        test=defaultdict(set)
        for M,e,y in samples:
            i,j=e;z=walks(M)[k-1]
            test[(z[i],z[j],(M[i]&M[j]).bit_count())].add(bool(y))
        families.append(sum(len(v)>1 for v in test.values()))
    assert families==[10,4,0]
    # Rebuild the whole reachable ordered service from that one test.
    q=[U];d={U:()};arcs=0
    for g in q:
        M=gram(g)
        back=[];fw=0
        for e in positive(M):
            y=menu[signature(M,e)]
            if not y:continue
            h=hit(g,*e);arcs+=1
            assert menu[signature(gram(h),e)]==3-y
            if y==2:
                assert d[g] and e==d[g][-1] and d[h]==d[g][:-1]
                back.append(e)
            else:
                assert h not in d
                d[h]=d[g]+(e,);q.append(h);fw+=1
        assert len(back)==int(g!=U)
        assert allprev[M]==d[g] and (not fw)==(len(d[g])==8)
        if not fw:assert dist(M,d[g][0])==6
    assert len(q)==len(allprev)==521 and arcs==1040
    print('unique path',fmt(w),'depth counts',sorted(Counter(map(len,d.values())).items()),'arcs',arcs)
    print('walk ambiguity even with full triangle count',families,'signatures',len(menu),'retained',len([v for v in menu.values()if v]))
    return [[*s,m]for s,m in sorted(menu.items()) if m]
if __name__=='__main__':
    reps,index=tests(bare())
    program=enumerate_winner(parse(reps[index]['word']))
    save('route',dict(reps=reps,index=index,program=program))
