"""Six joint questions on up to ten two-qubit squares. Exact incidence closure."""
from itertools import combinations,permutations,product
from collections import Counter
import sys,re,json,subprocess
from bank import V,axes,eta,B,here
from occurrence import rpc
from calibration import pairs

assert __debug__
cells=[1,4,5,8,2,10,9,6,15]
lines=[[3*i+j for j in range(3)] for i in range(3)]+[[3*i+j for i in range(3)] for j in range(3)]
L=[[cells[j] for j in line] for line in lines]
def mask(h,x):
    return sumxor(pairs[2*h+i//2][i%2] for i in range(4) if x>>i&1)
def sumxor(xs):
    a=0
    for x in xs:a^=x
    return a

def make():
    # Retain all original plane operations. Add the exact Boolean consistency
    # tests and signed words with a distinct width for the original J8.
    src=(here/'native-plane.obl').read_text().splitlines()
    clauses=[]
    for k,ln in enumerate(lines):
        clauses.append([[(-1 if b else 1)*(j+1) for j,b in zip(ln,bits)]
                        for bits in product(range(2),repeat=3) if sum(bits)%2!=(k==5)])
    for omit in [-1]+list(range(6)):
        code=sum((c for j,c in enumerate(clauses) if j!=omit),[])
        src.append(('prove' if omit<0 else 'refute')+f' switch(9, {code})')
    src.append('word w0 = word("IIIIIIII")')
    for i in axes:
        x=''.join('X' if i==j else 'I' for j in axes)
        z=''.join('Z' if eta(i,j) else 'I' for j in axes)
        src.append(f'word w{i} = word("{x}", "{z}")')
    for x in V:
        if x and x not in axes: src.append(f'word w{x} = enact(w{x&-x}, w{x&(x-1)})')
    for h in [0,1]:
        for j,x in enumerate(cells):
            if j in (0,1,3,4):a,b='w'+str(mask(h,x)),'w0'
            else:
                i,k={2:(0,1),5:(3,4),6:(0,3),7:(1,4),8:(6,7)}[j]
                a,b=f's{h}q{i}',f's{h}q{k}'
            src.append(f'word s{h}q{j} = enact({a}, {b})')
        for j,(a,b,c) in enumerate(lines):
            src.append(f'word l{h}p{j} = enact(s{h}q{a}, s{h}q{b})')
            src.append(f'word l{h}q{j} = enact(l{h}p{j}, s{h}q{c})')
    return '\n'.join(src)+'\n'

def native(exe):
    path=here/'packed.obl'
    assert path.read_text()==make()
    tokens={a['token'] for a in json.loads(subprocess.check_output([exe,'dict']))['payload']['result']['entries']}
    assert len(tokens)==32 and tokens<=set(re.findall('[a-z_]+',re.sub('#.*','',path.read_text())))
    r=rpc(exe,path)
    assert len(r['judgments'])==36 and r==rpc(exe,path)
    v=r['values']
    assert v['prev']['sign']==v['aa']['sign']==v['bb']['sign']==1 and v['next']['sign']==0
    assert v['u']==v['ab']==v['pair'][0]
    out=[]
    for h in [0,1]:
        square={}
        for j,x in enumerate(cells):
            val=v[f's{h}q{j}']
            a=mask(h,x)
            z=v[f'w{a}']
            assert (val['x'],val['z'])==(z['x'],z['z']) and val['phase'] in [0,2]
            square[a]=val['sign']
        for j,line in enumerate(L):
            val=v[f'l{h}q{j}']
            assert val['x']==val['z']=='0'*8 and val['sign']==(j==5)
            a,b,c=[mask(h,x) for x in line]
            assert a^b==c and not B(a,b)
            assert square[a]^square[b]^square[c]^eta(a,b)==(j==5)
        out.append(square)
    return out

def partition(i):
    return frozenset(j for j,x in enumerate(i) if (x<3)==(i[0]<3))
def schedule():
    return [tuple((tuple(sorted(p))+tuple(i for i in range(6) if i not in p)).index(j) for j in range(6))
            for p in combinations(range(6),3) if 0 in p]

def closure(p):
    # Knowledge as column bitsets, bit 0 = identity.
    S=[1]*16
    S[0]=65535
    for i,j in enumerate(p):
        for a in L[i]:
            for b in L[j]:S[a]|=1<<b
    while True:
        old=S.copy()
        for _ in range(2):
            for a in range(1,16):
                for b in range(a+1,16):
                    S[a^b]|=S[a]&S[b]
            S=[sum(((S[a]>>b)&1)<<a for a in range(16)) for b in range(16)]
        if S==old or all(i==65535 for i in S):break
    # Paired transpose stabilization above implies both-sided closure.
    return sum(i.bit_count()-1 for i in S[1:])

def test(exe):
    squares=native(exe)
    counts=Counter()
    for p in permutations(range(6)):
        n=closure(p)
        assert (n==225)==(partition(p)!=frozenset([0,1,2]))
        counts[n]+=1
    assert counts=={225:648,105:72}
    assert len(set(map(partition,schedule())))==10
    # Shared rows and columns admit a collapse after relabeling the nine
    # entries and flipping signs. Reach every even line-sign discrepancy.
    hist=Counter(tuple(sum((u>>j)&1 for j in line)%2 for line in lines) for u in range(512))
    assert len(hist)==32 and set(hist.values())=={16} and all(sum(x)%2==0 for x in hist)
    assert min(sum(a^(j==5) for j,a in enumerate(x)) for x in hist)==1
    print('packed 32 words, 36 Rust judgments twice, two signed squares',squares)
    print('relative schedules',sorted(counts.items()),'capacity 10 squares, 32 even discrepancies, classical 17/18')
if __name__=='__main__':test(sys.argv[1])
