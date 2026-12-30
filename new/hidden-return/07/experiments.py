"""Generate exact projected diagnostics from actual finite preparations."""
from recurrent import C,save
from transport import aligned,pair
from fractions import Fraction as F
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices
paths={}
def read(n):return json.loads(Path('data',n+'.json').read_text())
def sign(w,i,a):return 2*((w[i%len(w)]>>a)&1)-1
def prefix(key,weights,flags,acts,caption):
    # Once the prefix condition fails, it stays false.
    p=[sum(w*y for w,y in zip(weights,row)) for row in zip(*flags)]
    assert min(p)>0
    M=[[[1,0],[1-b/a,b/a]] for a,b in zip(p,p[1:])]
    paths[key]=path(['lost','kept'],[1-p[0],p[0]],M,[[0,1]]*len(p),acts,caption)
    return p

echo={}
for n,wrap in [(3,True),(5,True),(5,False)]:
    doc=read('word'+str(n));k=str(n) if wrap else 'open'
    end=n*2 if wrap else n-1
    X=[];flags=[];c=[F(0)]*(end+1)
    for w,z in doc['words']:
        for i in range(n if wrap else 1):
            mass=F(z,doc['den']*(n if wrap else 1))
            X.append(mass);acc=1;record=[]
            for j in range(end+1):
                y=sign(w,i,0)*sign(w,i+j,2)
                c[j]+=mass*y;acc*=int(y==1);record.append(acc)
            flags.append(record)
    h=prefix('echo/'+k,X,flags,['W']*end,
        'The diagnostic stays one while B has matched the first X on every date through this tick. It is a projected prefix event, outside the release menu.')
    def cyclic(j):
        if not wrap:return C(j)
        r=j%n
        return ((n-r)*C(r)+r*C(n-r))/n
    assert all(v==cyclic(i) for i,v in enumerate(c))
    echo[k]=dict(c=c,ideal=[C(j) for j in range(end+1)],survive=h)
words=read('fivewords')
flags=[[int(all(a[2]==w[0][0] for a in w[:j+1])) for j in range(4)] for w,z in words]
h=prefix('echo/five',[F(z) for w,z in words],flags,['W']*3,
    'The same prefix diagnostic on the five-name preparation. The second S in each identity is the first S of the next date.')
c=[C(j)/5 for j in range(4)]
echo['five']=dict(c=c,ideal=c,survive=h,count=len(words))
save('echo',echo)

seams={}
for n in (1,3,5):
    doc=read('word'+str(n))
    W=[(w,z) for w,z in doc['words'] if sign(w,0,1)!=sign(w,n-1,2)]
    w,z=max(W,key=lambda e:(len(set(e[0])),e[1]))
    Y=[int(sign(w,i,2)>0) for i in range(n)]
    paths['seam/'+str(n)]=path(['q'+str(i) for i in range(n)],[F(1,n)]*n,
       [matrices(n,lambda i:(i+1)%n)]*n,[Y]*(n+1),['W']*n,
       'One displayed word conditional on its selection. The initial phase is uniform. The diagnostic is B. The full preparation mixes the words with their exact weights.')
    seams[n]=dict(word=w,weight=F(z,doc['den']),rows=[[sign(w,i,a) for i in range(n)] for a in range(7)])
save('seams',seams)
# Return labels are present at use. Condition the displayed run on command class 0.
for b in [1,2,4]:
    m=4//b
    labels=['U'+str(b*i) for i in range(m)]+['E'+str(i) for i in range(m)]
    P=matrices(2*m,lambda j:(j+m)%(2*m))
    goals=[int(i==0) for i in range(2*m)]
    paths['ports/'+str(b)]=path(labels,[F(1,m)]*m+[F()]*m,[P,P],[goals]*3,
        ['join','undo'],'Class zero selected. Uniform upstream representatives of this class. The diagnostic singles out U0. The endpoint has no code probe. The command itself selects the permitted return.')
for m in [2,4,8]:
    for side,z in enumerate(pair(m)):
        paths['clock7/'+str(m)+str(side)]=path([str(i) for i in range(m)],[F(1,m)]*m,
            [matrices(m,lambda i:(i+1)%m)]*m,[[int(v==1) for v in z]]*(m+1),['W']*m,
            'One complementary word with positive overall sign and uniform phase. The complete preparation also mixes its negative and both signs of the other word.')
small={}
for k,z in [('tight',F(1,2)),('loose',F(1,4)),('bad',F(3,4)),('negative',F(-1,2))]:
    a,b=F(1,2),F(3,4)
    achieved=min(a,z)
    law=aligned(a,b,achieved)
    # Coarsening of a true word: (start sign, stay flag) for X.
    states=[(s,h) for s in (-1,1) for h in (True,False)]
    dist=[sum(p for w,p in law.items() if w[0][0]==s and (w[0][0]==w[1][0])==h) for s,h in states]
    M=matrices(4,lambda i:i if states[i][1] else i^2)
    Y=[0,0,1,1]
    paths['menu7/'+k]=path(['− stay','− flip','+ stay','+ flip'],dist,[M]*4,[Y]*5,['W']*4,
        'Projection onto X and its stay flag in the two-phase construction. The failed request uses the feasible endpoint for comparison.')
    small[k]=dict(a=a,b=b,want=z,k=achieved,weights=[[w,p] for w,p in law.items()])
save('aligned',small)
save('paths',paths)
print(len(paths),'paths and',sum(len(z['f']) for z in paths.values()),'new ticks including conditional word diagnostics')
