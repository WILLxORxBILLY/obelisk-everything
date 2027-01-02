"""Rebuild the Master III native compiler and use its actual search results."""
import sys,runpy,os,json,itertools
from pathlib import Path
from tempfile import TemporaryDirectory
from collections import Counter
import numpy as np
assert __debug__
binary=Path(sys.argv[1]).resolve()
dest=Path(sys.argv[2]).resolve()
dest.mkdir(parents=True,exist_ok=True)
root=Path.cwd()
def put(f,z):
    (dest/f).write_text(json.dumps(z,sort_keys=True,separators=(',',':'))+'\n')
with TemporaryDirectory() as scratch:
    os.chdir('../recorder')
    sys.argv=['build.py',str(binary),scratch]
    engine=runpy.run_path('build.py')
    for file in Path('data').iterdir():
        assert file.read_bytes()==(Path(scratch)/file.name).read_bytes()
    os.chdir(root)
G,T,b,run,book,names,condition,H,V,play,ps,expected,tt=(
    engine[t] for t in ('G','T','b','run','book','names','condition','H','V','play','programs','expected','tt'))
run.__globals__['out']=dest
axes=engine['axes']
cols=['col'+str(k) for k in axes]
panel=Path('../routed/generated/Panel.obl').read_text().splitlines()
cmds=names('turn(p%d)'%a for a in G)
panel+=['allid = compile(grades,f,'+cmds+')','prove compile(grades,f,'+cmds+')',
        'refute reuse(grades,f,'+cmds+')','refute covers(f,allid)',
        'prove covers('+names(cols)+',allid)','prove covers(allid,'+names(cols)+')']
v=run('FullPanel',panel,True)
assert len(set(v['allid']['class_of']))==120
rows=[sum(v['col'+str(i)][G.index(j)]*j for j in axes) for i in axes]
def B(a,z):
    return sum((rows[i]&z).bit_count() for i in range(8) if a>>i&1)%2
assert all(B(a,x)==b(a,x) for a in G for x in G)
def q(z):
    return (z.bit_count()+sum((rows[i]&(2**i-1)&z).bit_count() for i in range(8) if z>>i&1))%2
Y=range(256)
assert [x for x in Y if q(x)]==G
def span(L):
    s=[0]
    for k in L:s+=[z^k for z in s]
    return sorted(set(s))
def orth(L):return [z for z in Y if not any(B(z,k) for k in L)]
a,c=next((u,w) for u in G for w in G if v['col'+str(u)][G.index(w)])
s0=[x for x in orth([a,c]) if x and not q(x)]
u,w=next((u,w) for u in s0 for w in s0 if B(u,w))
A=span([a,c,u,w]);C=orth(A)
def basis(L):
    z=[]
    for i in L:
        if i not in span(z):z.append(i)
    return z
cb=basis(C)
local=[i^j for i in A if not q(i) for j in C if not q(j)]
hidden=[i^j for i in A if q(i) for j in C if q(j)]
assert len(local)==36 and len(hidden)==100 and len(set(local+hidden))==136
hidden_edges=[(i,j) for i in A if q(i) for j in C if q(j)]
cov={p:[i^j for i,j in hidden_edges if (T[p,i]^T[p,j]) in local] for p in G}
assert Counter(map(len,cov.values()))=={0:20,16:100}
print('IV full record, A and C, local/hidden',120,[a,c,u,w],cb,len(local),len(hidden))
cases=list(itertools.product(G,engine['Z']))
orig=engine['cases']
bad=[s for s in cases if play(s,ps['K'])!=expected(s,'K')]
assert len(bad)==48 and not set(orig)&set(bad)
rows1=[(b(1,x),b(7,x),b(1,y)) for x,y in cases]
assert set(rows1)==set(itertools.product(range(2),repeat=3))
data=book+['case data = '+names('p%d'%x for x,y in cases),'case tag = '+names('p%d'%y for x,y in cases),
    'read left = compare(p1,data)','read right = compare(p7,data)','read flag = compare(p1,tag)',
    'read joint = change(left,right)','read delta = '+names(int(s in bad) for s in cases),
    'refute covers(joint,delta)','prove force(joint,1,delta,"free")','prove force(joint,0,delta,0)',
    'prove force(joint,2,delta,"infeasible")','prove derive([joint,flag],delta)',
    'prove force(joint,1,other(delta,change(flag,joint)),0)','prove covers(change(flag,joint),delta)']
