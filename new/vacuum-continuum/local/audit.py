"""Independent time and arena checks. All counts are integers."""
import sys,json
from pathlib import Path
from itertools import combinations
from functools import cache
from collections import Counter
assert __debug__
G=json.loads(Path('data/graph.json').read_text())
for x,ys in enumerate(G):
    assert ys==[x^(3<<i) for i in range(7) if (x>>i)&3 in (1,2)]
def rank(rows):
    basis={}
    for x in rows:
        while x:
            k=x.bit_length()
            if k not in basis:
                basis[k]=x
                break
            x^=basis[k]
    return len(basis)
def sweep(T,f,r,K):
    # Tape entries are symbolic linear forms. Never use binomial expansion here.
    tap=[i for i in range(f.bit_length()) if f>>i&1]
    tape=[1<<t for t in range(T)]+[0]*(r+1)
    rows=[]
    for _ in range(K):
        nxt=[0]*len(tape)
        for t in range(len(tape)):
            for i in tap:
                if t>=i:nxt[t]^=tape[t-i]
        tape=nxt
        rows.append(tape[-1])
    return rows
def formula(T,d,h,K):
    return sum(min(K,(T+r)//d) for r in range(min(h+1,d)))
cases=0
for T in range(1,12):
    for f in range(2,128):
        d=((f>>1)&-(f>>1)).bit_length()
        rows=[]
        for r in range(d+2):
            rows.append(sweep(T,f,r,T))
            for K in range(T+1):
                if r>=d and K<T and (f>>1).bit_count()>1:continue
                assert rank(x for l in rows for x in l[:K])==formula(T,d,r,K)
                cases+=1
assert rank(sweep(2,11,0,1)+sweep(2,11,1,1))==2
print('symbolic filter checks',cases,'finite-cap tail exception reproduced')
@cache
def dest(x,t):
    if t==0:return {x}
    return {y for z in G[x] for y in dest(z,t-1)}
def count(times,m):
    a={85:1}
    prev=0
    for t in sorted(times)+[m]:
        b=Counter()
        for x,n in a.items():
            for y in dest(x,t-prev):b[y]+=n
        a=b
        prev=t
    return a[85]
def times(T,d,h,K):
    return sorted({T+1+r-d*k for r in range(h+1) for k in range(1,K+1) if 0<T+1+r-d*k<=T})
def arena(m):
    p=[(85,)]
    for _ in range(m):p=[w+(y,) for w in p for y in G[w[-1]]]
    return [w for w in p if w[-1]==85]
for m in [2,4,6]:
    paths=arena(m)
    for mask in range(1<<(m-1)):
        t=[i for i in range(1,m) if mask>>(i-1)&1]
        assert count(t,m)==len({tuple(w[i] for i in t) for w in paths})
    print(m,'hits exhaustive anchor subsets',1<<(m-1),'returns',len(paths))
T=17
table=[]
for d in range(1,9):
    block=[]
    for h in range(d):
        row=[]
        for k in range(T+1):
            t=times(T,d,h,k)
            assert len(t)==formula(T,d,h,k)
            q=count(t,T+1)
            row.append([len(t),q,(q-1).bit_length()])
        block.append(row)
    table.append(block)
    print('delay',d,'unlimited by h',[r[-1][1] for r in block])
    assert block[-1][-1][1]==207251920759
# Two independent clocks, reverse evaluation by direct sweeps and legal collision builder.
H=[3<<i for i in range(7)]
def edges(v):return [((v&e).bit_count()&1) for e in H]
def q(v):return v.bit_count()%4 in [1,2]
vs=[v for v in range(1,256) if q(v) and q(v^1)]
def code(bank):return [sum(b<<i for i,b in enumerate(bits)) for bits in zip(*(edges(v) for v in bank))]
menus=[a for a in combinations(vs,3) if len(set(code(a)))==7]
bank=(5,17,118)
assert len(menus)==576 and bank in menus
labels=code(bank)
print('positive one-turn candidates',len(vs),'separating triples',len(menus))
def witness(mask,i,j):
    spare=next(h for h in H if h&(i|j)==0)
    p=[85]
    w=[85]
    last=0
    for t in range(T+1):
        nxt=(mask>>t)&1
        a,b=(i,j) if nxt!=last else (spare,spare)
        p.append(p[-1]^a)
        w.append(w[-1]^b)
        assert p[-1] in G[p[-2]] and w[-1] in G[w[-2]]
        assert p[-1]^w[-1]==(i^j)*nxt
        last=nxt
    assert p[-1]==w[-1]==85
    return [p,w]
def output(w):
    s=w[1:]
    out=[]
    for _ in range(T):
        s=[s[0]]+[x^y for x,y in zip(s,s[1:])]
        out.extend((s[-1]&v).bit_count()%2 ^ ((s[-1].bit_count()*v.bit_count())%2) for v in bank)
    return out
rows=sweep(T,3,0,T)
assert rank(rows)==T
proofs=[]
for t in range(T):
    # Each independent mask hits one pass only.
    mask=next(x for x in range(1,1<<T) if all((x&y).bit_count()%2==(a==t) for a,y in enumerate(rows)))
    for i,j in combinations(H,2):
        a,b=witness(mask,i,j)
        u,v=output(a),output(b)
        assert [k for k in range(T) if u[k*3:k*3+3]!=v[k*3:k*3+3]]==[t]
    for bit in range(3):
        i,j=next((i,j) for i,j in combinations(range(7),2) if labels[i]^labels[j]==1<<bit)
        a,b=witness(mask,H[i],H[j])
        u,v=output(a),output(b)
        assert [k for k in range(3*T) if u[k]!=v[k]]==[3*t+bit]
        proofs.append(dict(edge=[i+1,j+1],a=a,b=b,u=u,v=v))
print('legal inverse-column attacks',T*21,'one-bit witnesses',len(proofs))
# Independent decoding on every attack, by Pascal inversion over F2
def decode(w):
    y=output(w)
    y=[sum(b<<idx for idx,b in enumerate(y[i:i+3])) for i in range(0,len(y),3)]
    y=[0]+y # transform of endpoint-relative spatial labels
    rev=[0]*(T+1)
    for k in range(1,T+1):
        for j in range(1,k+1):
            if j&k==j:rev[k]^=y[j]
    x=[85]
    for l,r in zip(rev,rev[1:]):x.append(x[-1]^H[labels.index(l^r)])
    return [85]+x[::-1]
for pair in proofs:
    for name in ['a','b']:assert decode(pair[name])==pair[name]
Path(sys.argv[1]).write_text(json.dumps(dict(table=table,codes=labels,witnesses=proofs),separators=(',',':'))+'\n')
