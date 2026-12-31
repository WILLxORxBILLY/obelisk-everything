"""Independent replay of the weighted schedule, graph lift and legal language."""
from frontier import *
import csv
from functools import reduce
from operator import xor

def bit(x,y):return (x&y).bit_count()%2
def apply(A,x):return reduce(xor,(a for i,a in enumerate(A)if x>>i&1),0)
B=[36,20,11,4,2,1,128,64,512,256]
D=[32,16,8,52,10,9];F=[1,1,2,4,8,8]
W=[51,3,60,8,33,1]
U=[14,13,11,7,16,32]
E=[1,2,4,8,16,32]
def beta(x,y):return bit(apply(B,x),y)
def turn(a,x):return x^(a*beta(a,x))
def lift(x,key='five',rev=False):
    word=c['words'][key]
    return reduce(lambda y,a:turn(a,y),word[::-1]if rev else word,x)
def reply(x,z,R):
    p,q=lift(x),lift(63)
    s=turn(x,63)
    for actor in R:
        f=turn(actor,q);g=turn(p,f);t=turn(actor,g);s^=g^t
        assert turn(actor,turn(p,turn(actor,t)))==q
    assert s==x
    return beta(lift(z),s)
def side(x,k):return sum(bit(x,q)<<i for i,q in enumerate(W[:k]))
def totals():
    C=0
    for x in range(1024):
        v=lift(x);p=lift(x,'paper')
        assert lift(v,rev=True)==x and lift(p,'paper',True)==x
        assert p==lift(x,'seven')==lift(x,'best7')
        C+=p!=v
        if x<64:assert p==v==apply(D,x)+64*apply(F,x)
    assert C==768
    assert [q^apply(D,q)for q in W]==[0]+W[:-1]
    assert len(set(side(x,6)for x in range(64)))==64
    for x,y in it.product(range(64),repeat=2):
        assert beta(lift(x),lift(y))==beta(x,y)
        assert all(reply(x,y,R)==bit(x,y)for R in (E,U))
        assert (side(x,4)==side(y,4))==(apply(F,x)==apply(F,y))
    print('1024 graph and full words, 768 differences, 8192 E/U unit paths, W4 = tag partition')
def packet():
    rows=list(csv.DictReader(open('inputs/packet.csv')))
    assert len(rows)==4382
    assert sum(int(r['weight'])for r in rows)==150528
    assert all(int(r['weight'])==512 and int(r['four_slide'])==1-2*(i>=269) for i,r in enumerate(rows[:286]))
    T=[int(r['original']=='-1')for r in rows[286:798]]
    X=[sum(T[(i+j)%512]<<k for k,j in enumerate((0,4,2,8,6,10)))for i in range(512)]
    y=set()
    for i,r in enumerate(rows[286:]):
        j,t=divmod(i,512);x=X[t];z=int(r['leaves'])
        y.add(z)
        assert (z^z>>3^z>>6)&7==j and int(r['name'])==286+j
        assert (z.bit_count()%2)+2*(z&63)+128*(z>>10)==int(r['raw_rank'])==sum(T[(t+u)%512]<<u for u in range(9))
        assert int(r['phase'])==t and int(r['weight'])==1 and int(r['X6'])==x and int(r['Fx'])==apply(F,x)
        assert bit(15,x)==int(r['Dwire_c']) and bit(60,x)==int(r['lift_c'])
        assert int(r['four_slide'])==(-1)**bit(51,x) and int(r['original'])==(-1)**T[t]
    assert len(y)==4096
    N=Counter(X);assert len(N)==64
    signs=[[-1 if bit(51,x) else 1 for x in X], [(-1)**t for t in T]]
    assert sum(signs[0])==sum(signs[1])==0
    def stats(R,S):
        s=Counter();h=Counter(R)
        for a,b in zip(R,S):s[a]+=b
        return dict(sizes=list(h.values()),bias=list(s.values()),area=str(1-sum(Q(s[a]**2,512*h[a])for a in h)))
    labels={'name':[0]*512,'tag':[apply(F,x)for x in X],'lift':[bit(60,x)for x in X],
            'ordinary':[bit(15,x)for x in X],'joint':[bit(15,x)+2*bit(60,x)for x in X],
            'fault':[int(apply(F,x)==0)for x in X],'request':[bit(51,x)for x in X]}
    info={key:[stats(R,S)for S in signs]for key,R in labels.items()}
    assert [info[key][0]['area']for key in labels]==['1','0','1','1','0','114/121','0']
    assert info['tag'][1]['area']=='40027577/41425920'
    return X,N,info

