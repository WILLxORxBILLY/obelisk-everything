"""Fixed source model and native feed-through. No hidden basis as a read."""
from itertools import combinations
from functools import reduce
from operator import xor

E=[1<<i for i in range(6)]
A=35
D=28
B=[34,29,10,6,2,1]
bases=[[v^(A+q) if v&(A+q) else v for v in E] for q in (4,8,16)]
ten=sorted(v for v in range(1,64) if sum(v in f for f in bases)%2)
eight=[4,8,16,28,31,61,62,35]
def add(it):return reduce(xor,it,0)
def dot(x,y):return (x&y).bit_count()%2
def lin(cols,x):return add(v for i,v in enumerate(cols) if x>>i&1)
bv=[lin(B,x) for x in range(64)]
inv=[bv.index(x) for x in range(64)]
def hit(x,y):return dot(x,bv[y])
def turn(x,y):return y^(hit(x,y)*x)
def mu(f,x,y):return add(v for v in f if dot(v,x)*dot(v,y))
def echo(f,x,y):
    a,b=inv[x],inv[y]
    r=add(turn(v,turn(a,turn(v,b)))^b for v in f)
    return r^(hit(a,b)*x)^(hit(x,b)*a)
def closure(f):
    seen={x:None for x in f}
    q=list(seen)
    for i,x in enumerate(q):
        for y in q[:i]:
            if hit(x,y) and x^y not in seen:
                q.append(x^y);seen[x^y]=(x,y)
    return seen

def nest(xs):
    if len(xs)==1:return xs[0]
    m=len(xs)//2
    return 'other('+nest(xs[:m])+','+nest(xs[m:])+')'
def name(x):return 'v'+str(x)
def emit():
    seed=bases[0]
    print('model Switch {')
    print('  port ['+','.join(map(name,seed))+']')
    print('  compare = '+str([[hit(x,y) for y in seed] for x in seed])+'\n}')
    gen=closure(seed)
    for x,t in gen.items():
        if t:print(f'v{x} = produce(v{t[0]},v{t[1]})')
    for x in range(1,64):
        if x not in gen:
            print(f'v{x} = '+nest([name(v) for v in seed if dot(x,v)]))
    def define(key,s):
        print(key+' = '+s)
        return key
    def diff(a,b):return f'other(turn({a},{b}),{b})'
    def probe(f,a,b):
        return nest([f'other(turn(v{v},turn({a},turn(v{v},{b}))),{b})' for v in f])
    def read(key,col,i):
        print(f'case {key}Wire = ['+','.join(col)+']')
        print(f'read {key} = compare(v{inv[i]},{key}Wire)')
    raw=[];first=[];again=[];direct=[];lap=[]
    for i,f in enumerate(bases+[ten]):
        # (1,2) has both correction bits zero. B^-1(5)=56, B^-1(8)=20.
        raw.append(define(f'sel{i}',probe(f,'v32','v16')))
        lap.append(define(f'lap{i}',nest([diff(name(v),'v56') for v in f])))
        z=define(f'z{i}','other('+probe(f,'v56','v20')+',v5)')
        first.append(z)
        direct.append(define(f'dir{i}',nest([diff(diff(name(v),'v56'),'v20') for v in f])))
        # B^-1 z = sum_i delta_{B^-1 e_i}(z), no branch or label read.
        b=define(f'feed{i}',nest([diff(name(inv[j]),z) for j in E]))
        # Remaining two echo correction directions 56 and 5 both vanish at bit 1.
        again.append(define(f'reuse{i}',probe(f,'v56',b)))
    for i in (4,8,16):read('s'+str(i),raw,i)
    read('aggregate',lap,1)
    read('before',first,2)
    read('twoTurn',direct,2)
    read('after',again,2)
    read('alias',again[:3]+[again[1]],2)
    print("""read broken = other(before,after)
read parity = other(s4,other(s8,s16))
prove force([0,0,0,0],0,other(aggregate,[1,1,1,1]),0)
prove force([0,0,0,0],0,other(parity,[1,1,1,1]),0)
prove force([0,0,0,0],0,other(before,twoTurn),0)
prove force([0,0,0,0],0,other(broken,[0,0,0,1]),0)
refute covers(before,after)
refute covers(aggregate,broken)
refute covers(s4,broken)
refute covers(s8,broken)
refute covers(s16,broken)
prove covers([s4,s8],broken)
prove covers([s4,s8],s16)
refute covers([before,alias],broken)
prove covers([before,after],broken)""")
if __name__=='__main__':emit()
