"""Clocked scalar center interrogation by the installed positive E/U library."""
from itertools import combinations
from bank import rows, here
from occurrence import rpc

U=[230,217,185,118,110,157,155,103]
library=[(63,122),(63,5),(5,69),(188,252),(63,58),(188,134),(69,53),(185,140),
         (48,53),(134,58),(104,148),(104,252),(67,112),(60,57),(69,28),(223,69)]
def dual(R,x):
    return sum(((r&x).bit_count()%2)<<i for i,r in enumerate(R))
def hyper(R):
    return [dual(R,a)+(b<<8) for a,b in library]
groups=list(map(hyper,(rows,U)))
def dot(x,y):return (x&y).bit_count()%2
def C(x,y):return dot((x>>8)^((x&255)<<8),y)
def T(x,a):return x^(a*C(x,a))
pairs=list(combinations(range(16),2))
def ext(x,y):
    return sum(((((x>>i)&(y>>j))^((x>>j)&(y>>i)))&1)<<k for k,(i,j) in enumerate(pairs))
J=sum(1<<pairs.index((i,i+8)) for i in range(8))
def add(piv,v):
    while v:
        i=v.bit_length()
        if i not in piv:
            piv[i]=v
            return True
        v^=piv[i]
    return False
def rread(w):
    return [ext(*w[0][i])^(ext(*w[1][i])<<120) for i in [0,1]]
def move(w,j):return [[[T(x,G[j]) for x in pair] for pair in v] for v,G in zip(w,groups)]
def start(indices):
    return [[[G[i],G[j]] for i,j in indices] for G in groups]

# One-based indices, two bits per prefix including the empty word.
word=[15,4,2,5,7,2,13,1,13,10,4,2,11,2,4,7,11,9,2,3,4,7,9,14,15,12,2,3,8,15,
      2,9,6,4,13,14,5,4,11,6,7,6,4,9,13,4,2,1,5,14,2,7,12,11,13,4,1,2,8,1,
      11,3,12,10,6,16,10,2,15,1,14,13,16,5,15,7,9,4,7,2,4,15,5,9,11,13,12,9,
      14,1,11,14,8,10,12,13,5,13,16,12,7,10,9,11,14,12,13,2,12,4,5,1,14,15,7,9,4,11]
witness=[0xd001000f280c05e4e027c9a0000000,0xa2ba9d3eb4dd360029b00014d85360]
paths=[([3,1,7,3,4,12,10,16,5,8,11],[3,1,7,3,4,12,10,16,5,8],64626),
       ([3,1,2,11,8,13,5,10,14,16,11],[3,1,2,16,5,8,10,13,14],49318)]
def make():
    D=[1<<i for i in range(16)]
    src=['model CenterAnchor {','port ['+', '.join('p'+str(i) for i in range(16))+']',
         'compare = '+str([[C(a,b) for b in D]for a in D]),'}','zero = other(p0,p0)']
    for k,g in enumerate(groups):
        for i,a in enumerate(g,1):
            t='zero'
            for j in range(16):
                if a>>j&1:t=f'other(p{j},{t})'
            src.append(f'g{k}x{i} = {t}')
        for s,path in enumerate(paths[k][:2]):
            t=f'g{k}x1'
            for j in path:t=f'turn(g{k}x{j},{t})'
            src.append(f'via{k}p{s} = {t}')
        for a in [1,4,11]:
            t=f'g{k}x{a}'
            for j,x in enumerate([0]+word):
                u=f'h{k}a{a}p{j}'
                body=t if j==0 else f'turn(g{k}x{x},{t})'
                src.append(f'{u} = {body}')
                t=u
        for a in [1,4]:
            src.append(f'read c{k}a{a} = compare(g{k}x{a},g{k}x11)')
    src+=['read eflag = [0,1,0,1]','read uflag = [0,0,1,1]','read empty = [0,0,0,0]',
          'read label = [0,1,2,3]','refute covers(empty,label)']
    for a in [1,4]:
        for k,flag in enumerate(['eflag','uflag']):
            src.append(f'read v{k}a{a} = change({flag}, ['+', '.join([f'c{k}a{a}']*4)+'])')
        src.append(f'read pick{a} = other(v0a{a},v1a{a})')
    src+=['refute covers(pick1,label)','refute covers(pick4,label)',
          'prove covers([pick1,pick4],label)','prove perp([pick1,pick4])',
          'refute force(pick1,0,eflag)','refute force(pick4,0,uflag)',
          'prove derive([pick1,pick4],eflag)','prove derive([pick1,pick4],uflag)',
          '# Four fixed contraction flags encoded on a silent two-plane.',
          'case flags = [zero,g0x1,g0x4,other(g0x1,g0x4)]',
          'kept = compile(flags,pick1,[turn(g0x1),turn(g0x4)])',
          'prove reuse(flags,kept,[turn(g0x1),turn(g0x4)])',
          'prove reversible(flags,kept,pick1,[turn(g0x1),turn(g0x4)])',
          'refute covers(kept,label)']
    return '\n'.join(src)+'\n'

