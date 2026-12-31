"""Independent exact arithmetic for covariance, crossing and effective-word cuts."""
from collections import Counter
from fractions import Fraction as Q
from functools import cache
from itertools import product
import json, os, subprocess
from pathlib import Path

A, D, T = Q(4,147), Q(6,7), Q(16,21)
assert D*D+A==T and 3*T*T==64*A
def residual(u,v):
    # v is the active second moment of the conditional sign mean.
    return 3*((D+A*u)**2 + A*(1-v))**2 - 64*A*(1-v)
def crossing(p,var):
    # Independently evaluate both raw crossing errors and their prior baselines.
    u = 1-2*p
    before = [residual(s*u, u*u) for s in (1,-1)]
    after = [residual(s*u, u*u+4*var) for s in (1,-1)]
    a,b = (x-y for x,y in zip(after,before))
    k = 4*A*(64-6*T+6*A*(1-A)*u*u)
    assert b-a==96*D*A*A*u*var
    assert (a+b)/2==k*var +48*A*A*var*var
    return sum(before)/2, sum(after)/2, b-a, (a+b)/(2*k*p)

@cache
def size(n,h,r):
    if h==0:return 1
    return 1+(2**r//2)*size(n,h-1,r)+((2**n-2**r)*size(n,h-1,r+1) if r<n else 0)
@cache
def layers(n,h):
    c=Counter({0:1})
    table=[c]
    for _ in range(h):
        nextc=Counter()
        for r, count in c.items():
            if r:nextc[r]+=count*(2**r//2)
            if r<n:nextc[r+1]+=count*(2**n-2**r)
        c=nextc
        table.append(c)
    return table
def groups(n,h,k):
    # Pop k times, stopping on refusal. Short transcripts are already exact.
    table=layers(n,h)
    c=Counter()
    for layer in table[:k]: c[1]+=sum(layer.values())
    for r,num in table[k].items():
        c[size(n,h-k,r)]+=num
    assert sum(c.values())==size(n,k,0)
    assert sum(x*y for x,y in c.items())==size(n,h,0)
    return c

def hit(a,b):return (((a&21)<<1 | (a&42)>>1)&b).bit_count()%2
def pop_response(w,k):
    # Actor zero never occurs. A zero in the transcript means first refusal.
    return w[::-1][:k]+((0,) if k>len(w) else ())
def enumerate_tree(n,h):
    # Literal updates on all possible surviving target profiles.
    targets=range(1,2**n)
    masks={a:sum(1<<t for t in targets if hit(a,t)) for a in targets}
    counts=[Counter() for k in range(h+1)]
    def visit(w,support):
        assert support
        for k,row in enumerate(counts):row[pop_response(w,k)]+=1
        if len(w)<h:
            for a in targets:
                tmp=support&masks[a]
                if tmp:
                    moved=0
                    while tmp:
                        bit=tmp&-tmp
                        moved|=1<<((bit.bit_length()-1)^a)
                        tmp-=bit
                    visit(w+(a,),moved)
    visit((),sum(1<<t for t in targets))
    for k,row in enumerate(counts):
        assert Counter(row.values())==groups(n,h,k)
    return len(counts[h])

def cut(n,h,k):
    M=size(n,h,0)
    p=Q(1,M)
    N=size(n,k,0)
    cells=groups(n,h,k)
    area=Q()
    total=Q()
    previous=Q()
    changed=Q()
    signed=Q()
    for c,nc in cells.items():
        var=p*(Q(1,c)-p)
        bef,aft,diff,t=crossing(p,var)
        area+=nc*c*var/p
        total+=nc*c*t
        previous+=nc*c*bef/M
        changed+=nc*c*aft/M
        signed+=nc*c*diff/M
    assert area==N-1
    assert 0<=total-area<=Q(1,182)
    assert 1+M**2*signed/(96*D*A*A*(1-2*p))==N
    assert (total+Q(3,2))//1==N
    return dict(k=k,classes=str(N),width=(N-1).bit_length(),
                area=str(area),newClasses=str(N-(size(n,k-1,0) if k else 1)),
                meanPrior=str(previous),meanAfter=str(changed),meanSignedIncrease=str(signed),
                roundedCountError=str(total-area),histogram={str(c):str(nc) for c,nc in sorted(cells.items())})

def partitions(n):
    def ext(q):
        if len(q)==n:yield q
        else:
            for j in range(max(q)+2):yield from ext(q+[j])
    yield from ext([0])
def tiny():
    checks=0
    for n in range(2,7):
        for weights in [[1]*n,list(range(1,n+1)),[n-1]+[1]*(n-1)]:
            p=[Q(x,sum(weights)) for x in weights]
            for labels in partitions(n):
                masses=[sum(x for x,b in zip(p,labels) if b==a) for a in labels]
                # On the atom indicators C=diag(p)-pp*, C_Z uses the partition.
                # C^+ need not be diagonal. diag(1/p) is a generalized inverse.
                C=[[p[i]*(int(i==j)-p[j]) for j in range(n)] for i in range(n)]
                CZ=[[p[i]*p[j]*(int(labels[i]==labels[j])/masses[i]-1)
                     for j in range(n)] for i in range(n)]
                assert all(not sum(row) for row in CZ)
                assert all(CZ[i][j]==sum(C[i][k]*CZ[k][j]/p[k] for k in range(n))
                             for i,j in product(range(n),repeat=2))
                V=[CZ[i][i] for i in range(n)]
                count=len(set(labels))
                assert 1+sum(x/b for x,b in zip(V,p))==count
                rows=[crossing(b,x) for b,x in zip(p,V)]
                score=1+sum(row[-1] for row in rows)
                assert count<=score<=count+Q(1,182)
                if Q(1,2) not in p:
                    assert 1+sum(r[2]/(96*D*A*A*(1-2*b)*b) for r,b in zip(rows,p))==count
                checks+=1
    return checks

def witness():
    def trace(x,a,b):
        if not hit(a,x) or not hit(b,x^a):return None
        return (x,x^a,x^a^b)
    pairs=[(trace(x,1,4),trace(x,4,1)) for x in range(1,64)]
    assert sum(a is not None for a,b in pairs)==16
    assert all((a is None and b is None) or (a and b and a[-1]==b[-1]) for a,b in pairs)
    paths=pairs[9]
    assert paths==((10,11,15),(10,14,15))
    live=json.loads(subprocess.check_output([os.environ['B'],'run','Cross.obl']))['payload']['result']['values']
    assert live['first']==live['second'] and live['first']['ends']==['p','r']
    assert live['ones']==[1,1] and live['z']==[1,0]
    before,after,signed,s=crossing(Q(1,2),Q(1,4))
    assert not before and after==Q(3888,2401) and not signed and s*2-1==Q(1,728)
    return dict(paths=paths,commonTargets=16,signByPath=[-1,1],classes=[1,2],
                area=[0,1],before=str(before),after=str(after),signedIncrease=str(signed),
                roundedCountError=str(2*s-1))

def panel():
    # One concrete implementation of an individual atom question, with its
    # own charged result wire. Every invocation returns every temporary blank.
    word='x5x538x358y5x853y835y5y'
    records=[[x,y,t] for x,y,t in product([1,2],repeat=3)]
    outputs=[t if x*y!=4 else 3-t for x,y,t in records]
    peak=2
    for token in word:
        for row in records:
            a=row['xy'.index(token)] if token in 'xy' else int(token)
            if hit(a,row[2]):row[2]^=a
        peak=max(peak,len(set(row[2] for row in records)))
    assert peak==4 and [row[-1] for row in records]==outputs
    M=size(6,10,0)
    def ones(b):
        q,r=divmod(M,2**(b+1))
        return q*2**b+max(0,r-2**b)
    zeros=56*M-sum(ones(i) for i in range(56))
    count=109
    return dict(peak=peak,inputs=56,work=54,answer=1,liveSlots=111,
                word=word,controlledProducts=count,turnsExcludingNegations=count*len(word),
                symbolCounts={t:count*word.count(t) for t in '358xy'},
                zeroPositionsInMenu=str(zeros),allAtomTurns=str(count*len(word)*M+2*zeros))
if __name__=='__main__':
    exact=enumerate_tree(4,4)
    small=enumerate_tree(6,3)
    rows=[cut(6,10,k) for k in range(11)]
    assert rows[-1]['classes']=='70964974101017809'
    data=dict(cuts=rows,junction=witness(),directPanel=panel(),
              counts=dict(fourByFour=exact,sixByThree=small,smallPartitions=tiny()))
    Path('data.json').write_text(json.dumps(data,indent=2)+'\n')
    print('Exact pop cuts',[(r['k'],r['classes'],r['width']) for r in rows])
    print('Independent checks',data['counts'],'junction',data['junction'])
