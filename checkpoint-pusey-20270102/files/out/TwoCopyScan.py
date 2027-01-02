"""Step 80: ask two copies (TwoCopies.lean). Word answers only.
1. One pair, whole numbers: two copies refuse exactly the tables outside the ball.
2. The doubled answer for n pairs: its signs are the charge, so its share is (readable squares) - (acting squares).
3. Step 67's tables. 4. Two-pair tables: two copies are not enough, nor are one or two helpers with ball tables; part turns, one helper each, catch the rest
(sample, floating point)."""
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
    for g in sorted(groups,key=sorted):       # sorted, so that every run gives the same sample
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
    link=lambda w:{0:3,1:2,2:1}[sum(a!='I' for a in w)]
    say('linked copies: each reads 2, 2, 2 out of 3 and every joint word reads 1: all 60 answers pass, though 12 > 9; started separately they are refused',
        min(sum(s*link(w) for w,s in st.items()) for st in A2)>=0 and 9-4-4-4<0)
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
    # one helper turns an answer by part of a word: ask (controlled word)^+ (E x "X = +1") (controlled word) of the pairs and the helper
    rng=np.random.default_rng(7); gap=0
    for _ in range(40):
        i=rng.integers(1,16); f=rng.uniform(0,np.pi); st=A2[rng.integers(60)]; E=sum(s*M[idx[w]] for w,s in st.items())/4
        C=np.kron(np.eye(4),np.diag([1,0]))+np.kron(M[i],np.diag([0,1])); joint=C.conj().T@np.kron(E,(P['I']+P['X'])/2)@C
        co=[np.trace(joint@np.kron(M[idx[a+b]],P[c])).real for a in 'IXYZ' for b in 'IXYZ' for c in 'IXYZ']; gap=max(gap,max(min(abs(v),abs(abs(v)-1)) for v in co))   # a word answer: weights 0, +1, -1
        h=np.array([np.cos(f),1j*np.sin(f)]); K=np.cos(f)*np.eye(4)+1j*np.sin(f)*M[i]; V=np.kron(np.eye(4),h[:,None])
        gap=max(gap,abs(V.conj().T@joint@V-K.conj().T@E@K/2).max())
    say('one helper on the ball turns a two-pair answer by part of a word, and the joint question is a word answer (40 random cases)', gap<1e-12)
    def parts(rho,rng,sweeps=4,starts=8):       # part turns by all 15 words, one after another; each angle chosen best
        low_=9
        for _ in range(starts):
            v=np.linalg.eigh(sum(s*M[idx[w]] for w,s in A2[rng.integers(60)].items()))[1][:,-1]; used=0
            for _ in range(sweeps):
                for i in rng.permutation(np.arange(1,16)):
                    g=[(u.conj()@rho@u).real for u in(v,1j*M[i]@v)]; x=(v.conj()@rho@(1j*M[i]@v)).real      # cos^2 g0 + sin^2 g1 + 2 sin cos x
                    f=.5*np.arctan2(-2*x,-(g[0]-g[1])); v=np.cos(f)*v+1j*np.sin(f)*M[i]@v; used+=1
                    if (v.conj()@rho@v).real<-1e-9: return used
        return None
    rng=np.random.default_rng(3); n=t=h1=h2=0; many=[]
    for _ in range(300):
        G=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); Q,_r=np.linalg.qr(G); e=rng.uniform(.005,.2)
        rho=Q@np.diag([*(rng.dirichlet(np.ones(3))*(1+e)),-e])@Q.conj().T; c=np.array([np.trace(rho@m).real for m in M])
        if min(sum(s*c[idx[w]] for w,s in st.items()) for st in A2)<0: continue
        n+=1
        if two(c)<0: continue
        t+=1; a,b=helpers(c,rng); h1+=a>=0; h2+=b>=-1e-12; many.append(parts(rho,np.random.default_rng(1)))
    print('     two-pair tables that are not quantum and pass one copy: %d; pass two copies: %d; pass one ball helper too: %d; pass two ball helpers too (best found): %d'%(n,t,h1,h2))
    say('two pairs: two copies are not enough, and one helper is not enough', t>0 and h1>0)
    say('part turns, one ball helper each, refuse every one of the %d that passed two copies; most helpers used: %s'%(t,max(many) if None not in many else None), None not in many)
    print('ALL PASS' if ok else 'SOME FAIL')
    return ok
raise SystemExit(0 if main() else 1)
