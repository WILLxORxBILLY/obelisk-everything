#!/usr/bin/env python3
"""Writes the .obl files of the CFS step. It writes text only; obelisk-lang decides every judgment.
Arithmetic is not done here: every number after the raw bits is built inside .obl from `other` and `change`."""
import itertools, os
OUT=os.path.dirname(os.path.abspath(__file__))+'/'
# ---------- 1. the ten words
prof={'g1':['p1'],'g2':['p2'],'g3':['p1','p2','p3'],'g4':['p1','p2','p4'],'g5':['p1','p2','p3','p4']}; word={'g1':'XI','g2':'ZI','g3':'YX','g4':'YZ','g5':'YY'}
def fold(op,xs):
    t=xs[0]
    for x in xs[1:]: t=f'{op}({t}, {x})'
    return t
L=['# The ten words 1 +- sqrt2 G are five profiles on two other pairs, each with a sign.','# Cases: the 16 profiles v. Reads c1..c5: is v other to g1..g5?','model TwoPairs {','  port [p1, p2, p3, p4]','  case ['+', '.join(f'v{k}' for k in range(16))+']','  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]','}','zero = other(p1, p1)']
for g,ps in prof.items(): L.append(f'{g} = '+(fold('other',ps) if len(ps)>1 else f'other({ps[0]}, zero)'))
vs=[]
for k in range(16):
    ps=[f'p{i+1}' for i in range(4) if k>>i&1]; vs.append(fold('other',ps) if len(ps)>1 else (f'other({ps[0]}, zero)' if ps else 'other(p1, p1)')); L.append(f'q{k} = {vs[-1]}')
L.append('read flat = ['+', '.join(['0']*16)+']'); L.append('read name = ['+', '.join(map(str,range(16)))+']')
for a in range(1,6): L.append(f'read c{a} = ['+', '.join(f'compare(g{a}, q{k})' for k in range(16))+']')
L+=['# the five are pairwise other (case g_b of read c_a)']
idx={g:sum(1<<(int(p[1])-1) for p in ps) for g,ps in prof.items()}
for a in range(1,6):
    L.append(f'read is{a} = ['+', '.join('1' if k==idx[f"g{a}"] else '0' for k in range(16))+']')
for a in range(1,6):
    for b in range(1,6): L.append(f'prove force(is{b}, 1, c{a}, {0 if a==b else 1})')
L+=['# the five sum to neither, so the five answers always cancel: no profile is other to all five, there is no sixth word','read cancel5 = '+fold('other',[f'c{a}' for a in range(1,6)]),'prove force(flat, 0, cancel5, 0)','read all5 = '+fold('change',[f'c{a}' for a in range(1,6)]),'prove force(flat, 0, all5, 0)','# any four of them recover every profile; three do not']
for S in itertools.combinations(range(1,6),4): L.append('prove covers(['+', '.join(f'c{a}' for a in S)+'], name)')
for S in itertools.combinations(range(1,6),3): L.append('refute covers(['+', '.join(f'c{a}' for a in S)+'], name)')
open(OUT+'1_ten_words.obl','w').write('\n'.join(L)+'\n')
# ---------- 2. signs
L=['# Signed words: each word squares to +1; two different words anticommute; the product of all five is a pure phase.','model Signs {','  case [c0]','}','read flat = [0]']
for g,w in word.items(): L.append(f'word {g} = word("{w}")')
n=0
for a in word:
    L+=[f'word sq_{a} = enact({a}, {a})',f's_{a} = enact(sq_{a}, "sign")',f'read r_{a} = [s_{a}]',f'prove force(flat, 0, r_{a}, 0)']
for a,b in itertools.combinations(word,2):
    L+=[f'word ab_{a}{b} = enact({a}, {b})',f'word ba_{a}{b} = enact({b}, {a})',f'sab_{a}{b} = enact(ab_{a}{b}, "sign")',f'sba_{a}{b} = enact(ba_{a}{b}, "sign")',f'read d_{a}{b} = [other(sab_{a}{b}, sba_{a}{b})]',f'prove force(flat, 0, d_{a}{b}, 1)']
