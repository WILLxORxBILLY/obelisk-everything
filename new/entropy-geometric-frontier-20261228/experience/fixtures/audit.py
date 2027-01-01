"""One chronological pass through both pinned rosters. All counters are integers."""
from collections import Counter
from pathlib import Path
from itertools import permutations,combinations
from functools import reduce
from fractions import Fraction as F
import json,csv,hashlib,sys

if not __debug__: raise RuntimeError("enable assertions")
root=Path(__file__).resolve().parent
packet=(root/'../../marked/packet.csv').read_bytes()
assert hashlib.sha256(packet).hexdigest()=='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
rows=[t for t in csv.DictReader(packet.decode().splitlines()) if t["name"]=="286"]
assert len(rows)==512 and [int(t['phase'])for t in rows]==list(range(512))
def write(f,text):
    if '--build' in sys.argv:(root/f).write_text(text)
    assert (root/f).read_text()==text,f
def lin(M,x):return reduce(int.__xor__,(b for j,b in enumerate(M) if x>>j&1),0)
def rank4(q):
    return len(set(lin(q,j)for j in range(16)))==16
B={6:[36,20,11,4,2,1,128,64,512,256],8:[22,41,73,134,97,146,148,104]}
A={6:[140,538,553,708,884],8:[23,142,178,212]}
def dot(x,y):return (x&y).bit_count()%2
def frames(r):
    E=[1<<i for i in range(r)]
    return dict(E=E,U=[14,13,11,7]+E[4:])
def kind(r):
    masks=[lin(B[r],x)for x in range(1<<len(B[r]))]
    def b(x,y):return dot(masks[x],y)
    def turn(a,x):return x^a*b(a,x)
    def lift(x,rev=False):return reduce(lambda y,a:turn(a,y),A[r][::-1] if rev else A[r],x)
    def pattern(p,q,s,t):return b(p,s)*8+b(p,t)*4+b(q,s)*2+b(q,t)
    orth=[(x,y)for x,y in permutations(range(1,1<<r),2)if b(x,y)]
    # Fix one positive pair, search complements in the installed data space.
    p,q=orth[0];full={}
    for s,t in orth:
        key=pattern(p,q,s,t)
        if key not in full and rank4((p,q,s,t)):full[key]=[p,q,s,t]
        if len(full)==16:break
    assert len(full)==16
    assert all(lift(lift(i),True)==i for i in range(len(masks)))
    assert turn(32,7)==39
    print('Rank',r,'all 16 ambient patterns. Examples',full[0],full[15])
    info={}
    for name,V in frames(r).items():
        x,y=7,39
        d=[turn(v,x)^x for v in V];g=[turn(w,y)^y for w in d]
        s,c=lin(d,(1<<r)-1),lin(g,(1<<r)-1)
        assert b(s,c)==int(name=='E')
        cycle=[]
        if r==8:
            assert turn(32,3)==35
            for k in range(4):
                def allowed(t):
                    return [a for a in V if b(a,x) and b(a,y) and b(t,x^y^a)]
                assert allowed(3)==(allowed(35) if k<3 else ([2,32] if name=='E' else [11,32]))
                v,=allowed(35)
                z=turn(v,y)
                assert z==[103,71,7,39][k] and turn(v,z)==y
                assert not rank4((x,x^y,y,v)) and pattern(x,x^y,y,v)==14
                cycle.append([x,y,v,z,b(35,x)])
                x,y=y,z
            assert (x,y)==(7,39)
            assert sum(t[-1]for t in cycle)==2
        # Oriented roster contacts. No claim that holding a roster permits a new pair request.
        direct=Counter(pattern(*a)for a in permutations(V,4)if b(*a[:2])and b(*a[2:]))
        print(name,'pools',s,c,b(s,c),'cycle',cycle,'oriented roster',sorted(direct.items()))
        u=(1<<r)-1;Y=lift(u)
        def pay(t):
            X=int(t["X"+str(r)]);x=lift(X);sigma=int(t['four_slide'])
            assert sigma==(-1)**dot(X,51)
            hits=[];C=[];pooled=0
            for i,v in enumerate(V):
                y=Y
                row=[]
                for j,a in enumerate([v,x,v]):
                    burn=b(a,y)
                    row.append(burn)
                    if burn:C.append((i,j,a,y))
                    prev=y;y=turn(a,y)
                    assert turn(a,y)==prev
                pooled^=prev^y
                assert turn(v,turn(x,turn(v,y)))==Y
                chi=b(X,u)
                assert row==[1,chi^dot(v,X),1-((1-chi)*dot(v,X))],(X,v,row,chi,dot(v,X),x,Y,b(x,Y),b(x,v),r)
                hits.append(row)
            assert (pooled^turn(X,u))==X
            # Compare ordered calls from distinct role paths, with their actual pre-turn operands.
            kinds=[0]*16;dep=0
            for (i,j,a,b0),(k,l,v,w) in permutations(C,2):
                if i==k:continue
                if rank4((a,b0,v,w)):kinds[pattern(a,b0,v,w)]+=1
                else:dep+=1
            # Every all-one pattern has first and middle contacts on distinct paths.
            candidates=[(v,Y,x,Y^w)for v,w in permutations(V,2)if b(X,u) and dot(v,X)and not dot(w,X) and not b(v,w)]
            assert all(rank4(z)and pattern(*z)==15 for z in candidates)
            assert kinds[15]==2*len(candidates) and kinds[0]==0
            if int(t['phase'])==2:
                print(name,'phase 2 actual all-one witness',candidates[0])
                one.append(candidates[0])
            return dict(X=X,s=sigma,hits=[sum(col) for col in zip(*hits)],M=kinds,dependent=dep)
        one=[]
        ts=[pay(t) for t in rows]
        edges=[(p,q)for p,q in combinations(V,2) if not b(p,q)]
        bad=[x for x in range(u+1) if b(x,u) and all(dot(x,p^q)==0 for p,q in edges)]
        assert bad==([11,52] if (r,name)==(6,'U') else [])
        assert all(t['M'][15]==2*b(t['X'],u)*sum(dot(t['X'],p^q)for p,q in edges)for t in ts)
        assert all(sum(t['X']==x for t in ts)==15 and not dot(51,x)for x in bad)
        print(name,'silent roster edges',edges,'guard misses',bad)
        groups={}
        for key,fn in [('each',lambda t:1),('middle',lambda t:t['hits'][1]),('last',lambda t:t['hits'][2]),('all',lambda t:sum(t['hits'])),('cross15',lambda t:t['M'][15]),('exists15',lambda t:int(t['M'][15]>0))]:
            a,h=[sum(fn(t) for t in ts if t['s']==s)for s in (1,-1)]
            groups[key]=[a,h,str(F(4*a*h,(a+h)**2))if a+h else None]
        print(name,'per lap [+,-,U] by exposure',groups)
        print(name,'per lap actual independent pairs',list(map(sum,zip(*(t['M']for t in ts)))))
        info[name]=dict(one=one[0],cycle=cycle,pool=[s,c,b(s,c)],direct=sorted(direct.items()),stages=ts,groups=groups)
    def diff(frame,stage):
        p,n,_=info[frame]["groups"][stage]
        return p-n
    det=diff("E","middle")*diff("U","last")-diff("U","middle")*diff("E","last")
    assert det=={6:128,8:-48}[r]
    print("middle/last determinant",det)
    return dict(ambient=[full[i]for i in range(16)],frames=info)
