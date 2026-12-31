"""Independent finite geometric checks, conditional bridge and native controls."""
from collections import Counter
from route import *
from native import head
import subprocess,os
def closure(A):
    M=set(A);layers=[sorted(M)]
    while True:
        X={x^a for a,x in combinations(M,2) if hit(x,a)}-M
        if not X:return sorted(M),layers
        layers.append(sorted(X));M|=X
def close_words(A):
    D={1:[]}; Q=deque(D)
    while Q:
        x=Q.popleft()
        for a in A:
            y=turn(a,x)
            if y not in D:D[y]=D[x]+[a];Q.append(y)
    return D
def reach(T,A,f):
    D={tuple(sorted(T)):1}; rows=[1]
    for i in range(10):
        C=Counter()
        for S,w in D.items():
            for a in A:
                H=tuple(sorted(z for x in S if (z:=f(x,a)) is not None))
                if H:C[H]+=w
        D=C;rows.append(sum(D.values()))
    return dict(exact=rows,total=sum(rows),bits=(sum(rows)-1).bit_length())
def profile(x,a):
    if hit(a,x):return x^a
def swap(x,a):
    if (x&a).bit_count()==1:
        return x^a
def effect(A,M):
    q={}
    for x in M:
        y=x
        for a in A:
            if not hit(a,y):break
            y^=a
        else:q[x]=y
    return q
def native(A,L):
    # The only installed ports of this fixture are the four path labels.
    names={'p'+str(i):i for i in P}
    h=head('Ten',names)
    for layer,T in enumerate(L):
        if layer==0: continue
        for x in T:
            a,b=next((a,b) for a,b in combinations(sum(L[:layer],[]),2) if a^b==x and hit(a,b))
            h.append(f'p{x} = turn(p{a},p{b})')
    negative=h+['line impossible = line(p2,p8)']
    f=Path('NoPort.obl')
    f.write_text('\n'.join(negative)+'\n')
    v=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True,text=True)
    assert v.returncode and 'generated profiles are not boundary ports' in v.stderr+v.stdout,(v.returncode,v.stderr)
    print('Generated line endpoint rejected, exit',v.returncode)
    for kind,z in [('target',[f'turn(p{a},p{x})' for a in A for x in A]),
                   ('expect',[f'p{turn(a,x)}' for a in A for x in A]),
                   ('undo',[f'turn(p{a},turn(p{a},p{x}))' for a in A for x in A]),
                   ('prior',[f'p{x}' for a in A for x in A])]:
        h.append('case '+kind+' = ['+','.join(z)+']')
    h.append('read silent = other(compare(p1,prior),compare(p1,prior))')
    for k,l in [('target','expect'),('undo','prior')]:
        for p in P:
            h.append(f'prove force(silent,0,other(compare(p{p},{k}),compare(p{p},{l})),0)')
    h.append('refute force(silent,0,other(compare(p1,target),compare(p1,prior)),0)')
    h.append('case meanings = ['+','.join(f'p{i}' for i in A)+']')
    for p in A:h.append(f'read q{p} = compare(p{p},meanings)')
    h.append('prove covers([q1,q3,q5,q8],[q2,q6,q7,q13,q14,q15])')
    h.append('refute covers([q1,q3,q5],[q8])')
    f=Path('Ten.obl')
    f.write_text('\n'.join(h)+'\n')
    j=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']['values']
    for p in A:assert j['q'+str(p)]==[hit(p,x) for x in A]
def audit():
    A,L=closure(P)
    assert A==[1,2,3,5,6,7,8,13,14,15]
    assert L==[[1,3,5,8],[2,6,13],[7,14,15]]
    # Independent complete K5 incidence model in the even subset space.
    labels={0:0};last=0
    for j,a in enumerate(P):
        L0=list(labels)
        for x in L0:labels[x^a]=labels[x]^(3<<j)
    assert len(labels)==len(set(labels.values()))==16
    assert {labels[a] for a in A}==set(x for x in range(32) if x.bit_count()==2)
    assert all(hit(a,x)==(labels[a]&labels[x]).bit_count()%2 for a in labels for x in labels)
    assert all(labels[x^a]==labels[x]^labels[a] for a in labels for x in labels)
    pair=[[x,y,x^y] for x,y in combinations(A,2) if hit(x,y)]
    assert Counter(t for a,b,t in pair)=={p:3 for p in A}
    assert closure((3,5,8))[0]==[3,5,6,8,13,14]
    assert sorted(close_words((3,5,8)))==[1,2,7,15]
    assert sorted(close_words(P))==A
    assert closure(P+(16,32,17))[0]==list(V)
    assert sorted(close_words(P+(16,32,17)))==list(V)
    b=Counter(len(closure(P+(u,v))[0]) for u,v in combinations(range(16,64),2) if u//16!=v//16)
    assert b=={13:3,21:105,36:660}
    counts={}
    for n,T,X in [('tenSix',V,A),('tenTen',A,A),('fullFour',list(range(1,16)),list(range(1,16)))]:
        counts[n]=reach(T,X,profile)
        # High plane silent. Recheck by swaps in the five coordinates.
        if X==A:
            S=A if n=='tenTen' else list(range(1,16))
            assert counts[n]==reach([labels[x] for x in S],[labels[a] for a in A],swap)
    assert [r['total'] for r in counts.values()]==[707398631,702118391,18260843521]
    mismatch=effect([1,2,5,8],V)
    assert not effect([1,2,5,8],A) and set(mismatch.values())=={4,20,36,52}
    for a in [4,8]:
        assert effect([1,a],V)==effect([a,1],V) and effect([1,a],V)
    k=[sum(bool(effect([1,b,a],V)) for a in A) for b in (2,8)]
    assert k==[9,10]
    native(A,L)
    data=dict(layers=L,labels=labels,counts=counts,pairs=pair,extensionHistogram=b,
              mismatch=mismatch,legalChildren=k)
    Path('ten.json').write_text(json.dumps(data,indent=2)+'\n')
    print('Closure',L,'extension census',dict(b),'totals', [r['total'] for r in counts.values()])
if __name__=='__main__':audit()
