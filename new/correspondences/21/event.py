"""Event monitor synthesis, exact-history check, and reversible extension."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from flow import *
import math
def shortest(g):
    # Zero denotes the variable control. Other letters are the eight fixed roots.
    letters=[0]+[1<<i for i in range(8)]
    start=(1,2,1,2);goal=(1,2,2,1)
    seen=[{start:()},{goal:()}];q=[[start],[goal]]
    for depth in range(1,20):
        j=(depth-1)%2
        front=[]
        for x in q[j]:
            for a in letters:
                y=tuple(T(a or 1+i//2,b,g)for i,b in enumerate(x))
                if y in seen[j]:continue
                seen[j][y]=seen[j][x]+(a,)
                if y in seen[1-j]:
                    word=seen[0][y]+seen[1][y][::-1]
                    assert len(word)==depth
                    return word
                front.append(y)
        q[j]=front
    raise ValueError
def bins(word,k=2):
    v=[0]*(1<<k);m=0
    for a in reversed(word):
        if a=='S':v[m]+=1
        else:m^=1<<(ord(a)-65)
    return v
def read(word,k=2):
    y=0;r=0
    for a in word:
        if a=='S':y^=1
        else:r^=y<<(ord(a)-65)
    return y,r
def derivative(word,k=2):
    y,r=read(word,k);v=[0]*(1<<k)
    for i,t in enumerate(word):
        if t=='S':v[r^read(word[:i]+word[i+1:],k)[1]]+=1
    return v
def step(z,a):
    if a=='S':return z^1
    i=1<<(ord(a)-65)
    for j in range(z.bit_length()):
        if not i&j and z>>j&1:z^=1<<(i|j)
    return z
def run(word):
    z=0
    for a in word:z=step(z,a)
    return z
def encode(v):
    k=len(v)
    return sum((sum(x for i,x in enumerate(v) if j&i==j)%2)<<j for j in range(k))
def bounded(v,a,N,inverse=False):
    if a!='S':
        i=1<<(ord(a)-65)
        return [v[j^i] for j in range(len(v))]
    return [(v[0]+(-1 if inverse else 1))%(N+1-sum(v[1:]))]+v[1:]
def witness(v):
    word=''
    for m,n in enumerate(v):
        if n:
            w=''.join(chr(65+i) for i in range(m.bit_length()) if m>>i&1)
            word+=w+'S'*n+w[::-1]
    return word
def small(L,N):
    if not L:yield [];return
    for i in range(N+1):
        for v in small(L-1,N-i):yield [i]+v
def actions(k,a,g):
    if a=='S':return [(0,3,None)]
    h=1<<(ord(a)-65)
    return [(j|h,c,j)for j in range(1<<k)if j&h==0 for c in shortest_cached(g)]
@__import__('functools').lru_cache(None)
def shortest_cached(g):return shortest(g)
def physical(z,ops,g):
    s=[1+((z>>i)&1)for i in range(max(max(j,i or 0)for j,c,i in ops)+1)]
    for j,c,i in ops:s[j]=T(c or s[i],s[j],g)
    assert set(s)<={1,2}
    return sum((v-1)<<i for i,v in enumerate(s))|(z>>len(s)<<len(s))
def main():
    for g in E,U:
        print('bank',g[0],'shortest on fixed roots',shortest_cached(g))
        for a in 'SAB':
            ops=actions(2,a,g)
            for z in range(16):
                u=physical(z,ops,g)
                assert u==step(z,a) and physical(u,ops[::-1],g)==z
    for k,n in [(1,10),(2,10),(3,7)]:
        ct=0
        for i in range(n+1):
            for t in it.product('S'+'ABC'[:k],repeat=i):
                w=''.join(t);v=bins(w,k)
                assert derivative(w,k)==v and encode(v)==run(w)
                y,r=read(w,k)
                assert (y,r)==(run(w)&1,sum(((run(w)>>(1<<i))&1)<<i for i in range(k)))
                ct+=1
        print('readers',k,'histories',ct)
    for k,N in [(1,10),(2,8),(3,4),(4,3)]:
        L=1<<k;ct=0
        for v in small(L,N):
            w=witness(v)
            assert bins(w,k)==v
            for a in 'S'+'ABCD'[:k]:
                assert bounded(bounded(v,a,N),a,N,True)==v
            ct+=1
        assert ct==math.comb(N+L,L)
        print('budget',k,N,'states',ct)
    for w in ['SABSSBAAB','SASBSB','SAB','SSAB','SSSAB','ASB','SASAB','SAABSB']:
        print(w,'ordinary',read(w),'histogram',bins(w),'parity code',run(w))
    for k in [1,2,3]:
        seen=set()
        for m in range(1<<(1<<k)):
            v=[m>>j&1 for j in range(1<<k)]
            assert run(witness(v))==encode(v)
            seen.add(encode(v))
        assert len(seen)==1<<(1<<k)
if __name__=='__main__':main()
