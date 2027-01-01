"""Straight-line compiler and traceable CLI. First logical bit is the low bit."""
from pathlib import Path
import sys,json,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def build(n,ops,r):
    if not 3<=n<=261 or not 2<=r:raise ValueError('3..261 bits, at least two roles')
    for op in ops:
        if not isinstance(op,list) or not 1<=len(op)<=3 or any(type(i)!=int or i not in range(n) for i in op) or len(set(op))!=len(op):raise ValueError(op)
        seq=gate(n,op[:-1],op[-1])
        if len(op)==3:
            split=(len(seq)-34)//2
            parts=[seq[:split],cycle(r),seq[split+34:]]
        else:parts=[seq,[],[]]
        for j,p in enumerate(parts):
            if j==1:yield from p
            else:
                for t,i in p:
                    assert not t and i>=0
                    yield (0,-1-i)
def run(n,x,ops,r=2,save=None):
    if x not in range(1<<n):raise ValueError(x)
    g=comb(263);state=[encode(n,x)]+[unit(1+2*(i%2))for i in range(r-1)]
    initial=state[:]
    guards=live=issued=0
    for t,j in build(n,ops,r):
        if j>=0:
            assert t==(j+1)%r
            live+=1
            a=state[j]
        else:a=unit(-1-j)
        if save is not None:save.write(str(t)+' '+(('R'+str(j))if j>=0 else 'A'+str(raw(-1-j)))+'\n')
        h=B(g,a,state[t]);guards+=h;state[t]^=h*a;issued+=1
    expected=x
    for op in ops:expected^=unit(op[-1])*all((expected>>i)&1 for i in op[:-1])
    actual=mask(i for i in range(n)if B(g,state[0],unit(2*i+1)))
    assert actual==expected and state[0]==encode(n,expected)and state[1:]==initial[1:]
    return actual,issued,guards,live
if __name__=='__main__':
    if len(sys.argv)>1:
        data=json.load(open(sys.argv[1]))
        with open(sys.argv[2],'x')if len(sys.argv)>2 else open(os.devnull,'w') as f:
            y,issued,hits,live=run(data['bits'],int(data['x'],0),data['gates'],data.get('roles',2),f if len(sys.argv)>2 else None)
        print(hex(y),issued,hits,live)
    else:
        n=261
        x=fold((i%8)<<(3*i)for i in range(87))
        ops=[]
        for a in range(0,n,3):ops.extend([[a,a+1],[a,a+2],[a+1,a+2,a]])
        y,count,hits,live=run(n,x,ops)
        assert all((y>>(3*j)&1)==int((j%8).bit_count()>1)for j in range(87))
        z,n2,h2,m2=run(n,y,ops[::-1])
        assert z==x and n2==count
        print('261 bits, 87 majority gates, forward and reverse')
        print(hex(x),hex(y))
        print('forward',count,hits,live,'reverse',n2,h2,m2)
        for r in [2,3,4,7]:
            for x in range(32):run(5,x,[[0,2,1],[4],[0,3],[1,4,0],[2,1],[1,2,4]],r)
        print('PASS 128 six-gate sequences')
