"""Generate the two actual signed installations from the native discovery receipt."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from find import *
t=json.loads(Path('find.json').read_text())
Q=t['Q'];P=t['P'];G=t['G']
def assign(s,val):
    print(s+' = '+val)
    return s.split()[-1]
def mul(x,y):return 'enact('+x+','+y+')'
def diff(x,y):return 'other('+x+','+y+')'
def expect(r,c):
    print('prove force(empty,0,other('+r+','+arr([bit(c,i) for i in range(10)])+'),0)')
def path(x):
    if not x:return []
    for j in range(4):
        y=x^(1<<j)
        if y in Q and Q.index(y)<Q.index(x) and live[y,j]:return path(y)+[j]
    assert False
for i in range(4):
    for x in Q:live[x,i]=bit(P,i)^parity(x&G[i])
print(header)
assign('read empty',arr([0]*10))
for h,(A,X,W,Y) in enumerate(inst):
    def role(x):return 'slot'+str(h)+'v'+str(x)
    for x in Q:
        assign(role(x),reduce(lambda a,j:'turn('+A[j]+','+a+')',path(x),X))
    bank=assign('case held'+str(h),arr([role(x) for x in Q]))
    r=[]
    for i in range(4):
        r.append(assign('read gate'+str(h)+'c'+str(i),'compare('+A[i]+','+bank+')'))
        expect(r[-1],sum(live[x,i]<<l for l,x in enumerate(Q)))
    ops=arr(['turn('+a+')' for a in A])
    print(f'prove compile({bank},{r[0]},{ops},10)')
    print(f'prove reversible({bank},{arr(r)},{r[0]},{ops})')
    for j,(w,col) in enumerate(t['loops']):
        letter=[ord(i)-65 for i in w]
        prefix='h'+str(h)+'l'+str(j)
        # The found total word runs on every input. For the occupied word lane,
        # the hit branches are specialized at generation, justified by guard tables.
        reads=[]
        for c,x in enumerate(Q):
            y=x
            X0=reduce(mul,[W[i] for i in path(x)],Y)
            a=next(i for i in range(4) if live[y,i])
            ref=mul(X0,W[a]);end=X0
            for i in letter:
                if live[y,i]:end=mul(end,W[i]);y^=1<<i
            assert x==y
            reads.append(assign(prefix+'r'+str(c),mul(mul(mul(ref,'"inv"'),mul(end,W[a])),'"sign"')))
        s=assign('read sign'+prefix,arr(reads))
        expect(s,col)
        if not h:
            hist=['empty']*4;z='empty'
            for k,i in enumerate(letter):
                key=prefix+'s'+str(k)
                hit=assign('read '+key,diff(r[i],reduce(diff,[hist[u] for u in range(4) if bit(G[i],u)],'empty')))
                crossed=reduce(diff,[hist[u] for u in range(i+1,4) if bit(G[i],u)],'empty')
                z=assign('read '+key+'z',diff(z,'change('+hit+','+crossed+')'))
                hist[i]=assign('read '+key+'p',diff(hist[i],hit))
            expect(diff(s,z),0)
            for b in hist:expect(b,0)
ids=t['repairs'][1]['repair']['probes']
sel=['signh0l'+str(i) for i in ids]
print('prove perp('+arr(sel)+')')
for i in ids:print('refute perp('+arr([x for j,x in zip(ids,sel) if i!=j])+')')
print('prove derive('+arr(sel)+',gate0c0)')
print('refute covers(empty,signh0l0)')
print('prove force(empty,0,signh0l0,"free")')
print('refute derive([empty],signh0l0)')