data={r:kind(r)for r in [6,8]}
write('roles.json',json.dumps(data,separators=(',',':'))+'\n')

def code(r):
    n=len(B[r]);p=['p'+str(i)for i in range(n)]
    def arr(z):return '['+','.join(map(str,z))+']'
    L=['# First sixteen cases are ambient. Last two are phase two, by frame.',
       'model Roles'+str(r)+' {',' port '+arr(p),
       ' compare = '+arr(arr(dot(1<<i,y)for y in B[r])for i in range(n)),'}',
       'zero = other(p0,p0)']
    def val(x):
        return reduce(lambda a,b:f'other({a},{b})',[v for i,v in enumerate(p) if x>>i&1] or ['zero'])
    def lift(u,M):
        return reduce(lambda a,v:f'turn({val(v)},{a})',M,u)
    X=int(rows[2]['X'+str(r)])
    L+=['raw = '+val(X),'unit = '+val((1<<r)-1),'lifted = '+lift('raw',A[r]),'pole = '+lift('unit',A[r])]
    tests=[]
    for j,rec in enumerate(data[r]['ambient']+[data[r]['frames'][f]['one'] for f in 'EU']):
        a=list(map(val,rec))
        if j>=16:
            w=rec[3]^rec[1]
            assert w in frames(r)['EU'[j-16]]
            a=[a[0],'pole','lifted',f'turn({val(w)},pole)']
        for i,k in combinations(range(4),2):
            s,t=rec[i],rec[k]
            hit=dot(lin(B[r],s),t)
            assert hit or (i,k) not in [(0,1),(2,3)]
            tests.append(f'other(produce({a[i]},{a[k]}),{val((s^t)*hit)})')
        if j>=16:
            for i in (0,2):
                u,v=a[i:i+2]
                tests.append(f'other(turn({u},turn({u},{v})),{val(rec[i+1])})')
    tests.extend(['other(raw,'+lift('lifted',A[r][::-1])+')','other(unit,'+lift('pole',A[r][::-1])+')'])
    L+=['case errors = '+arr(tests),'read allRows = '+arr([1]*len(tests))]
    for i,t in enumerate(p):L.append('read b'+str(i)+' = compare('+t+',errors)')
    L+=['prove force(allRows,1,b'+str(i)+',0)' for i in range(n)]
    return '\n'.join(L)+'\n'
for r in (6,8):write('Roles'+str(r)+'.obl',code(r))