def rank(R):
    d={}
    for x in R:add(d,x)
    return len(d)
def solve(R):
    # Full-rank 240x240. Return columns of inverse.
    a=[r|(1<<(240+i)) for i,r in enumerate(R)]
    for i in range(240):
        j=next(j for j in range(i,240) if (a[j]>>i)&1)
        a[j],a[i]=a[i],a[j]
        for j in range(240):
            if i!=j and (a[j]>>i)&1:a[j]^=a[i]
    return [sum(((r>>(240+j))&1)<<i for i,r in enumerate(a)) for j in range(240)]

def orbit(seed):
    piv={}
    add(piv,J);add(piv,J<<120)
    todo=[start([seed,seed])]
    while todo:
        w=todo.pop()
        if add(piv,rread(w)[0]):todo.extend(move(w,i) for i in range(16))
    return len(piv)-2

def check(exe):
    assert __debug__ and len(word)==118
    f=here/'center_anchor.obl'
    assert f.read_text()==make()
    r=rpc(exe,f)
    assert len(r['judgments'])==12 and r==rpc(exe,f)
    v=r['values']
    assert v['kept']['class_of']==v['pick1']==v['uflag'] and v['pick4']==v['eflag']
    for k,G in enumerate(groups):
        assert all(dot(x>>8,x) for x in G)
        assert all(v[f'g{k}x{i}']['coord']==x for i,x in enumerate(G,1))
        assert all(v[f'via{k}p{s}']['coord']==paths[k][-1] for s in [0,1])
        assert not dot(witness[k],J)
    R=[]
    w=start([(0,10),(3,10)])
    for j,x in enumerate([0]+word):
        if j:w=move(w,x-1)
        actual=[[[v[f'h{k}a{i}p{j}']['coord'] for i in [a,11]] for a in [1,4]] for k in range(2)]
        assert w==actual
        R+=rread(actual)
    A=R+[J,J<<120]
    assert rank(A)==240
    inv=solve(A)
    for j,m in enumerate(inv):
        assert sum(dot(m,r)<<k for k,r in enumerate(A))==1<<j
    assert rank([r^R[i%2] for i,r in enumerate(R)]+A[-2:])==238
    print('center 118 common steps, 238 scalar readings, 238 single-deletion witnesses')
    for k,m in enumerate(witness):
        count=sum(dot(m<<(120*k),r) for r in R)
        assert count
        print('chart','EU'[k], 'same-grade witness detections',count)
        # Check the dual-character protocol on each same-grade witness
        # at every address. The high-digit transport is J M x.
        for j in range(119):
            x=v[f'h{k}a11p{j}']['coord']
            u=sum(dot(m,ext(x,1<<i))<<i for i in range(16))
            d=(u>>8)^((u&255)<<8)
            for l,a in enumerate([1,4]):
                y=v[f'h{k}a{a}p{j}']['coord']
                bit=dot(R[2*j+l],m<<(120*k))
                assert C(d,y)==bit
                for h in [0,1,39,65535,x,y]:
                    assert C(h,y)^C(h^d,y)==bit
    for p in [(0,0),(0,1),(1,0),(1,1)]:
        pair=next((a,b) for a,b in pairs if tuple(C(g[a],g[b]) for g in groups)==p)
        n=orbit(pair)
        assert n==236+int(any(p))
        print('pair',pair[0]+1,pair[1]+1,'character',p,'orbit rank',n)

if __name__=='__main__':
    import sys
    check(sys.argv[1])
