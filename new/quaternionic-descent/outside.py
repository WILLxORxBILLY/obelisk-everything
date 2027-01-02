"""Price advance disclosure of the late question for the 39-press experiment."""
from bank import here,V,axes,q,B,span
from occurrence import rpc
from finite_cut import questions,bit,query
from itertools import combinations, product
from collections import Counter
import json,re,subprocess,sys
assert __debug__
points=tuple(x for x in V if x and not q(x))
assert questions==list(product([0,1],points))

def basis(X):
    covered={0}
    a=[]
    for x in sorted(X):
        if x not in covered:
            a.append(x)
            covered.update([x^y for y in covered])
    return a

def partition(X,d):
    # Find a partition into nonzero parts of d-dimensional subspaces.
    pool={(0,)}
    for _ in range(d):
        pool={tuple(sorted(set(s)|{x^v for v in s})) for s in pool for x in X
              if x>max(s) and all(x^v in X for v in s)}
    masks={sum(1<<x for x in p[1:]):p[1:] for p in pool}
    def search(left):
        if not left:return []
        first=left&-left
        for m in sorted(masks):
            if m&first and m&left==m:
                suffix=search(left^m)
                if suffix is not None:return [masks[m]]+suffix
    return search(sum(1<<x for x in X))

def panels():
    # The rank-six panels are full inverse images of a two-space spread
    # under the projection onto the low four input coordinates.
    four=partition(set(points),4)
    two=[v for X in four for v in partition(set(X),2)]
    six=[tuple(x for x in points if x%16==0 or x%16 in Y)
         for Y in partition(set(range(1,16)),2)]
    return {2:two,4:four,6:six,8:[points]}

def make(X):
    top=(here/'native-bank.obl').read_text().split('read b1 =')[0]
    code=[f'read h{x} = compare(g{x}, bank)' for x in points]
    code.append('read identity = '+str(list(V)))
    for d in [2,4,6,8]:
        for P in X[d]:
            bs=basis(P)
            cols='['+', '.join(f'h{x}' for x in bs)+']'
            code.append(f'prove derive({cols}, h{P[-1]})')
            if d==8:
                code.append(f'prove covers({cols}, identity)')
                for x in bs:
                    sub='['+', '.join(f'h{y}' for y in bs if y!=x)+']'
                    code.append(f'refute covers({sub}, identity)')
    return top+'\n'.join(code)+'\n'

def caps():
    # Every six-space is the annihilator of one of 10,795 two-spaces.
    masks={x:sum(1<<y for y in points if not B(x,y)) for x in V}
    kinds=Counter()
    for x,y in combinations(range(1,256),2):
        if x^y<=y:continue
        s=sum(not q(z) for z in (x,y,x^y))
        n=(masks[x]&masks[y]).bit_count()
        assert n==27+4*s
        kinds[n]+=1
    assert sum(kinds.values())==10795
    assert all(sum((-1)**(q(t)^B(t,u)) for t in V)==16*(-1)**q(u) for u in V)
    # The nine-set impossibility after replacing each pure rank-six
    # union by its upper bound. Mixed pairs include both slot orders.
    bound=[0,39,69,99,127,135]
    m=[0,1,3,7,15,23]
    mixed=[(m[i],m[6-i]) for i in range(1,6)]
    states={(0,0)}
    for a in range(10):
        for i in range(10-a):
            j=9-a-i
            assert all(x+bound[min(5,i)]<135 or y+bound[min(5,j)]<135 for x,y in states)
        states={(u+x,v+y) for u,v in states for x,y in mixed}
    print('rank-six sizes',sorted(kinds.items()),'nine-class obstruction verified')

def check(exe):
    X=panels()
    path=here/'outside.obl'
    assert make(X)==path.read_text()
    full=here/'packed.obl'
    tokens={v['token'] for v in json.loads(subprocess.check_output([exe,'dict']))['payload']['result']['entries']}
    assert len(tokens)==32 and tokens<=set(re.findall('[a-z_]+',re.sub('#.*','',full.read_text())))
    first=rpc(exe,full)
    assert len(first['judgments'])==36
    assert first['values']['ab']['coord']==3
    data=rpc(exe,path)
    assert len(data['judgments'])==69
    col={x:data['values'][f'h{x}'] for x in points}
    assert all(col[x]==[B(x,t) for t in V] for x in points)
    for s,x in questions:
        ticket=query((s,x))
        assert ticket['mask'] and all(bit(t<<(8*s),(s,x))==col[x][t] for t in V)
    for d,L in X.items():
        assert len(L)=={2:45,4:9,6:5,8:1}[d]
        assert set().union(*map(set,L))==set(points)
        for P in L:
            a=basis(P)
            assert len(a)<=d
            fibers={}
            for t in V:
                key=tuple(col[x][t] for x in a)
                answers=tuple(col[x][t] for x in P)
                assert answers==fibers.setdefault(key,answers)
            assert len(fibers)==2**len(a)
        print('forward qubits',d//2,'advance values',2*len(L),'panel sizes',sorted(Counter(map(len,L)).items()))
    caps()
    print('32 words, 36 packed + 69 outside judgments, all 270 late questions verified')
if __name__=='__main__':check(sys.argv[1])
