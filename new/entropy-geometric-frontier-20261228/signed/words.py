"""Generate finite native tables, then compose their evaluated outputs on every raw word."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
from functools import reduce
import sys

if not __debug__: raise RuntimeError("enable assertions")
root=Path(__file__).resolve().parent
examples=['Triad','Masks','Probe','Bin']
def col(k,L):return f'read {k} = ['+','.join(map(str,L))+']\n'
def table(name,desc,keys,rows):
    return f'# {desc}\nmodel {name} {{ case {len(rows)} }}\n'+col('one',[1]*len(rows))+'read zero = other(one,one)\n'+''.join(col(k,v) for k,v in zip(keys,zip(*rows)))

def triad():
    # Public star restricted to one triple. Three independent listeners.
    def at(i):
        x='s'
        for j,c in enumerate("bcd"):
            if i>>j&1:x=f'turn({c},{x})'
        return x
    X=list(map(at,range(8)))
    return """# Three public leaves with listeners p q r. b is the controlled leaf.
model Triad {
 port [b,c,d,s,p,q,r]
 compare = [[0,0,0,1,1,0,0],[0,0,0,1,0,1,0],[0,0,0,1,0,0,1],[1,1,1,0,0,0,0],[1,0,0,0,0,0,0],[0,1,0,0,0,0,0],[0,0,1,0,0,0,0]]
}
case x = ["""+','.join(X)+"""]
case y = ["""+','.join('turn(b,'+x+')' for x in X)+"""]
read g0 = compare(p,x)
read g1 = compare(q,x)
read g2 = compare(r,x)
read k0 = compare(p,y)
read k1 = compare(q,y)
read k2 = compare(r,y)
read before = other(g0,other(g1,g2))
read after = other(k0,other(k1,k2))
read zero = other(g0,g0)
prove force(zero,0,other(g0,k0),1)
prove force(zero,0,other(g1,k1),0)
prove force(zero,0,other(g2,k2),0)
prove force(zero,0,other(before,after),1)
prove perp([before,g1,g2])
refute covers([before,g1],g0)
prove derive([before,g1,g2],g0)
prove reuse(x,[before],[turn(b),turn(c),turn(d)])
prove compile(x,[before],[turn(b),turn(c),turn(d)],2)
"""
def xor(L):return reduce(lambda a,b:f'other({a},{b})',L)
def masks():
    R=['u','v','w']
    s=table('Masks','Visible bits by increasing index and hidden parity. One means negative.',R+['h'],[(r&1,r>>1&1,r>>2,h) for r in range(8) for h in range(2)])
    s+='read ans = other(h,other(u,other(v,w)))\n'
    for j in range(8):
        s+=f'read mask{j} = '+xor([v for i,v in enumerate(R) if j>>i&1] or ['zero'])+'\n'
        s+=f'read signed{j} = other(ans,mask{j})\n'
    for j in range(8):
        s+=f'prove force(zero,0,other(signed{j},other(h,mask{7-j})),0)\n'
    return s+"""prove force([u,v,w],0,ans,"free")
refute covers([u,v,w],signed7)
prove perp([signed0,signed1,signed2,signed4])
refute covers([signed0,signed1,signed2],w)
prove derive([signed1,signed2,signed4],signed7)
"""
def probe():
    return table('Probe','Matched active sign and a selected visible parity. Enable the later overwrite separately.',
                 ['enable','mask','before','want'],list(product(range(2),repeat=4)))+"""read skew = other(before,mask)
read undo = other(skew,mask)
read saved = change(enable,other(skew,want))
read shown = other(skew,saved)
read unshown = other(shown,saved)
read clean = other(saved,change(enable,other(unshown,want)))
read restored = other(unshown,mask)
prove force(zero,0,other(before,undo),0)
prove force(enable,1,other(shown,want),0)
prove force(zero,0,other(before,restored),0)
prove force(zero,0,clean,0)
prove perp([enable,mask,shown,want,saved])
refute covers([enable,shown,want,saved],before)
refute covers([enable,mask,shown,want],before)
prove derive([mask,shown,saved],before)
"""
def binword():
    s=table("Bin","One more significant bit of a strict threshold for record repair.",
        ['x','y','lo','register'],list(product(range(2),repeat=4)))
    return s+"""read differ = other(x,y)