for r,t in [('left','right'),('left','flag'),('right','flag')]:
    data.append('refute covers([%s,%s],delta)'%(r,t))
flags=run('Repair',data,True)
assert flags['delta']==[a*c*t for a,c,t in rows1]
shear=next(P for P in engine['pairs'] if all(play((y,),[(0,k) for k in P])[0]==y^(6*b(1,y)) for y in engine['Z']))
assert shear==H
patch=condition(1,shear,[(0,1),(0,7)])
K=ps['K']+patch
acts={**{g:ps[g] for g in 'AC'},'K':K}
price=engine['bill']
print('IV least bad',bad[0],'bad',len(bad),'patch',len(patch),'K',len(K),'metered K',price(K))
def seq(states,w):
    for i,k in w:states[i]=tt[k if k>0 else states[-k],states[i]]
def apply(w):
    u=np.array(cases,dtype=np.uint8).T.copy()
    seq(u,w)
    return [cases.index(tuple(s)) for s in u.T]
maps={g:apply(w) for g,w in acts.items()}
for g,m in maps.items():
    assert sorted(m)==list(range(480))
    assert all(cases[z]==expected(cases[i],g) for i,z in enumerate(m))
    inv=apply(acts[g][::-1])
    assert all(inv[z]==i for i,z in enumerate(m))
am,cm,km=(maps[g] for g in 'ACK')
for i,(x,y) in enumerate(cases):
    assert cm[am[i]]==am[cm[i]]^1 and am[am[i]]==cm[cm[i]]==i
    assert km[km[i]]==i^(b(1,x)*b(7,x))
    assert all(m[i^1]==(m[i]^1) for m in maps.values())
turns={a:(am if a==1 else cm if a==7 else [cases.index((T[a,x],y)) for x,y in cases]) for a in G}
for a,m in turns.items():
    assert all(m[j]==i and cases[j][0]==T[a,cases[i][0]] for i,j in enumerate(m))
reached={cases.index(row) for row in orig};sizes=[len(reached)]
while True:
    ext={m[i] for m in turns.values() for i in reached}|reached
    if ext==reached:break
    reached=ext;sizes.append(len(ext))
assert len(reached)==480
print('IV reachable',sizes,'reversible full turn images',120*480)
p=json.loads(Path('../recorder/data/public.json').read_text())
packet=p['launch']+sum([acts[g]+p['monitor'][g] for g in p['cycle']],[])+p['launch'][::-1]
init=np.array([s+(1,7,1,1,1) for s in cases],dtype=np.uint8).T.copy()
z=init.copy();seq(z,packet);assert np.array_equal(init,z)
print('IV total packet',len(packet),'instrumenting core turns only',len(packet)+sum(price(acts[g])-len(acts[g]) for g in p['cycle']))
engine['direct']('Return',[(s,w) for s,w in [(bad[0],ps['K']),(bad[0],K),(bad[0],K+K),(bad[0],patch),(bad[-1],K)]])
hyper=[(6,33),(9,18),(105,106),(151,255)]
L,R=zip(*hyper)
assert all(B(j,k)==int(i==l) for i,j in enumerate(L) for l,k in enumerate(R))
assert all(B(j,k)==0 for side in (L,R) for j in side for k in side)
assert all(not q(i) for i in L+R)
def chart(g):return [B(i,g) for i in R+L]
assert all(q(x)==sum(a*b1 for a,b1 in zip(chart(x)[:4],chart(x)[4:]))%2 for x in Y)
frame=[chart(x) for x in Y]
def plus(i,j):return engine['query'](i,j,39,V)
def linear(z):
    v=frame[z];p=next(i for i,e in enumerate(v) if e)
    J=[i for i,e in enumerate(v) if e and i!=p]
    pre=sum([plus(i,p) for i in J],[])
    dual=v[4:]+v[:4]
    mid=sum([plus(p,i) for i,e in enumerate(dual) if e and i!=p],[])
    return pre+mid+pre[::-1]
