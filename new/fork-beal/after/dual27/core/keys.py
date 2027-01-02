"""Active compiler. All 512 conditional bits from source pivots. Reversal of the missing feature."""
from pathlib import Path
from functools import reduce
import sys,struct,json
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'fives26'/'native'))
from five import run,plus,array,save
s=json.loads(Path('core.json').read_text())
I=s['active'];W=json.loads(Path('../peer/cut.json').read_text())
assert I==W['active']
Y=struct.unpack('<8192Q',Path('../peer/raw.bin').read_bytes())
def value(i,j):return Y[i*8+j]^(i<<48)
def vec(fn):return sum(fn(i)<<j for j,i in enumerate(I))
def col(x):return array(x>>j&1 for j in range(len(I)))
M=[];B={};names=[];sources=[]
lines=['model Keys { case %d }'%len(I)]
def elim(x):
    m=0
    while x and (b:=x.bit_length()) in B:
        w,r=B[b];x^=w;m^=r
    return x,m
def add(name,x,rhs=None):
    w,m=elim(x)
    if not w:return False
    B[w.bit_length()]=w,m^(1<<len(M))
    lines.append('read %s = %s'%(name,rhs if rhs else col(x)))
    names.append(name);M.append(x)
    return True
add('unit',vec(lambda i:1))
for j in range(10):add('p%d'%j,vec(lambda i:i>>j&1))
add('f',vec(lambda i:(i>>1^i>>8)&(i>>9)&1),'change(other(p1,p8),p9)')
X=[[vec(lambda i:value(i,j)>>b&1)for b in range(64)]for j in range(8)]
for j in [W['idle']]+[a for a in range(8)if a!=W['idle']]:
    for b,d in enumerate(X[j]):
        if add('h%d'%len(sources),d):sources.append([j,b])
    if j==W['idle']:assert len(M)==57
assert len(M)==58 and sources[-1]==[5,48]
def form(m):return plus(x for j,x in enumerate(names)if m>>j&1)
lines+=['read blank = other(p0,p0)','read ff = '+array(W['f'])]
masks=[]
for j in range(8):
    a=[]
    for b,d in enumerate(X[j]):
        r,m=elim(d);assert not r
        a.append(m)
        lines.append('read d%d_%d = %s'%(j,b,form(m)))
    masks.append(a)
assert set((j,b) for j in range(8)for b in range(64)if masks[j][b]>>57)=={(5,b)for b in [48,49,50,51,58,59,60,61]}
rows=[value(i,5)>>48&1 for i in I]
pin=[i>>1&1 for i in I]
twins=[int(i in (278,284))for i in I]
after=[[value(i,j) for j in range(8)] for i in [125,119]]
j,b=next((j,b)for j in range(8)for b in range(64)if (after[0][j]^after[1][j])>>b&1)
which=[j,b]
nextbit=[value(Y[i*8+5]>>48&1023,j)>>b&1 for i in I]
print('next distinction after command 5',j,b)
assert nextbit[145]!=nextbit[148] and rows[145]==rows[148]
lines+=['read goal = '+array(rows),'read omit = other(d5_48,h45)',
        'read twins = '+array(twins),'read suffix = '+array(nextbit),
        'read identity = '+array(pin),
        'read marker = '+array([int(v==s['record'][145]) for v in s['record']]),
        'prove force(blank,0,other(ff,f),0)','prove force(blank,0,other(goal,d5_48),0)',
        'prove force(blank,0,other(goal,omit),"free")',
        'prove force(twins,1,suffix,"free")','prove force(twins,1,identity,"free")',
        'prove force(blank,1,suffix,"infeasible")','refute derive([marker],suffix)',
        'prove force(blank,0,other(marker,twins),0)']
# Use the delta columns as the record, with duplicate columns removed.
inds=list(dict.fromkeys(d for a in X for d in a))
p=[next('d%d_%d'%(j,b)for j in range(8)for b in range(64)if X[j][b]==d)for d in inds]
cols=["r%d"%i for i in range(8)]
lines.extend("read %s = "%c+array((v>>i)&1 for v in s["record"])for i,c in enumerate(cols))
lines+=['refute derive(['+','.join(p)+'],suffix)','prove derive(['+','.join(cols+['p1'])+'],suffix)']
values,r=run(Path(sys.argv[1]).resolve(),'Keys','\n'.join(lines)+'\n')
assert r['cost']['change']==r['cost']['checker']==1
for j in range(8):
    for b,d in enumerate(X[j]):assert sum(x<<k for k,x in enumerate(values['d%d_%d'%(j,b)]))==d
print('PASS 231 x 512 bits. 1 computed feature and 46 supplied. 8 outputs need last pivot.')
save('keys.json',dict(masks=masks,names=names,sources=sources,after5=[j0 for j0 in nextbit],suffix_bit=which,values=[[hex(value(i,j))for j in range(8)]for i in I],native=r))
