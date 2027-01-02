"""All six contexts, shared moving frame with exact signed rewind."""
from stock import *
A=[22,41,73,134,97,146,148,104]
S=[26,120,98,99,24,123,121,96,25]
pan={a^b for a in span([1,2,6,33])if not q(A,a)for b in span([9,18,97,134])if not q(A,b)}
assert len(pan)==36 and pan.isdisjoint(S)
Tree,dep=closure(A)
R=list(Tree)
L=R[:8]
T={i:[j^(i*dot(A,i,j)) for j in range(256)]for i in R}
def vis(s):
    z=[a in pan for a in s]
    return sum(int(all(z[i:i+3]))<<(i//3) for i in [0,3,6])+sum(int(all(z[i::3]))<<(i+3)for i in range(3))
def act(s,a):return tuple(T[a][j] for j in s)
def scan(w):
    s=tuple(S);sign=[0]*9;frames=[]
    for a in [0]+w:
        if a:
            for j,t in enumerate(s):
                if dot(A,abs(a),t):sign[j]^=eta(A,abs(a),t)^(a<0)
            s=act(s,abs(a))
        frames.append([a,list(s),sign[:],vis(s)])
    return frames
def reset(w):
    for x in L:
        s=x;z=0
        for a in w:
            if dot(A,abs(a),s):
                z^=eta(A,abs(a),s)^(a<0);s^=abs(a)
        if (s,z)!=(x,0):return False
    return True
def meet(bank,h):
    # Endpoints are full grade maps, ignoring signs. Join a forward and reversed prefix.
    layer={(tuple(L),0):()};sizes=[]
    for _ in range(h):
        new={}
        for (cols,m),w in layer.items():
            s=reduce(act,w,S)
            for a in bank:
                k=act(cols,a),m|vis(act(s,a))
                new.setdefault(k,w+(a,))
        layer=new;sizes.append(len(layer))
    for (c,m),w in layer.items():
        if not m:continue
        for n in range(64):
            if n|m==63 and (c,n) in layer:return sizes,list(w+layer[c,n][::-1])
    return sizes,[]
def banks():
    B={frozenset(L)}
    for _ in range(3):
        yield sorted([sorted(b)for b in B])
        B={b|{x^y}for b in B for x,y in it.combinations(b,2)if x^y not in b and dot(A,x,y)}
def report():
    paths=[vis(act(act(S,a),b))for a in R for b in R]
    assert not any(vis(act(S,a)) for a in R) and max(map(int.bit_count,paths))==4
    assert [sum(m>>i&1 for m in paths)for i in range(6)]==[72]*6
    tables=[]
    for k,B in enumerate(banks()):
        h=(12 if k==0 else 10-2*k)//2
        results=[meet(b,h) for b in B]
        assert not any(w for _,w in results)
        tables.append([k,len(B),h,sum(x[-1] for x,w in results)])
    data=[]
    for h in range(5,8):
        sizes,w=meet(L,h);data.append(sizes)
        if w:break
    assert w
    bare=next([a*(-1)**(m>>i&1)for i,a in enumerate(w)]for m in range(1<<len(w))
              if reset([a*(-1)**(m>>i&1)for i,a in enumerate(w)]))
    intermediate=[]
    for w in [[1,16,68,1,8,16,8,1,68,16],[4,42,16,16,64,64,42,4]]:
        intermediate.append(next([a*(-1)**(m>>i&1)for i,a in enumerate(w)]for m in range(1<<len(w))
              if reset([a*(-1)**(m>>i&1)for i,a in enumerate(w)])))
    paid=[8,78,68,-68,-78,-8]
    for seq in [paid,bare]+intermediate:
        assert reset(seq) and reduce(int.__or__,[v[-1] for v in scan(seq)])==63
    assert not reset(list(map(abs,paid)))
    return dict(grid=S,local=sorted(pan),counts=[paths.count(i)for i in range(64)],
                bounds=tables,middle=list(map(scan,intermediate)),bareLayers=data,paid=scan(paid),bare=scan(bare))
if __name__=='__main__':print(json.dumps(report(),separators=(',',':')))
