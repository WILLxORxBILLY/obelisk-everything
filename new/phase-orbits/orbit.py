from functools import lru_cache
from collections import defaultdict
from pathlib import Path
import sys
base=Path(sys.argv[1])
results={}
T={}
for row in (base/'rows.txt').read_text().splitlines():
    r,a,b,*z=map(int,row.split())
    assert len(z)==4096 and z[0]==0
    T[r]=z
def dot(x,y):return (x&y).bit_count()&1
def ext(A):return tuple(2*x+y for x in A for y in (0,1))
moves=Path('tree.txt').read_text().splitlines()
def check(n,r,A,B,E):
    row=moves.pop(0).split();m=row[0];v=list(map(int,row[1:]))
    assert set(A)<=B and len(A)<=4 and len(A)>0 and A==tuple(sorted(set(A)))
    if n==12:
        assert m=='end'
        z=T[r];dead={z[i] for i in range(4096)if i not in B}|{0}
        H={x for x in A if z[x]not in dead}
        assert set(v)==H and len(H)==2 and len(A)==4
        S={0}
        if len(H)*2==len(A):
            while True:
                P={x^s for x in H for s in S}
                assert not any(z[i] in dead for i in P)
                U={x^y for x in P for y in B if z[x]==z[y]}
                if U<=S:break
                for u in U:
                    if u not in S:S|={s^u for s in S}
        N=[0]
        groups=defaultdict(list)
        for i in B:
            if z[i]not in dead:groups[z[i]].append(i)
        lines=(base/'mod'/str(r)).read_text().splitlines()
        lines=lines[int(lines[0])+1:]
        assert len(lines)==int(lines[0])+1
        pivs=set(); eq=[[i]for i in range(4096)]
        for row in lines[1:]:
            words=list(map(int,row.split()))
            assert set(words[1::2])=={1}
            L=words[::2];p=L[-1]
            assert L==sorted(set(L))
            assert p==max(L) and p not in pivs
            pivs.add(p)
            for x in L[:-1]:eq[x].append(p)
        assert all(len(eq[x])==1 for x in pivs)
        constraints=[set(v)&B for i,v in enumerate(eq) if i not in pivs]
        C=defaultdict(list)
        for v in constraints:
            for i in v:C[i].append(v)
        @lru_cache(None)
        def f(F):
            N[0]+=1
            S=set(F)
            while True:
                P={x^s for x in H for s in S}
                if any(z[i] in dead for i in P):return
                U={x^y for x in P for y in groups[z[x]]}
                if U<=S:break
                for u in U:
                    if u not in S:S|={s^u for s in S}
            best=None
            for x in sorted(H):
                J={x^s for s in S}
                for u in J:
                    for eq in C[u]:
                        if len(eq&J)%2:
                            V=[x^y for y in eq-J if z[y]not in dead]
                            if not V:return
                            if best is None or len(V)<len(best):best=V
            if best is None:return sorted(S)
            for t in best:
                G=f(frozenset(S|{s^t for s in S}))
                if G:return G
        found=f(frozenset(S))
        assert r not in results
        results[r]=(len(E),len(S),N[0],found)
        print(r,A,sorted(H),E,len(S),N[0],found)
        if r==1948:
            assert H=={1552,1554} and found==[0,20,520,540,1280,1300,1800,1820]
        else:assert found is None

    elif m=='force':
        assert v in ([0],[1])
        check(n+1,2*r+v[0],tuple(2*x for x in A),set(ext(B)),E)
    elif m=='open':
        for j in range(2):check(n+1,2*r+j,ext(A),set(ext(B)),E)
    else:
        assert m in ('free','raw')
        h,e=v
        assert 0<=e<4096 and e%(1<<(12-n))==0
        g=e>>(12-n)
        c=dot(g,A[0])^(h>0)
        for j in (0,1):
            U=tuple(x for x in A if dot(g,x)^c==j)
            assert len(U)*2==len(A) and U==tuple(x for i,x in enumerate(A)if dot(i,abs(h))^(h>0)==j)
            V={x for x in B if dot(g,x)^c==j}
            if m=='raw':check(n+1,2*r+j,ext(U),set(ext(V)),E+[e])
            else:check(n,r,U,V,E+[e])
check(1,0,(0,),{0,1},[])
assert not moves and len(results)==15 and set(results)==set(T)
print('all 15 escape common equations and translation, 14 eliminated by binary orbit constraints')
