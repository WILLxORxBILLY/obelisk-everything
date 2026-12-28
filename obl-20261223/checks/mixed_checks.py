# Agent-written, 2026-12-26. The mixed half of step 26: no full frame from five wires on, even with axes mixed from
# charges with amounts. Own code, no libraries, exact integer arithmetic. The proof is in obl/README.md ("No full frame from
# five wires on"); this checks each of its steps on actual matrices.
import random, itertools
random.seed(26)
par=lambda v:bin(v).count('1')&1
def mat_word(x,z,n):
    D=1<<n; return [[((-1)**par(z&b)) if a==(b^x) else 0 for b in range(D)] for a in range(D)]
def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def tr(A): return sum(A[i][i] for i in range(len(A)))
def Q(M,f): return sum(f[a]*M[a][b]*f[b] for a in range(len(f)) for b in range(len(f)))**2
def evaluation(M):
    # S1: the lean squared at each single input; S2: at the sum and the difference of every two
    D=len(M); e=lambda a:[1 if i==a else 0 for i in range(D)]
    S1=sum(Q(M,e(a)) for a in range(D))
    S2=sum(Q(M,[x+y for x,y in zip(e(a),e(b))])+Q(M,[x-y for x,y in zip(e(a),e(b))]) for a in range(D) for b in range(a+1,D))
    return S2+2*(4-D)*S1
# 1. The evaluation identity: 2 (tr(M) tr(M) + 2 tr(M M)) = S2 + 2 (4 - D) S1, for any symmetric M
ok=True
for D in range(1,9):
    for _ in range(20):
        M=[[0]*D for _ in range(D)]
        for i in range(D):
            for j in range(i,D): M[i][j]=M[j][i]=random.randint(-5,5)
        ok&= 2*(tr(M)**2+2*tr(mm(M,M)))==evaluation(M)
print('1. for symmetric matrices of size 1 to 8, 160 at random: 2 (tr M tr M + 2 tr M M) is the fixed sum of leans squared:',ok)
frames={1:[(1,0),(0,1)],2:[(1,0),(0,1),(3,3)],3:[(1,0),(0,1),(3,3),(5,7),(7,5)],4:[(1,0),(0,1),(3,3),(5,7),(7,13),(9,15),(11,9),(13,11),(15,5)]}
for n,F in frames.items():
    D=1<<n; A=[mat_word(x,z,n) for x,z in F]; I=[[int(i==j) for j in range(D)] for i in range(D)]
    inv=all(mm(a,a)==I for a in A); zero=all(tr(a)==0 for a in A)
    other=all(mm(A[i],A[j])==[[-v for v in r] for r in mm(A[j],A[i])] for i in range(len(A)) for j in range(i+1,len(A)))
    full= sum(evaluation(a) for a in A)==evaluation(I)
    # fullness itself, as exact polynomials: sum over axes of (f^T A f)^2 equals (f^T f)^2 for every state f
    def lean_poly(M):
        p={}
        for a_ in range(D):
            for b_ in range(D):
                if M[a_][b_]: key=tuple(sorted((a_,b_))); p[key]=p.get(key,0)+M[a_][b_]
        return p
    def pmul(p,q):
        r={}
        for x,c in p.items():
            for y,d in q.items():
                k_=tuple(sorted(x+y)); r[k_]=r.get(k_,0)+c*d
        return {k_:v for k_,v in r.items() if v}
    tot={}
    for a_ in A:
        L=lean_poly(a_)
        for k_,v in pmul(L,L).items(): tot[k_]=tot.get(k_,0)+v
    tot={k_:v for k_,v in tot.items() if v}
    tt=lean_poly(I); really_full= tot==pmul(tt,tt)
    # 2. the products over subsets of the first k-1 are at right angles under the trace
    k=len(A); prods=[]
    for S in itertools.product((0,1),repeat=k-1):
        P=I
        for i,s in enumerate(S):
            if s: P=mm(P,A[i])
        prods.append(P)
    T=lambda P:[list(r) for r in zip(*P)]
    right=all(tr(mm(T(prods[s]),prods[t]))==(D if s==t else 0) for s in range(len(prods)) for t in range(len(prods))) if n<=3 else \
          all(tr(mm(T(prods[s]),prods[t]))==(D if s==t else 0) for s in random.sample(range(len(prods)),24) for t in range(len(prods)))
    print(f'wires {n}: {k} axes; each is a question with trace 0: {inv and zero}; every two other: {other}; full, as exact polynomials: {really_full}; the count of step 1, 2 D k = D D + 2 D: {full} ({2*D*k} and {D*D+2*D}); the {2**(k-1)} products are at right angles: {right}' + (' (24 rows of the table, at random)' if n>3 else '') + f'; 2^(k-1) = {2**(k-1)} <= D D = {D*D}')
print('3. A full frame on n wires has 2^(n-1)+1 axes (1). Then 2^(2^(n-1)) <= 4^n (2). For n = 1 to 8:',', '.join(f"{n}: {'fits' if 2**(2**(n-1))<=4**n else 'does not fit'}" for n in range(1,9)))
