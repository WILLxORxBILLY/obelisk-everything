"""Compile a minimum character receiver for arbitrary signs, retaining circle gauge."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from check import *
entries=list(product(N,repeat=3))
idx={x:i for i,x in enumerate(entries)}
def bit(t):
    return 0 if 0 in t else 1<<idx[t]
def pent(a,b,c,d):
    return bit((b,c,d))^bit((M[a][b],c,d))^bit((a,M[b][c],d))^bit((a,b,M[c][d]))^bit((a,b,c))
def insert(row,basis):
    while row:
        i=row.bit_length()-1
        if i not in basis:
            basis[i]=row
            return True
        row^=basis[i]
    return False
def compile_rows():
    basis={}
    tests=[]
    for cost in range(1,6):
        for z in product(N,repeat=4):
            r=pent(*z)
            if r.bit_count()==cost and insert(r,basis):
                tests.append(z)
    assert len(tests)==3161
    assert all(not insert(pent(*z),basis) for z in product(N,repeat=4))
    graphrows=[sum(bit(tuple(t)) for _,*t in z) for z in cycles[:3]]
    assert all(insert(r,basis) for r in graphrows+[bit((8,8,8))])
    return tests,graphrows
def receiver(tests,graphrows):
    rows=[pent(*z) for z in tests]
    def read(raw):
        f=lambda r:(raw&r).bit_count()%2
        if any(map(f,rows)) or f(bit((8,8,8))):return None
        a,b,c=map(f,graphrows)
        return a+2*(a^b)+4*(a^c)
    return read
if __name__=='__main__':
    tests,graphrows=compile_rows()
    read=receiver(tests,graphrows)
    text=''.join(' '.join(map(str,z))+'\n' for z in tests)
    if '--write' in sys.argv:Path('schedule.txt').write_text(text)
    assert Path('schedule.txt').read_text()==text
    costs=Counter(pent(*z).bit_count() for z in tests)
    print('independent pentagons',len(tests),sorted(costs.items()))
    L=sum(k*v for k,v in costs.items())+13
    print('four final characters, total taps',L,'XOR',L-3165)
    def pack(f):return sum(bit(t) for t,x in f.items() if x==4)
    for n in range(8):
        raw=pack(change(triple(n),{(a,b):4*(bool(a*b) and (a*b+a+n*b)%7%2) for a,b in product(G,repeat=2)}))
        assert read(raw)==n
        assert read(raw^pack({(a,b,c):4*A(a)*A(b)*A(c) for a,b,c in entries})) is None
    assert all(read(1<<i) is None for i in range(len(entries)))
    print('PASS all 50625 pentagons spanned, rank with graph and nappe 3165, 16 coherent inputs and 3375 isolated faults')
