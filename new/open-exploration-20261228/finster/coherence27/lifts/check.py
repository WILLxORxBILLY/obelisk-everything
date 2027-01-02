"""The complete two-parity lift problem. All comparisons read through the actual .obl bank."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import tempfile,sys,runpy
assert __debug__
native=runpy.run_path('../../frames/native.py')
bank=Path('../balanced/Six.obl')
raw=bank.read_text().split('v0 = other')[0]
M=[int(i[1:]) for i in raw.split('case grades = [')[1].split(']')[0].split(',')]
assert len(M)==120
p=Path('Lifts.obl')
start={28:[39,34,68,71,95,58,80],31:[39,34,42,71,95,50,80],36:[39,34,42,41,49,62],63:[73,34,42,41,49,63,62]}
src=raw
for i in range(8):src+='read bit'+str(i)+' = compare(p'+str(2**i)+',grades)\n'
with tempfile.TemporaryDirectory() as tmp:
    work=Path(tmp)
    g=work/'B.obl'
    g.write_text(src+'prove covers(live,live)\n')
    v=native['run'](g)['values']
    R=[sum(a<<i for i,a in enumerate(v['bit'+str(j)])) for j in range(8)]
    A={0:0}
    for i in range(1,256):A[i]=A[i&(i-1)]^R[(i&-i).bit_length()-1]
    order={a:i for i,a in enumerate(M)}
    def B(i,j):return A[i]>>order[j]&1
    def produce(L):
        U=list(L)
        for i in U:
            for j in U[:U.index(i)]:
                if B(i,j) and (i^j) not in U:
                    yield i,j,i^j
                    U.append(i^j)
    def close(L):return set(L)|{u for i,j,u in produce(L)}
    X=[1,2,10,17,112];d=6;s=104
    t=close(X+[i^d for i in X])
    assert len(t)==30
    assert len(close(t|{39}))==63 and len(close(t|{39,next(i for i in M if B(d,i)*B(s,i))}))==120
    assert len(close(t|{39})&close(t|{next(i for i in M if B(d,i)*B(s,i))}))==30
    for n,b in start.items():
        waves=list(produce(b));assert len(waves)==n-len(b)
        c={i:'p'+str(i) for i in b}
        for i,j,u in waves:
            c[u]=f'g{n}m{u}'
            src+=f'{c[u]} = produce({c[i]},{c[j]})\n'
        u=waves[-1][-1]
        src+=f'read l{n} = compare({c[u]},grades)\nread r{n} = compare(p{u},grades)\n'
        src+=f'read e{n} = other(l{n},r{n})\nprove force(live,1,e{n},0)\nrefute force(live,1,e{n},1)\n'
    if '--write' in sys.argv:p.write_text(src)
    assert p.read_text()==src
    values=native['check'](p,work)
    for n,b in start.items():
        for i,j,u in produce(b):assert values[f'g{n}m{u}']['coord']==u
def mask(i):return sum(B(a,i)<<j for j,a in enumerate(X))
def rank(rows):
    piv={}
    for i in rows:
        while i:
            j=i.bit_length()
            if j not in piv:piv[j]=i;break
            i^=piv[j]
    return len(piv)
def count(n):return n.bit_count()
for parity in [0,1]:
    w=s^(d if not parity else 0)
    # Index the lower four sign bits, completing parity in the fifth.
    a=[sorted(i for i in M if B(d,i) and mask(i)==j+16*((count(j)+parity)%2))for j in range(16)]
    assert all(len(u)==2 and u[0]^u[1]==w and B(*u) for u in a)
    full=close(sum(a,[]))
    assert len(full)==63
    # Independent closures by direct products. A single conflict suffices after
    # checking separately that every two-copy fiber yields w and w flips every fiber.
    assert all(B(w,i) for pair in a for i in pair)
    assert all(i^j in full for i,j in combinations(full,2) if B(i,j))
    ev=[i for i in full if not B(d,i)]
    assert len(ev)==31
    def back(i,j):
        if not B(i,j):return 0
        v=i^j
        return 1<<(2*(mask(v)%16)+a[mask(v)%16].index(v))
    code=[sum(1<<(2*j+((k>>j)&1))for j in range(16)) for k in range(65536)]
    # For each even product and input nibble, encode generated readers on one return.
    N={}
    for i in ev:
        J=[[back(i,j) for j in pair] for pair in a]
        N[i]=[[sum(J[h+l][k>>l&1]for l in range(4))for k in range(16)] for h in range(0,16,4)]
    pairs=[(i,j,[[u^v if B(u,v) else 0 for v in a[j]]for u in a[i]]) for i,j in combinations(range(16),2)]
    C={};out=Counter()
    for k in range(65536):
        for i,j,Y in pairs:
            h=Y[k>>i&1][k>>j&1]
            if h:
                n=N[h]
                ret=n[0][k&15]|n[1][k>>4&15]|n[2][k>>8&15]|n[3][k>>12]
                if ret&~code[k]:break
        else:
            L=[row[k>>i&1] for i,row in enumerate(a)]
            G=close(L)
            assert set(G)-set(L)<=set(ev) and rank(L)==6
            if len(G)==31:
                assert rank([i for i in G if any(B(i,j) for j in G)])==6
            C[k]=len(G)
            continue
        out[63]+=1
    out.update(C.values())
    assert out=={28:20,31:32,36:12,63:65472}
    C0=[x^min(C) for x in C]
    assert rank(C0)==6 and min(count(x) for x in C0 if x)==6
    checks=[v for v in range(1<<16) if count(v)==4 and all(count(u&v)%2==0 for u in C0)]
    assert len(checks)==60 and rank(checks)==10
    basis=[]
    for v in checks:
        if rank(basis+[v])>len(basis):basis.append(v)
    hist=Counter(min(count(i^j) for j in C) for i in range(65536))
    print('Parity',parity,'closure counts',sorted(out.items()),'repair distance histogram',sorted(hist.items()))
    print('Four-label test basis',basis,'offset',min(C))
    for n,b in start.items():
        if not parity:
            L=close(b)
            assert len(L)==n and len(set(mask(i) for i in L if B(d,i)))==16
print('Two-copy saturation, exact growth from both parities, four minimal preparations passed')

# Native collision repair on all ten-bit syndromes plus the full kernel.
assert min(C)==0
def syn(i):
    return sum(count(i&b)%2<<j for j,b in enumerate(basis))
reps={syn(i):i for i in range(65536)}
assert len(reps)==1024 and {i for i in range(65536) if not syn(i)}==set(C)
rows=sorted(set(reps.values())|set(C))
def row(L):return '['+','.join(map(str,L))+']'
text='model Check { case '+row(f'u{i}'for i in rows)+' }\n'
for i in range(16):text+=f'read x{i} = '+row(k>>i&1 for k in rows)+'\n'
for j,b in enumerate(basis):
    x,y,z,t=[i for i in range(16) if b>>i&1]
    text+=f'read t{j} = other(other(x{x},x{y}),other(x{z},x{t}))\n'
text+='read small = '+row(int(i in C) for i in rows)+'\n'
text+='read full = '+row(f't{j}' for j in range(10))+'\nprove covers(full,small)\n'
text+='read raw = '+row(f'x{j}' for j in range(16))+'\nrefute covers(full,raw)\n'
for j in range(10):
    text+=f'read s{j} = '+row(f't{k}' for k in range(10) if k!=j)+f'\nrefute covers(s{j},small)\n'
p=Path('Repair.obl')
if '--write' in sys.argv:p.write_text(text)
assert p.read_text()==text
with tempfile.TemporaryDirectory() as tmp:
    v=native['check'](p,Path(tmp))
    for j,b in enumerate(basis):assert v[f't{j}']==[count(i&b)%2 for i in rows]
print(len(rows),'rows cover all syndromes and all proper sections')
