"""Compile one reversible four-index evaluator into the existing read calculus."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import L,square,edge,I,around,step
from state import signed,sides,faces,incident
n=int(sys.argv[1])
src=Path(f'../15/{n}/Return{n}.obl').read_text()
print(src.split('prove force(active,1,closes,1)')[0].replace('model Return','model Track'),end='')
print('prove force(active,1,closes,1)')
def xor(a,b):return f'other({a},{b})'
def times(a,b):return f'change({a},{b})'
def read(x,e):
    print(f'read {x} = {e}')
    return x
def pick(h,v,a,b):
    return read(h,xor(a,times(v,xor(a,b))))
data=[]
if n==8:
    T=json.load(open('joint.json'))['table']
    for j,X in enumerate(L):
        F=list(square(X))
        # Both generic faces and faces containing an exceptional pair.
        for t in sorted(set([0,len(F)-1,len(F)//2]+[next(l for l,f in enumerate(F)if v in f)for v in (216,185,97)if any(v in f for f in F)])):
            w=F[t]
            for p in [0,1]:
                for u in [0,1]:
                    row=[p,u,(t+j)%2]
                    for a,b in around(w):
                        l,h,z,M,N=T[I[edge(a,b)]]
                        row.extend([z,int(a>b)]+M+N)
                    data.append(row)
else:
    d=dict(zip(sides(n),signed(n)['table']))
    for f in faces(n):
        Z=incident(*f)
        for u in [0,1]:
            row=[0,u,(len(data)//2)%2]
            for i in (0,3,1,2):
                M=d[Z[i]]
                row.extend([0,int(i in (1,2))]+list(M)*2)
            data.append(row)
for i,col in enumerate(zip(*data)):read('r'+str(i),list(col))
read('on',[1]*len(data))
p,u,s='r0','r1','r2'
bare=s
for i in range(4):
    z,rev,a,b,c,f,g,h=['r'+str(3+8*i+j)for j in range(8)]
    suf='x'+str(i)
    t=read('addr'+suf,xor(p,times(z,rev)))
    x=pick('dx'+suf,t,a,f);y=pick('dy'+suf,t,b,g);k=pick('dk'+suf,t,c,h)
    m=read('prod'+suf,times(y,xor(u,times(x,rev))))
    s=read('sign'+suf,xor(s,xor(k,m)))
    bare=read('bare'+suf,xor(bare,m))
    p=read('sheet'+suf,xor(p,z))
    u=read('idx'+suf,xor(u,x))
print('prove force(on,1,other('+p+',r0),0)')
print('prove force(on,1,other('+u+',r1),0)')
print('prove force(on,1,other('+s+',r2),1)')
print('refute force(on,1,other('+bare+',r2),1)')
print('prove derive(['+u+'],r1)')
print('refute derive(['+u+'],r2)')
