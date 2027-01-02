# Own code for AUDIT-place. Words as (sign, value) with a table of basis signs; squares may differ from resident to resident.
import itertools, random
from collections import defaultdict
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
par=lambda x:bin(x).count('1')&1
def bank(n):
    L=J[n]; G=[[par(L[i]&(1<<j)) for j in range(n)] for i in range(n)]
    row=lambda x:[sum(G[i][j] for i in range(n) if x>>i&1)&1 for j in range(n)]
    R=[row(x) for x in range(1<<n)]; B=lambda x,y:sum(R[x][j] for j in range(n) if y>>j&1)&1
    return G,B
def rank(v):
    b=[]
    for x in v:
        for y in b: x=min(x,x^y)
        if x: b.append(x)
    return len(b)
def cocycle(n,G,sq):                       # sign of w(p)w(q) against w(p+q), w(p) = the letters of p in order; sq[i]: letter i squares to minus
    def c(p,q):
        s=0
        for i in range(n):
            if p>>i&1:
                for j in range(i):
                    if q>>j&1: s^=G[i][j]
                if q>>i&1: s^=sq[i]
        return s
    return c
for n in (6,8):
    G,B=bank(n); E=[1<<i for i in range(n)]; U=[14,13,11,7]+E[4:]
    c=cocycle(n,G,[1]*n); d=cocycle(n,G,[0]*n)
    print('rank',n,'| E, U independent:',rank(E)==n,rank(U)==n,'| all letters minus: squares of the residents of U',[c(a,a) for a in U],'| all letters plus: of U',[d(a,a) for a in U])
    # a closed run in which every resident that can ever hit does hit, and no value ever has two signs (squares minus)
    for nm,R in (('E',E),('U',U)):
        rg=random.Random(5); best=None
        for _ in range(4000):
            t={}; T=lambda y:t.setdefault(y,rg.getrandbits(1))
            go=lambda y:[a for a in R if B(a,y) and T(y^a)==T(y)^c(y,a)]
            seen={7}; st=[7]; back=defaultdict(set)
            while st:
                y=st.pop()
                for a in go(y):
                    back[y^a].add((y,a))
                    if y^a not in seen: seen.add(y^a); st.append(y^a)
            co={7}; st=[7]; used=set()
            while st:
                y=st.pop()
                for z,a in back[y]:
                    if z not in co: co.add(z); st.append(z)
            used={a for y in co for z,a in back[y] if z in co}
            if best is None or len(used)>len(best): best=used
            if len(best)==len(R): break
        print('   roster',nm,'from 7, squares minus: residents that can go on hitting for ever with one sign for each value:',len(best),'of',len(R))
    for nm,R in (('E',E),('U',U)):
        s=0
        for x in range(1,1<<n):
            H=[a for a in R if B(a,x)]
            s+=any(not(B(a,b) or B(a,e) or B(b,e)) for a,b,e in itertools.combinations(H,3))
        print('   roster',nm,'starts on which three residents silent to each other can all hit:',s)
    # shortest lap from 7 that comes back in value, undoes nothing at once, and has the minus: beside the start, and beside the same hits undone in pairs
    for nm,R in (('E',E),('U',U)):
        out={}
        for q in (1,0):
            cc=(c if q else d)
            for L in range(2,9):
                f=None; st=[(7,0,())]
                while st and not f:
                    y,s,w=st.pop()
                    if len(w)==L:
                        if y==7 and s and w[0]!=w[-1]: f=w
                        continue
                    for a in R:
                        if B(a,y) and (not w or w[-1]!=a): st.append((y^a,s^cc(y,a),w+(a,)))
                if f: out['-' if q else '+']=(L,f); break
            else: out['-' if q else '+']=None
        print('   roster',nm,'from 7, shortest lap with a minus beside the start, by squares:',out)
# residents that add up to one another: one pair, x y z = x + y, squares minus
def q8(a,b): # kinds 1,2,3; 12=3, 23=1, 31=2
    if a[1]==0: return (a[0]^b[0],b[1])
    if b[1]==0: return (a[0]^b[0],a[1])
    if a[1]==b[1]: return (a[0]^b[0]^1,0)
    return (a[0]^b[0]^((a[1],b[1]) not in ((1,2),(2,3),(3,1))),a[1]^b[1])
for hits in ((3,1,2),(2,1,3)):
    w=(0,1); tr=[w]
    for a in hits: assert w[1]!=a; w=q8(w,(0,a)); tr.append(w)
    print('one pair, residents x, y, x + y, from x, hits',hits,':',tr)
