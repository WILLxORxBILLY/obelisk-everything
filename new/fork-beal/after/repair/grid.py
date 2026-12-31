"""Report 12. GF(4) grid obstruction and reversible block reordering."""
import sys,json
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from functools import reduce
from math import comb
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'pure'))
from boundary import Bank,serialize,parse,bits

def mul(a,b):
    # a^2 = a+1 for the element encoded by 2
    return [[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]][a][b]

def value(x,mask):
    return reduce(mul,(v for i,v in enumerate(x) if (mask>>i)&1),1)

def field(x):return ''.join(map(str,x))
def integer(x):return int(field(x),4)
def wt(x):return sum(z!=1 for z in x)
def ball(r,t):return sum(comb(r,i)*3**i for i in range(t+1))
def fourth(x):return ''.join(bits(i,2) for i in x)

def source(U):
    K=Bank(19)
    a=K.gate
    flags=[a(a(a(2*i),2*i+1)) for i in range(5)]
    lo=[]
    col=flags+[19,19]
    while col:
        nxt=[]
        while len(col)>1:
            x,y,z=(col.pop() for _ in range(3))
            u,v=K.xor(x,y),K.xor(x,z)
            col.append(K.xor(u,z))
            nxt.append(K.xor(x,a(u,v)))
        lo.append(col.pop())
        col=nxt
    small=a(K.either(lo[2],a(lo[0],lo[1])))
    error=reduce(a,[small]+[a(i) for i in range(10,19)])
    rec=serialize(K,error,[0,1,((1<<19)-1),*(integer(x)<<9 for x in U)],
                  lambda w:int((w>>9) in {integer(x) for x in U} and not (w%512)))
    assert (rec['A'],rec['T'])==(5+13*4+2+9,10+16*4+4+9)
    # Evaluate all seeds in parallel. Bit i stores output at raw word i.
    n,ops,out=parse(rec['raw'],False)
    N=1<<n
    full=(1<<N)-1
    vs=[(full//((1<<(2*j))-1))*(((1<<j)-1)<<j) for j in (1<<k for k in reversed(range(n)))]
    vs.extend([0,full])
    for g in ops: vs.append(vs[g[0]]^full if len(g)==1 else vs[g[0]]&vs[g[1]])
    target=sum(1<<(integer(x)<<9) for x in U)
    assert vs[out[0]]==full and vs[out[1]]==target
    for x in product(range(4),repeat=5):
        tape=integer(x)<<9
        first,last=(target>>tape)&1,(target>>(tape+511))&1
        assert (first!=last)==(x in U)
    return rec

def histogram(U):
    # Two bit vectors encode GF(4)-valued evaluation rows over U.
    cols={}
    for m in range(32):
        for c in range(1,4):
            col=[mul(value(x,m),c) for x in U]
            cols[m,c]=tuple(sum(((v>>j)&1)<<i for i,v in enumerate(col)) for j in (0,1))
    distributions=[]
    for t in range(1,4):
        h=Counter()
        for mons in combinations(range(32),t):
            for cs in product(range(1,4),repeat=t-1):
                a,b=cols[mons[0],1]
                for j,c in zip(mons[1:],cs):
                    y,z=cols[j,c]
                    a^=y
                    b^=z
                h[(a|b).bit_count()]+=1
        h0=t.bit_length()-1
        bound=comb(5-h0,2-h0)*2**(2-h0)
        assert min(h)>=bound
        assert sum(h.values())==comb(32,t)*3**(t-1)
        distributions.append(dict(terms=t,forms=sum(h.values()),minimum=min(h),lower=bound,
                                  histogram=sorted(h.items())))
    return distributions

def permutation(U):
    # y is in the chart, x in the original coordinates. Use exact counts on this tiny grid.
    left=list(product(range(4),repeat=2))
    right=list(product(range(4),repeat=3))
    count={u:sum(u+v not in U for v in right) for u in left}
    def order(xs):return sorted(xs,key=lambda x:(0 in x,x))
    rows=sorted(left,key=lambda u:(-count[u],u))
    table={}
    for y,u in zip(order(left),rows):
        for z,v in zip(order(right),sorted(right,key=lambda v:(u+v in U,v))):
            table[y+z]=u+v
    assert len(table)==len(set(table.values()))==1024
    assert all(x not in U or 0 in y for y,x in table.items())
    inv={x:y for y,x in table.items()}
    assert all(table[inv[x]]==x for x in table)
    return dict(prefix=[dict(y=field(y),x=field(u),count=count[u]) for y,u in zip(order(left),rows)],
                nonzero=sum(0 not in y for y in table),order=[integer(table[y]) for y in sorted(table)])

def main():
    X=list(product(range(4),repeat=5))
    U=[x for x in X if wt(x)<=2]
    assert len(U)==106<128 and ball(5,2)==106
    rec=source(U)
    print('r 5 n 19 k 7 d 9. Full bit-parallel circuit replay, 524288 tapes, 106 wrong.')
    print('A T H V c L',*[rec[i] for i in ('A','T','H','V','c','L')])
    h=histogram(U)
    for row in h:print('Terms, forms up to scale, minimum, bound',*[row[i] for i in ('terms','forms','minimum','lower')])
    # Product of three distinct (x_i+1) has eight terms and vanishes on U.
    assert all(not reduce(mul,(z^1 for z in x[:3]),1) for x in U)
    assert reduce(mul,(z^1 for z in (0,0,0)),1)
    assert all(reduce(int.__xor__,(value(x,m) for m in range(8)))==
               reduce(mul,(z^1 for z in x[:3]),1) for x in X)
    per=permutation(set(U))
    print('Reordering permutation tested at all 1024 points. Nonzero chart gives',per['nonzero'],'good points.')
    # Any single bad point invalidates at most three constant translations. All three are possible.
    bad=Counter(sum(all(y!=z for y in x) for z in range(4)) for x in X)
    assert max(bad)==3 and bad[3]==4
    print('Constant translation failures on singleton sets',sorted(bad.items()))
    sizes=[]
    for j in (12,16,20,24,28,32,36):
        n=1<<j
        k=1<<(j//2)
        r=(n-k-2)//2
        L=k//(2*(1+3*r).bit_length())
        sizes.append(dict(n=n,k=k,r=r,radius=L,logBound=L*(1+3*r).bit_length()))
    data=dict(q=4,n=19,r=5,d=9,k=7,U=list(map(field,U)),source=rec,forms=h,permutation=per,
              singleton=sorted(bad.items()),scales=sizes)
    path=here/'grid.json'
    raw=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(raw)
    assert path.read_text()==raw
    print('PASS',len(raw),'bytes. Flipped prefixes rejected on',len(rec['models']),'sampled assignments.')
if __name__=='__main__':main()
