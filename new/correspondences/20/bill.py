"""Polynomial streaming lowering. The enormous expanded programs are counted, not executed."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import *
from contour import R,bit,W,S
def controlled(t,controls,v):
    neg=[(i,)for i in controls if v>>i&1==0]
    chain=[]
    x=controls[0]
    for i,y in enumerate(controls[1:-1]):
        chain.append((x,y,14+i));x=14+i
    return neg+chain+[(x,controls[-1],t)]+chain[::-1]+neg[::-1]
def trans(i,j,n):
    path=[]
    for b in range(n):
        if (i^j)>>b&1:
            path.append(controlled(b,[p for p in range(n)if p!=b],i))
            i^=1<<b
    assert i==j
    return sum(path+path[-2::-1],[])
def move():return [g for i,j in enumerate(R)if i<j for g in trans(i,j,13)]
def meter():return [g for i in S if bit(i)for g in controlled(13,list(range(13)),i)]
def rotate(order):
    return [g for i in order[1:]for g in trans(order[0],i,3)]
def packed(word):
    # 8192 addresses, two old meter values, clean scratch.
    L=1<<14;mask=(1<<L)-1
    initial=[sum(1<<i for i in range(L)if i>>b&1)for b in range(14)]+[0]*11
    v=initial[:]
    for gate in word:
        v[gate[-1]]^=functools.reduce(int.__and__,(v[j]for j in gate[:-1]),mask)
    assert not any(v[14:])
    return [sum(((a>>i)&1)<<j for j,a in enumerate(v[:14]))for i in range(L)]
@functools.cache
def letters(g):return len(compiler.compile_bits(25,[g]))
def cost(G):
    hist=collections.Counter(G)
    length=sum(letters(g)*count for g,count in hist.items());sites=length+23
    return dict(gates=len(G),letters=length,sites=sites,contacts=3*(sites-1)*length)
def main():
    A=move();M=meter()
    assert packed(A)==[R[i%8192]+(i&8192)for i in range(16384)]
    assert packed(M)==[i^(bit(i%8192)<<13) for i in range(16384)]
    print('R',cost(A),'meter',cost(M))
    for e in json.loads(Path('windows.json').read_text())['examples'][::2]:
        order=e['order'];C=rotate(order)
        assert packed(C)==[i-(i%8)+order[(order.index(i%8)+1)%8]for i in range(16384)]
        b=cost(M+A+C)
        print('order',order,'one clean-scratch read/move/rotate',b,'read and rewind turns',2*e['length']*b['contacts'])
    for i,v in enumerate([76,67,124,115]):assert ((v&1)+((v>>4&1)<<1))==i
    got=[(W[v*8+p]>>48^v)&1 for p in [6,5]for v in [76,67,124,115]]
    assert got==[0,0,0,0,1,0,1,1]
    print('peer demand',got)
    # y ^= p(1+x(1+y0)) via clean helper bit 3. Inputs x,y0,p; output bit 4.
    cube=[[1],[0,1,3],[1],[2,4],[2,3,4],[1],[0,1,3],[1]]
    for b in range(2):
        for i in range(8):
            x=i+(b<<4);w=compiler.runprogram(5,x,cube,False)
            assert w['output']==x^(got[i]<<4)
    print('compiled cube, all 16 cases, letters',len(w['bits']))
    print('PASS packet primitives 16384 cases each. Large ring expansions counted only.')
if __name__=='__main__':main()
