"""Native analysis. discover.py BIN OUT in routed/"""
import sys, re, subprocess as sp, json, ast
from pathlib import Path
from hashlib import sha256
from itertools import combinations,product
from collections import Counter
from tempfile import TemporaryDirectory
assert __debug__
bin=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
pin='0c8d741f4a081865dafed947998a5c94731b63f0'
def git(path): return sp.check_output(['git','show',pin+':obl-20261223/'+path]).decode()
def store(name,x): (out/name).write_text(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n')
receipt={}
def run(key,lines,save=False,negative=False):
    code=lines if isinstance(lines,str) else '\n'.join(lines)+'\n'
    if negative:code=re.sub(r'(?m)^(\s*)(prove|refute)\b',lambda m:m[1]+('prove' if m[2]=='refute' else 'refute'),code)
    rc=2 if negative else 0
    with TemporaryDirectory() as t:
        f=Path(t)/'test.obl'
        f.write_text(code)
        def call():
            p=sp.run([bin/'obelisk-lang','run',f],capture_output=True)
            if p.returncode!=rc and p.stdout:print([j for j in json.loads(p.stdout)["payload"]["result"]["judgments"] if j["satisfied"]==negative])
            if p.returncode!=rc: raise ValueError(key,p.returncode,p.stderr[:300],p.stdout[:400])
            return p.stdout
        raw=call()
        assert raw==call()
        data=json.loads(raw)['payload']
        h=sha256(f.read_bytes()).hexdigest()
        assert data['input']['source_sha256']==h
        r=data['result'];jj=r['judgments']
        assert r['all_satisfied']!=negative and all(j['satisfied']!=negative for j in jj)
        receipt[key]=dict(exit=rc,source=h,response=sha256(raw).hexdigest(),goals=len(jj))
        if save:
            (out/(key+'.obl')).write_text(code)
            store(key+'.json',jj)
        print(key,len(jj),rc)
        return r['values']
def control(key,code,save=True):
    v=run(key,code,save)
    run(key+'Negative',code,False,True)
    return v
for k in ['56-Square','57-Reading']:control(k,git('obl/'+k+'.obl'),False)
J=ast.literal_eval(re.search('^J8 = (.*)$',git('contact/emit_square.py'),re.M)[1])
def B(x,y):return sum((y&v).bit_count() for i,v in enumerate(J) if x>>i&1)&1
def q(x):return (x.bit_count()+sum((v&x&((1<<i)-1)).bit_count() for i,v in enumerate(J) if x>>i&1))&1
V=range(256)
assert all(q(x^y)==q(x)^q(y)^B(x,y) for x in V for y in V)
N=lambda x:'p'+str(x)
names=lambda l:'['+','.join(map(str,l))+']'
seeds=[1<<i for i in range(8)]
model=['model Contact {','port '+names(map(N,seeds)),'compare = '+str([[B(x,y) for y in seeds] for x in seeds]),'}']
book=model.copy()
panels=[seeds];seen=set();parents={};attempts=[]
while True:
    A=panels[-1]
    jobs=[(a,b) for a,b in combinations(A,2) if (a,b) not in seen]
    code=book+[f'r{i} = produce(p{a},p{b})' for i,(a,b) in enumerate(jobs)]
    code+=['case seeds = '+names(map(N,seeds)),'read left = compare(p1,seeds)','prove force(left,1,left,1)']
    vals=run('depth'+str(len(panels)),code)
    attempts.append(len(jobs))
    for i,(a,b) in enumerate(jobs):
        seen.add((a,b))
        z=vals['r'+str(i)]['coord']
        assert z==((a^b) if B(a,b) else 0)
        if z and z not in seeds and z not in parents:
            parents[z]=(a,b)
            book.append(f'p{z} = produce(p{a},p{b})')
    C=sorted(set(A)|set(parents))
    if C==A:break
    panels.append(C)
A=panels[-1]
assert A==[x for x in V if q(x)]
print('production',list(map(len,panels)),'attempts',attempts,'pair total',len(seen))
view=book+['case grades = '+names(map(N,A)),'read f = compare(p2,grades)',
 'read ha = compare(p1,grades)','read hc = compare(p7,grades)',
 'futureIds = compile(grades,f,[turn(p1),turn(p7)])',
 'prove compile(grades,f,[turn(p1),turn(p7)])',
 'refute reuse(grades,f,[turn(p1),turn(p7)])','refute covers(f,futureIds)',
 'refute covers([f,ha],futureIds)','refute covers([f,hc],futureIds)',
 'prove covers([f,ha,hc],futureIds)','prove covers(futureIds,[f,ha,hc])',
 'prove reversible(grades,[f,ha,hc],f,[turn(p1),turn(p7)])',
 'read nextA = other(f,ha)','read nextC = other(f,hc)',
 'refute derive([f],nextA)','prove derive([f,ha],nextA)',
 'prove force(f,0,nextA,"free")','prove force(f,1,nextA,"free")',
 'prove force(f,2,nextA,"infeasible")','prove force([f,ha],0,nextA,1)',
 'prove force([f,ha],1,nextA,1)']
for p in A:view.append(f'read col{p} = compare(p{p},grades)')
v=control('Panel',view)
ids=v['futureIds']['class_of']
assert len(set(ids))==8
F,H,C=[dict(zip(A,v[k])) for k in ('f','ha','hc')]
grid={x:tuple(v[k][i] for k in ('ha','hc','f')) for i,x in enumerate(A)}
assert all((ids[i]==ids[j])==(grid[x]==grid[y]) for i,x in enumerate(A) for j,y in enumerate(A))
print('profile counts',sorted(Counter(grid.values()).items()))
# Compute from actual comparisons on the charged cases, using all observed differences.
hist=[]
for layer in panels:
    dist={}
    for i,x in enumerate(A):
        for j,y in enumerate(A):
            d=sum(v['col'+str(a)][i]^v['col'+str(a)][j] for a in layer)
            assert dist.setdefault(x^y,d)==d
    assert len(dist)==256
    for a in range(1,256):
        assert -2*sum(dist[d]*(-1)**B(a,d) for d in V)==256*int(a in layer)
    hist.append(dict(size=len(layer),dist=[dist[i] for i in V],spectrum=sorted(Counter(dist[i] for i in range(1,256)).items())))
assert all(hist[-1]['dist'][d]==64-8*q(d) for d in range(1,256))
assert all(sum(B(x,d) for x in V)==128 for d in range(1,256))
import numpy as np
S=np.array([[1-2*B(a,x) for a in A] for x in V],dtype=np.int64)
assert np.array_equal(S.T@S,256*np.eye(120,dtype=np.int64))
assert (S@S.T).tolist()==[[120-2*hist[-1]['dist'][x^y] for y in V]for x in V]
print('inverse + frame',len(hist)*255,'coefficients, rank 120, restricted difference counts',Counter(Counter(x^y for x,y in combinations(A,2)).values()))
store('layers.json',dict(layers=hist,parents=parents,attempts=attempts,actors=A,profiles=grid,charge=list(map(q,V))))
# Derive the first phase direction and first compatible rail pair from production.
w=next(p for p in A if B(p,1) and not B(p,7))
U,W,D=next((a,b,a^r) for a,b,r in product(A,repeat=3)
           if a!=r and B(a,b) and not B(a,a^r) and not B(b,a^r) and b^a^r in A)
assert (U,W,D,w)==(1,2,6,34)
print('U,W,D,w',U,W,D,w)
rails=book.copy()
tests=list(product(range(2),repeat=4))
taps=[[] for _ in range(8)]
for l,row in enumerate(tests):
    for k,op in enumerate('ac'):
        state=[N(b^(D*t)) for b,t in zip((1,2,2,1),row)]
        for j,(target,actor) in enumerate([(1,0),(1,'p7'),(3,2),(3,'p2')] if op=='a'
                                         else [(2,0),(2,'p1'),(3,1),(3,'p2')]):
            a=state[actor] if type(actor)==int else actor
            name=op+str(l)+'x'+str(j)
            taps[k*4+j].append(f'compare({a},{state[target]})')
            rails.append(f'{name} = turn({a},{state[target]})')
            state[target]=name
rails+=['read every = '+names([1]*16)]
for i,t in enumerate(taps):
    rails.extend([f'read flag{i} = '+names(t),f'prove force(every,1,flag{i},1)'])
rails+=['read tag = '+names([t[3] for t in tests]),'refute covers(every,tag)']
for x in A:
    for j,a in enumerate([1,7]):rails.append(f'g{j}n{x} = turn(p{a},p{x})')
rv=control('Rails',rails)
def rail(op,row):
    l=tests.index(row)
    def bit(j,b):
        delta=rv['ac'[op]+str(l)+'x'+str(j)]['coord']^b
        assert delta in (0,D)
        return int(delta!=0)
    t=list(row); t[1+op]=bit(1,2); t[3]=bit(3,1)
    return tuple(t)
# On a joint hit the two successors agree in all three future bits.
# Demand different sheet-independent auxiliary rows. Ask which available
# comparison separates all the resulting pairs, then orient it towards A.
pair11=sorted({tuple(sorted((x^1,x^7))) for x in A if H[x] and C[x]})
assert len(pair11)==12
sep=[a for a in A if all(v['col'+str(a)][A.index(x)]!=v['col'+str(a)][A.index(y)] for x,y in pair11)]
assert w==next(a for a in sep if B(a,1)) and (w^2)==32
print('future-equal joint-hit pairs',len(pair11),'first',pair11[0],'repairs',len(sep),'oriented',w)
# Solve for the two sheet increments as functions on the occupied grade rows.
# Freeze j=s with s toggled by C on a hit. i must now toggle on precisely
# the other sectors. Minimize products against those A and C differences.
S={x:v['col32'][k] for k,x in enumerate(A)}
R={x:v['col34'][k] for k,x in enumerate(A)}
assert all(F[x]==R[x]^S[x] for x in A)
moving=[x for x in A if H[x] or C[x]]
def valid(col):
    return all(col[x]^col[rv['g0n'+str(x)]['coord']]==1-C[x] and
               col[x]==col[rv['g1n'+str(x)]['coord']] for x in moving)
linear=[dict(zip(A,[B(a,x) for x in A])) for a in V]
assert not any(map(valid,linear))
masks=[a for a in V if valid({x:(1^linear[a][x])*R[x] for x in A})]
assert masks==[7,36]
print('no affine solution for i, linear masks on r',masks)
rows=[(x,t) for x in A for t in range(1+int(not(H[x]|C[x])))]
loading=book+['case base = '+names(N(x) for x,t in rows),
 'read internal = '+names(t for x,t in rows),
 'read unitcol = '+names(1 for _ in rows),
 'read onehit = compare(p1,base)','read theta = compare(p7,base)',
 'read orig = compare(p2,base)','read right = compare(p34,base)',
 'read second = other(orig,right)',
 'read first = other(internal,change(other(unitcol,theta),right))',
 'read fixedfirst = other(internal,change(other(unitcol,theta),orig))',
 'read fixedsecond = other(orig,change(onehit,right))',
 'refute covers([onehit,theta,orig,internal],fixedsecond)',
 'refute covers([onehit,theta,orig,right],fixedfirst)',
 'prove covers([onehit,theta,orig,right,internal],[fixedfirst,fixedsecond])',
 'refute covers([onehit,theta,orig,internal],second)',
 'refute covers([onehit,theta,orig,right],first)',
 'prove covers([onehit,theta,orig,right,internal],[first,second])',
 'prove force(unitcol,1,other(second,compare(p32,base)),0)']
loaded=control('Load',loading)
def pack(x,t,e,kind):
    j=rows.index((x,t))
    l,r=[('first','second'),('fixedfirst','second'),('fixedfirst','fixedsecond')][kind]
    bits=tuple(loaded[k][j] for k in ('theta',l,r))+(e,)
    assert bits==(C[x],t^((1^C[x])*(R[x] if kind==0 else F[x])),S[x] if kind<2 else F[x]^(H[x]*R[x]),e)
    return x,bits
def arank(vs):
    basis={}
    for a in vs:
        while a:
            b=a.bit_length()
            if b not in basis:
                basis[b]=a
                break
            a^=basis[b]
    return len(basis)
for h in [(0,1),(1,0)]:
    xs=[x for x in A if grid[x][:2]==h]
    assert arank([x^xs[0] for x in xs])==6
print('single-hit slices have affine dimension six')
def go(op,s):
    x,r=s
    return rv['g'+str(op)+'n'+str(x)]['coord'],rail(op,r)
# Exact matrix span, independent of predicted types. Form all 32 corner words,
# find their Hilbert-Schmidt Gram rank over Q, then split on actual traces.
import sympy as sy
from fractions import Fraction
def price(kind,expected,basis=None):
    n={'unsigned':120,'minimal':152,'uniform':240}[kind]
    eye=np.eye(n,dtype=np.int64)
    if kind=='minimal':
        pts=basis[::2]
        xs=[r[0] for r in pts]
        def col(k,i):
            z=go(k,pts[i]); j=basis.index(z)
            return (-1)**(j%2)*eye[j//2]
    else:
        f=n//120
        xs=[x for x in A for _ in range(f)]
        def col(k,i):
            x=xs[i]
            b=i%f
            y=rv['g'+str(k)+'n'+str(x)]['coord']
            return (-1)**(k*b)*eye[f*A.index(y)+(b^(int(not k and f==2)))]
    a,c=[np.stack([col(k,i) for i in range(n)],axis=1) for k in (0,1)]
    assert np.array_equal(a@c,(-1 if kind!='unsigned' else 1)*(c@a))
    assert np.array_equal(a@a,eye) and np.array_equal(c@c,eye)
    mats=[eye,a,c,a@c]
    parts={p:[i for i,x in enumerate(xs) if grid[x]==p] for p in set(grid.values())}
    blocks=[];dim=0
    for (h,k,f),ix in sorted(parts.items()):
        R=np.array([M[ix,:].ravel() for M in mats])
        dim+=sy.Matrix(R@R.T).rank()
        if (h or k) and f:continue
        L=len(ix)
        if not h and not k:
            blocks.append((1,L) if kind=='unsigned' else (2,L//2))
        else:
            st=c if (h,k)==(1,0) else a if (h,k)==(0,1) else a@c
            z=int(st[ix,ix].sum())
            for m in [(L+z)//2,(L-z)//2]:
                if m:blocks.append((2,m))
    assert sum(d*d for d,m in blocks)==dim and sum(d*m for d,m in blocks)==n
    D=sum(d for d,m in blocks)
    assert D==expected
    print(kind,'raw',n,'D',D,'Gram rank',dim,'blocks',blocks,'Q',max(Fraction(d,m)for d,m in blocks))
price('unsigned',10)
for kind,expected in enumerate([16,14,12]):
    basis=[pack(x,t,e,kind) for x,t in rows for e in range(2)]
    assert len(set(basis))==len(basis)==304
    for s in basis:
        for op in (0,1):
            z=go(op,s)
            assert z in basis and go(op,z)==s and grid[z[0]][:2]==grid[s[0]][:2]
        x,r=go(0,go(1,s))
        y,t=go(1,go(0,s))
        assert x==y and r[:-1]==t[:-1] and r[-1]!=t[-1]
    print('native two-sheet action',len(basis),'both squares, ordered returns and charge checked, encoding',kind)
    price('minimal',expected,basis)
price('uniform',16)
store('lift.json',dict(source=basis,actions=[[basis.index(go(op,s)) for s in basis] for op in (0,1)]))

# Obtain the tiny all-hit CNOT/flip library. A role bit z has grade 1+6z.
def synth():
    mini=book.copy()
    lines=[];logs=[[] for _ in range(6)]
    for n,(i,j) in enumerate(product(range(2),repeat=2)):
        s,t=N(1^6*i),N(1^6*j)
        def tr(a,b,k):
            u=f'y{n}a{k}'
            mini.append(f'{u} = turn({a},{b})')
            logs[k].append(f'compare({a},{b})')
            return u
        m=tr('p2',s,0)
        tr('p3',tr(m,t,1),2)
        tr('p2',m,3)
        tr('p4',tr('p2',t,4),5)
    mini.append('read allhot = [1,1,1,1]')
    for b,log in enumerate(logs):
        mini.append(f'prove force(allhot,1,{names(log)},1)')
    vals=control('Binary',mini)
    lib={}
    for n,(i,j) in enumerate(product(range(2),repeat=2)):
        get=lambda k:vals[f'y{n}a{k}']['coord']
        assert get(3)==1^6*i and get(2)==1^6*(i^j) and get(5)==1^6*(1^j)
        lib[i,j]=int(get(2)==7)
    return lib
add=synth()
# Complete rule for the deleted permutation module via monomial coordinates.
# Each output y_D XORs the monomial (D minus the target) union controls.
for n in range(3,7):
    L=2**n
    def lift(x):return [int(x&m==m) for m in range(L-1)]
    checks=0;worst=0
    for t in [1<<i for i in range(n)]:
        for u in range(L):
            if u&t or u.bit_count()>2:continue
            schedule=[(m,(m^t)|u) for m in range(1,L-1) if m&t]
            for x in range(L):
                r=lift(x)
                for d,s in schedule:r[d]=add[r[s],r[d]]
                assert r==lift(x^(t if x&u==u else 0))
                checks+=1
            worst=max(worst,sum(4 if s else 2 for d,s in schedule))
    print('universal rails n',n,'resident count',L-2,'paths',checks,'max turns',worst)

# Exact nonaligned sign selection for the 15 source labels. Derive via
# the first admissible pair from the six charged sectors.
S=[x for x in range(16) if ((x&(x>>1)&5).bit_count()&1)]
pairs={a:[x for x in S if (a^x) in S] for a in range(1,16)}
assert all(len(l)==2 for l in pairs.values())
formula=model+['read unitcol = '+names([1]*15)]
for j in range(4):
    # Label a is supplied. This is the raw scalar selector question.
    formula.append(f'read a{j} = '+names((a>>j)&1 for a in pairs))
    formula.append(f'read b{j} = other(unitcol,a{j})')
    formula.append(f'read goal{j} = '+names((t[0]>>j)&1 for t in pairs.values()))
formula+=['read k1 = change(b3,b2)','read k2 = change(k1,other(a0,a1))',
          'read k3 = change(b1,b0)','read k4 = change(other(b3,k1),k3)',
          'read v0 = other(unitcol,k2)','read v1 = other(unitcol,k1)',
          'read v2 = other(b2,other(k3,k4))','read v3 = other(b3,k4)']
for j in range(4):
    formula+= [f'prove force(unitcol,1,other(v{j},goal{j}),0)']
formula+=['prove covers([a0,a1,a2,a3],[v0,v1,v2,v3])',
          'refute covers([a0,a1,a2],[v0,v1,v2,v3])','refute covers(v0,[v1,v2,v3])']
fv=control('Select',formula)
selected={a:sum(fv[f'v{i}'][a-1]<<i for i in range(4)) for a in pairs}
for a in selected:
    assert selected[a]==pairs[a][0]
    for k in range(16):
        for t,e in product((0,1),repeat=2):
            j,r=t,e
            for i in range(4):
                if (k>>i)&1:
                    j=add[(a>>i)&1,j]
                    r=add[(selected[a]>>i)&1,r]
            assert j==t^((a&k).bit_count()%2) and r==e^((selected[a]&k).bit_count()%2)
def affine_rank(vs):
    piv={}
    for i,x in enumerate(vs,1):
        row=1+2*i+32*x
        while row and row.bit_length() in piv: row^=piv[row.bit_length()]
        if row:piv[row.bit_length()]=row
    return len(piv)-5
assert Counter(affine_rank(vv) for vv in product(*pairs.values()))=={4:32768}
print('six signs',S,'pairs',pairs,'32768 endpoint conventions all have nonlinear rank four')
store('pairs.json',pairs)
store('receipts.json',receipt)