starts=np.array([[1^6*bit for bit in s] for s in frame],dtype=np.uint8).T.copy()
paths={}
for z in G:
    h=linear(z)
    tmp=starts.copy();seq(tmp,h)
    assert np.array_equal(tmp,starts[:,[x^(z*B(z,x)) for x in Y]])
    paths[z]=h
print('IV all frame motions',len(paths)*256,'turn interval',min(map(len,paths.values())),max(map(len,paths.values())))
CYCLE=[[-1,0,0,2],[-1,1,0,0],[-1,1,1,2],[1,1,2,1],[-1,1,2,2],[-1,1,3,2],[-1,1,4,2],[-1,1,5,2],[-1,1,6,2],[1,2,1,2],[1,2,3,1]]
def vg(x):return x&3
tests=[(vg(i),vg(j),vg(k)) for s,i,j,k in CYCLE]+[(x,y,z) for x in axes for y in axes for z in axes]
code=book.copy()
def expression(terms):
    return terms[0] if len(terms)==1 else 'other('+terms[0]+','+expression(terms[1:])+')'
for j,(side,chars) in enumerate(zip(['g','h','k'],[R,R,L])):
    code+=['case '+side+' = '+names('p%d'%(trip[j] or 1) for trip in tests),
           'read present'+side+' = '+names(int(bool(trip[j])) for trip in tests)]
    for i,d in enumerate(chars):
        t=expression(['compare(p%d,%s)'%(a,side) for a in axes if a&d])
        code+=['read '+side+str(i)+' = change(present'+side+','+t+')']
code+=['read spin = '+expression(['change(change(g%d,h%d),k%d)'%(i,i,i) for i in range(4)]),
       'refute covers([g0,g1,g2,g3,h0,h1,h2,h3],spin)','prove derive([g0,g1,g2,g3,h0,h1,h2,h3,k0,k1,k2,k3],spin)']
vv=run('Cycle',code,True)
def beta(i,j,k):return sum(x*y*z for x,y,z in zip(frame[i],frame[j],frame[k][4:]))%2
assert vv['spin']==[beta(*t) for t in tests] and sum(vv['spin'][:11])%2
readers=[plus(8,i+4) for i in range(4)]
for idx in range(16):
    ww=sum([word for i,word in enumerate(readers) if (idx>>i)&1],[])
    z=np.vstack((starts,np.ones(256,dtype=np.uint8)));seq(z,ww)
    assert list(z[8])==[1^6*((idx&sum(e<<i for i,e in enumerate(v[4:]))).bit_count()%2) for v in frame]
    seq(z,ww[::-1]);assert np.array_equal(z[:8],starts) and np.all(z[8]==1)
print('IV native beta cycle',vv['spin'][:11],'frame reader turns',list(map(len,readers)))
put('machine.json',dict(G=G,rows=rows,charts=frame,local=local,hidden=hidden,A=A,C=C,coverage=cov,
     cycle=CYCLE,spin=vv['spin'][:11],repair=patch,sizes=sizes,framePaths=paths,readers=readers,packet=len(packet),
     cases=cases,maps=maps,failed=[cases.index(s) for s in bad]))
put('receipts.json',run.__globals__['ledger'])

# Signed reference, including the central bit. Compile the sign BEFORE each linear move.
def eta(a,x):
    return ((a&x).bit_count()+sum((r&x&(2**i-1)).bit_count() for i,r in enumerate(rows) if a>>i&1))&1
import functools
@functools.cache
def multiply(i,j):
    if i==j:return plus(8,i)
    return condition(8,V,[(i,39),(j,39)])
def signed(a):
    terms=set()
    for i,d in enumerate(L+R):
        if not B(a,d):continue
        for j,z in enumerate(L+R):
            if eta(a,z):terms.symmetric_difference_update({tuple(sorted((i,j)))})
    return engine['strip'](sum([multiply(*p) for p in sorted(terms)],[]))+paths[a]
def shift(a,s):
    word=engine['fix'](8,V) if s else []
    word+=sum([plus(8,i) for i,d in enumerate(L+R) if eta(a,d)],[])
    word+=sum([engine['fix'](i,V) for i,d in enumerate(frame[a]) if d],[])
    return word
