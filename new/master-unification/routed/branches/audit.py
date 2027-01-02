"""Independent native and finite checks. Use Python 3.12 from this folder."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run,check_output
from itertools import product
from hashlib import sha256
from collections import Counter
import json,sys,re,struct
assert __debug__
exe=Path(sys.argv[1]).resolve()
emit='--emit' in sys.argv
def get(sha,path):
    return check_output(['git','show',sha+':'+path])
def run_native(src,name):
    with TemporaryDirectory() as tmp:
        path=Path(tmp)/name
        for i in range(2):
            b=src if i==0 else re.sub(rb'(?m)^(prove|refute) ',lambda m:b'prove ' if m[1]==b'refute' else b'refute ',src)
            path.write_bytes(b)
            r=run([exe,'run',path], capture_output=True)
            assert r.returncode==2*i,(r.returncode,r.stderr[:400],r.stdout[:400])
            rec=json.loads(r.stdout)['payload']
            assert rec['input']['source_sha256']==sha256(b).hexdigest()
            v=rec['result']
            assert all(j['satisfied']==(not i) for j in v['judgments'])
            if not i:base=v
            else:assert [(j['verdict'],j['evidence']) for j in base['judgments']]==[(j['verdict'],j['evidence']) for j in v['judgments']]
            print(name,'exit',r.returncode,'judgments',len(v['judgments']),'receipt',sha256(r.stdout).hexdigest())
    return base
# The pinned 8×8 alternating form and refinement. No operator matrices given to compile.
J=[22,41,73,134,97,146,148,104]
assert ('8 => vec!'+str(J)).encode() in get('88882ddb0a47443ea5cd85fbff47a9c43714c1f9','new/blueprint-quadratic/audit.rs')
B=lambda x,y:sum((J[i]&y).bit_count() for i in range(8) if x>>i&1)%2
Q=lambda x:(x.bit_count()+sum(B(1<<i,x%2**i) for i in range(8) if x>>i&1))%2
A=[x for x in range(256) if Q(x)]
def label(x):
    if x&(x-1)==0:return 'e'+str(x.bit_length()-1)
    return 'other('+label(x&-x)+','+label(x&(x-1))+')'
L=['model Quiet {','  port [e0,e1,e2,e3,e4,e5,e6,e7]','  compare = '+str([[B(1<<i,1<<j) for j in range(8)] for i in range(8)]),'}']
L+=['g'+str(x)+' = '+label(x) for x in A]
L+=['case bank = ['+','.join('g'+str(x) for x in A)+']']
L+=['read z'+str(i)+' = compare(e'+str(i)+',bank)' for i in range(8)]
S='[turn(g1),turn(g7)]'
L+=['read f = compare(g2,bank)','read h = compare(g1,bank)','read k = compare(g7,bank)',
    'read zero = other(f,f)','q = compile(bank,f,'+S+')','raw = compile(bank,[z0,z1,z2,z3,z4,z5,z6,z7],'+S+')',
    'prove compile(bank,f,'+S+')','refute reuse(bank,f,'+S+')',
    'prove covers([h,k,f],q)','prove covers(q,[h,k,f])','refute covers([h,f],q)','refute covers([k,f],q)',
    'prove reversible(bank,[h,k,f],f,'+S+')','prove force(zero,0,h,"free")',
    'prove reuse(bank,[h,k],'+S+')','prove force([h,k],0,f,"free")']
src=('\n'.join(L)+'\n').encode()
if emit:Path('Quiet.obl').write_bytes(src)
assert Path('Quiet.obl').read_bytes()==src
doc=run_native(src,'Quiet.obl')
v=doc['values']
print('Native collisions',[(j['head'],j['evidence']) for j in doc['judgments'] if j['mode']=='refute'])
assert [j['evidence'].get('collision',j['evidence'].get('colliding_states')) for j in doc['judgments'] if j['mode']=='refute']==[[0,2],[0,20],[0,21]]
print('Native profile counts',sorted(Counter(zip(v['h'],v['k'],v['f'])).items()))
assert len(A)==120 and v['q']['num_classes']==8 and v['raw']['num_classes']==len(A)
C=v['raw']['class_of']
tx=[[C.index(row[i]) for i in C] for row in v['raw']['transitions']]
for g,op in zip((1,7),tx):
    assert [A[i] for i in op]==[x^(g if B(g,x) else 0) for x in A]
    for h in (v['h'],v['k']):assert all(h[i]==h[j] for i,j in enumerate(op))
orbits=[]
seen=set()
for i in range(len(A)):
    if i not in seen:
        t=[i,tx[0][i],tx[1][i],tx[0][tx[1][i]]]
        orbits.append(t);seen.update(t)
print('Grade orbits',sorted(Counter(len(set(t)) for t in orbits).items()))
# Lift the discovered actions. Entries encode destination and power of i.
def lift(policy):
    idx=[];a=[];c=[]
    def extend(rows,U,V):
        base=len(idx)
        idx.extend(rows)
        a.extend((base+i,e) for i,e in U)
        c.extend((base+i,e) for i,e in V)
    X=[(1,0),(0,0)];Y=[(1,1),(0,3)];Z=[(0,0),(1,2)]
    for t in orbits:
        n=len(set(t))
        if n==1 and policy!='real':
            extend(t[:2],X,Z if policy=='grade' else Y)
        elif n==2 and policy=='grade':
            pair=sorted(set(t),key=lambda i:v['f'][i])
            extend(pair,*([X,Z] if v['h'][t[0]] else [Z,X]))
        else:
            extend(t,[(i^1,0) for i in range(4)],[(i^2,2*(i&1)) for i in range(4)])
    rows=range(len(idx))
    def compose(a,c):
        return [(a[j][0],(a[j][1]+p)%4) for j,p in c]
    for op,m in zip((a,c),tx):
        assert compose(op,op)==[(j,0) for j in rows]
        assert all(idx[op[j][0]]==m[idx[j]] for j in rows)
    ac=compose(a,c)
    assert ac==[(j,(p+2)%4) for j,p in compose(c,a)]
    def conflict(bits):
        return next(((j,op[j][0]) for j in rows for op in (a,c) if bits[j]!=bits[op[j][0]]),None)
    signed=[conflict([op[j]!=(j,0) for j in rows]) for op in (a,c)]
    signs=[conflict([op[j][1] for j in rows]) for op in (a,c)]
    assert any(signs) and bool(any(signed))==(policy=='grade')
    # For each exchange orbit pick f=0 and compute its normalized stabilizer involution trace.
    mult=[]
    for h,k in product(range(2),repeat=2):
        def corner(f):
            return [j for j in rows if (v['h'][idx[j]],v['k'][idx[j]],v['f'][idx[j]])==(h,k,f)]
        if h+k==0:
            for f in range(2):
                assert len(corner(f))%2==0
                mult.append(len(corner(f))//2)
            continue
        u=corner(0)
        r=c if not k else a if not h else [(j,(p+1)%4) for j,p in ac]
        assert compose(r,r)==[(j,0) for j in rows]
        assert all(r[j][0] in u for j in u)
        trace=sum((1,0,-1,0)[r[j][1]] for j in u if r[j][0]==j)
        mult+= [m for m in ((len(u)+trace)//2,(len(u)-trace)//2) if m]
    print(policy,'raw',len(idx),'size-two multiplicities',mult,'D',2*len(mult),'signed change collisions',signed,'phase collisions',signs)
    return len(idx),2*len(mult)
assert [lift(label) for label in ('grade','complex','real')]==[(152,12),(216,16),(280,16)]
fork='a59b8c4424b8c1ffdda9bb57f753f4449de26b4f'
fd='new/fork-beal/after/fives26/native/'
good=run_native(get(fork,fd+'TwoFives.obl'),'TwoFives.obl')['values']
bad=run_native(get(fork,fd+'Alias.obl'),'Alias.obl')['values']
assert all(good[f'y{i}']==bad[f'y{i}'][:-1] for i in range(4488))
assert bad['wrong']==[0]*256+[1]
for v in good,bad:
    assert all((v['w4'][i]^v['w0'][i])&v['w20'][i]==(v['y938'][i]^v['w4'][i]&v['w20'][i]) for i in range(len(v['w0'])))
print('Fork native calibration equality',4488*256,'bits; wrong bit on held-out row',bad['wrong'][-1])
# Rerun the reviewed independent polynomial auditor in a fresh tree.
with TemporaryDirectory() as tmp:
    for suffix in ['fives26/native/'+f for f in ('symbolic.py','certificate.json','symbolic.json','TwoFives.obl')]+['bank24/core/cell.json','bank24/four.json']:
        p=Path(tmp)/suffix;p.parent.mkdir(parents=True,exist_ok=True)
        p.write_bytes(get(fork,'new/fork-beal/after/'+suffix))
    print(check_output([sys.executable,'-I','-B',str(Path(tmp)/'fives26/native/symbolic.py')],text=True).strip())
f='d9fcbd66d54314c7ff0d6b7cc3842ac7b9a0f3ce'
Y=struct.unpack('<8192Q',get(f,'new/discovery-marker/machine/raw.bin'))
allbits=(1<<8192)-1
truth=[sum(((x>>k)&1)<<x for x in range(8192)) for k in range(13)]
expected=[sum(((y>>k)&1)<<i for i,y in enumerate(Y)) for k in range(64)]
def rowspace(V):
    piv={}
    def reduce(x):
        for i in sorted(piv,reverse=True):
            if x>>i&1:x^=piv[i]
        return x
    for v0 in V:
        x=reduce(v0)
        if x:piv[x.bit_length()-1]=x
    return len(piv),reduce
def net(path):
    graph=json.loads(get(f,'new/discovery-free/'+path))
    val=[0,allbits]+truth
    for op,a,b in graph['nodes']:
        assert op in ('change','other')
        val.append(val[a]&val[b] if op=='change' else val[a]^val[b])
    assert [val[i] for i in graph['roots']]==expected
    print(path,'products, XOR',graph['ands'],len(graph['nodes'])-graph['ands'],'all',64*8192,'answers matched')
    return graph,val
net('trials/d1/net.json')
net('next/t1/net.json')
net('minimum/net.json')
g,t=net('third/g1/net.json')
G,T=net('freedom/smallNet.json')
data=json.loads(get(f,'new/discovery-free/freedom/small.json'))
prefix=[t[1]]+t[5:15]+[t[i] for i,(op,_,_) in enumerate(g['nodes'],15) if i<data['sites'][0] and op=='change']
P=[t[i] for i in data['pins']]
Z=[t[i] for i in data['sites']]
assert Z==[t[data['guard']]&p for p in P]
dims=[]
for span in (prefix,prefix+Z):
    n,red=rowspace(span)
    assert n==len(span)
    flags=[sum(red(w&p)<<(8192*j) for j,p in enumerate(P)) for w in prefix]
    dims.append((n,len(prefix)-rowspace(flags)[0]))
assert dims==[(154,22),(160,23)]
print('Discovery prefix ranks and shared-factor kernel dimensions',dims)
assert all(T[i] not in Z for i,(op,_,_) in enumerate(G['nodes'],15) if op=='change')
assert all(op!='change' or all(T[i]&t[data['guard']]!=t[data['guard']] for i in (a,b)) for op,a,b in G['nodes'])
assert all(all((x>>(8*i)&255) in (0,255) for i in range(1024)) for x in P+Z+prefix)
D=[x for x in expected if all((x>>(8*i)&255) in (0,255) for i in range(1024))]
assert rowspace(prefix+D)[0]==rowspace(prefix+Z+D)[0]==160
for k in range(64):
    W=prefix+[z for i,z in enumerate(Z) if not k>>i&1]
    assert rowspace(W+D)[0]-rowspace(W)[0]==k.bit_count()
print('Discovery all 64 deletion ranks and no protected old product column in the replacement')
# Recompute the obstruction to a one-helper sparse decoder on the five-pin domain.
info=json.loads(get(f,'new/discovery-free/minimum/certificate.json'))
active=info['mask']
C32=2**32-1
xlinear=[sum(((p&x).bit_count()&1)<<x for x in range(32)) for p in range(32)]
aff=xlinear+[v^C32 for v in xlinear]
redA=rowspace(aff)[1]
redD=rowspace([v&~active for v in aff])[1]
classes={}
for x,y in product(xlinear,repeat=2):
    p=x&y
    v=redD(p&~active)
    w=redA(p)
    assert (v==0)==(w==0)
    assert classes.setdefault(v,w)==w
del classes[0]
def reach(U):
    table={u&~active:u for u in U}
    assert len(U)==len(table)
    residual=0
    for x,y in product(U,repeat=2):
        p=x&y
        if p&~active in table:residual|=p^table[p&~active]
    return residual
cover=max(reach(aff+[w^x for x in aff]).bit_count() for w in classes.values())
assert len(classes)==155 and cover==12 and active.bit_count()==13
a,b,c,d=info['pairs']
helper=xlinear[a]&xlinear[b]; alt=xlinear[c]&xlinear[d]
assert reach([x^y for x in aff for y in [0,helper,alt,helper^alt]])==active
print('Discovery sparse decoder classes',len(classes),'one-helper coverage',cover,'of',active.bit_count(),'two-helper coverage complete')
joint='c1f79b007a3fdfc59c0b58077915cd3bd9d7b841'
for file in ('counted-geometry-verify.js','nonfree-sign-verify.js'):
    rep=json.loads(check_output(['node'],input=get(joint,'new/joint-acquisition-frontier/'+file)))
    print(file,json.dumps(rep,sort_keys=True))
    if file.startswith('counted'):assert rep['native']['q1']==len(A) and rep['inverse']==255
    else:assert rep['D']==12 and rep['dimension']==152
S={3,7,11,12,13,14}
assert Counter(x^y for x in S for y in S if x<y)==Counter(range(1,16))
print('Rank-four support',sorted(S),'all 15 differences once')
print('PASS')
