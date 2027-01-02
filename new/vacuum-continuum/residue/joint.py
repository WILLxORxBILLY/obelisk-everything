"""Use the same terminal clock on products of free letters and legal hit returns."""
import json,sys
from pathlib import Path
from itertools import product
assert __debug__
raw=json.loads(Path('report.json').read_text())
pins=raw['pins']
series=json.loads(Path('data/joint.json').read_text())
L,H=series[:8],series[8:]
A=[15,14,13,9]
B=[11,9,6,12]
def dot(a,b):return (a&b).bit_count()%2
def mat(M,a):return sum(dot(a,z)<<i for i,z in enumerate(M))
for a,b in product(range(16),repeat=2):
    assert dot(mat(A,a),mat(B,b))==dot(a,b)
def pair(x):
    return tuple(sum(((x>>(2*j+k))&1)<<j for j in range(4)) for k in range(2))
def step(x,y,setting):
    a,b=pair(x);c,d=pair(y)
    if setting==3:
        a,c=mat(A,a),mat(A,c)
        b,d=mat(B,b),mat(B,d)
    reverse=[0,5,3,3][setting]
    other=b^(reverse&(b^d))
    return dot(a^c,other)
letters=pins+[a^b for a,b in zip(pins,pins[1:])]
for x,h in product(range(256),range(15)):
    y=x^letters[h]
    assert sum((step(x,y,j+1)^step(x,y,0))<<j for j in range(3))==series[h]
def encode(w):
    x=p=0
    for c in w:
        y=x^pins[L.index(c)]
        p^=step(x,y,0)
        x=y
    return x,p
def pairword(d):
    u=[0]
    for c in d:u.append(u[-1]^c)
    assert not u[-1]
    u,v=u[:-1],u[1:]
    j=next(i for i,a in enumerate(d) if a)
    assert encode(u)[0]==encode(v)[0]
    b=encode(u)[1]^encode(v)[1]
    u[j],v[j]=v[j],u[j]
    assert encode(u)[0]==encode(v)[0] and encode(u)[1]^encode(v)[1]!=b
    if b:u[j],v[j]=v[j],u[j]
    return u,v
def clock(P,T):
    s=[0]*P
    for i in range(3):s[i*T]=i+1
    return s
def algebra(P,T):
    s=clock(P,T)
    rows=[]
    for r in range(P):
        g=lambda i:1<<s[(i+r)%P]>>1
        rows.append(sum((g(i)^g(i+1))<<(3*i) for i in range(T)))
    def rank(A):
        A=A[:]
        c=0
        while A:
            x=max(A)
            if not x:break
            A=[min(v,v^x) for v in A]
            c+=1
        return c
    return [rank(rows),rank([v|(1<<(3*T)) for v in rows])]
for m in range(2,53):
    t=m-1
    for p in [3*t+1,3*t+2]:
        assert algebra(p,t)==[3*t,3*t+int(p%2 or p==3*t+2)]
for m in [2,3,4,5]:
    for d in product(range(8),repeat=m-1):
        if any(d):
            j=0
            for a in d:j^=a
            pairword(list(d)+[j])
d=[5]+[7]*16+[5]
u,v=pairword(d)
def word(w):return ''.join(str(1+L.index(x)) for x in w)
def responses(w,P):
    s=clock(P,17)
    result=[]
    for r in range(P):
        x=z=0
        for t,c in enumerate(w):
            y=x^pins[L.index(c)]
            z^=step(x,y,s[(r+17-t)%P])
            x=y
        result.append(z)
    return result
print('matched words',word(u),word(v),'gate-coordinate endpoints and parity',encode(u),encode(v))
result={'u':word(u),'v':word(v),'sign':[encode(u)[1],encode(v)[1]],'codes':series,'test':[]}
for p in [52,53]:
    a,b=responses(u,p),responses(v,p)
    assert (a==b)==(p==52)
    print('period',p,'ranks',algebra(p,17),'distinct phases',[i for i in range(p) if a[i]!=b[i]])
    result['test'].append(dict(s=clock(p,17),a=a,b=b))
Path(sys.argv[1]).write_text(json.dumps(result,separators=(',',':'))+'\n')
terminal=json.loads(Path('data/Terminal.json').read_text())['payload']['result']['values']['terminal']
assert terminal==[v for o in result['test'] for pair in zip(o['a'],o['b']) for v in pair]
print('independent equality for all',len(terminal),'native terminal bits')
