"""Step 80: ask two copies (TwoCopies.lean). Word answers only.
1. One pair, whole numbers: two copies refuse exactly the tables outside the ball.
2. The doubled answer for n pairs: its signs are the charge, so its share is (readable squares) - (acting squares).
3. Step 67's tables. 4. Two-pair tables: two copies are not enough, and helpers with ball tables catch what is left (sample, floating point)."""
import itertools, numpy as np
MUL={}
for c in 'IXYZ': MUL[('I',c)]=(0,c); MUL[(c,'I')]=(0,c); MUL[(c,c)]=(0,'I')
for a,b,c in(('X','Y','Z'),('Y','Z','X'),('Z','X','Y')): MUL[(a,b)]=(1,c); MUL[(b,a)]=(3,c)
def mul(u,v):                                   # (power of i, word)
    k=u[0]+v[0]; r=''
    for a,b in zip(u[1],v[1]): j,c=MUL[(a,b)]; k+=j; r+=c
    return (k%4,r)
def silent(u,v): return sum(a!='I' and b!='I' and a!=b for a,b in zip(u,v))%2==0
def words(n): return [''.join(t) for t in itertools.product('IXYZ',repeat=n)]
def answers(n):
    """every complete word answer of n pairs, as {word: sign}"""
    W=words(n); done=set(); groups=set()
    def rec(g):
        if len(g)==2**n: groups.add(g); return
        for w in W:
            if w in g or not all(silent(w,x) for x in g): continue
            f=g|frozenset(mul((0,x),(0,w))[1] for x in g)
            if f not in done: done.add(f); rec(f)
    rec(frozenset(['I'*n])); out=[]
    for g in groups:
        span={'I'*n:(0,0)}; k=0                 # word -> (sign bit, coordinates)
        for w in sorted(g):
            if w in span: continue
            for x,(s,co) in list(span.items()):
                p,r=mul((2*s,x),(0,w)); assert p%2==0; span[r]=(p//2,co|1<<k)
            k+=1
        for ch in range(1<<k): out.append({w:1-2*((s+bin(co&ch).count('1'))%2) for w,(s,co) in span.items()})
    return out
def main():
    ok=True
    def say(n,g):
        nonlocal ok; ok&=bool(g); print(('PASS ' if g else 'FAIL ')+n)
    A1,A2=answers(1),answers(2); say('word answers: 6 for one pair, 60 for two, of which 24 are translations', (len(A1),len(A2),sum(all((a=='I')==(b=='I') for a,b in s) for s in A2))==(6,60,24))
    good=True; n=0
    for D in range(1,6):
        for r in itertools.product(range(-D,D+1),repeat=3):
            c={'I':D,'X':r[0],'Y':r[1],'Z':r[2]}; m=min(sum(s*c[w[0]]*c[w[1]] for w,s in st.items()) for st in A2); n+=1
            good&=(m>=0)==(sum(x*x for x in r)<=D*D)
    say('one pair, all %d whole-number tables with whole 1 to 5: two copies refuse exactly those outside the ball'%n, good)
    for k in(1,2,3):
        W=words(k); q=lambda w:sum(a!='I' for a in w)%2; table={w+w:1-2*q(w) for w in W}; fine=all(silent(u,v) for u in table for v in table)
        for u in table:
            for v in table:
                p,r=mul((0,u),(0,v)); fine&=p%2==0 and table[u]*table[v]*(1 if p==0 else -1)==table[r]
        say('%d pair(s): "same word at both copies" can all be held at once, and the readings are opposite exactly for words that act'%k, fine)
    toy=lambda c:min(c['I']**2+a*c['X']**2+b*c['Y']**2+a*b*c['Z']**2 for a in(1,-1) for b in(1,-1))
    one={'I':1,'X':1,'Y':1,'Z':1}
    say('step 67, one cell: refused, share -2 of 4; with the sign off it passes', min(sum(s*one[w[0]]*one[w[1]] for w,s in st.items()) for st in A2)==-2 and toy(one)==0)
    # two pairs
    W=words(2); idx={w:i for i,w in enumerate(W)}; A4=answers(4); one1={c:i for i,c in enumerate('IXYZ')}
    L=np.array([[idx[w[:2]] for w in st] for st in A4]); R=np.array([[idx[w[2:]] for w in st] for st in A4]); S=np.array([list(st.values()) for st in A4])
    two=lambda c:(S*c[L]*c[R]).sum(1).min()
    c=np.zeros(16,int); c[idx['II']]=2
    for w in('XI','YI','ZI','IX','IY','IZ'): c[idx[w]]=1
    for w in('XX','YZ','ZY'): c[idx[w]]=2
    say('step 67, two cells (whole numbers, whole = 2): one copy passes all 60 answers, two copies are refused, share %d of 64'%two(c), min(sum(s*c[idx[w]] for w,s in st.items()) for st in A2)>=0 and two(c)<0)
    P={'I':np.eye(2),'X':np.array([[0,1],[1,0]]),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1])}; M=[np.kron(P[w[0]],P[w[1]]) for w in W]
    T=np.zeros((len(A4),16,4,4),np.int8)
    for a,st in enumerate(A4):
        for w,s in st.items(): T[a,idx[w[:2]],one1[w[2]],one1[w[3]]]=s
    low=lambda u:(u[:,0]-np.linalg.norm(u[:,1:],axis=1)).min()
    def best(u): d=np.linalg.norm(u[:,1:],axis=1)+1e-15; return np.concatenate([np.ones((len(u),1)),-u[:,1:]/d[:,None]],1)
    def helpers(c,rng):
        v=np.einsum('aijk,i->ajk',T,c); h1=low(v[:,:,0]); h2=h1
        for _ in range(6):
            n=rng.normal(size=3); Y=np.tile(np.concatenate([[1],n/np.linalg.norm(n)]),(len(v),1))
            for _ in range(10):
                X=best(np.einsum('ajk,ak->aj',v,Y)); u=np.einsum('ajk,aj->ak',v,X); Y=best(u)
            h2=min(h2,low(u))
        return h1,h2
    def h2more(c,rng,starts,it=60):
        v=np.einsum('aijk,i->ajk',T,c); best_=9
        for _ in range(starts):
            n=rng.normal(size=(len(v),3)); Y=np.concatenate([np.ones((len(v),1)),n/np.linalg.norm(n,axis=1)[:,None]],1)
            for _ in range(it):
                X=best(np.einsum('ajk,ak->aj',v,Y)); u=np.einsum('ajk,aj->ak',v,X); Y=best(u)
            best_=min(best_,low(u))
        return best_
    rng=np.random.default_rng(3)
    for _ in range(300):
        G=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); Q,_r=np.linalg.qr(G); e=rng.uniform(.005,.2)
        rho=Q@np.diag([*(rng.dirichlet(np.ones(3))*(1+e)),-e])@Q.conj().T; c=np.array([np.trace(rho@m).real for m in M])
        if min(sum(s*c[idx[w]] for w,s in st.items()) for st in A2)<0 or two(c)<0: continue
        a,b=helpers(c,rng)
        if b>=-1e-12:
            print('e=%.4f few starts %.5f, many starts %.5f'%(e,b,h2more(c,np.random.default_rng(1),25)),'eig',np.round(np.linalg.eigvalsh(rho),4))
main()
