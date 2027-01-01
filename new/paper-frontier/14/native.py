"""Generate actual grade-level controls, without an operator or phase oracle."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from solve import *
n=int(sys.argv[1]);G=geometry(n);a=32;c=16 if n==6 else 64
P=['p'+str(i)for i in range(n)]
print('model Atlas'+str(n)+' {\n port ['+','.join(P)+']')
print(' compare =',[[dot(1<<i,b) for b in B[n][:n]]for i in range(n)])
print('}\nzero = other(p0,p0)')
def op(L,h='other'):
    if len(L)==1:return L[0]
    k=len(L)//2
    return h+'('+op(L[:k],h)+','+op(L[k:],h)+')'
def v(x):return op([p for i,p in enumerate(P)if x>>i&1])if x else 'zero'
def case(name,L):print('case '+name+' = ['+','.join(L)+']')
def read(name,x):print('read '+name+' = '+str(x))
# Reference outputs realized from the named versions plus pooled words.
D=main()
C5=D['chart'][(n-6)//2]
def build(j):
    row=path(n,j,n==8 and j==1)
    w={t:v(t)for t in row['seed']}
    def expr(z):
        for i in range(1<<len(w)):
            vals=[t for k,t in enumerate(w)if i>>k&1]
            if vals and reduce(xor,vals)==z:return op([w[t]for t in vals])
        raise ValueError(z)
    for i,(x,y,t,k) in enumerate(row['passes']):
        h=f'b{j}s{i}'
        print(h+'x = '+expr(x)+'\n'+h+'y = '+expr(y))
        for m,u in enumerate(frames(n)[j]):
            print(f'{h}d{m} = other({h}x,turn({v(u)},{h}x))')
            print(f'{h}l{m} = other({h}y,turn({h}d{m},{h}y))')
        for tag,z in [('d',t),('l',k)]:
            print(h+tag+' = '+op([h+tag+str(m)for m in range(n)]))
            w[z]=h+tag
    for i in range(n):print(f'axis{j}x{i} = '+expr(1<<i))
for j in range(2):build(j)
read('both',[1,1])
read('world',[0,1])
case('tt',['b0s0d','b1s0d'])
case('kk',['b0s0l','b1s0l'])
# Use an explicit displacement for an expression against another case.
case('diff',['other(b0s0d,turn(b0s0l,b0s0d))','other(b1s0d,turn(b1s0l,b1s0d))'])
i=next(i for i in range(n)if b(n,1<<i,G['rows'][1]['K']))
read('vote',f'compare(p{i},diff)')
checks=['other(both,other(vote,world))']
for i in range(n):
    case('res'+str(i),[f'other(axis{j}x{i},p{i})'for j in range(2)])
    checks.extend([f'other(both,compare(p{k},res{i}))' for k in range(n)])
read('exact',op(checks,'change'))
# A nonzero internal invariant whose test on a new operand breaks the symmetry.
if n==8:
    print('wall = other('+v(7)+',other(b1s0d,b1s0l))')
    case('candidate',[v(t)for t in [7,39,64,228,109,118,38,142,3,35,14,128]])
    read('breaker','compare(wall,candidate)')
    read('want',[0]*8+[1]*4)
    read('every',[1]*12)
else:
    case('candidate',[v(t)for t in [7,39,16,58]])
    read('breaker','compare(b1s0d,candidate)')
    read('want',[b(n,58,t)for t in [7,39,16,58]])
    read('every',[1]*4)
# Generate all ten edges on the E trial from the actual reversed pool.
g=C5['G']
print('mark = '+('b0s0d'if n==8 else f'produce({v(7)},produce({v(c)},b0s0d))'))
print('nextmark = produce(p5,mark)\nthird = produce(mark,'+v(7)+')\nfourth = produce(third,'+v(c)+')')
for i,(u,t) in enumerate(C5['V']):
    z=['mark','nextmark','third','fourth'][t-1]if not u else f'produce(g{u-1},g{t-1})'
    print(f'g{i} = '+z)
# The side masks are fixed instructions on the unrolled faces.
R=list(product(range(15),range(2),range(2))) # face, strand, hidden arm defect
read('one',[1]*len(R))
read('strand',[u for f,u,r in R]);read('defect',[r for f,u,r in R])
read('home',[1,0,1,0])
case('held',['b0s0d','b0s0d','b1s0d','b1s0d'])
case('secondheld',['b0s0l','b0s0l','b1s0l','b1s0l'])
for i in range(n):
    read(f'ha{i}',f'compare(p{i},held)')
    read(f'hb{i}',f'compare(p{i},secondheld)')
case('basegrade',['g'+str(C5['F'][f]['ring'][0])for f,u,r in R])
h='strand';sg='other(one,one)';scalar=sg;close=[]
for i in range(4):
    actors=[C5['F'][f]['actors'][i%2]for f,u,r in R]
    case('act'+str(i),['g'+str(t)for t in actors])
    read('mx'+str(i),[int(t==C5['F'][0]['actors'][0])for t in actors])
    read('mz'+str(i),[int(t==C5['F'][0]['actors'][1])for t in actors])
    read('phase'+str(i),[C5['sign'][C5['F'][f]['sides'][i]]for f,u,r in R])
    read('s'+str(i),f'other({sg},other(phase{i},change(mz{i},{h})))')
    read('t'+str(i),f'other({h},mx{i})')
    scalar=f'other({scalar},phase{i})'
    sg,h='s'+str(i),'t'+str(i)
# Case entries are independent positive turns, with full vector comparison.
for i,f in enumerate(C5['F']):
    z='g'+str(f['ring'][0])
    for k in f['actors']*2:z=f'turn(g{k},{z})'
    print(f'walk{i} = other({z},g{f["ring"][0]})')
case('residual',[f'walk{f}'for f,u,r in R])
read('ret',op([f'other(one,compare(p{i},residual))'for i in range(n)],'change'))
read('joint',f'change(ret,change({sg},other(one,other(strand,{h}))))')
read('scalar',scalar)
# A directed fourth-root value is encoded by its two exponent bits.
read('lowinit',[0]*len(R))
h=l='lowinit'
for i in range(4):
    phases=[]
    for f,u,r in R:
        d=C5['F'][f]
        e=d['sides'][i]
        x,y=d['ring'][i],d['ring'][(i+1)%4]
        phases.append((C5['phase'][e]*(1 if x<y else -1))%4)
    read('lo'+str(i),[j%2 for j in phases])
    read('hi'+str(i),[j//2 for j in phases])
    read('carry'+str(i),f'other({h},other(hi{i},change({l},lo{i})))')
    read('least'+str(i),f'other({l},lo{i})')
    h,l='carry'+str(i),'least'+str(i)
print('prove force(one,1,change(carry3,other(one,least3)),1)')
print('prove force(both,1,exact,1)')
print('prove force(every,1,other(breaker,want),0)')
print('prove force(one,1,joint,1)')
print('refute force(one,1,scalar,1)')
print('refute derive([ret,scalar,strand,s3,t3],defect)')
print('refute derive([ret,strand,t3],scalar)')
print('refute derive(['+','.join(f'h{z}{i}'for z in 'ab'for i in range(n))+'],home)')
