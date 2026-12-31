"""Run the six-bin walk on actual symmetric ordered mass, with no tick argument to step."""
from fractions import Fraction as Q
from itertools import combinations,permutations,product
from collections import Counter,defaultdict

cuts=list(combinations(range(1,6),2))
ticks=('123','12','123','12')
targets=[(i,int(c)) for i,b in enumerate(ticks,1) for c in b]
buttons=[(x,y) for x in range(6) for y in range(x,6)]
D=144*256
def prefix(W,i,j):
    return sum(W[min(x,y),max(x,y)] for x in range(i) for y in range(j))
def margins(W):
    return tuple(sum(W[x,y]*(1+(x!=y)) for x,y in buttons if (x,y)[side]==i)
                 for side in (0,1) for i in range(6))
def unfold(idx,scale=1):
    def h(x,y):return scale*int((min(x,y),max(x,y))==idx)
    return {(x,y):h(x+1,y+1)-h(x,y+1)-h(x+1,y)+h(x,y) for x,y in buttons}
def plus(W,V,s=1):return {k:W[k]+V[k]*s for k in buttons}
def reps():
    z={b:4*256 for b in buttons}
    yield 'flat',z
    for c in cuts:
        for s in (1,-1):
            yield ('+' if s>0 else '-')+str(c[0])+str(c[1]),plus(z,unfold(c),256*s)
    for k,U in [('I',[(1,2),(2,3)]),('II',[(1,3),(2,2)])]:
        yield k,{b:(D//(4 if b[0]!=b[1] else 2) if b in U else 0) for b in buttons}
def walk(W,integer=True):
    def g(i,j):return W[min(i,j),max(i,j)]
    def step(i,j):
        a=sum(g(min(5,max(0,i+x)),min(5,max(0,j+y))) for x,y in ((-1,0),(1,0),(0,-1),(0,1)))
        if integer:
            assert a%4==0
            return a//4
        return Q(a,4)
    return {b:step(*b) for b in buttons}
def action(opened,filled):
    # Physical records are a set of addressed cells. Only their occupied positions matter.
    missing=[t for t in targets if t not in filled]
    if not missing:return ('stop',)
    if not opened:return ('F',)
    return tuple(t for t in missing if all(p in filled for p in targets if p[0]<t[0]))
def commit(W,opened,A,cmd):
    M=action(opened,A)
    assert cmd in M and cmd!='stop'
    if cmd=='F':return walk(W),True,A
    _,k=cmd
    return W,len(M)>1,{**A,cmd:prefix(W,k,k)}
def adj(H):
    return [[sum(H[i+x][j+y] for x,y in ((-1,0),(1,0),(0,-1),(0,1)) if
            0<=i+x<5 and 0<=j+y<5) for j in range(5)] for i in range(5)]
def matrices():
    A=[[[int((min(i,j),max(i,j))==c) for j in range(1,6)] for i in range(1,6)] for c in cuts]
    M=[];blocks=[]
    for b in ticks:
        A=[adj(H) for H in A]
        blocks.append([[H[i][j] for H in A] for i in range(5) for j in range(i,5)])
        for x in b:
            row=[H[int(x)-1][int(x)-1] for H in A]
            assert all(z%2==0 for z in row)
            M.append([z//2 for z in row])
    return M,blocks
def reduce_rows(M):
    m=len(M);n=len(M[0])
    T=[[Q(r[j]) for j in range(n)]+[Q(i==j) for j in range(m)] for i,r in enumerate(M)]
    rank=0;det=1
    for j in range(n):
        p=next((k for k in range(rank,m) if T[k][j]),None)
        if p==None:continue
        if p!=rank:
            T[p],T[rank]=T[rank],T[p]
            det*=-1
        piv=T[rank][j];det*=piv
        T[rank]=[z/piv for z in T[rank]]
        for k in range(m):
            if k!=rank and T[k][j]:
                T[k]=[x-T[k][j]*y for x,y in zip(T[k],T[rank])]
        rank+=1
    return rank,det if m==n==rank else 0,[r[n:] for r in T[:rank]]
def apply(T,v):return [sum(x*y for x,y in zip(r,v,strict=True)) for r in T]

def chronology():
    S=set();hist=Counter();paths=0;words=set()
    for perm in product(*[list(permutations(b)) for b in ticks]):
        w=''.join('F'+''.join(p) for p in perm)
        words.add(w)
        paths+=1
        A={};o=False
        W=dict(reps())['flat']
        for j in range(len(w)+1):
            menu=action(o,A)
            S.add((o,frozenset(A)))
            hist[w[:j]]+=1
            if j==len(w):assert menu==('stop',);break
            c=next(x for x in menu if x=='F' and w[j]=='F' or x!='F' and str(x[1])==w[j])
            W,o,A=commit(W,o,A,c)
    assert len(S)==25 and paths==len(words)==144
    # Different cuts of the partial order have different residual command languages.
    succ=defaultdict(set)
    for o,A in S:
        for c in action(o,A):
            if c=='stop':continue
            succ[o,A].add((c,(c=='F' or len(action(o,A))>1,A if c=='F' else A|{c})))
    def suffix(u):
        if not succ[u]:return frozenset([()])
        return frozenset((c,)+s for c,v in succ[u] for s in suffix(v))
    assert len({suffix(x) for x in S})==len(S)
    assert len(hist)==1+16+6*5+12*16+72*5 # checked independently below
    print('Schedules',paths,'| Boolean progress states',len(S),'| all ordered prefixes',len(hist))
    print('Controller states by micro depth',sorted(Counter(len(z) for z in hist).items()))

def audit():
    M,blocks=matrices()
    r,det,inverse=reduce_rows(M)
    print('Normalized observation matrix on ordered off-diagonal cuts',cuts)
    for k,row in zip(targets,M):print(k,row)
    assert det==-12
    assert all(reduce_rows(M[:i]+M[i+1:])[0]==9 for i in range(10))
    assert all(reduce_rows(B)[0]==10 for B in blocks)
    print('Determinant',det,'| ranks at completed batches',[reduce_rows(M[:n])[0] for n in (3,5,8,10)])
    # Full symmetric mass kernel and transversality of the invisible input subspace.
    full=[]
    for b in buttons:
        v=walk({u:4*int(b==u) for u in buttons})
        full.append([v[u] for u in buttons])
    assert reduce_rows(full)[0]==18
    print('Full symmetric walk rank 18 of 21 | restricted ranks',[reduce_rows(B)[0] for B in blocks])
    values={}
    for k,W in reps():
        assert min(W.values())>=0 and sum(margins(W))==2*D
        m=margins(W)
        o=False;A={};p=W
        while True:
            c=action(o,A)[0]
            if c=='stop':break
            p,o,A=commit(p,o,A,c)
            assert sum(margins(p))==2*D

        assert not o and list(A)==targets
        values[k]=[A[t] for t in targets]
        if k not in ('I','II'):
            assert m==margins(dict(reps())['flat'])
        if k in ('flat','I'):continue
        base='I' if k=='II' else 'flat'
        Y=[Q((v-z)*4**t,2) for v,z,(t,_) in zip(values[k],values[base],targets)]
        H=apply(inverse,Y)
        diff=plus(W,dict(reps())[base],-1)
        assert H==[prefix(diff,i,j) for i,j in cuts]
        assert all(sum(a*unfold(c)[b] for a,c in zip(H,cuts))==diff[b] for b in buttons)
        for t,B in enumerate(blocks,1):
            diff=walk(diff)
            y=[prefix(diff,i,j)*4**t for i in range(1,6) for j in range(i,6)]
            assert apply(reduce_rows(B)[2],y)==H
    assert [x-y for x,y in zip(values['I'],values['II'])][:5]==[0,D//8,D//8,0,0]
    print('I minus II, ticks 1 and 2 | 0,1/8,1/8 then 0,0')
    print('All 23 tables | full mass and ten-tap inversion against same-margin representatives passed')
    chronology()
    return values
if __name__=='__main__':audit()
