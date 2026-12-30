"""Independent checks of single-link ambiguity, replay, braid and modular witnesses."""
from itertools import product
from pathlib import Path
from pairs import B,turn

def seed(i,j,p,s):
    return 0 if i==j else p if B(i,j) else s

def init(names,p=3,s=2):
    return [[seed(i,j,p,s) for j in names] for i in names]

def apply(h,a,t,sign=1):
    c = [v[:] for v in h]
    for i in range(len(h)):
        if i!=t:
            c[i][t] += sign*h[i][a]*h[a][t]
            c[t][i] -= sign*h[t][a]*h[a][i]
    return c

def swap(h,i):
    c = apply(h,i,i+1)
    c[i],c[i+1] = c[i+1],c[i]
    for row in c:
        row[i],row[i+1] = row[i+1],row[i]
    return c

def braid(h,route):
    for i in route:
        h = swap(h,i)
    return h

def trace(N,start,word,p,s=2):
    bank = list(range(1,1<<N))
    h = init(bank+[start],p,s)
    x = start
    for i in word:
        assert B(x,i)
        g = apply(h,i-1,len(bank))
        assert apply(g,i-1,len(bank),-1) == h
        h,x = g,x^i
        for j in bank:
            assert (h[j-1][-1]&1) == B(x,j) == (h[-1][j-1]&1)
    return h

def col(h):
    return tuple(r[-1] for r in h[:-1])

def effect(word):
    out = []
    for start in range(16):
        x = start
        for i in word:
            if not B(x,i):
                break
            x ^= i
        else:
            out.append((start,x))
    return out

def check():
    bank = range(1,16)
    for p in (1,3):
        for a,b,c in product(bank,repeat=3):
            h = init([a,b,c],p)
            assert braid(h,[0,1,0]) == braid(h,[1,0,1])
            if len({a,b,c})==3:
                k = h[0][1]
                u,v = h[2][:2]
                for _ in range(12):
                    h = swap(h,0)
                    assert h[1][0]==k==h[0][1]
                    u,v = k*u+v,u
                    assert [u,v]==h[2][:2] and u>v and abs(h[0][2])<u
        assert trace(4,10,[1,4],p,0)==trace(4,10,[4,1],p,0)
        for x,a in product(bank,repeat=2):
            if B(x,a):
                l,r = trace(4,x,[a],p),trace(4,a,[x],p)
                assert (col(l)==col(r))==(p==1)
                assert l[-1]!=r[-1]
    print('6750 braid triples, 5460 spectator tests through 12 crossings, 240 first-hit swaps')
    for line in Path('evidence/unit.txt').read_text().splitlines():
        if not line.startswith('witness'): continue
        _,x,mode,k,a,b = line.split()
        w,v = (tuple(int(i,16) for i in z) for z in (a,b))
        assert len(w)==len(v)==8 and w!=v and effect(w)==effect(v)==[(1,int(x))]
        l,r = trace(4,1,w,1),trace(4,1,v,1)
        def read(h,bits):
            t = col(h) + (tuple(h[-1][:-1]) if mode=='joint' else ())
            return tuple(i % (1<<bits) for i in t)
        assert read(l,int(k))==read(r,int(k))
        assert read(l,int(k)+1)!=read(r,int(k)+1)
        print('verified',line)
if __name__=='__main__':
    check()
