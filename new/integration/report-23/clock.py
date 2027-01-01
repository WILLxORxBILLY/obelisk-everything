"""Classical state supports. Least equivalence closure compiles each ordered probe list."""
from gate import *
def closure(start,end,bits,loose=False):
 n=len(start);d=len(bits)
 if not d:return [] if all((a==b)==(u==v)for a,u in zip(start,end)for b,v in zip(start,end))else None
 parent=list(range((d+1)*n))
 def root(x):
    while parent[x]!=x:
        parent[x]=parent[parent[x]];x=parent[x]
    return x
 def combine(j,keys):
    seen={};delta=0
    for i,key in enumerate(keys):
        x=root(j*n+i);y=root(seen.setdefault(key,x))
        if x!=y:parent[x]=y;delta+=1
    return delta
 combine(0,start);combine(d,end)
 while True:
    change=0
    for j in range(d):
        change+=combine(j+1,((root(j*n+i),b)for i,b in enumerate(bits[j])))
    for j in reversed(range(d)):
        change+=combine(j,((root((j+1)*n+i),b)for i,b in enumerate(bits[j])))
    if not change:break
 layers=[]
 for j in range(d+1):
    ids={}
    layers.append([ids.setdefault(root(j*n+i),len(ids))for i in range(n)])
 if loose:return None if len(set(end))!=len(set(layers[-1]))else layers
 if len(set(start))!=len(set(layers[0]))or len(set(end))!=len(set(layers[-1])):return
 layers[0]=start;layers[-1]=end
 for a,b,c in zip(layers,layers[1:],bits):
    assert len(set(zip(a,c)))==len(set(zip(b,c)))==len(set(zip(a,b,c)))
 return layers
def stage(a,b,Y,k):
 qs={}
 for r in [1,2,4,8]+([]if k%2 else [9]):
    v=tuple((w['mask'][k]&r).bit_count()%2 for w in Y)
    if len(set(v))>1 and tuple(1-i for i in v)not in qs.values():qs[r]=v
 for n in range(8):
    for q in it.product(qs,repeat=n):
        if any(x==y for x,y in zip(q,q[1:])):continue
        bits=[qs[t]for t in q]
        if len(set(zip(a,b,*bits)))!=len(set(zip(a,*bits)))or len(set(zip(a,*bits)))!=len(set(zip(b,*bits))):continue
        h=closure(a,b,bits)
        if h!=None:return dict(k=k,q=q,layers=h)
 raise ValueError(k)
def packing(n):
 Y=population(n)
 if n==44:X=load('inputs/packing.json')
 if n==16:
    X=[]
    for k in [1,2,3,3,4,5,6,7]:
        X.append([sum(c<<i for i,c in enumerate([w['w'][0]=='C',w['w'][1]=='D',w['w'][4]=='D',w['w'][5]=='A'][:(k>=2)+(k>=3)+(k>=6)+(k>=7)]))for w in Y])
 if n==2:X=[[0,0]]*7+[[0,1]]
 return Y,X
def proof(n):
 Y,X=packing(n)
 K=[1,2,3,4,4,5,6,7]
 rows=[];lower=[]
 for j,k in enumerate(K):
    a=[0]*n if j==0 else X[j-1];b=X[j]
    rows.append(stage(a,b,Y,k))
    t=k-int(j==3)
    groups=defaultdict(list)
    for i,w in enumerate(Y):groups[tuple(w['g'][t+1:])].append(i)
    large=max(groups.values(),key=len)
    if n==44 and j==2:
        prefixes={tuple(w['g'][1:4])for w in Y}
        witness=[sorted(prefixes)[v]for v in [0,1,3,6,8]]
        large=[]
        for v,z in it.combinations(witness,2):
            pair=next([i,l]for i,w in enumerate(Y)for l,u in enumerate(Y)
                if tuple(w['g'][1:4])==v and tuple(u['g'][1:4])==z and w['g'][4:]==u['g'][4:])
            large.append(pair)
        lower.append(5)
    else:lower.append(len(large))
    rows[-1]['conflicts']=large
    assert len(set(b))==lower[-1],(j,k,lower)
 assert len(set(X[-1]))==n
 q=sum(len(s['q']) for s in rows)
 print(n,lower,sum(lower),'history reads',q,[s['q']for s in rows])
 return dict(sizes=lower,steps=rows,history=q,states=sum(lower),words=[w['w']for w in Y])
if __name__=='__main__':save('clock',{str(n):proof(n)for n in (2,16,44)})

def compressed():
 X=load('inputs/temporal.json');seq=[];sizes=[]
 for i,k in enumerate([1,2,3,4,4,5,6,7]):
    st=stage([j//44 for j in range(88)] if not i else X[i-1],X[i],W*2,k)
    assert len(set(X[i]))==2*proofsizes[i]
    sizes.append(len({x for x,w in zip(X[i],W*2) if i>=4 or len(set(w['g'][:k+1]))<=k}))
    seq.append(st)
 assert sizes==[0,2,3,5,12,20,44,88]
 return dict(steps=seq,history=sum(len(s['q'])for s in seq),stale=sizes)
if __name__=='__main__':
 proofsizes=[1,2,5,4,6,10,22,44]
 V=load('inputs/packing.json')
 assert [len({x for x,w in zip(a,W) if i>=4 or len(set(w['g'][:i+2]))<=i+1})for i,a in enumerate(V)]==[0,1,2,3,6,10,22,44]
 save('temporal',compressed())
