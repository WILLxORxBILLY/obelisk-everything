"""Native local equations, including the supplied sixth operation key."""
import json
from pathlib import Path
d=json.load(open('attachment.json'));g=d['g'];N=1024
a=g.copy()
for j in range(9):
    for i in range(512):
        if i>>j&1:a[i]^=a[i^(1<<j)]
periods=[sum(c^g[x^j]for x,c in enumerate(g))for j in range(1,512)]
assert min(periods)==96 and max(periods)<512
src=['model Aligned { case 1024 }']
def vector(v):return '['+','.join(map(str,v))+']'
def col(k,t):
    src.append('read '+k+' = '+t)
def check(t,ok=True):src.append(('prove ' if ok else 'refute ')+t)
for j in range(10):col('b'+str(j),vector(i>>j&1 for i in range(N)))
col('zero','other(b0,b0)')
col('signed',vector((i&81).bit_count()%2^g[i%512] for i in range(N)))
col('returnKey',vector(g*2))
col('computed','other(other(b0,b4),other(b6,returnKey))')
check('force([zero],0,other(signed,computed),0)')
col('rim','other(b0,b8)')
col('works',vector(int(k==1)for k in d['roots']))
check('force([rim],1,works,1)')
check('force([rim],0,works,"free")')
col('first','other(b0,b4)')
col('second','other(b2,returnKey)')
col('nextFirst','other(b2,b6)')
check('force([zero],0,other(signed,other(first,other(second,nextFirst))),0)')
check('covers([first,second],signed)',False)
check('derive([first,second,nextFirst],signed)')
rank=vector('b'+str(i)for i in range(9))
for k,ok in [('signed',True),('returnKey',True),('works',False),('b9',False)]:
    check(f'covers({rank},{k})',ok)
for i in range(9):
    r=vector('b'+str(j)for j in range(9)if i!=j)
    check(f'covers({r},returnKey)',False)
check('perp('+rank+')',False)
check('perp('+rank[:-1]+',b9])')
for j,t in enumerate(g):
    check(f'force({rank},{j},returnKey,{t})')
for j in range(10):
    col('n'+str(j),vector(x>>j&1 for x in d['nxt']))
    check('force([zero],0,other(n'+str(j)+','+('b'+str(j+1)if j<9 else 'returnKey')+'),0)')
# Verify all monomials by shared products, XOR the terms with nonzero coefficients.
assert a[0]==0
def name(i):return 'm'+str(i)if i.bit_count()>1 else 'b'+str(i.bit_length()-1)
for i in range(1,512):
    if i.bit_count()>1:col(name(i),'change('+name(i&-i)+','+name(i&(i-1))+')')
cur='zero'
for j,t in enumerate(a):
    if t:col('s'+str(j),'other('+cur+','+name(j)+')');cur='s'+str(j)
check('force([zero],0,other('+cur+',returnKey),0)')
print('ANF terms and degree',sum(a),max(i.bit_count()for i,t in enumerate(a)if t),'least nonzero shift difference',min(periods))
print('judgments',sum(l.startswith(('prove ','refute '))for l in src))
Path('Aligned.obl').write_text('\n'.join(src)+'\n')
