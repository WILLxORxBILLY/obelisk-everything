"""Checks of the square reduction and local progress, independent of any physical issuer."""
from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations, permutations,product as times
import sys, math, json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'next'))
from guards import bank,pair,save,trace,add
B=pair(8)
ring=(7,39,103,71)
def cross(P,Q):
    return ''.join(str(B[i][j])for i in P for j in Q)
def span(s):
    w={0}
    for i in s:w|={i^j for j in w}
    return w
def positive(s):
    while True:
        t=s|{i^j for i,j in combinations(s,2)if B[i][j]}
        if s==t:return t
        s=t
def parents(S,a):
    return sorted((x,x^a)for x in S if x<x^a and x^a in S and B[x][a])
def modes(S,a,v):
    return [(P,Q,cross(P,Q),len(span(P+Q))) for P,Q in times(parents(S,a),parents(S,v))]
def stars(x,a,v,t):
    assert B[x][a] and B[x][v] and not B[a][v] and B[t][a] and not B[t][v]
    j=t if B[x][t] else t^a
    h=x^j
    return tuple(sorted((t,t^a,h,h^v)))
def main():
    x,a,v,t=7,32,64,3
    F=stars(x,a,v,t);W=span(F)
    assert F==(3,4,35,68) and len(W)==16
    assert all(B[i][j] for i,j in combinations(F,2))
    S=positive({x,a,v,t})
    assert S==set(F)|{i^j for i,j in combinations(F,2)}
    tests=0
    for X,A,V,T in permutations(sorted(W-{0}),4):
        if not(B[X][A] and B[X][V] and not B[A][V] and B[T][A] and not B[T][V]):continue
        tests+=1
        chart=stars(X,A,V,T)
        C=positive({X,A,V,T})
        assert len(C)==10 and len(span(chart))==16 and all(B[i][j]for i,j in combinations(chart,2))
        for u,w in times((T,T^A),(X,X^A,X^V,X^A^V)):
            assert stars(w,A,V,u)==chart
        L=modes(C,A,V)
        assert len(L)==9 and Counter(('one' if m=='1111'else 'zero' if m=='0000'else str(k))for _,_,m,k in L)=={'one':1,'8':4,'16':4}
        assert [tuple(sorted(p+q))for p,q,m,k in L if m=='1111']==[chart]
    assert tests==1440
    print('Four-space bases',tests,'orientation checks',tests*8,'roots',sorted(S),'star',F)
    print('Same actors, parent pairs',modes(S,a,v))
    print('Extra XOR parents',[(p,q,m)for p,q,m,k in modes(W,a,v)if m=='0000'])
    # Price of a separating witness in the full ambient bank.
    for n in [6,8]:
        _,E,U=bank(n)
        for roster in E,U:
            if n==6:continue
            for u in (3,35):
                if u==35:assert trace(8,roster,x,x^a,u)[0]==v
            for i in range(4):
                l,r,z=[ring[(i+j)%4]for j in range(3)]
                assert [p for p in roster if B[p][l] and B[p][r] and all(B[u][l^r^p]for u in (3,35))]==[r^z]
    for n,vv in [(6,16),(8,64)]:
        b=pair(n)
        assert b[x][vv] and not b[vv][a]
        ts=[u for u in range(1<<n)if b[a][u] and not b[vv][u]]
        print('rank',n,'ambient oriented witnesses',len(ts),'available t=3',3 in ts)
        assert len(ts)==1<<(n-2)
    data={'S':sorted(S),'W':sorted(W),'F':F,'pairs':modes(W,a,v),'table':{i: [B[i][j]for j in sorted(W)] for i in W}}
    save('closure.json',json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
def modulus(edges):
    # Integer path differences on the undirected graph, retaining signs on reverse traversal.
    A=defaultdict(list)
    for i,j,c in edges:
        A[i].append((j,c));A[j].append((i,-c))
    h={};d=0
    for p in A:
        if p in h:continue
        h[p]=0;todo=[p]
        while todo:
            q=todo.pop()
            for r,e in A[q]:
                if r not in h:h[r]=h[q]+e;todo.append(r)
                d=math.gcd(d,h[q]+e-h[r])
    return d
def observer():
    # All labelled digraphs on 2 states incl parallel 0/1 edges. All partial simple digraphs on 3.
    num=0
    for n in (2,3):
        ij=list(times(range(n),repeat=2))
        for values in times(range(4 if n==2 else 3),repeat=len(ij)):
            edges=[(i,j,c)for (i,j),w in zip(ij,values)for c in range(2)if w&(1<<c)]
            d=modulus(edges)
            for m in (2,3,4):
                ok=any(all((f[j]-f[i]-c)%m==0 for i,j,c in edges)for f in times(range(m),repeat=n))
                assert ok==(d%m==0)
                num+=1
    print('Path equations vs direct assignments',num)
    square=[(i,(i+1)%4,1)for i in range(4)]
    b=[B[3][ring[i]^ring[(i+1)%4]]for i in range(4)]
    tests={'held edge':list(range(4)),'current comparison':[B[3][i] for i in ring[1:]+ring[:1]],'difference':b,'chart':[0]*4}
    D={k:modulus([(o[i],o[j],c)for i,j,c in square])for k,o in tests.items()}
    D['inverse counted']=modulus(square+[(j,i,1) for i,j,c in square])
    D['one substitute']=modulus(square+[(0,1,0)])
    assert list(D.values())==[4,1,2,1,2,1] and b==[1,0,1,0]
    print('Actual cut moduli',D,'change comparison',b)
    toggles=[f for f in times(range(2),repeat=4) if all(f[i]!=f[j]for i,j,_ in square)]
    assert len(toggles)==2 and tuple(b) in toggles
    # Exact possible occurrence, service, surviving sign reference and use.
    worlds=[(e,p,r,u) for e,p,r,u in times(range(2),repeat=4) if p<=e and u<=p and u<=r]
    assert len(worlds)==7
    print('Independent cuts (advance, designated payment, persistent reference, comparison delivered)',worlds)
if __name__=='__main__': main();observer()
