"""Guarded action, complement and loop probes, including the actual four-actor panel."""
from pathlib import Path
from collections import Counter
from functools import reduce
from itertools import permutations, combinations
from math import comb
from fractions import Fraction as Q
import sys,json,os,runpy
assert __debug__
here=Path(__file__).resolve().parent
os.chdir(here)
svc=runpy.run_path('../../service/native/service.py')
os.chdir(here)
def emit(f,data):
    v=Path(f)
    if '--build' in sys.argv:v.write_text(data+'\n')
    assert v.read_text()==data+'\n'
par=lambda x:x.bit_count()&1
fmt=lambda v:json.dumps(v,separators=(',',':'))
vec=lambda v:'['+','.join(map(str,v))+']'
xor=lambda seq:reduce(lambda a,b:f'other({a},{b})',seq)
def subset_mask(x,N,p,P):return x^P^(par(x)<<(N-1))
def rank(vecs):
    r={}
    for v in vecs:
        while v:
            i=v.bit_length()
            if i not in r:r[i]=v;break
            v^=r[i]
    return len(r)
def realrank(rows):
    pivots={}
    for row in rows:
        r=list(map(Q,row))
        for i in range(len(r)):
            if not r[i]:continue
            if i in pivots:r=[u-r[i]*t for u,t in zip(r,pivots[i])]
            else:pivots[i]=[t/r[i]for t in r];break
    return len(pivots)
