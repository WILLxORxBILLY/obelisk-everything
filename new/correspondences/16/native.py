import sys,tempfile,subprocess,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from audit import *
def vec(x):return '['+','.join(x)+']'
def lit(a):
 def string(m,s):return ''.join(s if m>>i&1 else 'I' for i in range(8))
 return 'word("'+string(a,'X')+'","'+string(L[a],'Z')+'")'
def run(src,rev=False):
 if rev:src=src.replace('prove ','ZZ ').replace('refute ','prove ').replace('ZZ ','refute ')
 with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'Bank.obl';p.write_text(src)
    z=subprocess.run([sys.argv[1],'run',str(p)],capture_output=True)
    if not z.stdout:raise ValueError(z.stderr.decode()[:400])
    r=json.loads(z.stdout)['payload']
    assert r['input']['source_sha256']==sha(src)
    R=r['result']
    assert R['all_satisfied']!=rev and all(j['satisfied']!=rev for j in R['judgments'])
    return R['values'],len(R['judgments']),R['occurrences']['total_leaf_occurrences']
def sha(s):return hashlib.sha256(s.encode()).hexdigest()
def header(name,V,n=2):
 ports=['p'+str(i) for i in range(len(V))]
 return ['model '+name+' { port '+vec(ports)+' case '+vec(['c'+str(i) for i in range(n)])+' compare = '+str([[hit(x,y) for y in V] for x in V])+' }']
def put(a):
    k='s'+str(len(lines));lines.append(k+' = '+a);return k
def other(a,b):return put('other('+a+','+b+')')
def change(a,b):return put('change('+a+','+b+')')
def comp(a,b):return put('compare('+a+','+b+')')
def prod(a,b):return put('enact('+a+','+b+')')
def iv(a):return prod(a,'"inv"')
def sign(a):return prod(a,'"sign"')
def write(n,X):lines.append('read '+n+' = '+vec(list(map(str,X))))
def done():return '\n'.join(lines)+'\n'
def verify(name,src,values):
    global instances,total
    if name:
        p=Path(name+'.obl')
        if '--write'in sys.argv:p.write_text(src)
        assert p.read_text()==src
    instances+=1;digest.update(src.encode())
    count=sum(l.startswith(('prove ','refute '))for l in src.splitlines());total+=count
    if len(sys.argv)>1:
        v,n,o=run(src)
        assert all(v[k]==r for k,r in values.items())and n==count,(name,count,n)
        run(src,True)
def test(w,r,k):
 global lines
 t,a,x=w['tag'],w['a'],w['x']
 V=w['start'].copy()
 if k:move(V,a,7)
 d,sides=r;Z=[(None,0)]+list(sides[k].items())
 lines=header('Cut',V,len(Z));p=['p'+str(i)for i in range(9)]
 zero=comp('p0','p0')
 raw=[comp(p[i],p[j])for i,j in pairs];cols=[[]for _ in M]
 for e,z in Z:
    if not e:
        for c in cols:c.append(zero)
        continue
    i,j=e;g=put('turn('+p[i]+','+p[j]+')')
    dd={h:other(raw[h],comp(g,p[u^v^j]))for h,(u,v)in enumerate(pairs)if j in (u,v)}
    for c,m in zip(cols,M):c.append(reduce(other,[y for h,y in dd.items()if m>>h&1],zero))
 names=['b'+str(i)for i in range(4)]
 expected={}
 for h,c in enumerate(cols):
    write(names[h],c);expected[names[h]]=[(sig(z,M)>>h)&1 for e,z in Z]
 write('idle',[int(e==None) for e,z in Z]);write('rightHit',[int(e==(a,7)) for e,z in Z])
 for name in ['idle','rightHit']:lines+=['prove covers('+vec(names)+','+name+')','prove derive('+vec(names)+','+name+')']
 lines+=['refute covers(b0,idle)']
 verify(t+('Pop'if k else 'Push') if x==128 and a==6 else '',done(),expected)
def tr():
 global lines
 lines=header('Triple',[128,36],2)
 u=lit(128)
 # choose an actually hot triple
 w=next(w for w,p in words()if len(set(w[:3]))==3)
 revs=[];truth=[];back=[]
 for q in (w[:3],w[:3][::-1]):
    X=put(u);base=X;v=128;A=[]
    for a in q:
        assert hit(v,H[a]);v=mul(v,H[a]);A.append(put(lit(H[a])));X=prod(X,A[-1])
    revs.append(sign(X));truth.append(v>>8)
    for a in reversed(A):X=prod(X,iv(a))
    back.append(sign(prod(iv(base),X)))
 write('orderBit',revs);write('restored',back);write('goal',[0,1])
 write('same',[0,0]);write('phase',truth);lines+=['refute covers(same,goal)','prove force(same,0,goal,"free")','prove derive([phase],goal)']
 verify('Order',done(),{'orderBit':truth,'restored':[0,0]})
digest=hashlib.sha256();instances=total=0
tr()
from triangle import trial,anchored
def tri(q):
 global lines
 w=next(w for w in W if mul(w['x'],w['x'])>>8==q)
 a,x=w['prepared'][w['a']],w['x']
 rr=anchored(w,[221,181][q])
 lines=header('Lock',[a,x,x,[221,181][q]],len(rr));C=[[]for _ in range(7)]
 for b,e,t,v in rr:
    r=['p0','p1','p2']
    if b:r[1]=put('turn(p0,p1)')
    if e:
        i,j=e;r[j]=put('turn('+r[i]+','+r[j]+')')
    A,X,J=r
    f=other(other(comp(A,'p0'),comp(X,'p0')),comp(J,'p1'))
    for c,g in zip(C,[b,comp(X,J),f,int(t!=2),int(t==1),comp(A,X),other(comp(A,J),comp(other(A,X),"p3"))]):c.append(g)
 ns=['before','pulse','pin','passBit','fire','side','single']
 for n,c in zip(ns,C):write(n,c)
 lines+=["prove derive([before,pulse,single],passBit)","prove derive([before,pulse,single],fire)",'refute covers([before,pulse,side],passBit)','prove force(before,0,passBit,"free")','prove covers([before,pulse,pin],passBit)','prove derive([before,pulse,pin],passBit)','prove derive([before,pulse,pin],fire)']
 verify('Lock'+str(q),done(),{"single":[v[1]^v[9]^v[10]for b,e,t,v in rr],'pulse':[v[0]for b,e,t,v in rr],'pin':[v[6]^v[7]^v[8]for b,e,t,v in rr]})
for q in range(2):tri(q)
for w,r in zip(W,rows):
 for k in range(2):test(w,r,k)
print('native corpus',instances,total,digest.hexdigest())
