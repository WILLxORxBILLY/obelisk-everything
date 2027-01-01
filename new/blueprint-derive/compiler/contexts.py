"""Two-sided derivative algebra, with the denied first attempt treated as observable."""
from tools25 import *
def compose(a,b):return tuple(b[i] for i in a)
def monoid(tag,rows,quotient,observation):
    # All nonfactors are the same absorbing denied transform.
    n=max(quotient)+1
    actions=[]
    for a in range(5):
        tr=[None]*n+[n]
        for s,r in zip(quotient,rows):
            i=r['next'][a]
            t=n if i<0 else quotient[i]
            assert tr[s] in [None,t]
            tr[s]=t
        actions.append(tuple(tr))
    members=[tuple(range(n+1))]
    words=[''];index={members[0]:0}
    for j,elem in enumerate(members):
        for a,tr in enumerate(actions):
            nxt=compose(elem,tr)
            if nxt not in index:
                index[nxt]=len(words);words.append(words[j]+abc[a]);members.append(nxt)
    zero=index[(n,)*(n+1)]
    left=[[index[compose(tr,t)] for t in members] for tr in actions]
    right=[[index[compose(t,tr)] for t in members] for tr in actions]
    def elem(w,start=0):
        for a in w:start=right[abc.index(a)][start]
        return start
    F=sorted({w[i:j] for w in cfg['cases'] for j in range(len(w)+1) for i in range(j+1)})
    mapping=[elem(w) for w in F]
    assert set(mapping)==set(range(len(words)))-{zero}
    # Verify each action against every actual left context, independent of compressed code.
    ids={r['h']:i for i,r in enumerate(rows)}
    for w,e in zip(F,mapping):
        for i,r in enumerate(rows):
            pos=ids.get(r['h']+w)
            assert members[e][quotient[i]]==(quotient[pos] if pos is not None else n)
    def witness(view):
        for i,j in combinations(range(len(words)),2):
            if view[i]!=view[j]:continue
            for k,a in enumerate(left):
                if view[a[i]]!=view[a[j]]:return [words[i],words[j],abc[k],view[a[i]],view[a[j]]]
    root=[t[0] for t in members]
    result=dict(count=len(members),zero=zero,letters=abc,representatives=words,right=right,left=left,root=root,factor_map=mapping,factors=F)
    if len(members)<=512:
        seen=[None]*n
        for i,s in enumerate(quotient):
            assert seen[s] in (None,observation[i])
            seen[s]=observation[i]
        base=[seen[i] if i!=n else -1 for i in root]
        # Generator contexts in each slot are equivalent to all tables under iteration.
        for name,actions in [('R',right),('LR',left+right)]:
            m=core(tag+name,records=base,targets=list(range(len(base))),actions=actions)['memory']
            seq=lifted(base,actions)
            assert seq[-1]==m['ids']
            result[name]=[max(k)+1 for k in seq]
            if name=='R':
                assert m['ids']==classes(root)
                result['witness']=witness(root)
            else:assert m['states']==len(members)
        assert result['witness']
    else:assert len(set(mapping))==len(F)
    print(tag,'factors',len(F),'with denial',len(members),result.get('R'),result.get('LR'),'left split',result.get('witness'))
    save('generated/'+tag+'.json',result)
def composition(rows,u):
    monoid('legalFragments',rows,u,[0]*len(rows))
    monoid('signedFragments',rows,[r['q'] for r in rows],[0 if r['p'] is None else 1+r['p'] for r in rows])
    monoid('reversibleFragments',rows,list(range(len(rows))),None)
    table=[[0,2,2]]*3
    args=dict(records=[0,0,1],targets=[0,1,2])
    partial=core('oneSlot',actions=list(map(list,zip(*table))),**args)['memory']
    both=core('twoSlots',table=table,**args)['memory']
    assert partial['states']==2 and both['states']==3
    trace=core('compose','apply',program=both['compose'],ids=[0,0,0,1,1,1,2,2,2],right=[0,1,2]*3)['outputs']
    assert trace==sum(table,[])
    print('One-slot closure 2, both-slot closure 3. Decision applied on all nine pairs.')

