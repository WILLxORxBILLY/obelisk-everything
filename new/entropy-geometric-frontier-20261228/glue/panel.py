"""The original 4382 rows. One fixed pre-answer chart, separate initial delays."""
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
import os,hashlib,csv,sys,json
if not __debug__:raise RuntimeError('use assertions')
os.chdir(Path(__file__).resolve().parent)
def save(key,v):
    p=Path(key+'.json')
    t=json.dumps(v,separators=(',',':'),default=str)+'\n'
    if '--build' in sys.argv:p.write_text(t)
    assert p.read_text()==t
src=Path('../signed/atlas/partition1.csv')
assert hashlib.sha256(src.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
rows=[tuple(map(int,r[:4]))for r in list(csv.reader(src.read_text().splitlines()))[1:]]
assert len(rows)==4382 and sum(r[-1]for r in rows)==150528
file=Path('../cycle/winner.txt')
assert hashlib.sha256(file.read_bytes()).hexdigest()=='940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c'
s=list(map(int,file.read_text().strip()))
I=range(512)
W=[sum(s[(i+j)%512]<<j for j in range(9))for i in I]
assert sorted(W)==list(I)
for k in range(286):assert rows[k]==(k,0,1 if k<269 else -1,512)
for a in range(8):
    for i in I:assert rows[286+512*a+W[i]]==(286+a,W[i],1-2*s[i],1)
b=[sum(s[(i+j)%512]for j in [0,4,6,10])%2 for i in I]
assert sum(b)==256
# Nonvanishing modulo one prime certifies the real matrix and permits inversion.
L=1000003
assert all(L%i for i in range(2,1001))
def rank(R):
    piv={}
    for row in R:
        u={i:x%L for i,x in row.items()if x%L}
        while u:
            k=min(u)
            if k not in piv:
                t=pow(u[k],-1,L)
                piv[k]={a:v*t%L for a,v in u.items()}
                break
            t=u[k]
            for i,w in piv[k].items():
                m=(u.get(i,0)-t*w)%L
                if m:u[i]=m
                else:u.pop(i,None)
    return len(piv)
def poly(a):
    while a and not a[-1]:a.pop()
    return a
def div(u,v):
    t=[0]*max(0,len(u)-len(v)+1);u=u[:]
    while len(u)>=len(v):
        k=len(u)-len(v);t[k]=u[-1]*pow(v[-1],-1,L)%L
        for j,w in enumerate(v):u[k+j]=(u[k+j]-w*t[k])%L
        poly(u)
    return t,u
def sub(u,v,w):
    t=u+[0]*max(0,len(v)+len(w)-1-len(u))
    for i,x in enumerate(v):
        for j,y in enumerate(w):t[i+j]=(t[i+j]-x*y)%L
    return poly(t)
def conv(u,v):
    return [sum(u[(k-i)%512]*v[i] for i in I)%L for k in I]
def inverse():
    u,v=[L-1]+[0]*511+[1],poly(b[:])
    m,n=[],[1]
    while v:
        a,r=div(u,v)
        m,n=n,sub(m,a,n)
        u,v=v,r
    assert len(u)==1
    z=[(m[i] if i<len(m)else 0)*pow(u[0],-1,L)%L for i in I]
    assert conv(b,z)==[1]+[0]*511
    return z
inv=inverse()
def chart(c):
    # Labels 0..268 always hold the corresponding plus. First c addresses take a minus.
    R=list(range(269))+list(range(269,269+c))+list(range(17-c))
    R+=list(range(269,269+c))+list(range(17-c,25-2*c))
    # Give the 278 pure cells local IDs 0..277. Active minus and plus use 278..285, 286..293.
    P=list(range(17-c))+list(range(25-2*c,269));N=list(range(269+c,286))
    X=list(range(len(P)));Y=list(range(len(P),278))
    A=list(range(278,286));B=list(range(286,294))
    assert len(R)==294 and len(set(R))==269+c and len(P)==261+c and len(N)==17-c
    ids=[(R[i],int(i>=269))for i in P+N]+[(R[i],h)for h in [1,0]for i in range(286,294)]
    d={v:i for i,v in enumerate(ids)}
    assert len(d)==294
    signs=[h for _,h in ids]
    units=[0]*294
    # Count half-units from original raw rows via phase lookup.
    for name,raw,sign,w in rows:
        y=int(sign<0) if name<286 else b[W.index(raw)]
        units[d[R[name],y]]+=w
    assert all(t%256==0 for t in units)
    z=[t//256 for t in units]
    assert z==[2]*278+[3]*c+[1]*(8-c)+[1]*c+[3]*(8-c)
    assert sum(t*u for t,u in zip(z,signs))==42
    masks=[(0,X[:4],Y[:4])]
    for main,second in ((X,Y),(Y,X)):
        for k in range(1,len(main)):
            alt=main[:4];alt[k%4 if k<4 else 0]=main[4] if k<4 else main[k]
            masks.append((0,alt,second[:4]) if main==X else (0,second[:4],alt))
    assert len(masks)==277
    masks.append((0,X[:6],Y[:3]))
    E=[(0,i)for i in range(1,8)]+[(1,2)]
    def edge(j,i,l,negative):
        V,F=(A,Y) if negative else (B,X)
        select=[V[i],V[l]]
        select+=F[:4-sum(z[k] for k in select)//2]
        return (j,X[:4],select)if negative else(j,select,Y[:4])
    masks.extend(edge(0,i,l,True)for i,l in E)
    masks.extend(edge(0,i,l,False)for i,l in E[:-1])
    masks.extend(edge(j,i,l,True)for j in range(1,512)for i,l in E)
    bonus=edge(0,1,2,False)
    assert len(set(map(str,masks+[bonus])))==4382
    for j,x,y in masks+[bonus]:
        assert len(set(x+y))==len(x+y) and all(signs[i]==0 for i in x) and all(signs[i] for i in y)
        assert (sum(z[i]for i in x),sum(z[i] for i in y))in [(8,8),(12,6)]
    return dict(c=c,names=R,pure=P+N,cells=ids,sizes=z,masks=masks,extra=bonus)
def derivative(row,mode):
    j,x,y=row
    h=len(x)==6 and len(y)==3 and all(i<278 for i in x+y)
    D={i:-216 for i in range(261+mode,286)}
    for i in x:D[i]=D.get(i,0)-91*(4 if h else 9)
    for i in y:D[i]-=91*(16 if h else 9)
    return D
def check(d):
    c=d['c'];masks=d['masks']
    first=[derivative(r,c)for r in masks[:293]]
    N=dict.fromkeys(range(294),1)
    assert rank(first+[N])==294
    block=[{k:v for k,v in derivative(r,c).items() if k>=278} for r in masks[293:301]]
    assert rank(block)==8
    # At fixed delay residual differences at the count are the same multiple of area differences.
    first.append(derivative(d['extra'],c))
    diffs=[{k:t.get(k,0)-first[0].get(k,0)for k in set(t)|set(first[0])}for t in first[1:]]
    assert rank(diffs+[N])==294
    assert rank([{k:v+216 for k,v in t.items()}for t in block])==8
    print('attachments to minus',c,'labels',len(set(d['names'])),'first rank 294 | later 8 | equality ranks 294,8')
def evaluate(d):
    C=json.loads(Path('../mass/mass.json').read_text())
    assert C['trace']==[1-2*t for t in b] and W==C['raw']
    tests=[]
    for k,m in enumerate(C['models']):
        fl=[Q(x)for x,n in m['flats']for _ in range(n)]
        distrib=[]
        for y in [0,1]:
            a=[fl[i]for i in d['pure']]
            for h in [1,0]:
                for i in range(8):
                    r=Q(m['a'])*Q(m['w'][i])*(1+(1 if y==h else -1)*Q(m['z'][i]))/2
                    a.append(r+(0 if h else fl[17+i]))
            assert sum(a)==1
            distrib.append(a)
        vals=[]
        for j,x,y in d['masks']+[d['extra']]:
            v=distrib[b[j]]
            p=sum(v[t]for t in x);q=sum(v[t]for t in y)
            U=4*p*q/(p+q)
            vals.append((U,3*(Q(m['b'])**2+U)**2-64*U))
        passed=sum(t==0 for _,t in vals[:-1]);equal=sum(u==vals[0][0] for u,_ in vals)
        assert (passed==4381)==(equal==4382)==(k==0)
        print(m['name'],'cross',passed,'equal to first',equal)
        tests.append([passed,equal])
    return tests
if __name__=='__main__':
    for c in range(9):check(chart(c))
    d=chart(0);d['trials']=evaluate(d)
    save('panel',d)
    print('PASS')
