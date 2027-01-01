"""Independent integer calculation. No external oracle or floating arithmetic."""
from collections import Counter
from functools import reduce
from itertools import combinations, permutations, product
from operator import xor
from pathlib import Path
import csv, json, sys, hashlib

assert __debug__
J={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
axes=lambda n:tuple(1<<i for i in range(n))
def dot(a,b):return (a&b).bit_count()&1
def vec(g,v):return reduce(xor,(x for i,x in enumerate(g)if v>>i&1),0)
def dual(n,x):return vec(J[n],x)
def B(n,x,y):return dot(dual(n,x),y)
def low(n,x,y):
    return sum(dot(y & ((1<<i)-1),v)for i,v in enumerate(J[n])if x>>i&1)&1
def Q(n,x):return (x.bit_count()+low(n,x,x))&1
def turn(n,x,y):return y^(x*B(n,x,y))
def independent(f):return len({vec(f,m)for m in range(16)})==16
def pattern(n,f):
    x,y,z,w=f
    return ''.join(str(B(n,p,q)) for p,q in product((x,y),(z,w)))
def palette(n,seed):
    g=set(seed)
    while True:
        out=g|{a^b for a,b in combinations(g,2)if B(n,a,b)}
        if g==out:return sorted(g)
        g=out
def census(n,roster):
    # Masks label actual profiles, not line numbers. Count the last column
    # at once while excluding the entire span of the first three.
    whole=sum(1<<i for i in roster)
    pos={x:sum(1<<y for y in roster if B(n,x,y)) for x in roster}
    counts=Counter()
    witness={}
    for x,y in permutations(roster,2):
        if not (pos[x]>>y&1):continue
        xy=(0,x,y,x^y)
        slots=[(b,d,(pos[x]if b else whole^pos[x])&(pos[y]if d else whole^pos[y]))
            for b,d in product(range(2),repeat=2)]
        for z in roster:
            if z in xy:continue
            good=pos[z]&~sum((1<<t)|(1<<(t^z))for t in xy)
            a,c=pos[x]>>z&1,pos[y]>>z&1
            for b,d,v in slots:
                hit=good&v
                if hit:
                    m=f'{a}{b}{c}{d}'
                    counts[m]+=hit.bit_count()
                    if m not in witness:
                        f=x,y,z,(hit&-hit).bit_length()-1
                        assert independent(f) and B(n,z,f[3]) and pattern(n,f)==m
                        witness[m]=f
    return counts,witness
def shortest(n,bank):
    def k4(roster):
        return next((v for v in combinations(roster,4) if
            all(B(n,x,y)for x,y in combinations(v,2))),None)
    level=[(bank,[])]
    for i in range(3):
        for roster,tape in level:
            f=k4(roster)
            if f:
                assert independent(f)
                return dict(count=i,parents=f,steps=tape)
        level=[(roster+(x^y,),tape+[[x,y,x^y]])for roster,tape in level
               for x,y in combinations(roster,2)if x^y not in roster and B(n,x,y)]
    raise AssertionError('construction absent')

# Increasing ordered generators. Coefficients (a,b) denote a+ib, without
# normalizing denominators. Each paired order is divided by 2.
def add(p,q):
    out=p.copy()
    for g,(a,b) in q.items():
        u,v=out.get(g,(0,0))
        if (a+u,b+v)==(0,0):out.pop(g)
        else:out[g]=a+u,b+v
    return out
def times(p,z):return {g:(a*z,b*z) for g,(a,b)in p.items()}
def sub(p,q):return add(p,times(q,-1))
def I(p):return {g:(-b,a)for g,(a,b)in p.items()}
def mul(n,p,q):
    r={}
    for i,(a,b)in p.items():
        for j,(c,d)in q.items():
            s=(-1)**low(n,i,j)
            r=add(r,{i^j:(s*(a*c-b*d),s*(a*d+b*c))})
    return r
def E(n,v,sign=1):
    return {v:(0,sign)if low(n,v,v)else(sign,0)}
def norm(p,z):
    assert all(a%z==0 and b%z==0 for a,b in p.values())
    return {k:(a//z,b//z)for k,(a,b)in p.items()}
def act(n,p,t,q=None):
    return norm(mul(n,mul(n,p,t),p if q is None else q),2 if q is None else 4)
def branch(n,p,q):
    # Recombined numerators at identity input. The omitted denominator is 4.
    P=mul(n,p,q);R=mul(n,q,p)
    return P,R,[add(P,R),sub(P,R)]
def signed(n,pattern_map):
    assert set(pattern_map)=={f'{j:04b}'for j in range(16)}
    one=E(n,0);report={}
    for m,f in sorted(pattern_map.items()):
        assert all(Q(n,v) for v in f)
        assert independent(f) and B(n,*f[:2])==B(n,*f[2:])==1
        assert m==pattern(n,f)
        for signs in product((1,-1),repeat=4):
            x,y,z,w=[E(n,g,s)for g,s in zip(f,signs)]
            p,q=add(x,y),add(z,w)
            for u,v,r in ((x,y,p),(z,w,q)):
                assert mul(n,r,r)==times(one,2) and act(n,r,u)==v and act(n,r,v)==u
            P,R,h=branch(n,p,q)
            assert mul(n,P,R)==times(one,4) and mul(n,R,P)==times(one,4)
            assert len(P)==len(R)==4 and set(P)==set(R)
            assert [len(s)for s in h]==[m.count('0'),m.count('1')]
            for (a,b),c in zip(product(f[:2],f[2:]),m):
                assert R[a^b]==tuple((-1)**int(c)*i for i in P[a^b])
            diff=[]
            for v in axes(n):
                t=E(n,v)
                a,b=act(n,P,t,R),act(n,R,t,P)
                assert a==act(n,p,act(n,q,t)) and b==act(n,q,act(n,p,t))
                e,f2=f[0]^f[1],f[2]^f[3]
                assert list(a)==[turn(n,e,turn(n,f2,v))]
                assert list(b)==[turn(n,f2,turn(n,e,v))]
                if a!=b:diff.append(v)
            assert bool(diff)==(0<m.count('1')<4)
            report.setdefault(m,dict(parents=f,sectors=[len(s)for s in h],
                                    signedTest=diff[:1]))
            # A one-sided replacement of both parents by their negatives
            # preserves the oriented product, conjugation and inverse.
            assert mul(n,times(x,-1),times(y,-1))==mul(n,x,y)
            assert act(n,times(p,-1),z)==act(n,p,z)
            assert mul(n,q,times(p,-1))==times(R,-1)
            assert [add(P,times(R,-1)),sub(P,times(R,-1))]==h[::-1]
    return report

native={
 '6E':((1,4,6,33),((2,4),(1,32))),
 '6U':((5,7,11,32),((14,11),)),
 '8E':((1,2,5,34),((1,4),(2,32))),
 '8U':((14,13,64,128),())}
def bases(n):
    frames={};W={}
    for label,bank in zip('EU',[axes(n),(14,13,11,7,*axes(n)[4:])]):
        d,pairs=native[str(n)+label]
        cost=shortest(n,bank)['count']
        assert len(pairs)==cost
        assert set(d)<=set(bank)|{x^y for x,y in pairs if x in bank and y in bank and B(n,x,y)}
        assert pattern(n,d)=='1111' and B(n,*d[:2]) and B(n,*d[2:]) and independent(d)
        reached=palette(n,bank)
        assert reached==[x for x in range(1<<n)if Q(n,x)]
        resident,actual=census(n,bank)
        W.update(actual)
        frames[label]=dict(size=len(reached),k4=cost,parents=d,steps=pairs,
            patterns=resident,ordered=sum(resident.values()))
    table,reps=census(n,reached);reps.update(W)
    for label in 'EU':
        reps['1111']=frames[label]['parents']
        calc=signed(n,reps)
    return dict(frames=frames,patterns=table,tests=calc)

def square(n):
    a=32;d=16 if n==6 else 64
    v=[7,39,39^d,7^d];Qv=[E(n,m)for m in v]
    assert pattern(n,v)=='0110' and not independent(v) and len(set(v))==4
    assert all(Q(n,i) for i in v)
    assert all(turn(n,u,x)==y for u,x,y in zip((a,d,a,d),v,v[1:]+v[:1]))
    assert all(B(n,x,y)==1 for x,y in zip(v,v[1:]+v[:1]))
    T=lambda x,y:mul(n,x,y)
    A=lambda x,y:I(T(x,y))
    x,y,z,w=Qv
    assert T(T(x,y),T(z,w))==E(n,0,-1)
    assert A(x,y)==A(z,w)==E(n,a,-1)
    assert A(y,z)==A(w,x)==E(n,d)
    rows=[]
    for j,k in product((1,-1),repeat=2):
        # Actual ordered signed products are hypothetical. Permit the two
        # repeated roles to choose either orientation at their second use.
        state=[x]
        for actv in (A(x,y),A(y,z),times(A(x,y),j),times(A(y,z),k)):
            nx=times(I(T(state[-1],actv)),-1)
            assert A(state[-1],nx)==actv
            state.append(nx)
        assert state==[x,y,z,times(w,j),times(x,j*k)]
        p,q=add(state[0],state[1]),add(state[2],state[3])
        P,R,h=branch(n,p,q)
        assert P==times(R,j)
        assert P==times(T(x if j==1 else y,z),2)
        assert act(n,P,x,R)==times(x,j)
        assert T(P,R)==E(n,0,4)
        assert (not h[0])==(j==-1) and (not h[1])==(j==1)
        for v0 in range(1<<n):
            t=E(n,v0)
            u=act(n,P,t,R)
            assert act(n,R,t,P)==u
            assert u==times(t,(-1)**B(n,d^(a if j==1 else 0),v0))
        rows.append(dict(horizontal=j,vertical=k,final=j*k,grade=next(iter(P)),
            sector=int(j<0),signedAt7=j))
    assert len({(r['final'],r['signedAt7'])for r in rows})==4
    return dict(vertices=v,actors=[a,d,a,d],baseSigns=[-1,1,-1,1],faults=rows)

def signs():
    # Index order U_L, V_L, V_R, U_R. One bit means a simultaneous minus
    # on the two signed parents in that invocation.
    edges=list(combinations(range(4),2))
    costs=Counter();public=[]
    for k in range(64):
        remain=[i for i in range(16) if all(dot(i,(1<<a)|(1<<b))==0
                for j,(a,b) in enumerate(edges)if k>>j&1)]
        ok=all(dot(15,i)==0 for i in remain)
        orient=remain==[0,15]
        costs[k.bit_count(),ok,orient]+=1
        if ok and k.bit_count()==2:public.append([e for j,e in enumerate(edges)if k>>j&1])
    assert min(n for n,b,c in costs if b)==2 and min(n for n,b,c in costs if c)==3
    assert len(public)==3
    pattern_cases=[]
    for m in ['0000','1111']:
        f=(1,2,64,128)if m=='0000'else(14,13,64,128)
        assert pattern(8,f)==m
        p,q=[add(E(8,x),E(8,y))for x,y in (f[:2],f[2:])]
        base=1 if m=='0000'else -1
        for j in range(16):
            u,v,s,t=[times(a,(-1)**(j>>i&1))for i,a in enumerate([p,q,q,p])]
            P,R=mul(8,u,v),mul(8,s,t)
            rel=base*(-1)**dot(15,j)
            assert P==times(R,rel)
            assert mul(8,P,mul(8,v,u))==mul(8,R,mul(8,t,s))==E(8,0,4)
            assert (not add(P,R))==(rel<0) and (not sub(P,R))==(rel>0)
            pattern_cases.append([m,j,rel])
    return dict(pairMin=2,orientationMin=3,pairSets=public,branches=pattern_cases)

def pathcounts():
    # Enumerate path names by wall reflection and sort, retaining duplicates.
    out={};responses=[]
    for n in J:
        ans=[]
        for frame in [axes(n),(14,13,11,7,*axes(n)[4:])]:
            d=[turn(n,v,7)^7 for v in frame]
            c=[turn(n,v,39)^39 for v in d]
            ans.append(B(n,reduce(xor,d),reduce(xor,c)))
        assert ans==[1,0]
        responses.append(ans)
    for i,j in product(*responses):
        D=([(3,1),(2,0)]if i else[(2,1),(3,0)])+list(enumerate(
            [0,2,0,1]if j else[1,0,2,0],1))
        p=[(5-u,5-v)for u,v in D]
        row=[]
        for t in range(1,4):
            p=[tuple(sorted((a+r,b+s)))if 0<=a+r<6 and 0<=b+s<6 else(a,b)
                for a,b in p for r,s in ((1,0),(-1,0),(0,1),(0,-1))]
            if t>1:row.append(sum(b<3 for a,b in p))
        assert row==[3+i,21-3*j]
        out[f'{i}{j}']=row
    return out
def packet():
    p=Path('../../common/peer/packet.csv')
    assert hashlib.sha256(p.read_bytes()).hexdigest()==EXPECTED
    rows=[z for z in csv.DictReader(p.open()) if z['phase']]
    assert len(rows)==4096 and sum(z['name']=='286'for z in rows)==512
    count=Counter();joint=Counter();either=Counter()
    for z in rows:
        x,y=map(int,[z['X6'],z['X8']])
        slide=int(z['four_slide'])
        assert x==y%64 and slide==(-1)**dot(51,x)
        raw6=B(6,32,x);raw8=B(8,32,y)
        f6=B(6,32,vec([32,16,8,52,10,9],x))
        f8=B(8,32,dual(8,y))
        assert f6==f8==dot(32,x)
        joint[raw6,raw8,f6]+=1
        if raw6 or raw8:either[slide]+=1
        for name,signal in zip(['raw6','raw8','lift'],[raw6,raw8,f6]):
            count[name,signal,slide]+=1
    assert all(joint[i,j,k]==8*(66 if i==k else 62)for i,j,k in product(range(2),repeat=3))
    out={name:[count[name,1,s]//8 for s in (1,-1)]for name in ['raw6','raw8','lift']}
    assert out==dict(raw6=[128,128],raw8=[136,120],lift=[128,128])
    assert either=={1:196*8,-1:188*8}
    return dict(visible=out,bothRawUnion=[196,188],simultaneous=sum(m for (a,b,_),m in joint.items()if a or b)//8)

EXPECTED='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
def main():
    d=dict(cross={n:bases(n)for n in J},square={n:square(n)for n in J},
           signs=signs(),packet=packet(),pairfold=pathcounts())
    content=json.dumps(d,separators=(',',':'),sort_keys=True)+'\n'
    if sys.argv[1:]==['--record']:Path('phase.json').write_text(content)
    assert content==Path('phase.json').read_text()
    print('Independent signed replay • 16 masks × 16 signings × two ranks × two K4 constructions.')
    for n in J:
        print(n,'K4 positive costs',*[f['k4']for f in d['cross'][n]['frames'].values()],
              'square',d['square'][n]['vertices'],'all four signed return classes distinct with probe.')
    print('32 branch flips, 64 test graphs.',d['packet'],d['pairfold'])
if __name__=='__main__':main()