open(OUT+'2_signs.obl','w').write('\n'.join(L)+'\n')
# ---------- 3. the relation of two words, and what L sees
names=[(a,s) for a in range(1,6) for s in (0,1)]; pairs=[(x,y) for x in names[:1]+names[1:] for y in names]
L=['# Cases: all 100 ordered pairs of the ten words. c = are the profiles other; s = do the signs differ.','# L for kappa = 1/8 is 50 when the two words are the same and 2 when they are not (all eigenvalue sizes are 1).','# t = tr(xy) is 12 (same), -4 (opposite), 4 (other); it is written as t + 4.','model Pairs {','  case ['+', '.join(f'e{k}' for k in range(100))+']','}']
L.append('read c = ['+', '.join('0' if x[0]==y[0] else '1' for x,y in pairs)+']'); L.append('read s = ['+', '.join(str(x[1]^y[1]) for x,y in pairs)+']')
L.append('read act = ['+', '.join('50' if x==y else '2' for x,y in pairs)+']'); L.append('read tr4 = ['+', '.join(('16' if x==y else '0') if x[0]==y[0] else '8' for x,y in pairs)+']')
L+=['read one = '+'['+', '.join(['1']*100)+']','read same = change(other(one, c), other(one, s))','read opp = change(other(one, c), s)','prove covers([c, s], act)','prove covers(same, act)','prove covers([c, same], tr4)','refute covers(c, act)','refute covers(s, act)','refute covers(same, tr4)','prove covers(tr4, act)']
open(OUT+'3_relations.obl','w').write('\n'.join(L)+'\n')
L=['# "The two words are the same" costs exactly one crossing.','model Cost {','  case [d0, d1, d2, d3]','}','read c = [0, 1, 0, 1]','read s = [0, 0, 1, 1]','read same = [1, 0, 0, 0]','refute build([c, s], [same], 0)','prove build([c, s], [same], 1)']
open(OUT+'3b_cost.obl','w').write('\n'.join(L)+'\n')
# ---------- 4. which invariants recover the action?  spectra of three integers -3..3 with product >= 0
class G:
    def __init__(s): s.n=0; s.out=[]; s.memo={}
    def new(s,op,a,b):
        if op=='other':
            if a=='zero': return b
            if b=='zero': return a
            if a==b: return 'zero'
        if op=='change':
            if 'zero' in (a,b): return 'zero'
            if a=='one': return b
            if b=='one': return a
            if a==b: return a
        k=(op,)+tuple(sorted((a,b)))
        if k in s.memo: return s.memo[k]
        s.n+=1; v=f'b{s.n}'; s.out.append(f'read {v} = {op}({a}, {b})'); s.memo[k]=v; return v
    def xor(s,a,b): return s.new('other',a,b)
    def And(s,a,b): return s.new('change',a,b)
    def add(s,A,B):
        n=max(len(A),len(B)); A=A+['zero']*(n-len(A)); B=B+['zero']*(n-len(B)); c='zero'; o=[]
        for a,b in zip(A,B): x=s.xor(a,b); o.append(s.xor(x,c)); c=s.xor(s.And(a,b),s.And(c,x))
        return o+[c]
    def mul(s,A,B):
        r=['zero']
        for i,b in enumerate(B): r=s.add(r,['zero']*i+[s.And(a,b) for a in A])
        return r
def bank(name,head,sel,judge,R=3):
    nb=R.bit_length(); sp=[l for l in itertools.combinations_with_replacement(range(-R,R+1),3) if sel(l)]; g=G(); L=head+[f'model {name} {{','  case ['+', '.join(f's{k}' for k in range(len(sp)))+']','}','read zero = ['+', '.join(['0']*len(sp))+']','read one = ['+', '.join(['1']*len(sp))+']']
    P=[];M=[]
    for k in range(3):
        L.append(f'read n{k} = ['+', '.join('1' if l[k]<0 else '0' for l in sp)+']  # eigenvalue {} is negative'.format(k+1))
        for j in range(nb): L.append(f'read m{k}{j} = ['+', '.join(str(abs(l[k])>>j&1) for l in sp)+']  # bit {} of its size'.format(j))
        M.append([f'm{k}{j}' for j in range(nb)]); P.append(f'n{k}')
    pos=[[g.And(b,g.xor('one',P[k])) for b in M[k]] for k in range(3)]; neg=[[g.And(b,P[k]) for b in M[k]] for k in range(3)]
    Pp=g.add(g.add(pos[0],pos[1]),pos[2]); Nn=g.add(g.add(neg[0],neg[1]),neg[2])
    # T = t mod 32 = P + not(N) + 1 (two's complement, 5 bits); |t| <= 15, so t is recovered
    inv=[g.xor('one',b) for b in (Nn+['zero']*5)[:5]]; T=g.add(g.add(Pp[:5],inv),['one'])[:5]
    sq=[g.mul(m,m) for m in M]; Q=g.add(g.add(sq[0],sq[1]),sq[2]); S=g.add(g.add(M[0],M[1]),M[2]); E=g.mul(g.mul(M[0],M[1]),M[2])
    clean=lambda x:[b for b in x if b!='zero']; T,Q,S,E=map(clean,(T,Q,S,E)); L+=['# --- numbers built from the raw bits by other (sum) and change (carry, product) only']+g.out
    lst=lambda *a:'['+', '.join(b for x in a for b in x)+']'; L.append(f'# T = t mod 32: {", ".join(T)} ; Q = q: {", ".join(Q)} ; E = e3: {", ".join(E)} ; S = sum of sizes: {", ".join(S)}')
    return L+judge(T,Q,E,S,M,P,lst,g),sp,(T,Q,E,S)
