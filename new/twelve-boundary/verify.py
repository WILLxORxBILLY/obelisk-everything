from pathlib import Path
from collections import Counter
from functools import lru_cache
import os, subprocess, tempfile, json

T={}
for line in Path('rows.txt').read_text().splitlines():
    i,a,b,*v=map(int,line.split())
    assert i not in T and len(v)==4096 and not v[0]
    T[i]=v

def dot(x,y):return (x&y).bit_count()%2
def extend(A):
    return tuple(2*x+i for x in A for i in (0,1))

P=[x.split() for x in Path('policy.txt').read_text().splitlines()]
seen={}
counts=Counter()
@lru_cache(None)
def classes(r,x):
    return [y for y,t in enumerate(T[r]) if t==T[r][x]]

def check(i,n,r,A,D,e):
    assert 0<=i<len(P)
    state=(n,r,A,D,e)
    if i in seen:
        assert seen[i]==state
        return
    seen[i]=state
    row=P[i]
    move=row[5]
    counts[move]+=1
    num,depth,label,old,ref,arg,g,left,right=map(int,row[:5]+row[6:])
    assert (i,n,r,e)==(num,depth,label,old)
    assert max(ref,left,right)<i
    if e>=0:
        assert e%2==0 and e<4096
        check(ref,n,r,A,D,-2)
    else:assert ref==-1
    if n==12:
        assert move=='end' and left==right==-1
        z=T[r]
        m=0
        for x in A:m|=x
        dead={0}|{z[x]for x in D}|{z[x]for x in range(4096) if x&m==x and x not in A}
        live=[x for x in A if z[x] not in dead and
              (e<0 or all(not dot(e,x^y) for y in classes(r,x)))]
        assert 2*len(live)>=len(A)
        if i==290:assert A==(32,34,512,514) and live==[34,514]
        return
    if move=='force':
        assert arg in (0,1) and right==-1
        check(left,n+1,2*r+arg,tuple(2*x for x in A),D,e)
    elif move=='open':
        for bit,child in enumerate((left,right)):
            check(child,n+1,2*r+bit,extend(A),D,e)
    else:
        assert move in ('free','raw') and 0<abs(arg)<len(A)
        U=tuple(x for j,x in enumerate(A) if dot(j,abs(arg))==(arg>0))
        V=tuple(x for x in A if x not in U)
        assert len(U)==len(V)
        for H in (U,V):
            assert all(x^y^H[0] in H for x in H for y in H)
        if e>=0:assert g==e
        else:
            assert 0<=g<4096 and g%(1<<(12-n))==0
            assert all(dot(g>> (12-n),x^U[0])==int(x in V) for x in A)
        for bit,(child,H,K) in enumerate(((left,U,V),(right,V,U))):
            dead=D or frozenset(x for x in range(4096) if x>>(12-n) in K)
            if move=='free':check(child,n,r,H,dead,g)
            else:check(child,n+1,2*r+bit,extend(H),dead,g)

check(len(P)-1,1,0,(0,),frozenset(),-2)
assert len(seen)==len(P)==307
assert set(T)=={r for n,r,A,D,e in seen.values() if n==12}
print('verified forced opening escape',len(P),'nodes',len(T),'rows',sorted(counts.items()))
assert classes(64,514)==[514,528] and T[64][48]==T[64][32]==T[64][512]==0
assert T[64][34] and T[64][514]
print('node 290 translation',514^528,'sends',34,'to',34^514^528)
# Flip a split bit that is constrained on its own posterior.
i=297
P[i][7]=str(int(P[i][7])^32)
seen.clear()
try:check(len(P)-1,1,0,(0,),frozenset(),-2)
except AssertionError:print('mutated proof rejected')
else:raise AssertionError('mutated proof accepted')

header=Path('../oriented-contact/E8.obl').read_text().splitlines()[0].replace('SquareE8','Translate')
lines=[header]
for name,x in [('first',514),('second',528),('live',34),('killed',48)]:
    lines.append(f'read {name} = {[(x>>i)&1 for i in range(12)]}')
lines+=['read one = '+str([1]*12),'read translated = other(other(first,second),live)',
        'read wrong = other(translated,killed)','prove force(one,1,wrong,0)']
f=Path('Translate.obl')
f.write_text('\n'.join(lines)+'\n')
def run(p):return subprocess.run([os.environ['B'],'run',p],capture_output=True,text=True)
p=run(f)
assert not p.returncode and json.loads(p.stdout)['payload']['result']['all_satisfied'],p.stderr
with tempfile.TemporaryDirectory() as tmp:
    q=Path(tmp)/'bad.obl'
    q.write_text(f.read_text().replace('translated,killed','translated,live'))
    p=run(q)
    assert p.returncode and 'did not match' in (p.stdout+p.stderr).lower()
print('native translation and mutation checked')
