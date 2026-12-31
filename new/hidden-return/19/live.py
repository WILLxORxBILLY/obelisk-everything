from itertools import *
import json,csv
from collections import Counter,defaultdict
from functools import reduce
from operator import xor
def dot(x,y):return (x&y).bit_count()%2
def lin(C,x):return reduce(xor,(c for i,c in enumerate(C) if x>>i&1),0)
B=[36,20,11,4,2,1,128,64,512,256]
D=[32,16,8,52,10,9];F=[1,1,2,4,8,8]
def turn(a,x):return x^a*dot(lin(B,a),x)
g=[140,538,553,708,884]
a=[1020,756,97,836,790,268,880]
A=[96,80,136,308,522,521,68,131,304,651]
def word(L,x):return reduce(lambda y,v:turn(v,y),L,x)
G=[word(g,1<<i) for i in range(10)]
from pathlib import Path
from fractions import Fraction as Q
from math import prod,comb,factorial
def save(name,d):
    Path('data',name+'.json').write_text(json.dumps(d,separators=(',',':'),sort_keys=True)+'\n')
def add(it):return reduce(xor,it,0)
def trace(w,x):
    v=[x]
    for q in w:v.append(turn(q,v[-1]))
    return v
def orbit(x,T):
    v=[x]
    while (x:=lin(T,x))!=v[0]:
        assert x not in v
        v.append(x)
    return v
packet=list(csv.DictReader(open('source/packet.csv')))
X=[int(r['X6']) for r in packet if r['name']=='286']
C=Counter(X)
records=json.load(open('source/descent.json'))['records']
frames=[[1,2,4,8,16,32],[14,13,11,7,16,32]]
def sign(x):return 1-2*dot(51,x)
def split(vals):
    count=defaultdict(lambda:[0,0])
    for x,v in zip(X,vals,strict=True):count[v][dot(51,x)]+=1
    return dict(sorted(count.items()))
def excess(vals):return [p-n for p,n in split(vals).values()]
def loss(vals):return sum(Q(4*p*n,512*(p+n)) for p,n in split(vals).values())
def cyclecheck():
    s=list(map(int,json.load(open('source/words.json'))['trace']))
    assert len(s)==512 and len(packet)==4382
    taps=lambda i,A:sum(s[(i+j)%512]<<k for k,j in enumerate(A))
    assert sorted(taps(i,range(9)) for i in range(512))==list(range(512))
    for r in packet[286:]:
        i=int(r['phase']);x=taps(i,[0,4,2,8,6,10])
        assert int(r['X6'])==X[i]==x and int(r['raw_rank'])==taps(i,range(9))
        assert int(r['Fx'])==lin(F,x) and int(r['four_slide'])==sign(x)
    assert len(C)==64 and not sum(sign(x) for x in X)
    print('8 active names, 512 phases each. Wired X, tag and both transport corrections checked.')
def echo(x,u,mode,z=51):
    W=frames[u];L=a if mode=='A' else g
    x1=word(L,x);y=word(L,63);actor=x1%64 if mode=='S' else x1
    assert word(L[::-1],x1)==x and word(L[::-1],y)==63
    c=dot(lin(B,actor),y)
    assert c==dot(x,15 if mode=='S' else 60)
    lanes=[];raw=0
    for v in W:
        path=trace([v,actor,v,v,actor,v],y)
        assert path[-1]==y
        first,m,last=[int(l!=r) for l,r in zip(path[:3],path[1:])]
        assert first==1 and m==dot(x,v)^c and last==1^(dot(x,v)&m)
        d=path[2]^path[3];raw^=d
        lanes.append(dict(v=v,path=path,flags=[first,m,last],d=d,latch=raw))
    q=raw^63^(x*c)
    assert q==x and dot(lin(B,word(L,z)),q)==dot(x,z)
    return dict(x=x,u=u,mode=mode,launch=trace(L,x),actor=actor,arg=y,c=c,lanes=lanes,raw=raw,q=q,bit=dot(z,q))
def validate():
    cyclecheck()
    assert [word(a,1<<i) for i in range(10)]==A
    R=[lin(G,y) for y in A]
    assert R==[1,2,4,8,16,32,640,256,128,320]
    for z in range(1024):
        assert word(a[::-1],word(a,z))==word(g,word(g,z))==lin(R,lin(R,z))==z
        assert lin(G,lin(A,lin(G,z)))==word(a[::-1],z)
        assert sign(z)==sign(lin(A,z))==sign(lin(G,z))
        assert 8%len(orbit(z,A))==0
    assert sum(lin(G,z)!=lin(A,z) for z in range(1024))==768
    assert sum(sign(x) for x in X if not lin(F,x))==sum(not lin(F,x) for x in X)==28
    assert loss([lin(F,x)==0 for x in X])==Q(114,121)
    cases=[]
    for x in range(64):
        assert lin(G,x)==lin(A,x)==lin(D,x)+64*lin(F,x)
        assert lin(B,lin(D,x))==x
        for u in range(2):
            e=[echo(x,u,k) for k in 'GAS']
            cases.extend(e)
            for i in range(6):
                assert len(set(m['lanes'][i]['flags'][1] for m in e))==1+dot(51,x)
    twins=[]
    for W in frames:
        l=[turn(v,7)^7 for v in W]
        S=add(l);T=add(turn(v,39)^39 for v in l)
        twins.append([S,T,dot(lin(B,S),T)])
    assert turn(32,7)==39 and twins==[[59,58,1],[59,48,0]]
    print('384 unit calls, gate hits, reversal, 768 dirty disagreements, damaged return 28/512 and Origin twins',twins)
    save('live',dict(A=A,G=G,B=B,D=D,F=F,a=a,g=g,X=X,weights=C,twins=twins,frames=frames,calls=cases))
if __name__=='__main__':validate()
