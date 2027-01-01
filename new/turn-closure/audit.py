"""Checks independent of construction order, including text parsing and inverses."""
import re,ast
from gates import *
def inverse(log):
    d={};m=len(log)
    for i,(_,_,_,v) in enumerate(log):
        r=1<<i
        while v.bit_length() in d:
            w,u=d[v.bit_length()];v^=w;r^=u
        assert v
        d[v.bit_length()]=v,r
    inv=[]
    for i in range(m):
        q=0
        for j in range(1,m+1):
            v,r=d[j]
            q|=(((r>>i)^(v&q).bit_count())&1)<<(j-1)
        assert [k for k,t in enumerate(log) if (t[3]&q).bit_count()%2]==[i]
        inv.append(q)
    return inv

def check():
    total=0;count=0
    for n in (1,2,3,4,5):
        t=1<<len(pairs(n));allM=[table(n,i) for i in range(t)]
        for i,G in enumerate(allM):
            for y in range(1,1<<n):
                C=selector(G,y);log=[];r=C.evaluate(G,log)
                assert r==y and C.calls==len(pairs(n))==rank([w[-1] for w in log])
                count+=1
                if n<=4:
                    assert C.blocks(allM)==[y*(j==i) for j in range(t)]
                    total+=t
        for seed in range(4):
            F=[((j*j*(3+seed)+7*j+seed)^(j>>(seed+1)))% (1<<n) for j in range(t)]
            W=truth(n,F)
            assert W.blocks(allM)==F
        print('through n',n,'selectors',count,'direct pairs',total,'map gate count (last test)',W.calls)
    o={}
    for name,M in {**banks(),'Zero':table(5,0),'Rad':table(5,1)}.items():
        y={'Rad':4,'Zero':1}.get(name,7)
        C=selector(M,y);log=[]
        assert C.evaluate(M,log)==y
        inv=inverse(log)
        for i,e in enumerate(inv):
            t=[]
            assert C.evaluate(table(len(M),mask(M)^e),t)==0
            assert log[:i]==t[:i] and log[i][2]!=t[i][2]
        o[name]=dict(table=M,target=y,rows=C.rows,out=C.out,log=log,inverse=inv)
    print('inverses and first divergence',sum(len(w['log']) for w in o.values()))
    save_data('gates',o)

def independent():
    # Independent nested loops over literal port lists. No call to B, T or selector.
    a=json.load(open('data/atlas.json'))
    L=json.load(open('data/native.json'))
    for name,obs in L.items():
        s=Path('native',name+'.obl').read_text()
        import hashlib
        assert hashlib.sha256(s.encode()).hexdigest()==obs['source']
        if name=='Mix':continue
        M=ast.literal_eval(s.splitlines()[2].split('=')[1])
        v={'p'+str(i):{i}for i in range(len(M))}
        def val(x):
            if x in v:return v[x]
            m=re.fullmatch(r'(other|turn)\((.*),(\w+)\)',x)
            l,r=val(m[2]),val(m[3])
            return l^r if m[1]=='other' or prod(l,r) else r
        def prod(x,y):return sum(M[i][j] for i in x for j in y)%2
        for x,y in re.findall(r'^(x\d+) = (.*)$',s,re.M):v[x]=val(y)
        answers=[prod(v[x],v[y]) for x,y in re.findall(r'compare\((x\d+),(p\d+)\)',s)]
        expect=[int(x)for x in re.findall(r',([01])\)$',s,re.M)]
        assert expect==answers and len(expect)==len(M)
    print('independent parsed circuits',len(L)-1)
    for n in [6,8]:
        d=a['R'+str(n)]
        W={(i,j):w for i,A in zip(d['rows'],d['words']) for j,w in zip(d['cols'],A)}
        for (i,j),w in W.items():
            def z(k,h,u):
                b=sum(1 for x in range(n) if h>>x&1 and d[k][x]>>u&1)
                return h^((b%2)<<u)
            def step(p,u):return z('g',p[0],u),z('h',p[1],u)
            # Every edge is length one, every declared word attains its lower bound.
            assert reduce(step,w,(1,1))==(i,j)
            for u in range(n):
                assert abs(len(W[step((i,j),u)])-len(w))<=1
        print('independent distances and closed successors',n,len(W),len(W)*n)
if __name__=='__main__':
    check();independent()
