"""Two things that are alike (CHAIN step 450). Agent-written, Jan 2, 2027. Proofs: TwoAlike.lean. Whole numbers only.
1. Made one by one: s and m things that mean w, all with one sign. Every line of acts on s, each thing at most once, in every order; and every line up to a depth with acts again. Each is multiplied out as a word with its sign. How many come to s and how many to w s, plus less minus?
2. The whole register from a start: each ordered pair that is other acts once (step 58), with signs. Counts without signs, and plus less minus.
3. An asking by rounds, act by act on six pairs (the program of step 446): is it the same as the asking at the port (1, m)? And three agreements less the fourth, where one asks x or z only and the other comes with m alike or m of the other sign.
4. Need the two be alike? On B and one more pair there are six things that act on neither or both as words that square to -1. Each one, and each two in one round, where s is left alone or acted on by one of the two: the most S can be, when A asks x and z and B asks any word, with no round, with that round, or with that round and one act more."""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction
import PortAskingScan as P
# words on one pair as (x, z, sign): x^a z^b
def mul(p,q): return (p[0]^q[0],p[1]^q[1],p[2]*q[2]*(-1 if p[1]&q[0] else 1))
def om(p,q): return (p[0]&q[1])^(p[1]&q[0])
w=(1,1,1); s=(1,0,1); ws=mul(w,s); assert mul(w,w)==(0,0,-1) and om(w,s)
def tell(t): return (t[2],0) if t[:2]==s[:2] else (0,t[2]*ws[2])
def add(L): return tuple(map(sum,zip(*L)))
def line(seq):
    t=s
    for _ in seq: t=mul(w,t)
    return tell(t)
word=lambda c: c[0]*c[1]==0 or abs(c[0])==abs(c[1])
if __name__=='__main__':
    for m in range(1,6):
        once=add([line(q) for k in range(m+1) for q in itertools.permutations(range(m),k)]); f=(1,0)
        for k in range(1,m+1): f=(1-k*f[1],k*f[0])
        again=[add([line(q) for k in range(d+1) for q in itertools.product(range(m),repeat=k)]) for d in range(1,6)]; g=(1,0); ok=True
        for c in again: g=(1-m*g[1],m*g[0]); ok&=g==c
        print(m,'alike : each once, in every order',once,'as proved',once==f,'word' if word(once) else 'no word',' ; up to depth 1 to 5, again allowed',again,'as proved',ok,', words',sum(map(word,again)))
    for start in ([s,(0,1,1)],[s,w],[s,w,w],[s,s,w,w,w]):
        T=list(start); done=0; out=[]
        for _ in range(3):
            n=len(T); new=[mul(T[i],T[j]) for i in range(n) for j in range(n) if max(i,j)>=done and om(T[i],T[j])]; done=n; T+=new
            out.append((tuple(sum(t[:2]==c for t in T) for c in ((1,0),(0,1),(1,1))),tuple(sum(t[2] for t in T if t[:2]==c) for c in ((1,0),(0,1),(1,1)))))
        print('start x, z, xz :',tuple(sum(t[:2]==c for t in start) for c in ((1,0),(0,1),(1,1))),' ; after each round, all counted and plus less minus',out)
    same=True; zx=P.word(B=P.J)
    for m in range(-5,6):
        f=P.ask(P.start(),'A',0,1,0); one=P.ask(f,'B',1,1,m)
        g=P.ask(P.act(f,zx,1,-m),'B',1,1,0); g=P.act(g,zx,1,m); same&=bool((one==g).all())
    print('an asking at the port (1, m) is a round with m alike, the asking of a word, and a round back, for m from -5 to 5 :',same)
    for m in range(1,7):
        S=0
        for q,v,c in (((1,0),(1,m),-1),((1,0),(1,-m),-1),((1,1),(1,m),1),((1,1),(1,-m),-1)):
            f=P.ask(P.ask(P.start(),'A',0,*q),'B',1,*v); S+=c*Fraction(P.dot(f,P.do(P.pa,P.do(P.pb,f))),P.dot(f,f))
        print('m =',m,': S =',S,'=',round(float(S),4))
    W={'I':P.I,'X':P.X,'Z':P.Z,'J':P.J}; on=lambda t: P.word(B=W[t[0]],Rb=W[t[1]]); things=[(a,b) for a in W for b in W if (a=='J')^(b=='J')]; read=[(a,b) for a in W for b in W if (a,b)!=('I','I') and (a=='J')==(b=='J')]
    f0=P.start(); xz=[P.word(A=P.X),P.word(A=P.Z)]
    def seen(f):
        N=P.dot(f,f); return {tuple(Fraction(P.dot(f,P.do(a,P.do(on(r),f))),N) for a in xz) for r in read} if N else set()
    def most(states):
        V=set().union(*map(seen,states)); return max(abs(p[0]+c*q[0])+abs(p[1]-c*q[1]) for p in V for q in V for c in (1,-1))
    single=[f0]+[f0+P.do(on(t),f0) for t in things]; single+=[g+P.do(on(t),g) for g in single for t in things]; print('one act at a time, up to two acts : most S',most(single)); out={}
    for a,b in itertools.combinations(things,2):
        L=[f0]
        for c in (1,-1):
            g=f0+P.do(on(a),f0)+c*P.do(on(b),f0); L+=[g]+[g+P.do(on(t),g) for t in things]
        x,y=P.do(on(a),f0),P.do(on(b),f0); alike=bool((x==y).all() or (x==-y).all()); out.setdefault((alike,most(L)),[]).append(''.join(a)+' '+''.join(b))
    for (alike,m),l in sorted(out.items()): print('two in one round,','alike up to what is held' if alike else 'not alike',': most S',m,', pairs',len(l),l)
