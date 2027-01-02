"""Native coefficient analyzer, hidden transition and order tests. Integers only."""
from bank import here,V,axes,profile,B
from calibration import J
from occurrence import rpc
from fractions import Fraction as F
from math import factorial
from functools import cache
import sys

assert __debug__

def make():
    pre=(here/'native-bank.obl').read_text().split('case bank =')[0]
    lines=['case coefficients = ['+', '.join(f'g{x}' for x in V)+']']
    for i in axes:lines.append(f'read test{i} = compare(g{i}, coefficients)')
    def panel(omit):
        return '['+', '.join('test'+str(i) for i in axes if i!=omit)+']'
    lines+=['read target = '+str(list(V)),f'prove covers({panel(0)}, target)']
    lines+=[f'refute covers({panel(i)}, target)' for i in axes]
    # Make the residual clock on the full set of Pauli directions
    # using the 16 by 16 exchange as a deliberately unknown emitter.
    for t in V:
        lines.append(f'read conjugate{t} = compare(g{t}, coefficients)')
    return pre+'\n'.join(lines)+'\n'

def analyze(exe):
    src=here/'emergent.obl'
    assert src.read_text()==make()
    r=rpc(exe,src)
    assert len(r['judgments'])==9
    w=r['values']
    chars=[[1-2*i for i in w['conjugate'+str(t)]] for t in V]
    assert all(sum(w['test'+str(t)][x]*t for t in axes)==profile(x) for x in V)
    assert all(chars[a][x]==(-1)**B(a,x) for a in V for x in V)
    assert all(sum(p*r for p,r in zip(chars[i],chars[j]))==256*(i==j) for i in V for j in V)
    # T = SWAP. The coefficient of J_x under normalized trace on S
    # is transpose(J_x)/16 on E. Verify every column of the resulting
    # operator expansion, including its signs.
    back=[None]*256
    for x in V:
        back[x]=[None]*16
        for j,(i,s) in enumerate(J[x]):back[x][i]=j,s
    d=range(16)
    for i in d:
        for j in d:
            col=[0]*256
            for x in V:
                a,b=J[x][i]
                c,e=back[x][j]
                col[16*a+c]+=b*e
            assert col==[16*int(h==16*j+i) for h in V]
    # Rebase the 256 coherent coefficients into 256 matrix units.
    # J_x/sqrt(16) is an orthonormal matrix basis in ordinary trace.
    for i in d:
        for j in d:
            terms={x:s for x in V for a,s in [back[x][j]] if a==i}
            col=[0]*256
            for x,s in terms.items():
                for k,(a,t) in enumerate(back[x]):col[16*a+k]+=s*t
            assert col==[16*int(h==16*i+j) for h in V]
    print('coefficient analyzer: 65536 character inner products, 256 SWAP columns and 256 matrix units')
    # Blind order test on the hidden control U controlled by H_z on E.
    # F=H_z for a hit g. At SWAP the zero-offset acceptance for this
    # coefficient is 1/2 by trace zero. All settings in one trial.
    hits=[sum(v==-1 for v in row) for row in chars]
    assert hits==[0]+[128]*255
    assert all(F(h*128,256**2)==F(1,4) for h in hits[1:])
    print('blind exchange detects every nonconstant balanced native twist with probability 1/4')

def directed_product(n):
    # Unique order of loops and forward arcs that survives multiplication.
    units=sum(([(i,i),(i,i+1)] for i in range(n-1)),[])
    k=len(units)
    @cache
    def visit(start,left):
        if not left:return (int(start==n-1),1)
        if left % (1 << (2*start)):return (0,0)
        count=0
        parity=0
        for j,(a,b) in enumerate(units):
            if left>>j&1 and a==start:
                end,s=visit(b,left^(1<<j))
                count+=end
                parity+=(-1)**((left% (1<<j)).bit_count())*s
        return count,parity
    assert visit(0,(1<<k)-1)==(1,1)
    # Any ordering starting later than zero cannot return to the initial loop.
    assert all(visit(i,(1<<k)-1)==(0,0) for i in range(1,n))
    return k

def path(n):
    # T exchanges (0,i),(1,i+1), identity elsewhere. A mask gives a
    # 16-way coin. The distinguishing commutator lives at the final edge.
    def act(s,j):
        if s==0 and j+1<n:return 1,j+1
        if s==1 and j>0:return 0,j-1
        return s,j
    pop=[1]+[0]*(n-1)
    for depth in range(n-1):
        new=[0]*n
        hits=0
        for j,w in enumerate(pop):
            for s in range(16):
                a,b=act(s,j)
                assert act(a,b)==(s,j)
                hits+=w*((j==n-1)!=(b==n-1))
                new[b]+=w
        assert hits==int(depth==n-2)
        assert sum(new)==16**(depth+1)
        pop=new
    # The off-diagonal block of T is the truncated shift. Matrix units
    # arise as shift^i (1-shift shift*) shift*^j.
    for i in range(n):
        for j in range(n):
            image={a:a-j+i for a in range(j,n) if a-j==0}
            assert image=={j:i}

def echo():
    # Bell amplitudes from input hidden j to output hidden f, times 16.
    # Compute the whole return effect, so coherences are included.
    for k,m in [(15,15),(15,16),(16,16),(16,17)]:
        def exchange(s,j):
            return (j,s) if max(s,j)<k else (s,j)
        gram=[[0]*m for _ in range(m)]
        for x in V:
            rows=[[0]*m for _ in range(m)]
            for j in range(m):
                for s in range(16):
                    a,b=exchange(s,j)
                    t,sign=J[x][a]
                    h,f=exchange(t,b)
                    if h==s:rows[f][j]+=sign
            for row in rows:
                terms=[(i,t) for i,t in enumerate(row) if t]
                for i,t in terms:
                    for j,u in terms:gram[i][j]+=t*u
        active=211 if k==15 else 256
        assert gram==[[256*(active if i<k else 1)*(i==j)
                       for j in range(m)] for i in range(m)]
        print('echo active',k,'hidden',m,'return eigenvalues',
              sorted({str(F(row[i],256**2)) for i,row in enumerate(gram)}))
    assert 20*211**16<256**16 and 20*211**15>256**15
    print('sharp reducible echo ceiling 211/256, first 5% all-pass count 16')

def test(exe):
    analyze(exe)
    echo()
    for n in range(2,33):
        assert directed_product(n)==2*n-2
        path(n)
    print('line obstruction through m=32, worst-case m−1 forward calls')
    print('m=16 degree 30 full algebra witness, SWAP single ordered projection on suitable input',
          F(1,16**30*factorial(30)))
if __name__=='__main__':test(sys.argv[1])
