"""Aperture on the shared six-bin experiment, including authenticated receipt gates."""
from residual import *
from walk import kernel,dis,serial,audit,taps
from math import lcm
from collections import Counter

def verified_cube():
    G=S.Matrix(read_six()['integer_rows'])
    d=[lcm(*(x.q for x in r)) for r in G.inv().T.tolist()]
    assert d==[1]*7+[3,1,4]
    Z=G.inv()*S.diag(*d)
    step,B,C=kernel(6)
    W=B*Z;base=S.Matrix([sum(max(0,-q) for q in w) for w in W.tolist()])
    cube=S.Matrix(list(product([0,1],repeat=10))).T
    T=W*cube+base*S.ones(1,1024)
    assert min(T)>=0 and sum(base)==81 and C*W==S.zeros(5,10)
    assert all(sum(W[r,j] for r,v in enumerate(dis(6)) if v[0]==i)==0 for i in range(6) for j in range(10))
    P=T
    for k in range(1,7):
        P=4*step*P
        for j,(t,i) in enumerate(taps(5)):
            if k==t:
                y=C[i,:]*P
                assert y==S.ones(1,1024)*y[0]+d[j]*cube[j,:]
    M,_=audit(6,6)
    assert C*P==((C*P)[:,0]*S.ones(1,1024))+4**6*M[6]*Z*cube
    return Z,base,W,M
def read_six():return json.loads(Path('../15/source/six.json').read_text())
def issued():
    return [v for t in range(1,5) for v in [-1]+[i for i,(k,j) in enumerate(taps(5)) if k==t]]
def gate(rows,name,select=False):
    # The decoder uses only the current point. A letter tells fold, bit or fault.
    r=len(rows);zero=(0,)*r
    live=[{zero:0}];n=1;edges={x:{} for x in 'F01'}
    def add(v,j,b):return tuple(x+b*y[j] for x,y in zip(v,rows))
    jobs=[j for j in issued() if j<0 or not select or any(row[j] for row in rows)]
    for j in jobs:
        nextrow={}
        for v,s in live[-1].items():
            for bit in ([0] if j<0 else [0,1]):
                w=v if j<0 else add(v,j,bit)
                if w not in nextrow:nextrow[w]=n;n+=1
                edges['F' if j<0 else str(bit)][s]=nextrow[w]
        live.append(nextrow)
    levels=[len(v) for v in live]
    where=[j for j,V in enumerate(live) for k in V]
    gate={};reverse={}
    for a,D in edges.items():
        assert len(set(D.values()))==len(D)
        for x in set(D)-set(D.values()):
            y=x
            while y in D:y=D[y]
            D[y]=x
        p=[D.get(i,i) for i in range(n)]
        assert sorted(p)==list(range(n)) and all(where[j]<=where[i]+1 for i,j in enumerate(p))
        gate[a]=p;reverse[a]=[0]*n
        for i,j in enumerate(p):reverse[a][j]=i
    gate['!']=reverse['!']=list(range(n))
    failed=set()
    for layer in live[:-1]:
        failed={p[i] for p in gate.values() for i in failed}|set(layer.values())
    assert not failed&set(live[-1].values()) and len(failed)==n-levels[-1]
    words=[];counts=Counter();sign=Counter()
    for u in product([0,1],repeat=10):
        word=''.join('F' if j<0 else str(u[j]) for j in jobs)
        v=tuple(sum(x*b for x,b in zip(y,u)) for y in rows);counts[v]+=1;sign[v]+=1-2*u[0]*u[8]*u[9]
        path=[0]
        for c in word:path.append(gate[c][path[-1]])
        assert path[-1]==live[-1][v]
        for a,i,j in zip(word,path,path[1:]):assert reverse[a][j]==i
        if u in ((0,)*10,(1,)*10,(1,0)*5):words.append([word,path,list(v)])
    score=F(sum(x*x for x in counts.values()),1024**2)
    # An autonomous issuer reports its own stopping date and tolerates junk after a flag.
    M=sum((len(levels)-j)*d for j,d in enumerate(levels))
    bias=Counter([F(sign[v],n) for v,n in counts.items()])
    order={F(1):1,F(-1):2,F(-1,2):3,F(0):4,F(1,2):6}
    period=lcm(2,*(order.get(m,0) for m in bias))
    return dict(jobs=jobs,autonomous=M,bias={str(x):y for x,y in sorted(bias.items())},
                period=period,name=name,rows=rows,levels=levels,total=n,words=words,score=score,
                multiplicities=sorted(Counter(counts.values()).items()),gates=gate)
def experiment():
    Z,base,W,M=verified_cube()
    eye=S.eye(10)
    rows={'complete':eye,'last':256*M[4]*Z,'rim':4096*(M[6][0,:]-M[6][4,:])*Z,
          'cut':4096*M[6][0,:]*Z,'menu':4096*M[6]*Z,
          'first':eye[0,:],'late':eye[9,:],'blind':S.zeros(1,10)}
    studies={}
    for k,A in rows.items():
        assert all(v.q==1 for v in A)
        s=gate([list(map(int,r)) for r in A.tolist()],k)
        print(k,A.rank(),s['levels'],s['total'],s['score'])
        s['rank']=A.rank()
        alt=gate(s['rows'],k,True)
        assert all(s[j]==alt[j] for j in ['bias','score','multiplicities'])
        s['select']=alt
        studies[k]=s
    assert studies['complete']['total']==2344
    assert studies['blind']['total']==15
    save('cube',dict(base=[int(v) for v in base],axes=serial(W),Z=serial(Z),steps=issued()))
    save('aperture',studies)
if __name__=='__main__':experiment()
