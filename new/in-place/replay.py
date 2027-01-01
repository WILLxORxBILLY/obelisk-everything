# Exact checks beside Place.lean, in separate code, on Origin's real residents (tables and rosters E, U from Origin's route.py at 2b239121e, as copied in the framework's battery.py). Whole numbers only. Writes data.json.
import itertools,json
from collections import defaultdict,Counter,deque
from pathlib import Path
H=Path(__file__).resolve().parent; par=lambda x:x.bit_count()&1
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}; out={}
def setup(n,chg):
    r=J[n]; B=[[sum(par(r[i]&y) for i in range(n) if x>>i&1)&1 for y in range(1<<n)] for x in range(1<<n)]
    assert all(B[x][y]==B[y][x] for x in range(1<<n) for y in range(1<<n)) and not any(B[x][x] for x in range(1<<n))
    def c(p,q):                                   # word of p, then word of q, brought in the order of the basis; each basis letter squares to minus if chg
        s=0
        for i in range(n):
            if p>>i&1:
                for j in range(i):
                    if q>>j&1: s^=B[1<<i][1<<j]
                if q>>i&1: s^=chg
        return s
    E=[1<<i for i in range(n)]; return B,c,dict(E=E,U=[14,13,11,7]+E[4:])
def colours(B,R):
    col={}
    for s in R:
        if s in col: continue
        col[s]=0; st=[s]
        while st:
            v=st.pop()
            for w in R:
                if B[v][w]:
                    if w not in col: col[w]=1-col[v]; st.append(w)
                    elif col[w]==col[v]: return None
    return col
S={(n,g):setup(n,g) for n in (6,8) for g in (1,0)}
# 1. from every start, every value that can be reached, with the number of hits by eight and the sign
print('1. value and sign, beside the number of hits by fours')
for (n,g),(B,c,RR) in S.items():
    for nm,R in RR.items():
        C={(p,a):c(p,a) for p in range(1<<n) for a in R}; two=colours(B,R) is not None; starts=ok=tells=0; assert all(c(a,a)==g for a in R)
        for x in range(1,1<<n):
            if not any(B[a][x] for a in R): continue
            starts+=1; seen={(x,0,0)}; todo=[(x,0,0)]
            while todo:
                y,k,s=todo.pop()
                for a in R:
                    if B[a][y]:
                        z=(y^a,(k+1)%8,s^C[y,a])
                        if z not in seen: seen.add(z); todo.append(z)
            d=defaultdict(set); e=defaultdict(set)
            for y,k,s in seen: d[y,k%4].add(s); e[y,s].add(k%4)
            ok+=all(len(v)==1 for v in d.values()); tells+=all(len(v)==1 for v in e.values())
        print('   rank',n,nm,'squares','-1' if g else '+1','| two colours:',two,'| starts',starts,'| who hit odd and hits by fours give the sign:',ok,'| value and sign give the hits by fours:',tells)
        assert (ok==starts)==two and (tells==starts)==(two and g==1)
# 2. there and back: every start, every resident that can hit
t=0
for (n,g),(B,c,RR) in S.items():
    for R in RR.values():
        for x in range(1,1<<n):
            for a in R:
                if B[a][x]: assert B[a][x^a] and c(x,a)^c(x^a,a)==g; t+=1
print('2. there and back:',t,'cases | the same one can always hit again, the value is as before, the sign turns just when squares are -1')
# 3. laps that never only undo the last hit
def laps(n,g,nm,x,L):                             # all closed runs of L hits from x
    B,c,RR=S[n,g]; R=RR[nm]; res=[]
    def go(y,s,w):
        if len(w)==L:
            if y==x and w[-1]!=w[0]: res.append((w,s))
            return
        for a in R:
            if B[a][y] and (not w or w[-1]!=a): go(y^a,s^c(y,a),w+(a,))
    go(x,0,()); return res
four=0; short={}
for n in (6,8):
    for nm in 'EU':
        for g in (1,0):
            for x in range(1,1<<n):
                for w,s in laps(n,g,nm,x,4): assert s==0 and w[0]==w[2] and w[1]==w[3] and not S[n,g][0][w[0]][w[1]]; four+=1
            assert not laps(n,g,nm,7,2)
        six=[w for w,s in laps(n,1,nm,7,6) if s]; v=[7]
        for a in six[0]: v.append(v[-1]^a)
        short[f'{nm}{n}']=dict(hits=six[0],values=v,how_many=len(six)); print('3. rank',n,nm,'from 7: laps of six with a minus:',len(six),'| for example hits',six[0],'values',v)
print('3. laps of four, all starts, all rosters, both squares:',four,'| each is a, v, a, v with a and v silent, and none has a minus')
# 4. Origin's gate and a round of three
def run(n,g,x,hits):
    B,c,_=S[n,g]; y,s,tr=x,0,[(x,0)]
    for a in hits: assert B[a][y]; s^=c(y,a); y^=a; tr.append((y,s))
    return tr
for n,hits in ((8,(32,64)),(6,(32,16))):
    tr=run(n,1,7,hits*6); by=defaultdict(set)
    for y,s in tr: by[y].add(s)
    assert all(len(v)==1 for v in by.values()); print('4. Origin gate, rank',n,'hits',hits,'three laps: values',[y for y,_ in tr[:5]],'| each value has one sign')
three=run(6,1,7,(32,16,8)*2); print('4. a round of three, rank 6 E, hits (32, 16, 8) twice: values',[y for y,_ in three],'signs',[s for _,s in three]); assert three[-1]==(7,1) and run(6,1,7,(32,16,8)*4)[-1]==(7,0)
n3={}
for n in (6,8):
    for nm in 'EU':
        B,c,RR=S[n,1]; R=RR[nm]; n3[f'{nm}{n}']=sum(any(not any(B[p][q] for p,q in itertools.combinations(t_,2)) for t_ in itertools.combinations([a for a in R if B[a][x]],3)) for x in range(1,1<<n))
print('4. starts on which three residents, silent to each other, can all hit:',n3)
# 5. how many held things, multiplied, show the sign: the target with residents that add up to it
def need(n,R,y):
    for k in range(1,len(R)+1):
        for t_ in itertools.combinations(R,k):
            z=0
            for a in t_: z^=a
            if z==y: return k+1
for n,vals in ((8,(7,39,103,71)),(6,(7,39,55,23))): print('5. rank',n,'values',vals,'| held things in the product that shows the sign: E',[need(n,S[n,1][2]['E'],y) for y in vals],'U',[need(n,S[n,1][2]['U'],y) for y in vals])
out=dict(J=J,rosters={str(n):S[n,1][2] for n in (6,8)},short=short,three=[y for y,_ in three],starts_of_three=n3)
(H/'data.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
