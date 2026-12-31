"""Actual cross-study register test. The compressed tape is pinned in pins.txt."""
from pathlib import Path
import runpy,struct,lzma
R=runpy.run_path(str(Path(__file__).with_name("rig.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
def hit(a,b):return bit(((a&15)<<4 | (a>>4))&b)
def turn(a,b):return b^a*hit(a,b)
def mul(a,b):
    p=0
    for k0 in range(4):
        p^=a*((b>>k0)&1)
        a=(a<<1)^(67*(a>>5))
    return p
def encode(j,a):return (a>>4)+16*mul(j,a>>4)
data=lzma.decompress(Path('blueprint.xz').read_bytes())
assert hashlib.sha256(data).hexdigest()=='d604481e10ce64700e07c9ce9e749785be134b6f2b85eac36c0226c63b477add'
program=list(struct.iter_unpack('<HHB',data))
assert len(program)==56642 and program==program[::-1] and sum(v[2]for v in program)==18236
def call(a,j,private,skip=False):
    mem=[0]*1836
    mem[1:9]=[1<<u for u in range(8)]
    mem[9:72]=[1<<(i-1) if i<=8 else 1+2*private if i==26 else 1 if i==27 else 37*i%256 for i in range(1,64)]
    mem[72:74]=[a,j]
    initial=mem[:]
    def rec(pos):
        assert set(mem[pos:pos+10])<=set([0,1])
        return sum(m<<k for k,m in enumerate(mem[pos:pos+10]))
    fired=[]
    for n,(to,src,op) in enumerate(program,1):
        assert to!=src
        if not(skip and 9<=to<72):
            y=turn(mem[src],mem[to]) if op else mem[to]^mem[src]
            if 9<=to<72 and y!=mem[to]:fired.append((to-8,mem[src]))
            mem[to]=y
        if n in [9629,18721,28321]:
            assert mem[9:72]==initial[9:72]
        if n==9629:
            key=j if not skip else 0
            assert rec(74)==encode(key,a)*bool(key)
        if n==18721:
            nxt=key^(private if key==26 else 0)
            assert mem[84:87]==[key,nxt^key,nxt]
        if n==28321:
            outputs=(rec(74),mem[84],mem[85],nxt,rec(87))
            assert rec(87)==encode(nxt,a)*bool(nxt)
    assert mem==initial
    assert fired==([(key,a)]*2+[(nxt,a)]*4+[(key,a)]*2 if key else [])
    return outputs
# Direct sum with an 8-dimensional external bank. Transport monitored slots via
# turn and sum only, without an implicit cast from a terminal read to a profile.
def extra(a,x):
    return x^(a*(B(a>>8,x>>8)^hit(a&255,x&255)))
def extract(y,x):
    p=x<<8;r=0
    for z in (y<<8,(y<<8)^1):
        u=extra(z,p)
        r^=u
        assert extra(z,u)==p
    return r
f0=listener(1)^listener(3)^listener(5)^listener(11)^listener(13)
def handoff(x,c,a):
    left=extract(k,c);right=extract(l,c);err=extract(f0^a,x)
    handle=extra(27,left^right)^right
    actor=81^extra(50,extra(49,err))
    assert (actor,handle)==(81^2*err,26*(left^right)^right)
    return actor,handle
codes={}
for a0 in [81,83]:
    for j0 in [0,26,27]:
        for private in [0,1]:
            codes[a0,j0,private]=call(a0,j0,private)
            if j0:assert call(a0,j0,private,True)==(0,0,0,0,0)
assert all(codes[81,j,r]==codes[83,j,r]for j in [0,26,27]for r in (0,1))
assert codes[83,26,1]==(789,26,1,27,837)
assert codes[83,26,0]==(789,26,0,26,789)
print('Exact tape 56642 instructions, 12 complete cases and 8 suppression controls, full undo.')
for n in [0,17,18,128]:
    g0=grid(n);anchor=solve(piv,g0)
    acts,e=device(anchor)
    assert handoff(0,0,anchor)==(81,0)
    for row in X:
        tab=Counter()
        for i,x in enumerate(row):
            y=step(acts,x);diff=x^y
            c=diff^e^step([(diff,dual(diff))],e)
            a0,j0=handoff(x,c,anchor)
            assert j0==26+((g0>>i)&1) and h[i]==((j0-26)^(a0==83))
            tab[h[i],codes[a0,j0,1][0]]+=1
        assert [tab[s,r] for s in (0,1) for r in (789,837)]==[256-n,n,n,256-n]
    print('Errors',n,'actual site columns',sorted(tab.items()))
# 120 positives per site, 15 distinct receipts, multiplicity eight.
images=Counter(encode(j,r)for j in range(1,64)for r in range(256)if bit((r>>4)&r))
assert 0 not in images and len(images)==945 and set(images.values())=={8}
print('945 nonzero receipts, eight actors each. PASS')
