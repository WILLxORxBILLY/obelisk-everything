"""XOR compiler for the early bases. No enumeration of all early rows in compilation."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from early import *
def evaluate_product(C,calls,a,b):
    for y,h in calls:
        t=0
        for i,c in enumerate(C):
            if effective((a>>i&1)+2*(b>>i&1)+4*(y>>(2*i)&3)):t^=c
        if h&t!=h:return 0
    return 1
def compile_xor(path,mode,calls):
    C,R=scan(path);m=len(C)
    if mode=='one' and len({y for y,h in calls})>1:raise ValueError('mixed')
    if not calls or any(y<0 or y>=4**m or h<1 or h>=(1<<max(C).bit_length()) for y,h in calls):raise ValueError('request')
    for S,K in description(path,mode):
        Z=bits([1<<i for i in S]+K,m);P=Span(Z)
        basis=[Z.index(c)for c in P.cols]
        l=len(S)+len(K);assert len(P)==l
        Y=[]
        for t in range(1<<l):
            a=sum(1<<basis[i]for i in indices(P.get(t)))
            v=0
            for mask in range(1<<len(S)):
                b=sum(1<<S[i]for i in indices(mask))
                v^=evaluate_product(C,calls,a,b)
            Y.append(v)
        for j in range(l):
            for i in range(1<<l):
                if i>>j&1:Y[i]^=Y[i^(1<<j)]
        for mask in range(1<<len(S)):
            for k in range(1<<len(K)):yield Y[mask+(k<<len(S))]
def check():
    t=0
    for name,d in json.loads(Path('data.json').read_text())['cases'].items():
        path=d['path'];C,R=scan(path);m=len(C);r=max(C).bit_length()
        for mode in ('one','any'):
            O=[(1,*evaluate(path,mode,x))for x in range(4**m)]
            inputs=[(pack(x>>(2*i)&1 for i in range(m)),pack(x>>(2*i+1)&1 for i in range(m)))for x in range(4**m)]
            for y in (range(4**m) if m<=2 else [0,4**m-1]):
                for h in (range(1,1<<r) if m<=2 else [1,2**r-1]):
                    calls=[(y,h)]
                    if mode=='any':calls.append((y^1,(h&-h)))
                    w=list(compile_xor(path,mode,calls))
                    assert len(w)==len(O[0])
                    S=list(indices(pack(w)))
                    for (a,b),o in zip(inputs,O):
                        assert sum(o[i]for i in S)%2==evaluate_product(C,calls,a,b)
                        t+=1
        print(name,'cumulative verified bits',t)
    for bad in [[],[(0,0)],[(0,1),(1,1)],[(-1,1)],[(0,1<<r)]]:
        try:list(compile_xor(path,'one',bad))
        except ValueError:continue
        raise AssertionError(bad)
    print('PASS malformed and mixed-suffix reversals')
if __name__=='__main__':
    sys.set_int_max_str_digits(0)
    if sys.argv[1]=='test':check()
    else:
        try:
            path=input();args=list(map(int,sys.argv[2:]))
            if len(args)%2:raise ValueError('odd')
            print('1'+''.join(map(str,compile_xor(path,sys.argv[1],list(zip(args[::2],args[1::2]))))))
        except (ValueError,EOFError):print(0)
