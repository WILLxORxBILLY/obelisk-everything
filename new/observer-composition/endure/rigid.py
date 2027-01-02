"""Independent branch proof using product lines. Each line is either constant
or contains three mutually positive images summing to zero. Order is irrelevant."""
from bank import *
from tour import record
from itertools import combinations
from collections import Counter
from pathlib import Path
import json
W=list(combinations(E,2))
def wedge(x,y):
    return sum(1<<i for i,(a,b) in enumerate(W) if bool(x&a and y&b)!=bool(y&a and x&b))
D=[[wedge(a,b)for b in V]for a in V]
def add(rows,e):
    r=rows.copy()
    for x in e:
        while x>1:
            k=x.bit_length()
            if k not in r:r[k]=x;break
            x^=r[k]
        if x==1:return None
    return r
def eq(a,b,t=0):return [(D[a][b]<<1)|t]
def zero(a):return [D[a][i]<<1 for i in E]
def solve(rows):
    p=0
    for i in sorted(rows):
        if ((rows[i] & ((p<<1)|1)).bit_count()%2):p|=1<<(i-2)
    return p
def colors(vals,lines,skip=None):
    # every triple sums to 0 modulo 3, including triples with all three values equal
    n=len(vals);P={}
    for i,L in enumerate(lines):
        if i==skip:continue
        row=[int(x in L)for x in vals]
        for j in range(n):
            v=row[j]
            if not v:continue
            if j not in P:
                P[j]=[(x*v)%3 for x in row];break
            row=[(x-y*v)%3 for x,y in zip(row,P[j])]
    free=[i for i in range(n) if i not in P]
    assert free
    col=[0]*n;col[free[-1]]=1
    for i in sorted(P,reverse=True):col[i]=(-sum(x*y for x,y in zip(P[i],col)))%3
    for i,L in enumerate(lines):
        if i!=skip:assert sum(col[vals.index(x)] for x in L)%3==0
    if len(free)>1:assert len(set(col))>1
    return len(P),col
def analyze(bank,word,positive,show=True):
    home={'E':E,'U':U}[bank];g=home;seen=list(g);hist=[g]
    lines=[];todo=[];rows={};hits=[];events=[];joins=list(range(8))
    for t,q in enumerate(word,1):
        i,j=map(int,q);a,b=g[i],g[j];g=step(g,i,j);c=g[j]
        hist.append(g)
        role='silent'
        if c==b:todo.append((a,b));rows=add(rows,eq(a,b))
        else:
            hits.append(q)
            if len(hits)%2:
                todo.append((a,b,c));lines.append((a,b,c))
                rows=add(rows,eq(a,b,1));role='new' if c not in seen else 'join'
                if c not in seen:seen.append(c)
            else:
                assert q==hits[-2][::-1] and (b,c,a)==lines[-1]
                role='return'
            u,v=joins[i],joins[j]
            joins=[u if h==v else h for h in joins]
        events.append(dict(q=q,a=a,b=b,c=c,role=role,rank=len(rows),g=g))
    assert len(set(joins))==1 and len(rows)==28 and len(todo)==(35 if positive else 28)
    assert len(seen)==(36 if positive else 15) and len(lines)==(35 if positive else 7)
    if positive:
        assert len({tuple(sorted(e))for e in lines})==35
        assert colors(seen,lines)[0]==35
        rivals=[colors(seen,lines,i)[1]for i in range(35)]
        for i,(L,col) in enumerate(zip(lines,rivals)):
            assert sum(col[seen.index(x)]for x in L)%3
            assert len(set(col[:8]))>1 or len(set(col))>1
    else:rivals=[]
    # Read the unordered equations with eight free initial vectors. Branches carry
    # an affine system on the alternating form and coefficient masks for images.
    start={x:i for i,x in zip(E,home)}
    A=[(start,{},'')];levels=[]
    for e in todo:
        C=[]
        for labels,H,w in A:
            a,b=map(labels.get,e[:2]);assert a and b
            if len(e)==2:
                K=add(H,eq(a,b))
                if K is not None:C.append((labels,K,w))
                continue
            z=e[2]
            for v,conditions,bit in [(a,zero(a^b),'0'),(a^b,eq(a,b,1),'1')]:
                K=add(H,conditions+(zero(v^labels[z]) if z in labels else []))
                if K is not None:C.append((labels|{z:v},K,w+bit))
        A=C
        levels.append(len(A))
    final=[]
    for labels,H,w in A:
        assert len(H)==28
        target=solve(H)
        if '0'in w:
            assert '1'not in w and target==0
        else:
            assert target==sum(B(home[i],home[j])<<k for k,(i,j) in enumerate(combinations(range(8),2)))
            assert all(lin(v,home)==y for y,v in labels.items())
        final.append(target)
    assert len(final)==2
    print(bank,'positive' if positive else 'mixed',len(word),'requests',len(hits),'hits',len(seen),'values',len(lines),'lines')
    print('widths',*levels,'surviving Gram masks',*sorted(final))
    if positive:print('ternary rank 35, all 35 single-line deletions admit nonconstant colorings')
    return dict(bank=bank,active=positive,word=word,events=events,lines=lines,values=seen,
                rivals=rivals,initial=home,levels=levels,masks=sorted(final))
def cases():
    for active in [False,True]:
        for l in Path('active.txt' if active else 'words.txt').read_text().splitlines():
            name,*w=l.split()
            yield analyze(name,w,active)
if __name__=='__main__':
    record('evidence/rigid.json',json.dumps(list(cases()),separators=(',',':'))+'\n')
