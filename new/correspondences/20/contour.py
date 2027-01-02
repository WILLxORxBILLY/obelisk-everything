"""Fixed observation order on the actual raw relation. Generate exact certificate."""
from pathlib import Path
import os,sys,itertools,struct,hashlib,collections,json
os.chdir(Path(__file__).resolve().parent)
raw=Path('raw.bin').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='abdcfd707db656ed0541f6b6657d4fe07d382b0d7cb583be5511db1dbf6ff8d5'
W=struct.unpack('<8192Q',raw)
def dest(i):return (W[i]>>48)&1023
def bit(i):return W[i]>>47&1
keys=[k for k in range(1024)if any(t!=k<<48 for t in W[k*8:k*8+8])]
S=[k*8+c for k in keys for c in range(8)]
assert len(S)==1848
R=list(range(8192))
for i in R[:]:
    assert bool(bit(i))==(dest(i)!=i//8)
    if bit(i):
        j,=[t for t in range(dest(i)*8,dest(i)*8+8)if dest(t)==i//8]
        R[i]=j
assert all(R[R[i]]==i for i in R)
assert sum(map(bit,S))==460
def orbit(order):
    p=[0]*8
    for i,t in enumerate(order):p[t]=order[(i+1)%8]-t
    s=S[0];path=[]
    for _ in S:
        path.append(s);t=R[s];s=t+p[t&7]
    assert s==S[0]and len(set(path))==len(S)
    return path
def inject(w,k):
    T=w+w
    return len({T[i:i+k]for i in range(len(w))})==len(w)
def shortest(w):
    a=10;b=16
    while b<len(w)and not inject(w,b):a=b;b*=2
    b=min(b,len(w))
    if b==len(w)and not inject(w,b):return -1
    while b>a+1:
        m=(a+b)//2
        if inject(w,m):b=m
        else:a=m
    return b
def witness(order,k):
    path=orbit(order)
    w=bytes(map(bit,path));Z=w+w;d={}
    for i in range(len(path)):
        v=Z[i:i+k-1]
        if v in d:
            j=d[v]
            assert Z[i+k-1]!=Z[j+k-1]and inject(w,k)
            return dict(order=order,length=k,positions=[j,i],packets=[path[j],path[i]],prefix=''.join(map(str,v)),word=''.join(map(str,w)))
        d[v]=i
def main():
    results=[]
    for t in itertools.permutations(range(1,8)):
        order=(0,)+t
        w=bytes(map(bit,orbit(order)))
        results.append((shortest(w),order))
    hist=collections.Counter(k for k,t in results);print('histogram',sorted(hist.items()))
    good=[v for v in results if v[0]>0]
    print('best,worst,ordinary',min(good),max(good),results[0])
    report=[witness(t,k)for k,t in [min(good),max(good),results[0]]]
    for a in report:print(a['packets'],a['positions'],a['length'])
    s=json.dumps(dict(histogram=sorted(hist.items()),examples=report),separators=(',',':'))+'\n'
    if '--write'in sys.argv:Path('windows.json').write_text(s)
    assert Path('windows.json').read_text()==s
if __name__=='__main__':main()
