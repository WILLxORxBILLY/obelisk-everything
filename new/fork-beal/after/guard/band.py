"""All-field band obstruction, exact Boolean networks and triangular reversals."""
import sys,json,itertools as it
from pathlib import Path
from math import comb
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'factor'))
from control import scan,rank
from examples import Bank,sizes

def edges(d):
    S=set()
    for x,y in it.product(range(d),repeat=2):
        for a,b in [(x+2*y,y),(x,y+2*x),(x+2*y+1,y),(x,y+2*x+1)]:
            u,v=x*d+y,(a%d)*d+b%d
            if u!=v:S.add((min(u,v),max(u,v)))
    return sorted(S)

def cost(n,u):
    k=(u-1).bit_length()
    F=2*(1<<k)-k-2
    A=3*u+11*F+k+1+3
    T=4*u+12*F+(k+1)+3*(u//2).bit_count()+4
    return dict(n=n,u=u,F=F,upper=2*F+k+1,**sizes(n+1,A,T))

def circuit(n,S):
    B=Bank(n+1)
    u=len(S)
    k=(u-1).bit_length()
    w=[[B.xor(i,j)] for i,j in S]+[[B.n] for _ in range((1<<k)-u)]
    while len(w)>1:
        t=[]
        for a,b in zip(w[::2],w[1::2]):
            v=[]
            carry=B.n
            for x,y in zip(a,b):
                p=B.xor(x,y)
                v.append(B.xor(p,carry))
                carry=B.xor(B.gate(x,y),B.gate(p,carry))
            t.append(v+[carry])
        w=t
    e=B.n+1
    for i,x in enumerate(w[0]):
        e=(B.either if (u//2)>>i&1 else B.gate)(B.gate(x),e)
    out=B.xor(e,n)
    z=cost(n,u)
    assert sum(len(op)==2 for op in B.ops)==z['A'] and len(B.ops)==z['A']+z['T']
    return B,out

def trial(name,n,S,words):
    B,e=circuit(n,S)
    cases=[]
    scores=[]
    for w in words:
        C=sum(w[i]^w[j] for i,j in S)
        b=int(C<=len(S)//2)^w[n]
        assert scan(B,e,w)==b
        cases.append((w,b))
        scores.append(C)
    checks=cases if len(cases)<70 else cases[:4]+cases[-4:]
    z=B.encode(e,checks)
    c=cost(n,len(S))
    assert all(v==z[k] for k,v in c.items() if k in z)
    print(name,'N H L c upper',*[c[k] for k in ('N','H','L','c','upper')],len(cases),'tested',sum(b for w,b in cases),'pass')
    return dict(edges=S,source=z,sizes=c,scores=scores,passes=''.join(str(b) for _,b in cases))

def triangle(m):
    S=[(i,j) for l in range(m) for i,j in [(l,m+l),(l,2*m+l),(m+l,3*m+l),(4*m+l,5*m+l)]]
    words=list(it.product(range(2),repeat=m))
    rows=[a+b+(0,)*m+(1,)*m+(0,)*m+(1,)*m+(0,) for a in words for b in words]
    v=trial('grid',6*m,S,rows)
    side=1<<m
    mat=[v['passes'][i*side:(i+1)*side] for i in range(side)]
    assert all(int(mat[i][j])==int((i&j)==i) for i in range(side) for j in range(side))
    for s in range(1<<side):
        R=[int(mat[i],2) for i in range(side) if s>>i&1]
        assert rank(R)==s.bit_count()
    v['matrix']=mat
    # Mark every pair irrespective of order. Rank one covers every diagonal with false positives.
    assert rank([(1<<side)-1]*side)==1
    print('grid rank',side,'all',1<<side,'row choices. All-ones reversal false entries',side**2-3**m)
    return v

def scales():
    out=[]
    for d in [3,4,6,8,12,16,24,32,48,64,96,128,192,256]:
        n=d*d
        S=edges(d)
        side=set(range(n//2))
        cross=[(x,y) for x,y in S if (x in side)!=(y in side)]
        adj=[{i} for i in range(n)]
        for x,y in S:
            adj[x].add(y)
            adj[y].add(x)
        block=set()
        picked=[]
        for x,y in cross:
            if x in block or y in block:continue
            block.update(adj[x]|adj[y])
            picked.append((x,y))
        assert max(map(len,adj))<=9
        nodes={z for edge in picked for z in edge}
        assert sum(x in nodes and y in nodes for x,y in S)==len(picked)
        out.append(dict(d=d,cross=len(cross),matching=len(picked),**cost(n,len(S))))
    return out

def run():
    t=trial('torus',9,edges(3),it.product(range(2),repeat=10))
    assert t['passes'].count('1')==512
    g=triangle(3)
    tab=[]
    for m in range(1,21):
        for w in sorted({0,m//16}):
            exact=sum(comb(m,j)*2**(m-j)*sum(comb(j,i) for i in range(w+1)) for j in range(m+1))
            assert exact==sum(comb(m,i)*3**(m-i) for i in range(w+1))
            tab.append(dict(m=m,w=w,numerator=exact,denominator=4**m))
    return dict(torus=t,grid=g,scales=scales(),bounds=tab)
if __name__=='__main__':
    p=root/'band.json'
    s=json.dumps(run(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
    print('PASS')
