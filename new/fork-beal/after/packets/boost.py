"""Dyadic rank reduction with no repeated points. Only original literal gates are tested."""
from pathlib import Path
import sys,json
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from quadratic import parse,evaluate,source,Bank

def intervals(A,l,u):
    p=0
    for a,b in A:
        x,y=max(p,l),min(u,p+b-a)
        if x<y:yield a+x-p,a+y-p
        p+=b-a

def size(A):return sum(b-a for a,b in A)

def rank(A,i):
    return sum(max(0,min(i,b)-a) for a,b in A)

def compile_blocks(raw,q=4,stop=None):
    h,ops,(w,_)=parse(raw,False)
    M=1<<h
    A=[(0,M)]
    log=[]
    calls=0
    def empty(l,r):
        nonlocal calls
        while l<r:
            block=min((l&-l) or M,1<<((r-l).bit_length()-1))
            free=block.bit_length()-1
            v=[((l>>i)&1 if i>=free else None) for i in reversed(range(h))]+[0,1]
            calls+=1
            for op in ops:
                z=[v[x] for x in op]
                if len(op)==1:v.append(None if z[0] is None else 1-z[0])
                else:v.append(0 if 0 in z else None if None in z else 1)
            if v[w]!=0:return False
            l+=block
        return True
    while size(A)>M//q:
        if stop is not None and len(log)==stop:return None
        N=size(A)
        P=1<<(N.bit_length()-1)
        unit=P//4
        if not unit:return None
        for i in [1,2,0,3]:
            lo=i*unit
            hi=lo+unit
            if all(empty(a,b) for a,b in intervals(A,lo,hi)):break
        else:return None
        old=A
        A=list(intervals(old,0,lo))+list(intervals(old,hi,N))
        assert size(A)==N-unit
        log.append(dict(N=str(N),P=str(P),cut=i,after=str(size(A)),calls=calls,
                        kept=[[str(a),str(b)] for a,b in A]))
    def cap(v):
        l=int('0'+v,2)<<(h-len(v))
        return rank(A,l+(1<<(h-len(v))))-rank(A,l)
    v=''
    while len(v)<h:
        a,b=cap(v+'0'),cap(v+'1')
        assert a+b==cap(v)<1<<(h-len(v))
        v+='0' if a<1<<(h-len(v)-1) else '1'
    assert cap(v)==0 and evaluate(h,ops,w,v)==0
    return cap,dict(U=str(size(A)),steps=log,calls=calls,word=v)

def exercise(h,n,k):
    B=Bank(h)
    g=B.gate
    active=h+1
    for i in range(h-k+2):active=g(active,g(i))
    # Include one scattered outlier at the all-ones word.
    out=h+1
    for i in range(h):out=g(out,i)
    en=B.either(active,out)
    raw=B.encode(en,[])['raw']
    cap,t=compile_blocks(raw)
    assert compile_blocks(raw,stop=1) is None
    if h<=12:
        for i in range(1<<h):
            x=f'{i:0{h}b}'
            assert evaluate(h,B.ops,en,x)<=cap(x)
    t.update(n=n,h=h,k=k,marks=str((1<<(k-2))+1),H=source(B,en,n-h)['H'])
    print('PASS',h,t['H'],t['calls'],len(t['steps']),t['U'],t['word'])
    return t
if __name__=='__main__':
    doc=[exercise(12,20,5),exercise(52,81,27),exercise(190,256,64)]
    p=root/'boost.json'
    s=json.dumps(doc,indent=2)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
