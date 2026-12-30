"""Build the atlas from the earlier native programs and attained packet support."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from collections import Counter
import subprocess,sys,os,runpy,io,contextlib,hashlib,csv,json
if not __debug__:raise RuntimeError('Enable assertions')
here=Path(__file__).resolve().parent
os.chdir(here)
dest=here/'atlas'
dest.mkdir(exist_ok=True)
work=Path(sys.argv[1]).resolve()
with contextlib.redirect_stdout(io.StringIO()):
    e=runpy.run_path('../enact/panels.py')
api=e['api']
def native(name):
    src=(here/name).resolve()
    blob=subprocess.check_output([work/'target/debug/obelisk-lang','run',src],
          cwd=work,env=dict(os.environ,LEAN_PATH=str(work/'tree')))
    d=json.loads(blob)['payload']
    assert d['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    assert d['result']['all_satisfied']
    return d['result']['values']
dispatch=native('../enact/Dispatch.obl')
passage=native('../enact/Passage.obl')
turns=[]
for i,(s,j) in enumerate(product((1,2),range(3))):
    pair=[passage['probe0'][i],passage['probe1'][i]]
    word={(1,1):'1100',(1,0):'01',(0,1):'10'}[tuple(pair)]
    steps=[[j,(-j)%3,s]]
    for idx in map(int,word):
        r=steps[-1].copy()
        r[idx],r[idx+1]=(2*r[idx]-r[idx+1])%3,r[idx]
        steps.append(r)
    assert steps[-1]==[(j+s)%3,(-j-s)%3,3-s]
    for k,tag in enumerate('qmn'):
        assert (passage[tag+'0'][i],passage[tag+'1'][i])==(steps[-1][k]!=1,steps[-1][k]!=2)
    turns.append(dict(s=s,j=j,steps=steps,probes=pair,word=word))
groups=[269,17,8]
C=e['C']
keys=e['keys']
ports=api['counters']
inc=[[e['v'][api['col'](i)][j] for j in range(26)] for i in range(36)]
freq=Counter(api['packet'].values())
labels=[next(k for k,v in api['packet'].items() if v==i) for i in range(26)]
assert sum(row[j]*freq[j] for row in inc for j in range(26))==930
count=[]
for row in inc:
    cat=Counter(e['kind'](k) for k,j in api['packet'].items() if row[j])
    count.append(keys.index(tuple(cat[i] for i in range(4))))
four=[e[k] for k in 'XYYZ']
fixed=(21,0,1,1,2)
def menu(t):
    selected=[j for i,n in enumerate(t) for j in [r for r,v in enumerate(count) if i==v][:n]]
    a,p,m,b=e['profile'](t)
    assert len(selected)==a
    return dict(groups=t,selected=selected,edges=[a,p,m,b],n=a+p+m+b)
def routed(ts,share):
    W=e['route'](ts,share)
    return [next(iter(g)) if len(g)==1 else None for g in
        [{W[h] for h in C if C[h]==(0,0)},{W[h] for h in C if C[h]==(0,1)},
         {W[h]/8 for h in C if C[h]==(1,0)}]]
# Full ready interface. First selection by equal odds, then completion
# on the same viable packet interface. Count either orientation equally.
assert Counter(e['kind'](k) for k in api['packet'])=={0:12,1:270,2:18,3:10}
prob=F(270,288)
for j in range(1,11):
    prob=(270+j*prob)/(288+j)
    assert prob==F(15,16)
all_ready=[F(298,310)*prob/269,F(298,310)*(1-prob)/17,F(12,310)/8]
scenarios=[
 ('opt','Four slots',routed(four,F(87,149)),True),
 ('fixed','Best fixed menu',routed([fixed],F(5,286)),True),
 ('all','All ready',all_ready,True),
 ('half','Half split',routed(four,F(1,2)),True),
 ('stuck','Idle at target',[F(1,294)]*3,False),
 ('idle','Idle equilibrium',[F(1,302),F(1,302),F(2,302)],False),
 ('history','Equal histories',[F(1,287),F(1,287),F(1,2296)],True)]
def avg(p,f):return sum(g*x*f(x,i) for i,(g,x) in enumerate(zip(groups,p)))
def expand(p):return [x for n,x in zip(groups,p) for _ in range(n)]
def determinant(table):
    a,b,c,d=table
    return d-(c+d)*(b+d)
rows=[]
names=[]
for key,label,p,moving in scenarios:
    assert all(p) and sum(expand(p))==1
    d=abs(p[0]*269-p[1]*17);U=8*p[2];t=d*d+U
    A=avg(p,lambda x,i:x)
    Z=avg(p,lambda x,i:x*x)
    s=p.copy()
    if not moving:s[2]/=2
    L=avg(p,lambda x,i:(1-x)*(x-s[i]))
    K=A-L
    table=[1-A-K+Z,K-Z,A-Z,Z]
    delta=determinant(table)
    assert min(table)>0 and delta==Z-A*A+A*L
    assert (min(s)==F(1,294))==(delta==0)==(key=='opt')
    status=[[F(0)]*3 for _ in range(2)]
    for i,x in enumerate(p):
        for bit in (0,1):
            w=groups[i]*x*(x if bit else 1-x)
            for k,z in enumerate([1-x,x-s[i],s[i]]):status[bit][k]+=w*z
    assert sum(status[0])+sum(status[1])==1
    for i in range(2):
        for j in range(3):
            assert table[2*i+int(j==2 or i and j==1)]>=status[i][j]
    rows.append(dict(key=key,label=label,p=p,s=s,pivot=moving,minimum=min(s),d=d,U=U,t=t,
        V=1-t,residual=64*U-3*t**2,first=A,overlap=Z,stop=K,delta=delta,
        table=table,status=status,spread=Z-A*A,blocked=A*L,raw=[p[0],p[1],p[2]/512]))
    print(label,'p',*p,'floor',min(s),'U',U,'depth',d,'det',delta)
    for i,(mass,success) in enumerate(zip(expand(p),expand(s))):
        names.append([key,i,('aligned' if i<269 else 'mixed' if i<286 else 'active'),
                      mass,success,mass/(512 if i>=286 else 1)])
assert rows[0]['residual']==rows[4]['residual']==0 and rows[3]['residual']!=0
assert rows[1]['minimum']==F(881,259116)
# Each status table gives the six input atoms of the Boolean meter.
def signed(bits,row):
    st=row['status']
    k=[sum(r*b for r,b in zip(st[i],bits[3*i:3*i+3])) for i in (0,1)]
    return k[1]-row['first']*sum(k)
valid=[x for x in product(range(2),repeat=6) if signed(x,rows[0])==0
    and signed(x,rows[2])>0 and signed(x,rows[4])>0]
assert valid==[(0,0,1,0,1,1)]
print('64 bits-of-report functions. Three necessary tests leave',valid)
with open(dest/'records.csv','w',newline='') as out:
    w=csv.writer(out,lineterminator='\n')
    w.writerow(['law','record','kind','name_mass','success','raw_mass'])
    w.writerows(names)
bank=dict(laws=rows,turns=turns,profiles=labels,counters=[k+str(i) for k,i in ports],
          multiplicity=[freq[i] for i in range(26)],incidence=inc,types=count,keys=keys,
          menus=list(map(menu,four+[fixed])),groups=groups)
(dest/'source.json').write_text(json.dumps(bank,default=str,indent=1)+'\n')
print('36 × 26 incidence, 930 indexed hits, 287 histories, 6 actuator paths,',len(names),'law-record pairs')
print('PASS')
