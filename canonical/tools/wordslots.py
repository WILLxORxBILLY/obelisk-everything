"""Compose the signed single-chart carry cells on a shared return word."""
from functools import lru_cache
import json
from synchronized import CORE, ops, generate, rows, linear, transform, require
from signed import A, B, R, solve, matrix, schedule, check_cells, reverse
from carry import cases, reference

# Permanent x, two alternating work banks, two preloaded answers, scratch, references.
X,L,H,Y=0,16,48,80

def compile_axis(item,words,mat):
    low=[(1<<i)^(item['L'] if item['s']>>i&1 else 0) for i in range(16)]
    dec=low+[(r<<16)^item['lift_linear_correction'][j]^item['linear_diagonal'][j]^
             (item['output_masks'][j]<<48) for j,r in enumerate(low)]
    gates=item['gates']
    for x in cases:
        v=x
        for j,(a,b) in enumerate(gates):
            v|=((a&x).bit_count()&(b&x).bit_count()&1)<<(48+j)
        require(linear(dec,v)==reference(mat,x),'incorrect chart cell')
    def bank(a,b):
        def rename(k):
            if k<32:
                return a+k
            if 48<=k<80:
                return b+k-48
            require(112<=k<123,'unexpected role')
            return k
        return [(rename(i),rename(j),d) for i,j,d in turns]
    turns=schedule(gates,dec,words,False)
    return [bank(L,H),bank(H,L)]

def program(word,c,chart,cells,transfer):
    def add(a,b):
        for op in transfer:
            yield (a if op%9==8 else 115+op%9,b,op//9)
    f=[transform(1<<i,chart) for i in range(16)]
    prep=[op for i,col in enumerate(f) for j in range(16) if col>>j&1 for op in add(X+i,L+j)]
    yield from prep
    for n,k in enumerate(word):
        yield from cells[k-1][n%2]
        yield from cells[k-1][1-n%2]
    current=(L,H)[len(word)%2]
    for i,col in enumerate(f):
        for j in range(16):
            if col>>j&1:
                yield from add(current+16+(j^8),Y+16*c+i)
    for n in reversed(range(len(word))):
        cell=cells[word[n]-1]
        yield from reverse(cell[1-n%2])
        yield from reverse(cell[n%2])
    yield from reverse(prep)

def test(carrier):
    table=matrix(carrier)
    words=[solve(table,s,t) for s,t in [(A,A),(A,B),(R,A)]]
    check_cells(table,words,False)
    carries=json.loads((CORE/'core34-carry-receipt.json').read_text())
    full=65535
    def fixed(x):
        return tuple(full*((x>>i)&1) for i in range(9))
    def encode(x,k):
        return (full^x,x,0,0,0,0,0,0,(0xb623*(k+1))&full)
    taps=[(i,j) for i,row in enumerate(table) for j,b in enumerate(row) if b]
    cross=[(i,j) for i,j in taps if i>j]+[(i,i) for i in range(8)]
    @lru_cache(maxsize=131072)
    def turn(a,b,d):
        hit=0
        for i,j in taps:
            hit^=a[i]&b[j]
        sign=a[8]^(full*d)
        for i,j in cross:
            sign^=a[i]&b[j]
        return tuple(b[i]^(hit&a[i]) for i in range(8))+(b[8]^(sign&hit),)
    queue=generate()
    costs=[0]*len(queue)
    for c,chart in enumerate('EU'):
        cells=[]
        for item,op in zip(carries[chart]['axes'],ops[c]):
            mat=[(x>>j&1)+2*(z>>j&1) for x,z in op for j in range(16)]
            cells.append(compile_axis(item,words,mat))
        require(len(cells)==16,'axes')
        bias=sum(transform(1<<i,chart).bit_count() for i in range(16))*3*len(words[0])
        for n,(word,_,v) in enumerate(queue):
            price=bias+4*sum(len(cells[i-1][0]) for i in word)
            costs[n]+=price
            if n>=2:
                continue
            preload=[(0x831d*(i+2))&full for i in range(32)]
            state=[encode(x,i) for i,x in enumerate([1<<i for i in range(16)]+[0]*64+preload)]
            state+=[fixed(x) for x in [1,192,48]+[1<<i for i in range(8)]]
            expected=state.copy()
            for j,r in enumerate(rows(16,(v>>(120*c))&((1<<120)-1))):
                k=16*c+j
                expected[Y+k]=encode(r^preload[k],Y+k)
            count=0
            for a,b,d in program(word,c,chart,cells,words[0]):
                state[b]=turn(state[a],state[b],d)
                count+=1
            require(state==expected and count==price,'signed word, cleanup or cost')
            print(carrier,chart,len(word),'steps',price,'signed attempts',flush=True)
    print(carrier,'two-chart costs',costs[:2],min(costs),max(costs))

if __name__=='__main__':
    for carrier in 'EU':
        test(carrier)
