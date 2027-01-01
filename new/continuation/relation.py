"""Independent relational evaluator and adaptive one-tap acquisition.
Slots are addressed. No resident identifiers are used."""
from itertools import combinations, permutations, product
from collections import deque,Counter
import math,json
from pathlib import Path
from functools import cache
assert __debug__
FORMS={6:(36,20,11,4,2,1),8:(22,41,73,134,97,146,148,104)}
BANKS={k+str(n):tuple(1<<i for i in range(n)) if k=='E' else (14,13,11,7)+tuple(1<<i for i in range(4,n)) for n in FORMS for k in 'EU'}
def bit(M,i,j):return M[i]>>j&1
def B(M,x,y):return sum((r&y).bit_count() for i,r in enumerate(M) if x>>i&1)%2
def gram(M,V):return tuple(sum(B(M,x,y)<<j for j,y in enumerate(V)) for x in V)
def move(M,i,j):
    assert i!=j
    if not bit(M,i,j):return M
    z=list(M)
    for k in range(len(M)):
        if k!=j and bit(M,i,k):z[k]^=1<<j;z[j]^=1<<k
    return tuple(z)
def cross(M,w):
    for a in w:M=move(M,*a)
    return M
def tap(M):return bit(M,0,1)
def graph(n,edges):
    M=[0]*n
    for i,j in edges:M[i]|=1<<j;M[j]|=1<<i
    return tuple(M)
def chain(n,order):return graph(n,zip(order,order[1:]))
def masked(n,r):return graph(n,[e for k,e in enumerate(combinations(range(n),2)) if r>>k&1])
def reach(M,start=0):
    D={start:0}
    Q=[start]
    for i in Q:
        for j in range(len(M)):
            if bit(M,i,j) and j not in D:D[j]=D[i]+1;Q.append(j)
    return D
def visible(M):
    S=reach(M)
    return tuple(u if 1 in S and i in S else 0 for i,u in enumerate(M))
def write(name,a):Path('data/'+name+'.json').write_text(json.dumps(a,separators=(',',':'))+'\n')
def tally(n):
    C=[0,1];hot=[0,0]
    for m in range(2,n+1):
        C.append(2**math.comb(m,2)-sum(math.comb(m-1,k-1)*C[k]*2**math.comb(m-k,2) for k in range(1,m)))
        hot.append(2**(math.comb(m,2)-1)-sum(math.comb(m-2,k-2)*hot[k]*2**math.comb(m-k,2) for k in range(2,m)))
    S=lambda L:sum(math.comb(n-2,k-2)*L[k] for k in range(2,n+1))
    return dict(n=n,classes=1+S(C),hot=S(hot),connected=C[n],bits=S(C).bit_length(),hotBits=(S(hot)-1).bit_length())

def acquire(n,turn,read):
    """Learner is given only n, write access, and a nullary bit tap, initially hot by promise.
    Model holds recovered comparisons in the CURRENT frame."""
    inverse=[]; M=[0]*n;M[0]=2;M[1]=1
    active=[];out=set()
    def assay(w,why):
        for a in w:turn(*a)
        result=read(why)
        for a in reversed(w):turn(*a)
        return 1^result
    def edge(i,j):M[i]|=1<<j;M[j]|=1<<i
    def val(i):return M[i]&3
    for i in range(2,n):
        for u,w in [(3,[]),(1,[(0,1)]),(2,[(1,0)])]:
            if assay(w+[(i,0)],f'Attachment of {i} equals {u}'):
                for j in (0,1):
                    if u>>j&1:edge(i,j)
                active.append(i);break
        else:out.add(i)
    # Each row is processed once. Learn all links to later rows and remaining outsiders.
    for k,i in enumerate(active):
        for j in active[k+1:]:
            # Choose a change of tap basis so i hits 0 and j hits 1.
            for w in [[],[(0,1)],[(1,0)],[(0,1),(1,0)],[(1,0),(0,1)]]:
                T=cross(tuple(M),w)
                if bit(T,i,0) and bit(T,j,1):break
            else:raise AssertionError
            flag=assay(w+[(i,0),(j,1)],f'Current link {i}–{j}')^bit(T,i,1)^bit(T,j,0)
            if flag:edge(i,j)
        for j in sorted(out):
            # After a conditional i -> j the unknown j has tap pattern 00 or pattern i.
            w={1:[(0,1)],2:[(1,0)],3:[]}[val(i)]
            if assay([(i,j)]+w+[(j,0)],f'Admit {j} from {i}'):
                edge(i,j)
                # Existing processed rows and all tap entries remain known.
                # Future unknown edges touching j must be re-read in the new basis.
                turn(i,j);inverse.append((i,j))
                M=list(move(M,i,j))
                for u in active[k+1:]:
                    M[u]&=~(1<<j);M[j]&=~(1<<u)
                active.append(j);out.remove(j)
    for a in reversed(inverse):turn(*a)
    return cross(tuple(M),reversed(inverse))

def trial(M,detail=False):
    G=M;n=len(M);w=[];trace=[];answers=0
    assert tap(M)
    def turn(i,j):
        nonlocal G
        G=move(G,i,j);w.append((i,j))
    def read(label):
        nonlocal answers
        answers+=1
        if detail:trace.append(dict(step=len(w),label=label,bit=tap(G)))
        return tap(G)
    decoded=acquire(n,turn,read)
    assert decoded==visible(M) and G==M,(M,decoded,visible(M),G)
    assert answers<=math.comb(n,2)+n-3 and len(w)<=8*answers+2*(n-2)
    return dict(reads=answers,turns=len(w),**(dict(start=M,decoded=decoded,word=w,trace=trace) if detail else {}))

def main():
    out={}
    for n in range(2,7):
        totals=Counter()
        for j in range(1,1<<math.comb(n,2),2):
            a=trial(masked(n,j))
            totals[a['reads']]+=1
        out[n]=dict(sorted(totals.items()))
        print('hot',n,'reads:cases',out[n])
    write('hot',out)
    fixtures={}
    for k,V in BANKS.items():
        M=gram(FORMS[len(V)],V)
        # Use the lexicographically first hot pair for this particular supplied bank.
        a,b=next((i,j)for i,j in combinations(range(len(V)),2)if bit(M,i,j))
        perm=[a,b]+[i for i in range(len(V))if i not in [a,b]]
        P=gram(M,[1<<i for i in perm])
        fixtures[k]=dict(order=perm,**trial(P,True))
        print(k,'tap',a,b,'reads',fixtures[k]['reads'],'turns including restoration',fixtures[k]['turns'])
    write('banks',fixtures)
if __name__=='__main__':main()
