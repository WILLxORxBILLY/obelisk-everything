"""Test arbitrary deterministic summaries, including nonlinear ones, by
enumerating unlabeled set partitions. Generate and test singleton filters."""
from positive import table,bits,connected,projected
from collections import deque
from itertools import combinations
from pathlib import Path
import json
def partitions(n):
    a=[0]*n
    def rec(i,maximum):
        if i==n:
            yield a
        else:
            for k in range(maximum+2):
                a[i]=k
                yield from rec(i+1,max(maximum,k))
    yield from rec(1,0)
def system(n,r):
    inputs=list(bits((1<<n)-1))
    states=[0]+sorted(set(r[i] for i in inputs)-{0})
    for z in states:
        for i in bits(z):
            if z^r[i] not in states:states.append(z^r[i])
    act=[[states.index(x^r[i]) if x&i else 0 for x in states] for i in inputs]
    return states,act
def cycles(act):
    seen={0}
    parts=[]
    for i in range(1,len(act[0])):
        if i in seen:continue
        group=[i]
        seen.add(i)
        for j in group:
            for a in act:
                if a[j] not in seen:
                    seen.add(a[j]);group.append(a[j])
        parts.append(group)
    return parts
def check(a,P):
    for f in a:
        d={}
        for s,k in enumerate(P):
            out=P[f[s]]
            if k in d and d[k]!=out:return False
            d[k]=out
    return True
def audit(name,n,edges,total):
    r=table(n,edges)
    states,act=system(n,r)
    parts=cycles(act)
    cnt=stable=0
    for P in partitions(len(states)):
        cnt+=1
        if not check(act,P):continue
        stable+=1
        assert len([k for k in P if k])==max(P)
        assert all(len({P[j]==0 for j in g})==1 for g in parts)
    assert stable==1<<len(parts)
    assert total==cnt
    print(name,len(states),'states,',cnt,'partitions,',stable,'stable')
    return dict(name=name,states=states,actions=act,components=parts,total=cnt,stable=stable)
def filterWord(act,x):
    # From x, find a tour touching every input label.
    root=(x,0)
    q=deque([(root,[])])
    seen={root}
    while q:
        (s,mask),w=q.popleft()
        if mask+1==1<<len(act):return w
        for i,f in enumerate(act):
            key=(f[s],mask|1<<i)
            if key[0]!=0 and key not in seen:
                seen.add(key)
                q.append((key,w+[i]))
    raise ValueError('no covering tour')
def image(act,s,w):
    for i in w:s=act[i][s]
    return s
def filters():
    models=count=pairs=0
    for n in range(2,6):
        E=list(combinations(range(n),2))
        for m in range(1<<len(E)):
            r=table(n,(e for j,e in enumerate(E) if m>>j&1))
            if not connected((1<<n)-1,r):continue
            models+=1
            states,act=system(n,r)
            assert len(cycles(act))==1
            for x in range(1,len(states)):
                w=filterWord(act,x)
                assert image(act,x,w)>0
                eye=w+w[::-1]
                assert [image(act,s,eye) for s in range(len(states))]==[x if x==s else 0 for s in range(len(states))]
                count+=1
                pairs+=len(states)-1
    print(models,'connected models,',count,'singleton filters,',pairs,'ordered nonzero source/target pairs by subsequent walks')
def native():
    path=Path('Port.obl')
    ls=path.read_text().split('# BEGIN FILTER')[0].rstrip().splitlines()
    names='z a b c d ab bc cd abc bcd long'.split()
    ls+=['# BEGIN FILTER','# The word b,c,d,a accepts just a and produces bcd.']
    for j,k in enumerate('bcda'):
        out=[]
        for i,name in enumerate(names):
            y=f'p{j}x{i}'
            ls.append(f'{y} = produce({k},{name})')
            out.append(y)
        names=out
    ls+=['case end = ['+','.join(names)+']','case expected = [z,bcd,z,z,z,z,z,z,z,z,z]']
    for i in 'abcd':
        ls.append(f'prove force(other(p,p),0,other(compare({i},end),compare({i},expected)),0)')
    path.write_text('\n'.join(ls)+'\n')
if __name__=='__main__':
    native()
    checks=[audit('One pair',2,[(0,1)],15),
            audit('Two separated pairs',4,[(0,1),(2,3)],877),
            audit('Four in a path',4,[(0,1),(1,2),(2,3)],678570)]
    filters()
    Path('evidence/summaries.json').write_text(json.dumps(checks,indent=1)+'\n')
