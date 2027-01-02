"""Check the predictive quotient, memory bounds and readout collisions."""
from dynamics import *
def local(x,u,v):return (x^u,B(x^v,x)*(x^v),u)
def emit(X,d):
    a,b=step(gram(X),d)
    return tuple((x,X[a]if i==b else 0,X[b]if i==a else 0)for i,x in enumerate(X))
def orbit(w):
    for _ in range(6):
        yield w[0]
        w=local(*w)
def check():
    dist=Counter();pair=Counter();seen=set()
    for x in range(256):
        for y in range(256):
            tag=('zero'if x==y==0 else 'first'if not y else 'second'if not x else 'same'if x==y else 'positive'if B(x,y)else 'orthogonal')
            pair[tag]+=1
            if not x or (y and not B(x,y)):continue
            for w in [(x,0,0)] if not y else [(x,y,0),(x,0,y)]:
                z=w
                for _ in range(6):z=local(*z)
                assert z==w
                init=tuple(orbit(w))[:3]
                assert init not in seen
                seen.add(init);dist[x]+=1
    assert len(seen)==65535 and set(dist.values())=={257}
    assert sum(i>=32640 for i in pair.values())==1 and sum(pair.values())==65536
    print('Distinct three-grade observation windows',len(seen),'per nonzero grade',list(set(dist.values())))
    print('Ordered pair orbits',sorted(pair.items()))
    # Every common scalar recurrence of degree <= 5.
    def laws(windows):
        a=[]
        for m in range(1,64):
            if all(not xor(S[(i+k)%6]for i in range(6)if m>>i&1)for S in windows for k in range(6)):a.append(m)
        return a
    def xor(items):
        ans=0
        for t in items:ans^=t
        return ans
    assert B(1,2)
    streams=[tuple(orbit(w))for w in [(1,2,0),(1,0,2),(1,0,0)]]
    assert laws(streams)==[63] and min(laws(streams[:2]))==21
    for start in seen:
        x,a,b=start
        y=a^x if x!=a else b^x
        s=tuple(orbit((x,y,0)if x!=a else (x,0,y)))
        assert xor(s)==0
    print('First active recurrence 10101, all-stream recurrence 111111')
    checks=0;sample={}
    for c in PREP:
        X=prepare(c)
        for t in range(6):
            for d in (1,-1):
                F=emit(X,d)
                Z=turn(X,*step(gram(X),d))
                assert emit(Z,d)==tuple(local(*w)for w in F)
                assert tuple((x,x^y,x^z)for x,y,z in zip(X,Z,turn(X,*step(gram(X),-d))))==F
                for p in permutations(range(6)):
                    Y=tuple(X[i]for i in p)
                    assert tuple(local(*w)for w in emit(Y,d))==emit(turn(Y,*step(gram(Y),d)),d)
                    checks+=1
                if t==0:sample[c+str(d)]=[dict(code=w,stream=list(orbit(w)))for w in F]
            X=turn(X,*step(gram(X),1))
    print('Local commutation checks',checks)
    save('factor',dict(distinct=len(seen),pairs=pair,perGrade=dist[1],checks=checks,sample=sample))
if __name__=='__main__':check()
