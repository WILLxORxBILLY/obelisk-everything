"""Raw F19 triples and an exact private reference. No geometric assumptions."""
from gate import W, save, Counter,it
def inv(w):return ''.join(c*2 for c in w[::-1])
P='011';Q='110';K='010'
D=P+P
def right(w):return ''.join(str(int(j)+3)for j in w)
S='234123012'*3+right(D)
original=[q+right(inv(q))+S for q in ('',P,Q,K)]
central=D+right(D)
short=['0221001223443223411230012','0013221034432234112301122',
       '0112210344322341123011220','0010012210332100433422310012210']
def step(t,j):
    a,b=t[j:j+2]
    return t[:j]+((2*a-b)%3,a)+t[j+2:]
def run(t,w):
    for i in w:t=step(t,int(i))
    return t
def flip(t):return run(t,central)
def word(w):return ''.join(short[ord(a)-65] for a in w)
def read(t):return int(t[0]!=t[3])
X=(0,1,0,0,1,2);Y=flip(X)
undo='1034'
def crossings(t,w):
    raw=[t]
    for i in w:raw.append(step(raw[-1],int(i)))
    return raw
def distance(a,b):
    s={a}
    for k in range(10):
        if b in s:return k
        s|={step(t,j)for t in s for j in range(5)}
    raise AssertionError
def test():
    assert Y==(1,0,1,2,1,0) and (read(X),read(Y))==(0,1)
    assert run(Y,undo)==X and run(X,undo)==Y
    raw=list(it.product(range(3),repeat=6));counts=Counter()
    for a in raw:
        b=flip(a)
        for i,g in enumerate(short):
            assert run(a,g)==run(a,original[i]) and run(a,g+g)==a
            for l in short[:i]:assert run(a,g+l)==run(b,l+g)
        if a>=b:continue
        offset=(a[0]-a[1]+a[2]-a[3]+a[4]-a[5])%3
        if offset and len(set(a[:3]))>1 and len(set(a[3:]))>1:
            n=max(distance(a,b),distance(b,a));counts[n]+=1
            assert n>=4
    assert counts=={4:48,6:102,8:42}
    assert all(flip(run(t,S))==run(flip(t),S) for t in raw)
    # Exact total cost over all two-branch lifts and all 44 paths.
    lifts=0;traces=[]
    for v in W:
        w=v['w'];s=word(w)
        assert len(s)==212
        for x,err in it.product((X,Y),(0,1)):
            t=run(x,s)
            assert t==(flip(x) if v['p'] else x)
            if err:t=flip(t)
            signal=read(x)^read(t)
            assert signal==v['p']^err
            assert run(t,undo if signal else '')==x
            lifts+=1
        if w in ['ABCDDABC','ABCDDCBA']:
            traces.append(dict(w=w,seed=X,actions=[run(X,word(w[:i]))for i in range(9)],repair=crossings(run(X,s),undo if v['p'] else '')))
    assert sorted(map(len,short))==[25,25,25,31]
    print('F19 all 729 tuples, 192 oriented pairs, return distances',dict(counts),'total cases',lifts)
    save('f19',dict(a=X,b=Y,letters=short,original=original,costs=list(map(len,short)),
          flip=central,restore=undo,limits=dict(counts),examples=traces))
if __name__=='__main__':test()
