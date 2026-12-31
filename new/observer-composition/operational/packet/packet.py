"""Two exact finite action experiments. Independent of the entropy compiler."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from pathlib import Path
import csv, json, os, hashlib, subprocess

def inputs():
    rev='324c6d2de2f7d851c151a7e967b0858a35eed4bb'
    entries=[
        ('cycle/winner.txt','940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c'),
        ('signed/atlas/partition1.csv','b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb')]
    for src,dig in entries:
        p='new/entropy-geometric-frontier-20261228/'+src
        b=Path(src).name
        z=Path(b).read_bytes()
        assert hashlib.sha256(z).hexdigest()==dig
        if os.getenv('CHECK_REFS')=='1':
            assert z==subprocess.check_output(['git','show',rev+':'+p])
    print('Two inputs checked by SHA-256', 'and Git' if os.getenv('CHECK_REFS')=='1' else '')
    rows=list(csv.DictReader(Path('partition1.csv').read_text().splitlines()))
    assert len(rows)==4382
    byname=Counter()
    plus=Counter()
    for j,r in enumerate(rows):
        a,t,sgn,n=map(int,(r['name'],r['rank'],r['sign'],r['count']))
        assert (a,t,sgn,n)==((j,0,1 if j<269 else -1,512) if j<286 else
                           (286+(j-286)//512,(j-286)%512,(-1)**(j%2),1))
        byname[a]+=n
        plus[a]+=sgn*n
    assert byname==Counter({i:512 for i in range(294)})
    mean=Fraction(sum(plus.values()),sum(byname.values()))
    U=1-sum(Fraction(plus[i]**2,byname[i]) for i in byname)/sum(byname.values())
    assert (mean,U,mean**2+U)==(Fraction(6,7),Fraction(4,147),Fraction(16,21))
    s=list(map(int,Path('winner.txt').read_text().strip()))
    assert len(s)==512 and set(s)=={0,1}
    return s

def chart(s):
    Q=[sum(s[(i+b)%512]<<b for b in range(9)) for i in range(512)]
    assert sorted(Q)==list(range(512))
    # Independent inverse per Entropy 25, Control §2.
    R=[-1]*512
    for q in range(512):
        b,a,z=q&1,(q>>1)&1,q>>2
        d=(z>>2)&1
        h=b^(a&d)
        j=2*(z%8)+(h^((z>>3)&1))
        candidates=[u for u in range(j,256,16) if d or s[u]==h]
        u=candidates[z>>(3 if d else 4)]
        i=u+256*((s[u]^b) if d else a)
        assert R[i]==-1 and b==s[i]
        R[i]=q
    assert sorted(R)==list(range(512))
    assert s[(Q.index(1)+1)%512]!=s[(R.index(1)+1)%512]
    return Q,R

def stages(s,Q):
    out=[]
    for t in range(10):
        M=1<<t
        pop=Counter(x%M for x in Q)
        bal=Counter()
        path=Counter()
        for i,x in enumerate(Q):
            bal[x%M]+=1-2*s[i]
            path[(x%M,Q[(i+1)%512]%M)]+=1
        assert len(pop)==M and set(pop.values())=={512//M}
        U=1-sum(Fraction(bal[c]**2,pop[c]) for c in pop)/512
        # Exact Gram of compressed shift. Rows have 0, 1/2 or 1 entries.
        rows=[{} for _ in range(M)]
        for (u,v),count in path.items():
            rows[u][v]=Fraction(count,pop[u])
        gram=Counter()
        for row in rows:
            for x,b in row.items():
                for y,c in row.items():
                    gram[x,y]+=b*c
        if 0<t<9:
            assert len(gram)==2*M
            assert all(gram[x,x]==gram[x,x^(M//2)]==Fraction(1,2) for x in pop)
        else:
            assert len(gram)==M and all(gram[x,x]==1 for x in pop)
        rank=M-sum(gram[x,x] for x in pop)
        assert rank==(M//2 if 0<t<9 else 0) and U==int(not t)
        out.append(dict(t=t,classes=M,signed=int(U),rank=int(rank),extraBits=9-t,
                        globalClasses=286+8*M))
    return out

def refine(sign,letters):
    c=sign[:]
    n=[len(set(c))]
    while True:
        keys=[(v,*(c[g[i]] for g in letters)) for i,v in enumerate(c)]
        d={v:i for i,v in enumerate(set(keys))}
        if n[-1]==len(d):
            return n
        c=[d[v] for v in keys]
        n.append(len(d))

def monitors(s,Q,R):
    advance=[(i+1)%512 for i in range(512)]
    def pulse(W):return [W.index(q^1) for q in W]
    P,F=pulse(Q),pulse(R)
    data={}
    for k,fs in [('one',[P]),('optimized',[F]),('both',[P,F])]:
        m=len(fs)
        adv=[j*512+i for j in range(m) for i in advance]
        po=[j*512+i for j,f in enumerate(fs) for i in f]
        a,p=refine(s*m,[adv]),refine(s*m,[adv,po])
        assert a==[1<<i for i in range(1,10)] and p[-1]==512*m
        data[k]=dict(advance=a,pulse=p)
        print('Menu',k,'sign classes by depth under advance and pulse',p)
    assert all(P[P[i]]==i and F[F[i]]==i and s[P[i]]==1-s[i]==s[F[i]] for i in advance)
    return data,P,F

def coefficients(s,Q):
    table=[None]*256
    for i,x in enumerate(Q):
        v=s[(i+9)%512]^(x&1)
        assert table[x>>1] in (None,v)
        table[x>>1]=v
    assert sum(table)==127
    for j in range(8):
        for i in range(256):
            if i>>j&1:
                table[i]^=table[i^(1<<j)]
    assert table[-1] and sum(table)==135
    return tuple(i for i,v in enumerate(table) if v)

# Synthesize a borrowed-bit circuit. Wire 0 is overwritten, 1..8 are the
# retained bits, 9 is borrowed. A gate is (target, *distinct controls).
@lru_cache(None)
def plan(S):
    high=tuple(mask for mask in S if mask.bit_count()>=3)
    N=len(S)-len(high)
    if not high:return N,-1,(),()
    options=[]
    for i in range(8):
        a=tuple(mask^(1<<i) for mask in high if mask>>i&1)
        if not a:continue
        b=tuple(mask for mask in high if not (mask>>i&1))
        options.append((N+2+2*plan(a)[0]+plan(b)[0],i,a,b))
    return min(options)

def gates(S,t,b):
    n,i,A,B=plan(S)
    for mask in S:
        if mask.bit_count()<=2:
            yield (t,*(j+1 for j in range(8) if mask>>j&1))
    if i<0:return
    yield from gates(B,t,b)
    for _ in range(2):
        yield from gates(A,b,t)
        yield (t,i+1,b)

def run(x,circ):
    for gate in circ:
        if all((x>>j)&1 for j in gate[1:]):x^=1<<gate[0]
    return x

def circuit(s,Q):
    S=coefficients(s,Q)
    circ=list(gates(S,0,9))
    assert len(circ)==plan(S)[0]
    for i in range(8):
        circ.extend([(i,i+1),(i+1,i),(i,i+1)])
    assert all(len(set(g))==len(g) and 1<=len(g)<=3 and all(0<=i<10 for i in g) for g in circ)
    for i,q in enumerate(Q):
        for b in (0,512):
            y=Q[(i+1)%512]|b
            assert run(q|b,circ)==y and run(y,reversed(circ))==(q|b)
    ct=Counter(len(g) for g in circ)
    result=dict(gates=len(circ),NOT=ct[1],CNOT=ct[2],Toffoli=ct[3],
                wires=10,degree=8,weight=127,monomials=len(S),phase0=Q[0])
    print('Reversible circuit tested forward/backward on all 1024 inputs',result)
    Path('gates.txt').write_text(''.join(' '.join(map(str,g))+'\n' for g in circ))
    return circ,result

def obl(Q,circ):
    # .obl reads use all combinations of the nine raw bits and the borrowed bit.
    lines=['# Compiled by packet.py. Wire 9 is borrowed and returned.', 'model Packet {',
           ' port [a,b]', ' compare = [[0,1],[1,0]]','}']
    def read(n,x):
        lines.append('read '+n+' = '+x)
        return n
    def bits(n,a):
        return read(n,'['+','.join(map(str,a))+']')
    n=1024
    ones=bits('ones',[1]*n)
    X=[bits('x'+str(j),[(i>>j)&1 for i in range(n)]) for j in range(10)]
    target=[Q[(Q.index(i%512)+1)%512]+(i&512) for i in range(n)]
    C=X.copy()
    def apply(seq,prefix):
        for k,(t,*args) in enumerate(seq):
            v=ones if not args else C[args[0]] if len(args)==1 else f'change({C[args[0]]},{C[args[1]]})'
            C[t]=read(prefix+str(k),f'other({C[t]},{v})')
    def inspect(prefix,E):
        tests=[read(prefix+'m'+str(i),f'other(ones,other({w},{e}))') for i,(w,e) in enumerate(zip(C,E))]
        a=tests[0]
        for i,b in enumerate(tests[1:]):
            a=read(prefix+'c'+str(i),f'change({a},{b})')
        return a
    apply(circ,'f')
    first=C[0]
    high=C[8]
    expected=[bits('expect'+str(j),[(q>>j)&1 for q in target]) for j in range(10)]
    test=inspect('p',expected)
    apply(reversed(circ),'r')
    back=inspect('q',X)
    lines.extend([f'prove force(ones,1,{test},1)',f'prove force(ones,1,{back},1)',
                  f'prove force(x0,0,{first},"free")', f'refute covers(x0,{first})',
                  'refute covers(['+','.join(X[:8])+'],x8)',
                  'prove covers(['+','.join(X[:9])+'],'+high+')'])
    Path('Packet.obl').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    s=inputs()
    Q,R=chart(s)
    rows=stages(s,Q)
    m,P,F=monitors(s,Q,R)
    circ,c=circuit(s,Q)
    obl(Q,circ)
    data=dict(trace=''.join(map(str,s)),stages=rows,menus=m,pulsePrescribed=P,pulseOptimized=F,circuit=c)
    Path('data.json').write_text(json.dumps(data,indent=1)+'\n')