def descent(N):
    # Construct individual balanced cells, then enumerate invariant exact covers.
    delta=[N[x]*(-1)**bit(x,51) for x in range(64)]
    O=c['orbits'];assert sorted(sum(O,[]))==list(range(64))
    assert all([apply(D,x)for x in o]==o[1:]+o[:1]for o in O)
    blocks=[]
    for p in (1,2,4,8):
        allowed=[o for o in O if len(o)%p==0]
        # choose first occupied orbit to remove the cyclic choice of origin
        for i,first in enumerate(allowed):
            for shift in it.product(range(-1,p),repeat=len(allowed)-i-1):
                cells=[[]for _ in range(p)]
                for o,r in zip(allowed[i:],(0,)+shift):
                    if r>=0:
                        for j,x in enumerate(o):cells[(j+r)%p].append(x)
                if all(sum(delta[x]for x in cell)==0 for cell in cells):
                    blocks.append(tuple(sum(1<<x for x in cell)for cell in cells))
    def covers(S):
        if not S:yield ();return
        for z in blocks:
            m=sum(z)
            if m&S==m and m&(S&-S):
                for tail in covers(S^m):yield tuple(sorted(z+tail))
    actual=set(covers((1<<64)-1));expected=set()
    for rec in records:
        f=rec['labels'];p=rec['action']
        cells=[[x for x in range(64)if f[x]==j]for j in range(len(p))]
        expected.add(tuple(sorted(sum(1<<x for x in cell)for cell in cells)))
        assert max(map(len,cells))==rec['peak'] and max(sum(N[x]for x in cell)for cell in cells)==rec['mass']
        assert all(p[f[x]]==f[apply(D,x)] for x in range(64))
        assert all(sum(delta[x]for x in cell)==0 for cell in cells)
    assert actual==expected and len(actual)==18
    print('All 4382 rows and fair covers',dict(Counter(map(len,actual))),'balanced cycle blocks',len(blocks))
    return [N[i] for i in range(64)]
def monitor(n,h):
    # Exhaust reachable (implementation, independent literal language state)
    allbits=(1<<n)-1;live={(0,0,0)}
    for t in range(n+h+1):
        new=set()
        for p,i,seen in live:
            assert (p==allbits and i==n%(h+1))==(seen==allbits)
            for a in range(n+1):
                x=(1<<a)&allbits
                new.add((p^x,(i+1)%(h+1),seen|x if x and not seen&x else -1))
        live=new
    ok=0
    for (s,i),(t,j) in it.combinations(it.product(range(1<<n),range(h+1)),2):
        a=n+i-s.bit_count();b=n+j-t.bit_count()
        if a<b:s,i,t,j,a,b=t,j,s,i,b,a
        assert s.bit_count()+a-b+n-t.bit_count()==n+i-j<=n+h and (a>b or s!=t)
        ok+=1
    return ok
def cell():
    chosen=records[9]['labels']
    G=[o for o in c['orbits']if chosen[o[0]]==0]
    assert list(map(len,G))==[1,4,8,1]
    out=[]
    for k in range(7):
        seq=[[side(x,k)for x in o]for o in G]
        grid=[set(t)for t in seq]
        for u,v in it.combinations(grid,2):assert u==v or not u&v
        assert all(t==t[:len(s)]*(len(t)//len(s))for t,s in zip(seq,grid))
        out.append(seq)
    assert [[len(set(v[1])),len(set(v[2]))]for v in out]==[[1,1],[1,1],[1,2],[1,4],[2,4],[4,8],[4,8]]
    return out
if __name__=='__main__':
    totals();X,N,info=packet()
    counts=descent(N);pairs=monitor(6,1);assert pairs==8128
    print('Monitor witnesses',pairs,'cell sizes 1/4/8/1')
    save('audit',dict(phases=X,orbits=c['orbits'],source=counts,areas=info,cell=cell(),panels=W,
         small=[[[0,14]],[[0,14],['1/14',13],['1/7',12],['3/14',11],['2/7',10]],
              [[0,10],['1/10',9],['1/5',8]],[[0,7],['1/6',6]],[[0,5],['1/4',4]],[[0,3],['1/3',2]],[[0,2],['1/2',1]]]))
