"""Writes Nine.obl: one of the 270 installed banks (E, seed 96, five turns) with signed words, both routes, one more hit, the reading of three, and the tenth place. Agent-written, Jan 1, 2027. It writes text only; obelisk-lang decides."""
from functools import reduce
J=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
B=lambda x,y: par(reduce(lambda a,i:a^(J[i] if x>>i&1 else 0),range(8),0)&y)
left=list(range(1,256)); pairs=[]
while left: e=left[0]; f=next(v for v in left if B(e,v)); pairs.append((e,f)); left=[v for v in left if not B(e,v) and not B(f,v)]
letters=lambda v:''.join({(0,0):'I',(1,0):'X',(0,1):'Z',(1,1):'J'}[B(v,f),B(v,e)] for e,f in pairs)
bank=[99,2,100,8,16,67,36,128,96]; A,b,G,D,E,T=36,96,67,99,100,128; x5=T^A^b^G; E2=E^x5; M=A^T
names=sorted(set(bank)|{x5,E2,M}); probes=[1,2,4,8,16,32,64,128]; names=sorted(set(names)|set(probes)); L=[]; w=L.append; k=0
w('# The nine-role gate with signs, on a real installed bank: 99, 2, 100, 8, 16, 67, 36, 128, 96 (roster E, seed 96). Written by gen.py. Table: Origin 2b239121e, resident/route.py.')
w('model Nine {\n  port ['+', '.join(f'p{n}' for n in names)+']\n  compare = ['+', '.join('['+', '.join(str(B(x,y)) for y in names)+']' for x in names)+']\n}')
for n in names: w(f'word w{n} = word("{letters(n)}")')
w(f'word m{T} = word("-{letters(T)}")'); w('case all = ['+', '.join(f'p{n}' for n in probes)+']'); w(f'zero = other(p{T}, p{T})'); w('read none = compare(zero, all)'); w('read nil = [0]')
def zero(x,why,flag='prove'):
    global k; k+=1; w(f'# {why}'); w(f'read r{k} = compare({x}, all)'); w(f'{flag} force(none, 0, r{k}, 0)')
def bit(x,v,why):
    global k; k+=1; w(f'# {why}'); w(f'read b{k} = [{x}]'); w(f'prove force(nil, 0, b{k}, {v})')
w('# 1. both routes: every act is a hit, the fifth axis is refused, and both come back to 128')
def go(nm,end):
    t=f'p{T}'; v=T
    for i,a in enumerate((A,b,G,D,None,D)+end):
        if a is None: w(f'# 100 is silent to the target now: it is refused'); w(f'{nm}e = turn(p{E}, {t})'); zero(f'other({nm}e, {t})','nothing moves'); continue
        assert B(a,v); w(f'{nm}{i} = turn(p{a}, {t})'); v^=a; zero(f'other(other({nm}{i}, {t}), p{a})',f'{a} hits'); t=f'{nm}{i}'
        if i==5: zero(f'other({t}, p{x5})',f'the target is {x5}')
    assert v==T; zero(f'other({t}, p{T})','back at 128')
go('n',(A,b,G)); go('q',(G,b,A))
w('# 2. the one more act: the target, now 135, hits the refused axis 100, which becomes 227'); w(f'e2 = turn(p{x5}, p{E})'); zero(f'other(e2, p{E2})','it is 227'); w(f't3 = other(other(p{D}, p{E2}), p{T})'); zero('t3','99, 227 and 128 add up to nothing')
P=lambda l: reduce(lambda x,y:f'enact({x}, {y})',l); W=lambda *a:[f'w{n}' if isinstance(n,int) else n for n in a]
first=(T,A,b,G,D,D); first2=('m128',)+first[1:]
def read(start,end,mid=()): return P(W(D,E,*start,*start,*mid,*end))
w('# the three multiplied together: 99, then 100 times the target of that moment, then the target at the end'); w(f's1 = enact({read(first,(A,b,G))}, "sign")'); w(f's2 = enact({read(first,(G,b,A))}, "sign")'); bit('other(s1, s2)',1,'one reading of three things tells the two routes apart')
w(f's3 = enact({read(first2,(A,b,G))}, "sign")'); bit('other(s1, s3)',0,'if the target had the other sign from the start, the reading is the same: that sign is only a name')
w('# a minus put in by stealth on the target after the extra act is seen; before it, it is not'); w(f's4 = enact({P(W(D,E,*first,*first2,A,b,G))}, "sign")'); bit('other(s1, s4)',1,'after: seen'); w(f's5 = enact({P(W(D,E,*first2,*first2,A,b,G))}, "sign")'); bit('other(s1, s5)',0,'before: not seen')
w('# 3. without the extra act the only set that adds up to nothing is the five axes, and the target is not in it'); w(f'f5 = other(other(other(p{A}, p{b}), other(p{G}, p{D})), p{E})'); zero('f5','the five axes add up to nothing')
w('# no two of the nine places mean the same, before and after the extra act: so "same or opposite" has nothing to be asked of')
for nm,bk in (('before',bank),('after',[E2 if x==E else x for x in bank])):
    for i in range(9):
        for j in range(i): zero(f'other(p{bk[i]}, p{bk[j]})',f'{nm}: {bk[j]} and {bk[i]}','refute')
w('# 4. what comparing tells at the end: nothing of the route. The sign of the three does'); 
for i,n in enumerate(probes): w(f'read g{i} = [{B(n,T)}, {B(n,T)}]'); w(f'read h{i} = [{B(n,E2)}, {B(n,E2)}]')
w('read three = [s1, s2]'); w('read which = [0, 1]'); g=', '.join(f'g{i}, h{i}' for i in range(8)); w(f'refute covers([{g}], which)'); w(f'prove covers([{g}, three], which)')
w(f'# 5. ten places: the tenth holds {M}, which with 36 makes 128. After the eight hits 36 hits it, and it means 128 as well'); w(f'y = turn(p{A}, p{M})'); zero(f'other(y, p{T})','it means 128')
tgt=lambda end:P(W(*first,*end)); w(f'u0 = enact(enact(w{M}, w{A}), "sign")'); w(f'u1 = enact({tgt((A,b,G))}, "sign")'); w(f'u2 = enact({tgt((G,b,A))}, "sign")'); w('same1 = other(u0, u1)'); w('same2 = other(u0, u2)'); bit('other(same1, same2)',1,'"same or opposite" of two things tells the routes apart')
w(f'u3 = enact({P(W(T,G,b,A,D,D,A,b,G))}, "sign")'); w('same3 = other(u0, u3)'); bit('other(same1, same3)',1,'and here the order of the first hits counts too: 67, 96, 36 first')
w(f's6 = enact({P(W(D,E,T,G,b,A,D,D,T,G,b,A,D,D,A,b,G))}, "sign")'); bit('other(s1, s6)',0,'in nine places it does not: the same change of the first hits leaves the reading of three as it was')
open(__file__.replace('gen.py','Nine.obl'),'w').write('\n'.join(L)+'\n')
