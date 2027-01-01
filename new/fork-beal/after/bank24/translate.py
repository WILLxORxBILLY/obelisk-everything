"""Compile a specified same-future joint product into free XOR of the basis."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
def through(path,calls):
    m,_,_=parse(path);A=[list(range(16))for _ in range(m)]
    for i,j in calls:
        if not 0<=i<m or not 0<=j<5:raise ValueError('call')
        a=[1,16,32,4,33][j]
        A[i]=[cell['states'].index(g^(pair(a,g)*a)) for g in (cell['states'][k]for k in A[i])]
    return [[effective(x)for x in p]for p in A]
def linear(path,mask,calls):
    C,R=scan(path);F=through(path,calls)
    if mask<1 or mask>=(1<<max(t.bit_length()for t in C)):raise ValueError('rows')
    for v in keys('future',C,R,mask.bit_count()):
        k=v;a=0
        while k:
            w=reduce(xor,(c for i,c in enumerate(C)if F[i][k>>(4*i)&15]),0)
            a^=int(w&mask==mask)
            k=(k-1)&v
        if a:yield v
def check():
    cases=json.loads((base/'data.json').read_text())['cases']
    for name in ['chain','double','triangle','square','triple']:
        path=cases[name]['path'];C=columns(path);m=len(C)
        length=16**m;unit=(1<<length)-1
        raw=[unit//(1+(1<<(1<<i)))<<(1<<i) for i in range(4*m)]
        def mon(v):return reduce(int.__and__,(raw[i]for i in indices(v)),unit)
        calls=[(i,(i+1)%5)for i in range(m)]+[(0,4)]
        F=through(path,calls);L=[]
        for i,f in enumerate(F):
            L.append(reduce(xor,(reduce(int.__and__,(raw[4*i+j]^(unit if not(z>>j&1)else 0)for j in range(4))) for z in range(16)if f[z]),0))
        A=exchange(path,L,xor)
        k=0
        for mask in range(1,1<<len(A)):
            T=list(linear(path,mask,calls));k+=len(T)
            assert reduce(xor,map(mon,T),0)==reduce(int.__and__,(A[i]for i in indices(mask)))
        print(name,'cells',length,'products',(1<<len(A))-1,'XOR terms',k)
if __name__=='__main__':
    sys.set_int_max_str_digits(0)
    if sys.argv[1]=='test':check()
    else:
        m,*tail=map(int,sys.argv[1:])
        if len(tail)%2:raise ValueError('truncated')
        for k in linear(input(),m,list(zip(tail[::2],tail[1::2]))):print(k)
