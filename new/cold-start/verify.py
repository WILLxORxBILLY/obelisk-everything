"""Integer compilation and word-independent checks."""
from cold import *
import subprocess,tempfile
def bound(k):
    return 2*k**3*(math.comb(k,2)+k+(k-1).bit_length()+1)
def compileword(k):
    # Number of bad triples for each completion, summed over all completions.
    records=[];ids={}
    for r in range(1<<math.comb(k,2)):
        M=masked(k,r)
        for j in range(k):
            J=sum(1<<v for v in reach(M,j))
            for h in range(1<<k):
                if J&h:ids[r,j,h]=len(records);records.append((r,j,h))
    step=[]
    for r,j,h in records:
        M=masked(k,r)
        step.append([(-1 if i==j else ids[r,j,h^M[i]]) if h>>i&1 else ids[r,j,h] for i in range(k)])
    layers=[[1]*len(records)+[0]]
    for _ in range(bound(k)):
        f=layers[-1]
        layers.append([sum(f[a] for a in row)for row in step]+[0])
    current=list(range(len(records)))
    total=sum(layers[-1])
    assert total<k**bound(k)
    tape=[]
    for d in reversed(range(bound(k))):
        amounts=[sum(layers[d][step[q][i]] for q in current) for i in range(k)]
        assert sum(amounts)==total
        total,i=min((v,i)for i,v in enumerate(amounts))
        assert total<k**d
        tape.append(i)
        current=[step[q][i] for q in current if step[q][i]>=0]
        if not current:break
    assert not current
    return ''.join(map(str,tape))
def minword(k):
    # Each integer represents a set of initial syndromes. For each row, record
    # where it is one. Enumerate canonical words, INCLUDING adjacent repeats.
    N=1<<k
    start=[sum(1<<x for x in range(N)if x>>i&1)for i in range(k)]
    tables=[masked(k,x)for x in range(1<<math.comb(k,2))]
    full=[[sum(1<<x for x in range(N)if any(x>>i&1 for i in reach(M,j)))for j in range(k)]for M in tables]
    def search(d,q,r,seen,counts):
        if d==0:return '' if seen==full else None
        for i in range(min(q+1,k)):
            c=counts.copy();c[i]+=1
            if sum(max(0,k-j)for j in c)>d-1:continue
            A=[];H=[]
            for row,hits,M in zip(r,seen,tables):
                h=hits.copy();h[i]|=row[i];H.append(h)
                A.append([row[j]^(row[i] if bit(M,i,j) else 0) for j in range(k)])
            a=search(d-1,max(q,i+1),A,H,c)
            if a is not None:return str(i)+a
    for d in range(k*k,len(T[k])+1):
        a=search(d,0,[start]*len(tables),[[0]*k]*len(tables),[0]*k)
        if a is not None:return a
def paths():
    out=[]
    for k in range(1,9):
        L=(k*k+1)//2;dist=Counter();pair=None
        for p in permutations(range(k)):
            a=1+p[0]+sum((j-i)%k for i,j in zip(p,p[1:]))
            b=k-p[0]+sum((i-j)%k for i,j in zip(p,p[1:]))
            assert a+b==k*k+1 and min(a,b)<=L
            dist[min(a,b)]+=1
            if pair is None or pair[0]<min(a,b):pair=(min(a,b),p)
            # Direct path evolution to each predicted first hit and next read.
            z=[0]*k
            for i,j in zip(p,p[1:]):z[i]|=1<<j;z[j]|=1<<i
            for sign,finish in [(1,a),(-1,b)]:
                h=1<<p[0];tapbit=0
                end=min(k*((finish+k-1)//k),L) if finish<=L else finish
                for t in range(1,end+1):
                    i=(t-1)%k if sign==1 else k-1-(t-1)%k
                    if h>>i&1:
                        h^=z[i];tapbit^=int(i==p[-1])
                    assert tapbit==int(t>=finish)
        print('paths',k,math.factorial(k),'deadline',L,'max observed',max(dist))
        out.append(dict(k=k,deadline=L,example=pair[1],counts=[dist[t]for t in range(1,L+1)]))
    write('paths',out)

with tempfile.TemporaryDirectory()as tmp:
    target=tmp+'/check'
    subprocess.run(['g++','-std=c++17','-O3','verify.cpp','-o',target],check=True)
    A=[]
    for k,w in T.items():
        rec=json.loads(subprocess.check_output([target,str(k),''.join(map(str,w)),','.join(map(str,READ[k]))]))
        assert sum(rec['first'])+rec['disconnected']==rec['cases']==1<<(math.comb(k+2,2)-1)
        for t,(r,x,y)in zip(READ[k],rec['witness']):
            M=input_table(k,r,x,y);hits=[]
            for i,j in enumerate(w,1):
                M=move(M,j+2,0)
                if i in READ[k] and tap(M):hits.append(i)
            assert hits==[t]
        print('cold',k,'cases',rec['cases'],'bottom',rec['disconnected'],'turns',len(w),'samples',len(READ[k]),'sole last',rec['unique'][-1])
        A.append(rec)
    write('cert',A)
for k in (1,2,3):
    v=minword(k)
    assert v and len(v)==len(T[k])
    print('exact minimum full observation',k,v,'counting bound',bound(k),'compiled',compileword(k))
paths()
