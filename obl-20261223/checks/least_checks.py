# Agent-written, 2026-12-30, redone 2026-12-31 after review. Checks for Least.lean, exact, in whole numbers and fractions
# (the link lines check a form whose weight is a square root, see below):
# the standard ways meet the hypotheses of free_needs_two_bits / carry_count_any, link_needed, swap_links, third_side_bits and
# third_side_any (swapping with four messages; a three-way start with no full link factor, twelve messages). Own code.
from fractions import Fraction as Fr
import itertools
B=(0,1); P=lambda n: list(itertools.product(*[B]*n))
cells=list(itertools.product(B,B))
bell={0:{(0,0):1,(1,1):1},1:{(0,0):1,(1,1):-1},2:{(0,1):1,(1,0):1},3:{(0,1):1,(1,0):-1}}
bv=lambda x,k:bell[x].get(k,0)
def Lm(m,a1,a2): return Fr(bv(m,a1)*bv(m,a2),2)          # side 1 reads two wires in the four-charge basis
def fix(m,h):                                              # side 2's fix-up for message m on (b,R): a signed relabelling
    sx,sz={0:(0,0),1:(0,1),2:(1,0),3:(1,1)}[m]
    return {(b,R):(-1 if (sz and (b^sx)) else 1)*h.get((b^sx,R),0) for (b,R) in cells}
dot=lambda u,v:sum(u[k]*v[k] for k in u)
def keeps(maps,cases):                                     # sum over m of (L m)^T (L m) = kappa * identity, exactly
    G={(i,j):sum(maps[m](a,i)*maps[m](a,j) for m in range(len(maps)) for a in cases) for i in cases for j in cases}
    k=G[(cases[0],cases[0])]
    return k>0 and all(G[(i,j)]==(k if i==j else 0) for i in cases for j in cases), k
ok,k=keeps([lambda a1,a2,m=m:Lm(m,a1,a2) for m in range(4)],cells)
print('hA: side 1\'s four readings keep the weight exactly, kappa =',k,':',ok)
# fam: the placed tables E m (bell x) are every two at right angles, size 2, for every m (any signed relabelling passes this;
# the carry line below is what tests the fix-up)
print('fam: placed charges every two at right angles, size 2:',all(dot(fix(m,bell[x]),fix(m,bell[y]))==(2 if x==y else 0)
      for m in range(4) for x in range(4) for y in range(4)))
# carry, with a spare link of amounts 3 and 1 kept by both sides: side 1 (q,a,s1), side 2 (b,R,s2)
sp={0:3,1:1}
def check_carry(spare):
    good=True
    for x in range(4):
        f={(q,a,s1,b,R,s2):bv(x,(q,R))*int(a==b)*(sp[s1]*int(s1==s2) if spare else int(s1==0 and s2==0))
           for q in B for a in B for s1 in B for b in B for R in B for s2 in B}
        for m in range(4):
            Lf={(al,bl):sum(Lm(m,al[:2],a2)*f[a2+(al[2],)+bl] for a2 in cells) for al in P(3) for bl in P(3)}
            E={k:{(b,R,s2):fix(m,bell[x])[(b,R)]*int(s2==k) for b in B for R in B for s2 in B} for k in B}
            # read c off: c_k(al) = <E_k, Lf(al,.)>/2
            c={k:{al:sum(E[k][bl]*Lf[(al,bl)] for bl in P(3))/2 for al in P(3)} for k in B}
            good&=all(Lf[(al,bl)]==sum(c[k][al]*E[k][bl] for k in B) for al in P(3) for bl in P(3))
            good&=all(dot(E[k],{bl:fix(m,bell[y])[bl[:2]]*int(bl[2]==k2) for bl in P(3)})==(2 if (x,k)==(y,k2) else 0)
                      for k in B for y in range(4) for k2 in B)
            good&=any(c[k][al]!=0 for k in B for al in P(3))
    return good
