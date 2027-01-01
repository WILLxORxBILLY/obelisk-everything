"""Rebuild all shortest sign-reversing returns and compile the 20-state native checks."""
from pathlib import Path
from functools import cache,reduce
from collections import Counter,deque
from itertools import combinations
from fractions import Fraction
import runpy,sys,json,os
assert __debug__
here=Path(__file__).resolve().parent
os.chdir(here)
svc=runpy.run_path('../../service/native/service.py')
os.chdir(here)
B=svc['B']
H=svc['H'][:4]
D=json.load(open('../../fibres/native/tests.json'))[1]
assert D['N']==5 and D['p']==2 and D['initial']==5 and D['profile']==svc['ROWS']
A='ABCD'
masks=D['masks'];grades=D['subsets']
assert masks==[(s&15)^5 for s in range(32) if s.bit_count()==2]
assert grades==[s for s in range(32)if s.bit_count()==2]
def issue(x,i):
    m=masks[x//2]
    z=reduce(int.__xor__,[H[j]for j in range(4)if m>>j&1],128)
    if not B(H[i],z):return x
    return masks.index(m^(1<<i))*2+((x&1)^((m>>(i+1)).bit_count()&1))
U=tuple(range(20))
steps=[[issue(x,i)for x in U]for i in range(4)]
assert steps==D['steps'] and all(g[g[x]]==x and g[x^1]==g[x]^1 for g in steps for x in U)
opening=2
assert masks[opening//2]==0
def move(x,c):return steps[A.index(c)][x]
def trace(w,start):
    v=[start]
    for c in w:v.append(move(v[-1],c))
    return v
def formatjson(d):return json.dumps(d,sort_keys=True,separators=(',',':'))
def write(file,text):
    expected=text.rstrip()+'\n'
    if '--build'in sys.argv:Path(file).write_text(expected)
    assert Path(file).read_text()==expected,file
def distances():
    dist={U:0};q=deque([U])
    while q:
        x=q.popleft()
        for c in A:
            s=tuple(move(k,c)for k in x)
            if s not in dist:dist[s]=dist[x]+1;q.append(s)
    return dist
dist=distances()
def descend(s):
    if s==U:yield ''
    for c in A:
        q=tuple(move(k,c)for k in s)
        if dist[q]+1==dist[s]:
            for w in descend(q):yield w+c
flip=tuple(i^1 for i in U)
assert len(dist)==3840 and max(dist.values())==dist[flip]==12
words=sorted(descend(flip))
assert len(set(words))==len(words)==96
def canon(w):
    b={}
    return ''.join(b.setdefault(c,A[len(b)%4])for c in w)
assert {min(canon(w[j:]+w[:j]) for j in range(12))for w in words}=={words[0]}
assert all(Counter(w)==Counter(A*3)for w in words)
assert Counter(map(canon,words))==Counter({w:24 for w in words[:4]})
print('Actions',len(dist),'shortest reversal length',dist[flip],'words',len(words),'one orbit; labels and rotations')
def info(w,x):
    p=trace(w,x);hit=[int(a!=b)for a,b in zip(p,p[1:])]
    assert p[-1]==x^1
    s=[1-2*(a%2)for a in p[:-1]]
    paid=[v for v,h in zip(s,hit)if h]
    return dict(issue=sum(s),hit=sum(paid),paid=len(paid),attempts=[w.count(c)for c in A],
        hits=[sum(t==c and b for t,b in zip(w,hit))for c in A],timing=hit,
        visits=[sum(y//2==k for y in p[:-1])for k in range(10)])
allstats=[[info(w,2*i)for i in range(10)]for w in words]
def inventory(i):
    return [row[i]for row in allstats]
def fits(keys):
    def value(r):return tuple(r[k]for k in keys)
    R=[[value(r)for r in row]for row in allstats]
    def groups(ids,i):
        d={}
        for a in ids:d.setdefault(R[a][i],[]).append(a)
        return {k:tuple(v)for k,v in d.items()}
    # The minimum worst number of fresh positive-sheet starts for a response tree.
    @cache
    def optimum(ids):
        if len(ids)<=1:return 0,-1
        candidates=[]
        for i in range(10):
            g=groups(ids,i)
            if len(g)>1:candidates.append((1+max(optimum(v)[0]for v in g.values()),i))
        return min(candidates)
    def tree(ids):
        k,i=optimum(ids)
        if not k:return ids[0]
        return {'gradeIndex':i,'branches':[[list(y),tree(v)]for y,v in groups(ids,i).items()]}
    T=tree(tuple(range(96)));depth=optimum(tuple(range(96)))[0]
    def descend_case(a,t):
        if type(t)==int:return a==t
        return descend_case(a,next(v for y,v in t['branches'] if tuple(y)==R[a][t['gradeIndex']]))
    assert all(descend_case(a,T)for a in range(96))
    static=[]
    for k in range(1,11):
        sets=list(combinations(range(10),k))
        sizes={t:len(set(tuple(row[i]for i in t)for row in R)) for t in sets}
        best=max(sizes.values())
        static.append(dict(k=k,best=best,numberBest=sum(v==best for v in sizes.values()),
                           witness=next(t for t,n in sizes.items()if n==best)))
        if best==96:break
    hist=Counter(sum(a!=b for a,b in zip(r,s))for r,s in combinations(R,2))
    assert sum(hist.values())==4560 and 0 not in hist
    print('+'.join(keys),'fixed',[r['best']for r in static],'optimal subsets',static[-1]['numberBest'],'adaptive',depth,'minimum distance',min(hist))
    return dict(static=static,depth=depth,policy=T,distances=hist)
resolution={k:fits(k.split('+'))for k in ['issue','hit','issue+hit']}
assert [p['depth']for p in resolution.values()]==[3,3,2]
assert [len(p['static'])for p in resolution.values()]==[4,4,3]
assert all(len({tuple(x//2 for x in trace(w,i))for w in words})==96 for i in range(0,20,2))
W,V='ABCABDCBDACD','ABDACBACDBCD'
L,R='CBDABDCADCBA','ABDCBDACDABC'
P,Q='DCBDCABCADBA','DABDACBACDBC'
assert words[0]==W
groups={}
stock=inventory(opening//2)
for key in ['issue','hit']:
    h=Counter(x[key]for x in stock)
    print('Opening',key,'range',min(h),max(h))
def pairings(fields):
    def code(stat):return tuple(tuple(stat[k])for k in fields)
    pairs=[(i,j)for i in range(96)for j in range(96)if code(stock[i])==code(stock[j])]
    result={}
    for k in ['issue','hit']:
        def ratio(i,j):
            sx,sy=stock[i],stock[j]
            return Fraction(sy[k]-sx[k],24 if k=='issue'else sx['paid']+sy['paid'])
        p=max(pairs,key=lambda pair:ratio(*pair))
        result[k]=[str(ratio(*p)),words[p[0]],words[p[1]]]
    result['classes']=len({code(s)for s in stock})
    return result
for fields in [[],['hits','timing'],['hits','timing','visits']]:
    groups['+'.join(fields)or 'all']=pairings(fields)
print('Maximal paired means',groups)
for u,v,b,bh,f in [(L,R,-18,-10,['hits','timing']),(P,Q,-16,-6,['hits','timing','visits']),(W,V,-10,-2,[])]:
    l,r=[stock[words.index(w)]for w in [u,v]]
    assert l['issue']-r['issue']==b and l['hit']-r['hit']==bh and all(l[k]==r[k]for k in f)
    assert trace(u+v,opening)[-1]==opening
    print(u,v,'charge',b,bh,'hit count',l['paid']+r['paid'])
assert groups['all']['issue'][0]==groups['hits+timing']['issue'][0]=='3/4'
assert groups['all']['hit'][0]==groups['hits+timing']['hit'][0]=='5/8'
assert groups['hits+timing+visits']['issue'][0]=='2/3'
assert trace('AA',2)==[2,16,2] and trace('B',2)==[2,2]
traces={w:trace(w,opening)for w in words+['AA','B',W+W,V+V,W+V,V+W,L+R,R+L,P+Q,Q+P]}
write('traces.json',formatjson(dict(opening=opening,steps=steps,words=words,subsets=grades,masks=masks,
    traces=traces,resolution=resolution,groups=groups,stats=allstats,actionCountByLength=Counter(dist.values()))))


# The original eight-port installation. No stored numeric answer table enters the source.
template=Path('../../fibres/native/Subset5.obl').read_text()
a=[line for line in template.split('read spin =')[0].splitlines()if not line.startswith(('prove ','refute '))]
assert a[-1]=='read blank = other(z,z)'
vec=lambda v:'['+','.join(map(str,v))+']'
xor=lambda xs:reduce(lambda x,y:f'other({x},{y})',xs) if xs else 'blank'
def put(s):a.append(s)
def read(k,x):
    put('read '+k+' = '+x)
    return k
def force(x,y,b,scope='blank',cell=0,pass_=True):
    put(('prove' if pass_ else 'refute')+f' force({scope},{cell},other({x},{y}),{b})')
m=[f'm{i}'for i in range(4)];guards=[f'hit{i}'for i in range(4)]
orig=vec(m+['z']);G=vec(m)
turns=vec(f'turn(h{i})'for i in range(4))
put(f'prove reuse(grades,[guard0,guard1,guard2,guard3],{turns})')
put(f'prove compile(grades,guard0,{turns},10)')
put(f'refute covers({G},z)')
put(f'refute derive({G},z)')
put(f'prove derive([hit0,hit1,hit2,hit3],m0)')
put(f'prove perp({orig})')
for i in range(10):put(f'prove force({G},{i},z,"free")')
put(f'prove force({G},10,z,"infeasible")')
parity=read('parity',xor(m))
wire={'':['z',m,guards]}
def path(w):
    if w in wire:return wire[w]
    bit,ms,h=path(w[:-1]);i=A.index(w[-1])
    sign=read('sign'+w,f'other({bit},change({h[i]},{xor(ms[i+1:])}))')
    x=ms[:];x[i]=read('mask'+w,f'other({ms[i]},{h[i]})')
    y=[v if i==j else read(f'guard{j}x{w}',f'other({v},{h[i]})')for j,v in enumerate(h)]
    wire[w]=[sign,x,y]
    return wire[w]
for i,c in enumerate(A):
    z,x,h=path(c)
    # Hits reverse mask parity. Misses keep the original sign.
    force(xor(x),'parity',1,guards[i],1)
    force(xor(x),'parity',0,guards[i],0)
    force(z,'z',0,guards[i],0)
    s,y,h=path(c+c)
    for v,v0 in zip([s]+y,['z']+m):force(v,v0,0)
for c,hit,change in [('A',1,1),('B',0,0)]:
    z,x,h=path(c)
    force(z,'z',0,G,1)
    force(guards[A.index(c)],'blank',hit,G,1)
    force(x[0],m[0],change,G,1)
    force(z,'z',1,G,1,False)
for w in words:
    bit,x,h=path(w)
    force(bit,'z',1)
    for v,v0 in zip(x,m):force(v,v0,0)
for w in [W[:-2],W[:-4]]:force(path(w)[0],'z',1,pass_=False)
def add(xs,name):
    # A guarded Boolean count, little endian. Twelve summands fit exactly in four bits.
    v=['blank']*4
    for i,term in enumerate(xs):
        carry=term
        for j in range((i+1).bit_length()):
            p=f'{name}i{i}j{j}'
            old=v[j]
            v[j]=read('sum'+p,f'other({old},{carry})')
            if j<(i+1).bit_length()-1:carry=read('carry'+p,f'change({old},{carry})')
    return v
sums={}
for w in (W,V,L,R,P,Q):
    b=[path(w[:i])[0]for i in range(12)]
    h=[path(w[:i])[2][A.index(w[i])]for i in range(12)]
    d=[read('neg'+w+'j'+str(i),f'change({x},{y})')for i,(x,y)in enumerate(zip(b,h))]
    sums[w]={}
    for key,terms,amount in [('minus',b,sum(k%2 for k in traces[w][:-1])),
                             ('paid',h,stock[words.index(w)]['paid']),
                             ('paidMinus',d,sum(k%2 for k,r in zip(traces[w],traces[w][1:])if k!=r))]:
        sums[w][key]=add(terms,key+w)
        for j,x in enumerate(sums[w][key]):force(x,'blank',(amount>>j)&1,orig,opening)
for u,v in [(L,R),(P,Q)]:
    for j in range(12):
        s=path(u[:j])[2][A.index(u[j])]
        t=path(v[:j])[2][A.index(v[j])]
        force(s,t,0,G,1)
# Restore an explicit sign wire from a duplicated representation, then vary just its source.
read('returned',f'other(sign{W},blank)')
force('returned','z',1)
# The carried single-slot register is the same actual register as Subset5.
start=template.index('e0 = [')
end=template.index('refute reuse(sheets,z,')
a.extend(template[start:end].rstrip().splitlines())
for line in template[end:].splitlines():
    if line.startswith(('refute reuse(sheets,z,','prove compile(sheets,z,',
                        'prove reuse(sheets,[m0,m1,m2,m3],','prove compile(sheets,[m0,m1,m2,m3],',
                        'prove reuse(sheets,[m0,m1,m2,m3,z],','prove compile(sheets,[m0,m1,m2,m3,z],')):
        put(line)
assert sum(x.startswith(('prove reuse(sheets','refute reuse(sheets','prove compile(sheets'))for x in a)==6
assert set(w for w in wire if len(w)==12)==set(words)
write('Clock.obl','\n'.join(a))
write('wires.json',formatjson(dict(prefix=wire,sums=sums)))
print('Checked prefixes including empty',len(wire),'native judgments',sum(line.startswith(('prove ','refute '))for line in a))