start9=np.vstack([np.hstack([starts,starts]),np.repeat([1,7],256)]).astype(np.uint8)
log={}
for a in G:
    w=signed(a)
    image=[(x^(a*B(a,x)))+256*(s^(B(a,x)*eta(a,x))) for s in (0,1) for x in Y]
    tmp=start9.copy();seq(tmp,w)
    assert np.array_equal(tmp,start9[:,image])
    seq(tmp,w[::-1]);assert np.array_equal(tmp,start9)
    log[a]=len(w)
sh={}
for a in Y:
    for s in (0,1):
        w=shift(a,s)
        image=[(x^a)+256*(s^r^eta(a,x)) for r in (0,1) for x in Y]
        tmp=start9.copy();seq(tmp,w)
        assert np.array_equal(tmp,start9[:,image])
        sh[a+256*s]=len(w)
print('IV signed moves 61440 and left shifts 262144, length extrema',min(log.values()),max(log.values()),min(sh.values()),max(sh.values()))
# Direct execution of a sign-changing square over marker codes and a beta response.
engine['direct']('Transport',[(tuple(start9[:,2]),signed(1)*2),
    (tuple(start9[:,2]),shift(1,0)),(tuple(start9[:,1]),readers[3])])
put('prices.json',dict(moves=log,translations=sh))
put('receipts.json',run.__globals__['ledger'])
# Reversal. Ask whether the required order of the two helpers can be
# recovered from a hit, the target, and the unsigned product alone.
# One native orientation bit makes it possible. Use both orders for each target.
pairs=[]
for a in G:
    candidates=[(log[b]+log[T[a,b]],b,T[a,b]) for b in G if B(a,b) and b not in [1,7] and T[a,b] not in [1,7]]
    _,b0,c0=min(candidates)
    pairs.extend([(a,b0,c0),(a,c0,b0)])
def fold(op,terms):
    if len(terms)==1:return terms[0]
    k=len(terms)//2
    return op+'('+fold(op,terms[:k])+','+fold(op,terms[k:])+')'
def bitcol(role,i):
    return fold('other',['compare(p%d,%s)'%(a,role) for a in axes if a&engine['dual'][i]])
source=book+['case '+r+' = '+names('p%d'%w[i] for w in pairs) for i,r in enumerate(['goal','early','late'])]
source+=['read hit = compare(p1,goal)']
for j,r in enumerate(['early','late','goal']):
    for i in range(8):source+=['read o%dq%d = '%(j,i)+bitcol(r,i)]
def order(u,w):
    return fold('other',['change(o%dq%d,o%dq%d)'%(u,i,w,j) for i in range(8) for j in range(i+1) if i==j or rows[i]>>j&1])
source+=['read orient = '+order(1,0),'read swap = '+order(0,1),'read hot = other(orient,swap)',
         'refute covers('+names('o2q%d'%i for i in range(8))+',orient)',
         'prove force(hot,1,orient,"free")','prove force(hot,1,other(orient,swap),1)',
         'prove force(hot,0,orient,"infeasible")','prove derive([hot,swap],orient)']
for i in range(8):
    source+=['prove force(hot,1,other(o2q%d,other(o0q%d,o1q%d)),0)'%(i,i,i)]
vv=run('Forward',source,True)
assert vv['orient']==[eta(c,b) for a,b,c in pairs]
undo={a:[a,b,b,c,c] for (a,b,c),orientation in zip(pairs,vv['orient']) if orientation}
assert len(undo)==120
print('IV native positive inverse choices',len(undo),'first',undo[1])
put('undo.json',undo)
put('receipts.json',run.__globals__['ledger'])
from forward import balanced
trials=[]
for w in balanced:
    script=w[3:]+w[:3]
    assert not set(script)&{1,7}
    for x in G:
        ops=engine['fix'](0,script)
        assert play((x,),ops)==(x,)
        trials.append(((x,),ops))
    # All intermediate permutations have already been verified on the entire signed bank.
    z=start9.copy()
    for a in script:seq(z,signed(a))
    assert np.array_equal(z,start9)
engine['direct']('Clean',trials)
print('IV balanced loops',len(trials),'grade returns and',len(balanced)*512,'compiled signed frame returns')
put('receipts.json',run.__globals__['ledger'])