print('carry_count_any\'s form holds with no spare link, and with a spare link of amounts 3 and 1:',check_carry(False),check_carry(True))
# columns test: a table to a side with two cases is a full link times something on the other side alone exactly when its two
# columns are at right angles and of one size. Then branch_half_any applies with one leftover piece, s the root of the column
# size: here 1/2, so s = 1/√2, a real number, not a fraction. These lines check the form over the real numbers.
def full_cols(cols): u,v=cols; s=sum(t*t for t in u); return s>0 and s==sum(t*t for t in v) and sum(p*q for p,q in zip(u,v))==0
# link_needed: q fully linked with R' (side 1), one full link (a,b); after side 1's reading every branch, as a table from side
# 1's cases (q,R',a) to b, has its two columns at right angles and of one size
okl=True
for m in range(4):
    G={(q,r,a,b):sum(Lm(m,(q,a),(q2,a2))*int(q2==r)*int(a2==b) for q2 in B for a2 in B) for q in B for r in B for a in B for b in B}
    okl&=full_cols([[G[(q,r,a,b)] for q in B for r in B for a in B] for b in B])
print('link_needed: one full link leaves a full link across in every branch:',okl)
# swap_links: A-B1 link and B2-C link, both full; B reads (B1,B2); C fixes up. Cut A | B C: the acting side B C does B's reading
# then C's fix-up (together they keep the weight); every branch, as a table from (b1,b2,c) to a, has full columns.
# Cut A B | C: the acting side A B does B's reading; every branch, before C's fix-up, as a table from (a,b1,b2) to c, too.
f0={(a,b1,b2,c):int(a==b1)*int(b2==c) for a in B for b1 in B for b2 in B for c in B}
def fixC(m,c,c2):                                          # C's fix-up as a map on c: signed relabelling, as fix
    sx,sz={0:(0,0),1:(0,1),2:(1,0),3:(1,1)}[m]
    return int(c2==c^sx)*(-1 if (sz and c) else 1)
ok1,k1=keeps([lambda x,y,m=m:sum(fixC(m,x[2],z)*Lm(m,x[:2],y[:2])*int(z==y[2]) for z in B) for m in range(4)],P(3))
okA=True; okC=True
for m in range(4):
    GA={(x,a):sum(sum(fixC(m,x[2],z)*int(z==y[2]) for z in B)*Lm(m,x[:2],y[:2])*f0[(a,)+y] for y in P(3)) for x in P(3) for a in B}
    okA&=full_cols([[GA[(x,a)] for x in P(3)] for a in B])
    GC={(x,c):sum(Lm(m,x[1:],y)*f0[(x[0],)+y+(c,)] for y in cells) for x in P(3) for c in B}
    okC&=full_cols([[GC[(x,c)] for x in P(3)] for c in B])
print('swap_links: cut A|BC, reading and fix-up keep the weight (kappa =',k1,'):',ok1,'| full link across in every branch, cut A|BC:',okA,'cut AB|C:',okC)
# negative control: with one link partial (amounts 3 and 1), the swap does not leave a full link across cut A|BC
fp={(a,b1,b2,c):(3 if a==0 else 1)*int(a==b1)*int(b2==c) for a in B for b1 in B for b2 in B for c in B}
bad=all(full_cols([[sum(sum(fixC(m,x[2],z)*int(z==y[2]) for z in B)*Lm(m,x[:2],y[:2])*fp[(a,)+y] for y in P(3)) for x in P(3)] for a in B]) for m in range(4))
print('negative control, a partial link fails to give a full link across:',not bad)
# third_side_bits: side 1 = B with b1 and rest b2; side 2 = A's wire a and rest c. Start: full link (b1,a) times f2 on (b2,c).
# Standard swapping: B reads (b1,b2) in the four-charge basis (maps Lm, kappa = 1). Each branch must be, before C's fix-up,
# sum over k of c(b) * W k (a, s) with W k (a', .) every two at right angles over (a', k), size 1. Here one k: c = bell_m(b)/2,
# W(a', c) = bell_m(a', c).
def tsb(f2):
    good=True
    for m in range(4):
        G={(b,a,cc):sum(Lm(m,b,(b1,b2))*int(b1==a)*f2[(b2,cc)] for b1 in B for b2 in B) for b in cells for a in B for cc in B}
        W={(a,cc):bv(m,(a,cc)) for a in B for cc in B}
        good&=all(sum(W[(a1,cc)]*W[(a2,cc)] for cc in B)==int(a1==a2) for a1 in B for a2 in B)
        good&=all(G[(b,a,cc)]==Fr(bv(m,b),2)*W[(a,cc)] for b in cells for a in B for cc in B)
    return good
