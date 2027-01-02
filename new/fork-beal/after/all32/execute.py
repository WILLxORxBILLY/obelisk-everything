"""Native replay on actual cells. The full exponential output bank is priced symbolically."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from mixing import *
run,plus,array=lib.run,lib.plus,lib.array
exe=Path(sys.argv[1]).resolve()
w=json.loads(Path('witness.json').read_text())
Q=lib.cell['signs']
core=json.loads(Path('core.json').read_text())
out={}
class Native:
    def __init__(self,name,N):
        self.name=name;self.N=N
        self.S=['model '+name+' { case '+str(N)+' }']
        self.read('blank',[0]*N);self.read('unit',[1]*N)
    def read(self,k,expr):
        self.S.append('read '+k+' = '+(expr if isinstance(expr,str)else array(expr)))
        return k
    def op(self,a,b):return self.read('w'+str(len(self.S)),'other('+a+','+b+')')
    def mult(self,k,A,B):return self.read(k,'change('+plus(A)+','+plus(B)+')')
    def taps(self,Z):
        return [[self.read('s%dt%d'%(i,b),[v>>b&1 for v in col]) for b in range(4)] for i,col in enumerate(zip(*Z))]
    def contrasts(self,X):
        corr=[]
        for i,x in enumerate(X):
            v=x[:]
            def sel(m):return [v[j]for j in bits(m)]
            for a,b in lib.net:v.append(self.mult('s%dv%d'%(i,len(v)),sel(a),sel(b)))
            corr.append(self.read('corr'+str(i),plus(sel(lib.c))))
        return corr
    def check(self,cost):
        val,res=run(exe,self.name,'\n'.join(self.S)+'\n')
        assert res['cost']['checker']==res['cost']['change']==cost
        out[self.name]=res
        return val
def attained(Z):
    for row in Z:assert lib.ingest(w['path'],lib.tape(row))==row
def route():
    Z=[[int(i==j)for i in range(48)] for j in range(-1,48)]
    attained(Z)
    R=Native('Switches',len(Z))
    X=[R.read('sign'+str(i),[Q[v]for v in a]) for i,a in enumerate(zip(*Z))]
    Y=lib.exchange(w['path'],X,R.op)
    R.S+=['prove force(unit,1,'+plus(Y[:7])+',0)','prove force(blank,1,'+Y[-1]+',"infeasible")',
          'prove force(blank,0,'+Y[-1]+',"free")','refute derive('+array(Y[:7])+','+Y[-1]+')']
    v=R.check(0)
    vals=[lib.pack(a)for a in zip(*(v[y]for y in Y))]
    assert vals==[0]+[r['raw']for r in w['rows']for j in range(3)]
    print('49 calibration records, literal switch path and raw rows OK')
def loop():
    Z=list(map(list,product(range(16),repeat=3)))
    R=Native('Loop',len(Z));X=R.taps(Z)
    co=R.read('offset',plus(R.contrasts(X)))
    G=[R.mult('p'+str(j),[X[i][0]for i in bits(a)],[X[i][3]for i in bits(b)])for j,(a,b) in enumerate(w['rows'][-1]['pairs'])]
    Y=R.read('signs',[sum(Q[z]for z in row)%2 for row in Z])
    R.S+=['refute derive([offset],signs)','prove force(offset,1,signs,"free")',
          'prove force(blank,1,signs,"infeasible")','refute derive('+array([co]+G[:6]+G[7:])+',signs)']
    for j,a in enumerate(core['minima']):
        rec=[co]+[G[i]for i in a]
        R.S.append('prove derive('+array(rec)+',signs)')
        got=R.read('fixed'+str(j),plus(rec))
        R.S+=['prove force(unit,1,other('+Y+','+got+'),0)','prove force('+got+',1,signs,1)']
    v=R.check(37)
    table={tuple(row)for row in zip(*(v[g]for g in [co]+G+[Y]))}
    assert table==set(zip(core['requests'][1]['records'],*core['requests'][1]['probes'],core['requests'][1]['targets']))
    print('4096 triples, all 40 distinct solver rows, three repairs OK')
route()
loop()
def joint():
    par=lambda k:k.bit_count()%2
    # Canonical independent samples for 1, raw bits, every ordered a_i d_j,
    # then sign generators and varying actual cells across groups.
    Z=[[0]*48]
    for s in range(48):
        for z in [1,2,4,8]:
            r=[0]*48;r[s]=z;Z.append(r)
    for i,j in product(range(48),repeat=2):
        r=[0]*48;r[i]|=1;r[j]|=8;Z.append(r)
    for k in range(64):
        Z.append([((i+3)*(k+1)^(i>>2)^(k>>1))%16 for i in range(48)])
    for k in range(64):
        r=[0]*48
        for i in bits(k&31):r[3*i]=1
        r[45]=(k>>5)^par(k&31)
        Z.append(r)
    for a,b in product(range(16),repeat=2):
        r=[0]*48;r[0]=a;r[3]=b;r[6]=1;Z.append(r)
    attained(Z)
    R=Native('Joint' ,len(Z))
    X=R.taps(Z);co=R.contrasts(X)
    C=[(R.mult('c%dd%d'%(i,j),[X[i][0]],[X[j][3]]),v)for i,j,v in w['cross']]
    P=[R.mult('p'+str(j),[X[i][0]for i in g['left']],[X[i][3]for i in g['right']])for j,g in enumerate(w['gates'])]
    H=[row['h']for row in w['rows']for _ in range(3)]
    U=[g['v']for g in w['gates']]
    Y={}
    inputs=C+list(zip(P,U))+list(zip(co,H))
    direct=[reduce(xor,(h for h,z in zip(H,row)if Q[z]),0)for row in Z]
    for i in range(6):
        k=1<<i
        Y[k]=R.read('y'+str(k),plus(n for n,v in inputs if v&k))
        target=R.read('goal'+str(k),[int(bool(v&k))for v in direct])
        R.S.append('prove force(unit,1,other('+Y[k]+','+target+'),0)')
    for k in range(1,64):
        x=k&-k
        if k!=x:Y[k]=R.mult('y'+str(k),[Y[k-x]],[Y[x]])
    R.S+=['prove derive([y1,y2,y4,y8,y16,y32],y63)','refute derive([y1,y2,y4,y8,y16],y32)',
          'prove force(blank,0,y32,"free")','prove force(blank,1,y32,"infeasible")']
    for j,u in enumerate(U):
        k=u&-u
        R.S.append('refute force(unit,1,other(goal%d,other(y%d,p%d)),0)'%(k,k,j))
    # One genuine joint future on three retained rows. Expand in the paid basis.
    def local(i,j):return X[i][j] if j<4 else 's%dv%d'%(i,j)
    def delta(actor):
        u=lib.pack(Q[i]for i in lib.cell['actions'][actor])
        return bits(lib.B.get(u^lib.F[0]))
    A,B=delta(0),delta(3)
    assert A==[1,3,12] and B==[0,8]
    future=[Y[7]]
    def times(k,l,r):return R.mult(k,[l],[r])
    for i,S,bit in [(0,A,2),(3,B,1)]:
        for j in S:
            h='ext%dx%d'%(i,j)
            future.append(times(h+'q',times(h,local(i,j),Y[4]),Y[bit]))
    names={(i,j):p for (p,_),(i,j,_)in zip(C,w['cross'])}
    more=0
    for a,b in product(A,B):
        h='extpair%dx%d'%(a,b)
        prev=names.get((3,0)) if (a,b)==(3,0) else None
        if not prev:prev=times(h,local(0,a),local(3,b));more+=1
        future.append(times(h+'q',prev,Y[4]))
    def later(row,x):
        return x^((Q[row[0]]^Q[lib.cell['actions'][0][row[0]]])*H[0])^((Q[row[3]]^Q[lib.cell['actions'][3][row[3]]])*H[3])
    E=[int(later(row,x)&7==7) for row,x in zip(Z,direct)]
    R.read('expected',E)
    R.read('later',plus(future))
    R.S+=['prove force(unit,1,other(expected,later),0)','refute derive('+array(Y[1<<j]for j in range(6))+',later)']
    assert len(set(direct))==64
    v=R.check(432+len(C)+10+57+10+6+more)
    assert v['later']==E and all(any(v[n])for n in future)
    print('two real turns, joint product of rows 1,2,3, terms',len(future),'new pure pairs',more,'ones',sum(E))
    for k,y in Y.items():assert v[y]==[int((r&k)==k) for r in direct]
    for i,j,c in w['cross']:assert v['c%dd%d'%(i,j)][193+48*i+j]==1
    print('full six baseline rows and 57 products, cases',len(Z),'vectors seen',len(set(direct)),
          'ten deletions and',len(C),'isolated ordered corrections witnessed')
joint()
save('native.json',out)
