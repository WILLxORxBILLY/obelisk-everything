from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from fixtures import *
f=json.loads(Path('fixtures.json').read_text())
def nest(op,L):
    if len(L)==1:return L[0]
    k=len(L)//2
    return f'{op}({nest(op,L[:k])},{nest(op,L[k:])})'
def vec(x):return nest('other',[f'p{i}' for i in range(22) if x>>i&1] or ['other(p0,p0)'])
def values(L):return '['+','.join(map(str,L))+']'
def group(key,vs):print('case '+key+' = '+values(vs))
def read(key,s):
    print('read '+key+' = '+s)
    return key
def probe(key,x,L):
    group(key+'set',L)
    return read(key,f'compare({vec(x)},{key}set)')
def check(s,L):
    print(f'prove force({values([0]*len(L))},0,other({s},{values(L)}),0)')
def act(k,p,q):
    assert B(p,q)
    print(f'{k} = produce({vec(p)},{vec(q)})')
    return k
def step(key,x,actors):
    for a in actors:x=f'turn({a},{x})'
    print(key+' = '+x)
    return key
def header(name,n,size):
    print('model '+name+' {')
    print('port '+values(['p'+str(i) for i in range(n)]))
    print('compare = '+str([[B(x,y) for y in base(n)] for x in base(n)]))
    print('case',size)
    print('}')
def faults(items):
    v=items[0]
    for i,b in enumerate(items[1:]):v=read('fault'+str(i),f'other(other({v},{b}),change({v},{b}))')
    return v
def native():
    header('Joint',22,16)
    for n,G in zip([6,8],f['charts']):
        for j in range(2):
            L=[vec(pack(n,g[j+2])) for g in G]
            group(f'col{n}x{j}',L)
            for i in range(2):
                s=read(f'h{n}x{i}x{j}',f'compare({vec(pack(n,G[0][i]))},col{n}x{j})')
                check(s,[(v>>(2*i+j))&1 for v in range(16)])
    # Each actor is recomputed from a positive parent pair.
    gs=lambda i:pack(8,i)
    a=act('old',gs(7),gs(39))
    b=act('next',gs(39),gs(103))
    sq=[vec(gs(7))]
    for i,v in enumerate([a,b,a,b]):sq.append(step('edge'+str(i),sq[-1],[v]))
    # State of held pair at each cut, actual four-site cycle.
    for name,x in [('prev',0),('live',1)]:group(name,sq[x:x+4]*4)
    for j,bank in enumerate(f['banks'][1]):
        offers=[]
        for i,v in enumerate(bank[0]):
            prefix='gate'+str(j)+'v'+str(i)
            ops=[read(prefix+t,f'compare({vec(gs(v))},{t})') for t in ('prev','live')]
            for h0 in (3,35):
                def rp(t):return read(prefix+'r'+str(h0)+t,f'compare({vec(gs(h0))},{t})')
                one=read(prefix+'c'+str(h0),values([hit(8,h0,v)]*16))
                ops.append(nest('other',[rp('prev'),rp('live'),one]))
            offers.append(read(prefix,nest('change',ops)))
        # Verify the entire one-hot offer and all refusals.
        for i,v in enumerate(bank[0]):check(offers[i],[int(v==x) for x in [64,32,64,32]*4])
    # Reconstruct the old 22-coordinate roles using actual producing operands.
    old=json.loads(Path('../12/machine.json').read_text())
    M={}
    for v in set(sum(old['actors'],[])):
        x=next(x for x in base(6) if B(x,v))
        M[v]=act('a'+str(v),x,v^x)
    start=vec(5^(1<<19))
    tr=[M[x] for i in [1,0,2] for x in old['actors'][i]]
    z=step('dirty',start,tr)
    back=step('back',z,tr[::-1])
    # Four distinct roles for the long sign obstruction.
    W=[]
    for i in range(4):W.append([act('w'+str(i)+'u'+str(j),p,q) for j,(p,q) in enumerate(data(i,4))])
    ys=[]
    for j in range(2):
        L=sum([W[i^j] for i in range(4)],[])
        end=step('finish'+str(j),vec(7),L)
        ys.append(end)
        step('restore'+str(j),end,L[::-1])
    group('diff',['other(back,'+start+')','other(restore0,'+vec(7)+')','other(restore1,'+vec(7)+')','other(finish0,finish1)']*4)
    check(faults([read(f'port{i}',f'compare(p{i},diff)') for i in range(22)]),[0]*16)
    group('qbase',[start,z,start,z]*4)
    t=[read(f'q{i}',f'compare({vec(a)},qbase)') for i,a in enumerate(D)]
    check(nest('other',[t[i] for i in (0,1,4,5)]+[f'change({t[i]},{t[j]})' for i,j in [(0,4),(1,5),(2,3)]]),[1]*16)
    # Four alternatives with external demands, never an order-sign oracle.
    seen=probe('seen',1,['restore0','restore1','restore0',vec(7)]*4)
    for k,L in [('literal',[0,1]),('original',[1,1,0,0]),('issued',[1,1,1,0])]:
        read(k,values(L*(16//len(L))))
        print('refute covers('+seen+','+k+')')
if __name__=='__main__':native()
