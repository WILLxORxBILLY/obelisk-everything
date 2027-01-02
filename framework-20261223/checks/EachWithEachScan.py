"""Each way compared with each way, by counting only (CHAIN step 454). Agent-written, Jan 2, 2027. Proofs: EachWithEach.lean.
A word on six pairs is kept as bits and a sign. Facts: what the start holds. No sum of words, no matrix and no odds in the count: only how many pairs compare to plus and how many to minus.
1. Two who share a start, and B after a round with two alike: the nine pairs, for no question and for four questions.
2. The same count next to the vectors of step 446 (the program PortAskingScan), for every three ways, one of them left alone, and every question to A and B.
3. What if each way is compared with itself only? And what if only with those that are of its kind? 4. What if a third has asked which way it was, by the two acts of step 438?
5. The mirror, where each act has the other sign. And both orders on one list."""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction
import PortAskingScan as P
N=('A','B','Pa','Ra','Pb','Rb'); bits={'I':(0,0),'X':(1,0),'Z':(0,1),'J':(1,1)}
def W(s=1,**at):
    x=z=0
    for i,k in enumerate(N): a,b=bits[at.get(k,'I')]; x|=a<<i; z|=b<<i
    return x,z,s
odd=lambda n: bin(n).count('1')&1
def mul(a,b): return a[0]^b[0],a[1]^b[1],a[2]*b[2]*(-1 if odd(a[1]&b[0]) else 1)
def inv(a): return a[0],a[1],a[2]*(-1 if odd(a[0]&a[1]) else 1)
facts={(0,0):1}
for g in (W(A='X',B='X'),W(A='Z',B='Z'),W(Pa='X'),W(Ra='Z'),W(Pb='X'),W(Rb='Z')):
    for k,v in list(facts.items()): m=mul((*k,v),g); facts[m[:2]]=m[2]
read=lambda w: facts.get(w[:2],0)*w[2]
one=W()
def table(f,t): return [[read(mul(mul(inv(a),t),b)) for b in f] for a in f]
def pairs(f,t,own=False): T=table(f,t); return sum(T[i][i] for i in range(len(f))) if own else sum(map(sum,T))
def most(states,own=False):
    V=set()
    for f in states:
        d=pairs(f,one,own)
        if d: V|={tuple(Fraction(pairs(f,mul(W(A=a),W(B=b)),own),d) for a in 'XZ') for b in 'XZ'}
    return max(abs(p[0]+c*q[0])+abs(p[1]-c*q[1]) for p in V for q in V for c in (1,-1))
if __name__=='__main__':
    w=W(B='J'); f=[one,w,w]
    for name,t in (('no question',one),('A x, B x',W(A='X',B='X')),('A z, B z',W(A='Z',B='Z')),('A x, B z',W(A='X',B='Z')),('A z, B x',W(A='Z',B='X'))): print(name,table(f,t),'together',pairs(f,t))
    letters={'I':P.I,'X':P.X,'Z':P.Z,'J':P.J}; up=[(s,a,b) for s in (1,-1) for a in 'IXZJ' for b in 'IXZJ']; f0=P.start(); dif=n=0
    V={k:k[0]*P.do(P.word(B=letters[k[1]],Rb=letters[k[2]]),f0) for k in up}; ask=[(a,b) for a in 'IXZJ' for b in 'IXZJ' if (a=='J')==(b=='J')]; M={q:P.word(A=letters[q[0]],B=letters[q[1]]) for q in ask}
    for u,v in itertools.combinations_with_replacement(up,2):
        g=f0+V[u]+V[v]; l=[one,W(u[0],B=u[1],Rb=u[2]),W(v[0],B=v[1],Rb=v[2])]; D=P.dot(f0,f0)
        for q in ask: n+=1; dif+=P.dot(g,P.do(M[q],g))!=D*pairs(l,W(A=q[0],B=q[1]))
    print('three ways and a question, cases',n,'; the count of pairs is not that of the vectors in',dif)
    rounds=lambda m:[one]+[W(1 if m>0 else -1,B='J')]*abs(m)
    print('each way with each way : most S for 1, 2, 3, 4 alike',[str(most([rounds(m),rounds(-m),[one]])) for m in (1,2,3,4)])
    def like(f,t): T=table(f,t); O=table(f,one); return sum(T[i][j] for i in range(len(f)) for j in range(len(f)) if O[i][j])
    def most_like(states):
        V={tuple(Fraction(like(f,W(A=a,B=b)),like(f,one)) for a in 'XZ') for f in states for b in 'XZ'}; return max(abs(p[0]+c*q[0])+abs(p[1]-c*q[1]) for p in V for q in V for c in (1,-1))
    print('each way with those of its kind only : most S',[str(most_like([rounds(m),rounds(-m),[one]])) for m in (1,2,3,4)])
    print('each way with itself only : most S',[str(most([rounds(m),rounds(-m),[one]],True)) for m in (1,2,3,4)])
    def told(f,h): # a third asks h: left alone or the opposite of y = q h r, and then left alone or the opposite of q
        q=W(Pa='J'); y=mul(mul(q,h),W(Ra='Z')); m=(0,0,-1); g=f+[mul(mul(m,y),x) for x in f]; return g+[mul(mul(m,q),x) for x in g]
    h=W(A='X',B='X'); print('a third asks x x, which tells left alone from done :',[read(mul(mul(inv(a),h),a)) for a in f],'; pairs of unlike ways before, for A x and B z',pairs(f,W(A='X',B='Z')),'and after',pairs(told(f,h),W(A='X',B='Z')),'; most S after',most([told(rounds(m),h) for m in (2,-2)]))
    g=rounds(-2); Q=[('x','x'),('z','z'),('x','z'),('z','x')]; cnt=lambda l:[pairs(l,W(A=a.upper(),B=b.upper())) for a,b in Q]
    print('two alike',cnt(f),' ; in the mirror',cnt(g),' ; most S in each alone',most([f,[one]]),most([g,[one]]))
    m=(0,0,-1); h=f+[mul(m,a) for a in f]; print('each way with its opposite on the list too : pairs without a question',pairs(h,one),', with a question',cnt(h))