print('third_side_bits: standard swapping meets its form exactly:',tsb({(x,y):int(x==y) for x in B for y in B}),
      '| negative control, with a partial B-C link the standard c and W do not fit:',not tsb({(x,y):(3 if x==0 else 1)*int(x==y) for x in B for y in B}))
# third_side_any: a start with no full link factor (more than a full link, not less). A and B share a three-way state of equal weights (A: a in 0..2; B: b1 in
# 0..2), B's second part b2 and C share a full link. B's maps: pick a pair S_k of B's three cases (k = 0..2), then read
# (pair case, b2) in the four-charge basis: twelve messages, kappa = 2. Each branch, before C's fix-up: one leftover piece,
# P_j(a) = [a = s_j] (A's end of the new link is the pair S_k, so it moves with the branch), Q_j(c) = bell_m(j, c), weight 1/2.
pairs=[(0,1),(1,2),(0,2)]; T3=(0,1,2)
def beta(k,m,b1,b2): S_=pairs[k]; return bv(m,(S_.index(b1),b2)) if b1 in S_ else 0
Bc3=[(b1,b2) for b1 in T3 for b2 in B]
Km=[(k,m) for k in range(3) for m in range(4)]
Kmap=lambda km,b,b2_:Fr(beta(*km,*b)*beta(*km,*b2_),2)
okA,kap3=keeps([lambda x,y,km=km:Kmap(km,x,y) for km in Km],Bc3)
okc=True
for km in Km:
    k,m=km
    G={(b,a,cc):sum(Kmap(km,b,b_)*int(b_[0]==a)*int(b_[1]==cc) for b_ in Bc3) for b in Bc3 for a in T3 for cc in B}
    cvec={b:Fr(beta(k,m,*b),2) for b in Bc3}
    P_={j:{a:int(a==pairs[k][j]) for a in T3} for j in B}; Q_={j:{cc:bv(m,(j,cc)) for cc in B} for j in B}
    okc&=all(G[(b,a,cc)]==cvec[b]*sum(P_[j][a]*Q_[j][cc] for j in B) for b in Bc3 for a in T3 for cc in B)
    okc&=all(sum(P_[j][a]*P_[j2][a] for a in T3)==int(j==j2) and sum(Q_[j][cc]*Q_[j2][cc] for cc in B)==int(j==j2) for j in B for j2 in B)
    okc&=sum(v*v for v in cvec.values())==Fr(1,2)
print('third_side_any: from a three-way A-B state with no full link factor, twelve messages make a full A-C link in its form:',
      okA and kap3==2 and okc)
# third_side_any with four messages: standard swapping in its form. One leftover piece, P_j(a) = [a = j], Q_j(c) = bell_m(j, c),
# c(b) = bell_m(b)/2 with weight 1/2, xi = 1, dA = dC = 1/2.
ok4=True
for m in range(4):
    G={(b,a,cc):sum(Lm(m,b,(b1,b2))*int(b1==a)*int(b2==cc) for b1 in B for b2 in B) for b in cells for a in B for cc in B}
    ok4&=all(G[(b,a,cc)]==Fr(bv(m,b),2)*sum(int(a==j)*bv(m,(j,cc)) for j in B) for b in cells for a in B for cc in B)
    ok4&=all(sum(bv(m,(j,cc))*bv(m,(j2,cc)) for cc in B)==int(j==j2) for j in B for j2 in B)
    ok4&=sum(Fr(bv(m,b),2)**2 for b in cells)==Fr(1,2)
print('third_side_any: standard swapping meets its form with four messages:',ok4)