read less = other(lo,change(differ,other(y,lo)))
read report = other(register,less)
read clean = other(report,less)
prove force(zero,0,other(register,clean),0)
prove force(differ,0,other(less,lo),0)
prove force(differ,1,other(less,y),0)
prove covers([x,y,lo,report],register)
refute covers([x,y,report],register)
refute covers([x,lo,report],register)
"""

def check_repairs(b,code):
    import csv
    abi={tuple(b[k][i] for k in ['x','y','lo','register']):i for i in range(16)}
    assert len(abi)==16
    def lt(x,y):
        z=0
        for j in range(11):
            z=b['less'][abi[x>>j&1,y>>j&1,z,0]]
        assert z==int(x<y)
        return z
    for H in [1,13]:
        grouped=Counter()
        with (root/'atlas'/f'partition{H}.csv').open() as f:
            records=Counter({(int(i),int(x),name):int(count) for i,x,sign,count,name
                             in list(csv.reader(f))[1:]})
        for i in range(286):
            name=('A' if lt(i,16 if H==1 else 24) else 'B') if lt(i,25 if H==1 else 24) else 'F'+str(i)
            grouped[i,0,name]+=H*512
        for r,k in code:
            j=256*r+(k>>1)
            for a in range(H):
                if H==1:
                    if not (k&1):name='A' if lt(j,1056) else 'B'
                    else:name='A' if lt(j,578) else 'B' if lt(j,1103) else 'hidden-'
                else:name='A' if not (k&1) or lt(a,7) else 'hidden-'
                grouped[r+286,k,name]+=1
        assert grouped==records and sum(grouped.values())==H*150528
        print('11-bit threshold composition checked every label against partition',H,'mass',H*150528)


def build(name):return dict(Bin=binword,Triad=triad,Masks=masks,Probe=probe)[name]()

if __name__=='__main__':
    for k in examples:
        f=root/(k+'.obl')
        if sys.argv[1:]==['--write']:f.write_text(build(k))
        assert f.read_text()==build(k)

def character(i,j):return (-1)**((i&j).bit_count())
def rawMask(j):return 4095 ^ (j | j<<3 | j<<6)

def hadamard(v):
    a=v[:]
    n=1
    while n<len(v):
        for i in range(0,len(v),2*n):
            for j in range(i,i+n):a[j],a[j+n]=a[j]+a[j+n],a[j]-a[j+n]
        n*=2
    return a

def witness(address,sign):
    spectra=[]
    M=[]
    for d in [-597,597]:
        m=hadamard([-2310,d,499,0,507,0,-417,0])
        assert all(abs(a)<21038 for a in m)
        M.append(m)
        print('Conditional means with denominator 21038',m)
        # The active conditional law on all 4096 words in the marked witness.
        w=[21038+sign[x]*m[address[x]] for x in range(4096)]
        total=4096*21038
        assert min(w)>0 and sum(w)==total
        W=hadamard(w)
        assert hadamard(W)==[4096*y for y in w]
        assert set(i for i,a in enumerate(W) if a)=={0}|{rawMask(j) for j in [0,1,2,4,6]}
        assert W[rawMask(1)]==4096*d
        spectra.append(W)
        mu=(252+Q(sum(m),21038))/294
        U=sum(1-Q(x,21038)**2 for x in m)/294
        t=mu**2+U
        assert mu==Q(62894,73633) and t==Q(55696,73633) and 64*U==3*t**2
    assert all(M[0][i]==M[1][i^1] for i in range(8))
    # Within each visible address, even the full tables on any two bits agree.
    for r in range(8):
        cells=[x for x in range(4096) if address[x]==r]
        for i,j in combinations(range(12),2):
            mass=Counter()
            for x in cells:
                mass[x>>i&1,x>>j&1]+=sign[x]*(M[1][r]-M[0][r])
            assert len(mass)==4 and all(y==0 for y in mass.values())
    print('528 conditional pair tables coincide under the two marked laws')
    Delta=[i for i,(x,y) in enumerate(zip(*spectra)) if x!=y]
    assert Delta==[rawMask(1)] and Delta[0].bit_count()==9
    print('Witness: d',mu,'U',U,'t',t,'F',64*U-3*t**2)
    print('4096 products compared. Only difference at mask',Delta[0],'of order 9, gap',Q(1194,21038))

def compose(out):
    t,m,p,bins=[out[k] for k in examples]
    for k in examples:
        assert (root/(k+'.obl')).read_text()==build(k)
    rows={tuple(t['g'+str(a)][i] for a in range(3)):i for i in range(8)}
    assert len(rows)==8
    profiles={tuple(m[k][i] for k in ['u','v','w','h']):i for i in range(16)}
    actions={tuple(p[k][i] for k in ['enable','mask','before','want']):i for i in range(16)}
    assert len(profiles)==len(actions)==16
    raw=range(4096)
    code={}
    address=[]
    sign=[]
    mult=Counter()
    for x in raw:
        def bit(j):return x>>j&1
        visible=[t['before'][rows[bit(j),bit(j+3),bit(j+6)]] for j in range(3)]
        r=sum(v<<j for j,v in enumerate(visible))
        assert r==((x^(x>>3)^(x>>6))&7)
        h=rows[bit(9),bit(10),bit(11)]
        b=profiles[(*visible,t['before'][h])]
        y=m['ans'][b]
        assert y==((12-2*x.bit_count())//2)%2
        address.append(r)
        sign.append((-1)**y)
        mult[r,y]+=1
        rank=y+2*(x&63)+128*(x>>10)
        code[r,rank]=x
        after=(x&511)+sum(t['k'+str(i)][h]<<(9+i) for i in range(3))
        flip=profiles[(*visible,t['after'][h])]
        assert after==x^512 and m['ans'][flip]==1-y
        for j in range(8):
            v=m['mask'+str(j)][b]
            z=m['signed'+str(j)][b]
            assert (-1)**v==character(r,j)
            assert (-1)**z==character(x,rawMask(j))
            assert z==m['ans'][flip if v else b]
            # Complementary address mask then read the three hidden leaves alone.
            move=m['mask'+str(7-j)][b]
            assert z==t['after' if move else 'before'][h]
            for g,a in product(range(2),repeat=2):
                q=actions[g,v,y,a]
                assert p['skew'][q]==z and p['shown'][q]==(a if g else z)
                assert p['clean'][q]==0 and p['restored'][q]==y
                assert p['saved'][q]==g*(a^z)
    assert len(code)==4096 and mult=={k:256 for k in product(range(8),range(2))}
    assert all(code[r,k^1]==(x^512) for (r,k),x in code.items())
    print('Actual 4096 words: 16 cells of 256, 8 names of 512, bijective ranks and c0 reversal')
    print('32768 signed masks, 32768 complementary hidden-triple probes and 131072 controlled reply paths passed')
    print('Native signed mask orders',[rawMask(j).bit_count() for j in range(8)])
    check_repairs(bins,code)
    witness(address,sign)
    print('PASS')
