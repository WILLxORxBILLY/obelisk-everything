"""Native contact panel and forced formula under legal table perturbations."""
from pathlib import Path
import sys,json,itertools
sys.path.insert(0,str(Path(__file__).resolve().parent))
from force import *
n=int(sys.argv[1])
D=json.load(open("data.json"))
src=Path(f'../14/{n}/Atlas{n}.obl').read_text()
print(src.split('read both')[0].replace('model Atlas','model Return'),end='')
def op(L,h='other'):
    if len(L)==1:return L[0]
    k=len(L)//2
    return h+'('+op(L[:k],h)+','+op(L[k:],h)+')'
def read(k,v):print(f'read {k} = {v}')
def case(k,v):print(f'case {k} = ['+','.join(v)+']')
X=D['six'if n==6 else 'eight']
def wire(j,x):return op([f'axis{j}x{k}'for k in bits(x)])
P=X['P']+([52]if n==6 else X['sets'][0])
A=list(C(range(len(P)+1),2))
E=chart(n,P)
for j in range(2):
    for i,z in enumerate(P):print(f'm{j}x{i+1} = '+wire(j,z))
    def edgeword(e):
        a,d=e
        return f'm{j}x{d}' if not a else f'produce(m{j}x{a},m{j}x{d})'
    for r,e in enumerate(A):print(f'v{j}x{r} = '+edgeword(e))
# Check all named edge grades on the two tableaux.
case('err',[f'other(v{j}x{i},'+op(['p'+str(t)for t in bits(E[e])])+')'for j in range(2)for i,e in enumerate(A)])
read('unit',[1]*(2*len(A)))
def zero(z,u):return op([f'other({u},compare(p{i},{z}))'for i in range(n)],'change')
read('ok',zero('err','unit'))
print('prove force(unit,1,ok,1)')
# Disjoint triangles. Nine squares, each on a real grade target.
pairs=torus((1,2),(3,4),0,5)
arr=[]
for j in range(2):
    def name(x,y):return f'v{j}x'+str(A.index(edge(x,y)))
    for i,((a,d),(u,v))in enumerate(pairs):
        h=name(a,u);w=name(a,d);z=name(u,v);goal=name(d,v)
        for k,(left,right)in enumerate([(w,z),(z,w)]):
            key=f'd{j}x{i}x{k}'
            print(f'{key} = other(turn({right},turn({left},{h})),{goal})')
            arr.append(key)
case('endpoint',arr)
read('active',[1]*len(arr))
read('closes',zero('endpoint','active'))
print('prove force(active,1,closes,1)')
# Codewords on the 18 sides. The 256 cases are physical sign TABLE SETTINGS
# in the declared binary benchmark, not sensed values.
Y=list(dict.fromkeys(y for f in pairs for y in incident(*f)))
R=[sum(1<<Y.index(t)for t in incident(*f))for f in pairs]
B0=elimination(R[:8])
assert len(B0)==8 and parity(R)==0
def flags(m):
    u=0
    for i,(v,w) in sorted(B0.items()):
        u|=((dot(m,w)^dot(v,u))<<i)
    assert [dot(u,r)for r in R[:8]]==[(m>>j)&1 for j in range(8)]
    return u
L=[flags(i)for i in range(256)]
for k in range(18):read('s'+str(k),[v>>k&1 for v in L])
for j,x in enumerate(R):read('r'+str(j),op(['s'+str(i)for i in bits(x)]))
read('everyone',[1]*len(L))
read('guess',op(['r'+str(i)for i in range(8)]))
read('minus',op(['r'+str(i)for i in range(9)],'change'))
print('prove force(everyone,1,other(guess,r8),0)')
print('prove force(everyone,1,minus,0)')
print('refute force(everyone,1,r8,1)')
# Each deletion admits an explicit twin with all remaining inputs zero.
for k in range(8):
    print('refute derive(['+','.join(f'r{i}'for i in range(8)if i!=k)+'],r8)')
# Tiny dictionary decoder on the same cases, using the compressed observation.
print('prove derive([guess],r8)')
print('refute derive([guess],r0)')
# Reusable signed controller. Supply *side* registers, never the target sign.
size=len(P)+1
state=json.load(open("state.json"))[size-6]
idx={s:i for i,s in enumerate(sides(size))}
W=[[state["table"][idx[s]]for s in incident(*f)]for f in faces(size)]
for j in range(4):read('central'+str(j),[t[j][2]for t in W])
products=[]
for k in range(state['bits']):
    for j in range(2):
        x=f'shift{k}x{j}';y=f'char{k}x{j}'
        read(x,[(t[2*j][0]>>k)&1 for t in W])
        read(y,[(t[2-2*j][1]>>k)&1 for t in W])
        products.append(f'change({x},{y})')
read('comm',op(products))
read('corrected',op(['comm']+['central'+str(j)for j in range(4)]))
read('whole',[1]*len(W))
print('prove force(whole,1,corrected,1)')
print('refute force(whole,1,comm,1)')