def folded(N,p):
    n=N-1;star=1<<n;ALL=star-1;P=5 if N==5 and p==2 else (1<<p)-1
    subsets=[s for s in range(1<<N)if s.bit_count()==p]
    masks=[(s&ALL)^P for s in subsets]
    states=[(x,b)for x in masks for b in range(2)]
    D=len(masks);L=2*D;balanced=2*p==N;group=D//2 if balanced else D
    assert [subset_mask(x,N,p,P)for x in masks]==subsets
    def action(x,b,i):
        s=subset_mask(x,N,p,P)
        if ((s>>i)^((s>>n)))&1:return x^(1<<i),b^par(x>>(i+1))
        return x,b
    def apply(x,w,b=0):
        for j in w:x,b=action(x,b,j)
        return x,b
    def classes(a):return len(set(a))
    U=range(L)
    G=[[states.index(action(x,b,i)) for x,b in states]for i in range(n)]
    def closure(v):
        rows=[classes(v)]
        while True:
            lab={};u=[lab.setdefault((v[j],*(v[g[j]]for g in G)),len(lab))for j in U]
            if classes(u)==rows[-1]:return rows
            rows.append(classes(u));v=u
    assert all(g[g[i]]==i for g in G for i in U)
    if N==5:
        rows=svc['ROWS'];H=svc['H'][:n];Z=128
        assert [svc['B'](a,Z)for a in H]==[(P>>i)&1 for i in range(n)]
        def probe(k):
            return next(q for q in range(1<<len(rows))if svc['B'](q,Z)==0 and all(svc['B'](q,r)==int(i==k)for i,r in enumerate(H)))
        R=[probe(i)for i in range(n)]
    else:
        rows=[(ALL^(1<<i))|(((P>>i)&1)<<n)|(1<<(i+N)) for i in range(n)]+[P|(1<<(n+N))]+[1<<i for i in range(N)]
        H=[1<<i for i in range(n)];Z=star
        R=[1<<(i+N)for i in range(n)]
    def B(x,y):return sum(par(rows[i]&y)for i in range(len(rows))if x>>i&1)%2
    def profile(x):return reduce(int.__xor__,(k for i,k in enumerate(H)if x>>i&1),Z)
    assert all(B(h,k)==int(i!=j)for i,h in enumerate(H)for j,k in enumerate(H))
    for x,b in states:
        for i,h in enumerate(H):
            y,c=action(x,b,i)
            assert profile(y)==profile(x)^(h*B(h,profile(x)))
            assert B(R[i],profile(x))==x>>i&1
    def perm_steps(g):
        q=list(U);steps=[]
        for i in U:
            for j in range(q.index(g[i])-1,i-1,-1):
                q[j],q[j+1]=q[j+1],q[j];steps.append(j)
        assert q==g and all(g[g[i]]==i for i in U)
        return steps
    # Pick a basis from actual eight-call loops.
    loops=[];witness=[]
    for a,b,c in permutations(range(n),3):
        t=(a,b,a,c)*2
        assert all(apply(x,t)[0]==x for x in masks)
        col=sum(apply(x,t)[1]<<j for j,x in enumerate(masks))
        if rank(loops+[col])>len(loops):loops.append(col);witness.append(t)
    sig=[sum((v>>i&1)<<j for j,v in enumerate(loops))for i in range(D)]
    assert classes(sig)==group and 0 not in sig
    assert len(loops)=={4:2,5:5,6:5}[N]
    Nloop=1<<len(loops)
    chars=[[(-1)**par(z&t)for z in sig]for t in range(Nloop)]
    assert all(sum(row[j]*row[k]for row in chars)==Nloop*int(sig[j]==sig[k])for j in range(D)for k in range(D))
    odds=sum(1<<j for j in range(1,n,2))
    spin=[b^((x&1)*par(x&odds)) for x,b in states]
    desc=[closure([b for x,b in states]),closure(spin)]
    assert desc[0][-1]==L
    assert desc[1][-1]==(D if balanced and p%2 else L)
    # Full signed action rank, including the separately declared constant.
    ranks=[]
    for prefixes in [[()],[()]+[(i,)for i in range(n)],[()]+[(i,)for i in range(n)]+[(0,1)]]:
        col=[]
        for pre in prefixes:
            s=[apply(x,pre)for x in masks]
            col.extend([[(-1)**b*row[masks.index(y)]for y,b in s]for row in chars])
        ranks.append(realrank(col))
        if pre==(0,1):
            assert ranks[-1]==D
            signed=[[a for z in v for a in (z,-z)]for v in col]
            prefix=[signed[0]]
            for v in signed[1:]:
                if realrank(prefix+[v])>len(prefix):prefix.append(v)
                if len(prefix)==D:break
            constant=[1]*L
            r=realrank(prefix+[constant])
            z=realrank(prefix+[constant]+[[u*v for u,v in zip(prefix[0],row)]for row in prefix[1:]])
            assert r==D+1 and z==L
    assert ranks==([group,D-1,D]if balanced else [D]*3)
    # Native appends on original marks. Separate the model columns from the control instructions.
    a=['model Guarded {',' port '+vec('p'+str(j)for j in range(len(rows))),
       ' compare = '+fmt([[r>>i&1 for i in range(len(rows))]for r in rows]),'}']
    def put(v):a.append(v)
    def read(k,s):put(f'read {k} = {s}');return k
    def pf(q):return xor('p'+str(j)for j in range(len(rows))if q>>j&1)
    for j in range(n):put(f'h{j} = {pf(H[j])}');put(f'r{j} = {pf(R[j])}')
    put('target = '+pf(Z));put('nil = other(h0,h0)')
    for j,x in enumerate(masks):put(f'g{j} = '+xor(['target']+[f'h{i}'for i in range(n)if x>>i&1]))
    put('case grades = '+vec('g'+str(j)for j in range(D)))
    guard=[read('guard'+str(j),f'compare(h{j},grades)')for j in range(n)]
    xm=[read('mask'+str(j),f'compare(r{j},grades)')for j in range(n)]
    turns=vec(f'turn(h{j})'for j in range(n))
    put('refute reuse(grades,guard0,'+turns+')')
    put('prove reuse(grades,'+vec(guard)+','+turns+')')
    put('prove compile(grades,guard0,'+turns+','+str(group)+')')
    put('prove compile(grades,mask0,'+turns+','+str(D)+')')
    put('prove perp('+vec(xm)+')')
    put(('refute'if balanced else 'prove')+' covers('+vec(guard)+',mask0)')
    put(('refute'if balanced else 'prove')+' derive('+vec(guard)+',mask0)')
    put('prove force(guard0,0,guard1,"free")' if N>4 else 'prove force(guard0,0,guard1,1)')
    put('case twins = '+vec('g'+str(j//2)for j in U))
    m=[read('m'+str(j),f'compare(r{j},twins)')for j in range(n)]
    hits=[read('hit'+str(j),f'compare(h{j},twins)')for j in range(n)]
    put('case signs = '+vec(['nil','h0']*D))
    read('z','compare(h1,signs)')
    read('blank','other(z,z)')
    read('spin','other(z,change(m0,'+xor(m[1::2])+'))')
    put('refute covers('+vec(m)+',z)')
    put('refute derive('+vec(m)+',z)')
    put('prove perp('+vec(m+['z'])+')')
    put('prove derive('+vec(m+['spin'])+',z)')
    put('prove force('+vec(m)+','+str(D)+',z,"infeasible")')
    for i in range(D):put('prove force('+vec(m)+','+str(i)+',z,"free")')
    cache={():('z',m,hits)}
    def walk(w):
        if w in cache:return cache[w]
        old,x,h=walk(w[:-1]);j=w[-1];key=str(len(cache))
        bit=xor(x[j+1:])if j<n-1 else 'blank'
        z=read('ans'+key,f'other({old},change({h[j]},{bit}))')
        y=x.copy();y[j]=read('coord'+key,f'other({x[j]},{h[j]})')
        hh=[read(f'see{key}a{k}',f'other({v},{h[j]})')if j!=k else v for k,v in enumerate(h)]
        cache[w]=(z,y,hh)
        return cache[w]
    def proof(col,v):
        key='expected'+str(len(a));read(key,vec(v));put('prove force(blank,0,other('+key+','+col+'),0)')
    replies=[]
    for i in range(n):
        z,x,h=walk((i,))
        proof(z,[j%2 for j in G[i]])
        for j,y in enumerate(x):proof(y,[states[k][0]>>j&1 for k in G[i]])
        replies.append(z)
    post=walk((0,1))[0]
    chars0=[]
    for i,w in enumerate(witness):
        z,x,h=walk(w)
        proof(z,[apply(u,w,b)[1]for u,b in states])
        chars0.append(read('chi'+str(i),f'other(z,{z})'))
        for j,y in enumerate(x):put(f'prove force(blank,0,other(m{j},{y}),0)')
    both=chars0+['z']
    put('prove covers('+vec(chars0)+',hit0)')
    put('prove derive('+vec(chars0)+',hit0)')
    put(('refute'if balanced else 'prove')+' covers('+vec(chars0)+',m0)')
    put(('refute'if balanced else 'prove')+' perp('+vec(both)+')')
    put(('refute'if balanced else 'prove')+' perp('+vec(both+replies)+')')
    put('prove perp('+vec(both+replies+[post])+')')
    put('prove perp('+vec(both+['m0'])+')')
    if balanced:
        put('refute covers('+vec(both+replies)+',m0)')
        put('prove covers('+vec(both+replies+[post])+',m0)')
        put('refute derive('+vec(chars0)+',m0)')
    for j in U:put('e'+str(j)+' = '+vec('h0' if k==j else 'nil' for k in U))
    put('case sheets = '+vec('e'+str(j)for j in U))
    shifts=[perm_steps(g)for g in G]
    moves=vec('braid('+vec(v)+')'for v in shifts)
    # For every state and actor, move the expected destination to the probe slot.
    for j,g in enumerate(G):
        bright=[]
        for i in U:
            slot=g[i]
            name=f'light{j}x{i}'
            put(name+' = compare(h1,braid(e'+str(i)+','+vec(shifts[j]+list(range(slot-1,-1,-1)))+'))')
            bright.append(name)
        read('lamp'+str(j),vec(bright))
        put(f'prove force(blank,0,lamp{j},1)')
    for r,k,stable in [('z',L,False),('spin',desc[1][-1],desc[1][0]==desc[1][-1]),(vec(chars0),group,True),(vec(m),D,True),(vec(m+['z']),L,True)]:
        put(('prove' if stable else 'refute')+f' reuse(sheets,{r},{moves})')
        put(f'prove compile(sheets,{r},{moves},{k})')
    if balanced:
        put(('prove'if p%2 else 'refute')+f' reuse(sheets,{vec(chars0+["spin"])},{moves})')
        put(f'refute reuse(sheets,{vec(both)},{moves})')
    if N==5:
        hinge=json.loads(Path('../../centre/hinge/hinge.json').read_text())
        T=json.loads(Path('../../gate/centre.json').read_text())
        assert hinge['edges']==subsets and set(map(tuple,chars))=={tuple(c)for w,c in hinge['checks']}
        visits=[]
        for _,_,r,*_ in T['phases']:
            path=T['words'][r]
            for i in (0,1,2,3,4,4,5,6,7,8):visits.append(states.index(apply(0,[ord(s)-65 for s in path[:i]])))
        hist=Counter(visits);mass=[hist[i]for i in U]
        assert mass==[a for p0 in hinge['cells']for a in p0]
        Y=[sum(mass[j]*(-1)**(j%2)*r[j//2]for j in U)for r in chars]
        Z=[sum(mass[j]*r[j//2]for j in U)for r in chars]
        assert all(sum(r[j//2]*(Z[k]+(-1)**(j%2)*Y[k])for k,r in enumerate(chars))==2*Nloop*mass[j]for j in U)
        print('Recovered 20 signed counts on 5120 cuts',mass)
    name='Subset'+str(N)
    twists=[]
    if balanced and p%2:
        read('spinB','other(spin,m0)')
        for eps,r in enumerate(('spin','spinB')):
            ts=[b^(x&1)*(par(x&odds)^eps) for x,b in states]
            sigs=[(sig[i//2],ts[i])for i in U]
            assert classes(sigs)==D and closure(ts)[-1]==D
            pairs=[[i for i in U if sigs[i]==k]for k in dict.fromkeys(sigs)]
            assert all(len(x)==2 for x in pairs)
            assert all(states[v]==(states[j][0]^ALL,states[j][1]^par(states[j][0]&odds)^eps)for j,v in pairs)
            rec=vec(chars0+[r])
            put(f'prove reuse(sheets,{rec},{moves})')
            put(f'prove compile(sheets,{r},{moves},{D})')
            put(f'refute covers({rec},z)')
            put(f'refute derive({rec},z)')
            put(f'prove perp('+vec(chars0+[r,'m0'])+')')
            put(f'prove derive('+vec(m+[r])+',z)')
            counts=[]
            for j,(u,v) in enumerate(pairs):
                free=(u^v)&1
                value='"free"' if free else str(u&1)
                counts.append([int(not u&1)+int(not v&1),(u&1)+(v&1)])
                put(f'prove force({rec},{j},z,{value})')
            free=sum(k==[1,1]for k in counts)
            assert 0<free<D and D-2*free==2*(-1)**(par(P&odds)+eps+(p-1)//2)*comb(p-1,(p-1)//2)
            total=[ [(-1)**ts[i] * row[i//2] for i in U] for row in chars]
            signed=realrank([[1]*L]+total)
            paired=realrank(total+[[x*y for x,y in zip(t,total[0])]for t in total])
            assert (signed,paired)==(group+1,D)
            twists.append(dict(shift=eps,t=ts,cells=counts,fibres=pairs,U=str(Q(free,D)),widths=closure(ts),ranks=[signed,paired]))
            print('Twist',eps,'closure',closure(ts),'free',free,'of',D,'aggregate rank',signed,paired)
    ladder=[]
    if N==6:
        read('testG','other(m0,change(other(m0,m3),other(m1,m2)))')
        read('testA','other(other(z,other(m1,m4)),change(other(other(m1,m2),m4),other(m1,m3)))')
        read('testB','other(testA,m4)')
        read('testB2','other(z,other(change(m3,m1),change(other(m3,m4),other(m2,m4))))')
        for lab in ('G','A','B','B2'):
            key='test'+lab
            def f(x,b):
                if lab=='G':return par(x&1)^par(x&9)*par(x&6)
                if lab=='B2':return b^par(x&8)*par(x&2)^par(x&24)*par(x&20)
                return b^par(x&(18 if lab=='A'else 2))^par(x&22)*par(x&10)
            rv=[f(x,b)for x,b in states];assert closure(rv)==[2,12,20]
            record=vec(m) if lab=='G'else vec(chars0+['spin' if lab=='A'else 'spinB'])
            put(f'prove covers({record},{key})')
            put(f'prove derive({record},{key})')
            put(f'refute reuse(sheets,{key},{moves})')
            put(f'prove compile(sheets,{key},{moves},20)')
            put(f'prove force({key},0,z,"free")')
            put(f'prove force({key},1,z,"free")')
            assert Counter(zip(rv,[b for x,b in states]))=={(i,j):10 for i in (0,1)for j in (0,1)}
            layers=[];rr=rv
            for k in range(3):
                T={}
                for i,r in enumerate(rr):T.setdefault(r,[0,0])[i%2]+=1
                h=list(T.values())
                u=sum(Q(4*x*y,L*(x+y))for x,y in h)
                layers.append(dict(cells=h,U=str(u)))
                rr=[(rr[i],*(rr[g[i]]for g in G))for i in U]
            assert layers[0]['U']=='1' and layers[2]['U']=={'G':'1','A':'2/5','B':'3/5','B2':'3/5'}[lab]
            if lab in ('A','B2'):
                for y,q in zip(layers,ladder[0]['depth']):assert sorted(map(sum,y['cells']))==sorted(map(sum,q['cells']))
            # Independent rows from the orbit suffice. Extend only when rank increases.
            v0=[(-1)**i for i in rv]
            base=[v0]
            for u in base:
                for g in G:
                    a0=[u[v]for v in g]
                    if realrank(base+[a0])>len(base):base.append(a0)
            one=[[1]*L]+base
            rank1=realrank(one);rank2=realrank(one+[[x*y for x,y in zip(v0,w)]for w in base])
            assert (rank1,rank2)==(11,20)
            print('Fair reading',lab,'U',[x['U']for x in layers],'first and paired ranks',rank1,rank2)
            ladder.append(dict(name=lab,t=rv,U=layers[-1]['U'],cells=layers[-1]['cells'],depth=layers,ranks=[rank1,rank2]))
    emit(name+'.obl','\n'.join(a))
    print(name,'grade, chars, phase kernel ranks, depth ranks, signed closures',D,group,len(loops),ranks,desc,'judgments',sum(x.startswith(('prove','refute'))for x in a))
    return dict(N=N,p=p,initial=P,subsets=subsets,masks=masks,steps=G,loops=witness,signatures=sig,ranks=ranks,closure=desc,profile=rows,twists=twists,ladder=ladder)
emit('tests.json',fmt([folded(4,2),folded(5,2),folded(6,3)]))