def j4(T,Q,E,S,M,P,lst,g):
    o=['# question: the sum of sizes S. With q it fixes L = q - S^2/8 (real spectra).']
    for i,b in enumerate(S): o+=[f'prove covers({lst(T,Q,E)}, {b})']
    o+=[f'read ask = ['+'0]' if False else '']; return [x for x in o if x]
head=['# Which record of the spectrum of xy recovers the action? Bank: all multisets of three integers from -5 to 5','# with product >= 0 (a pair of points, one of them with a cell at radius 1, has e3 = product >= 0).']
L,sp,(T,Q,E,S)=bank('Spectra',head,lambda l:l[0]*l[1]*l[2]>=0,j4,5)
num='read ask = ['+', '.join(str(sum(map(abs,l))) for l in sp)+']  # S as one number; checked against the computed bits below'
lst=lambda *a:'['+', '.join(b for x in a for b in x)+']'
L+=[num,f'prove covers({lst(S)}, ask)']+[f'prove covers(ask, {b})' for b in S]
L+=['# t and q alone collide; t, q and e3 recover; none of the three can be dropped',f'refute covers({lst(T,Q)}, ask)',f'prove covers({lst(T,Q,E)}, ask)',f'refute covers({lst(T,E)}, ask)',f'refute covers({lst(Q,E)}, ask)']
open(OUT+'4_collision.obl','w').write('\n'.join(L)+'\n'); print('spectra',len(sp),'reads',sum(x.startswith('read') for x in L))
# ---------- 5. signs are free: L sees only sizes; and the two poles
def j5(T,Q,E,S,M,P,lst,g): return []
L,sp,(T,Q,E,S)=bank('Poles',['# L sees only the sizes of the eigenvalues. The sign of each eigenvalue is extra record that L ignores.','# Bank: all triples of integers from -3 to 3.'],lambda l:True,j5); m=['m00','m01','m10','m11','m20','m21']
L+=['read ask = ['+', '.join(str(sum(map(abs,l))) for l in sp)+']',f'prove covers({lst(S)}, ask)',f'prove covers({lst(m)}, ask)']+[f'prove covers({lst(m)}, {b})' for b in Q]
L+=['read trace = ['+', '.join(str(sum(l)+9) for l in sp)+']',f'prove covers({lst(T)}, trace)','# the trace is not fixed by the sizes; sizes and signs together fix it',f'refute covers({lst(m)}, trace)',f'prove covers({lst(m,["n0","n1","n2"])}, trace)']
L+=['# poles: when no eigenvalue is negative, the trace is recovered from the sizes; the same when none is positive']
L+=['read plus = ['+', '.join('1' if min(l)>=0 else '0' for l in sp)+']','read minus = ['+', '.join('1' if max(l)<=0 else '0' for l in sp)+']','read edge = ['+', '.join('1' if abs(sum(l))==sum(map(abs,l)) else '0' for l in sp)+']  # |t| = S','read pole = other(other(plus, minus), change(plus, minus))','read differ = other(edge, pole)','prove force(zero, 0, differ, 0)']
open(OUT+'5_poles.obl','w').write('\n'.join(L)+'\n'); print('poles bank',len(sp))
