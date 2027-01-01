"""Writes Native.obl: the real rank-eight rosters of Origin (2b239121e) with signed words. Agent-written, Jan 1, 2027. It writes text only; obelisk-lang decides."""
from functools import reduce
J=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
B=lambda x,y: par(reduce(lambda a,i:a^(J[i] if x>>i&1 else 0),range(8),0)&y)
left=list(range(1,256)); pairs=[]
while left: e=left[0]; f=next(v for v in left if B(e,v)); pairs.append((e,f)); left=[v for v in left if not B(e,v) and not B(f,v)]
letters=lambda v:''.join({(0,0):'I',(1,0):'X',(0,1):'Z',(1,1):'J'}[B(v,f),B(v,e)] for e,f in pairs)
names=sorted({7,39,103,71,3,35,163,1,2,4,8,16,32,64,128,14,13,11,128^35}); L=[]; w=L.append
w('# The real rank-eight bank: what the cycle 7, 39, 103, 71 does to signs, and a loop in U that brings all readings back and not the sign. Written by gen_native.py.')
w('# The numbers are names. The table is the comparison of Origin 2b239121e, resident/route.py. Signed words: four cells, so that two words change sign with their order just when the two are other.')
w('model Native {\n  port ['+', '.join(f'p{n}' for n in names)+']\n  compare = ['+', '.join('['+', '.join(str(B(a,b)) for b in names)+']' for a in names)+']\n}')
for n in names: w(f'word w{n} = word("{letters(n)}")')
w('case cuts = [p7, p39, p103, p71]'); w('case bank = ['+', '.join(f'p{n}' for n in (1,2,4,8,16,32,64,128))+']'); w('zero = other(p7, p7)'); w('read none4 = compare(zero, cuts)'); w('read none = compare(zero, bank)')
k=0
def same(x,y,why):
    global k; k+=1; w(f'# {why}'); w(f'd{k} = other({x}, {y})'); w(f'read r{k} = compare(d{k}, bank)'); w(f'prove force(none, 0, r{k}, 0)')
w('# 1. the cycle: 32, 64, 32, 64 each hit and take 7 to 39, 103, 71 and back'); cur='p7'
for i,(a,t) in enumerate(((32,39),(64,103),(32,71),(64,7))): w(f'c{i} = turn(p{a}, {cur})'); same(f'c{i}',f'p{t}',f'{a} makes {t}'); cur=f'c{i}'
w('# 2. the two actors are silent to each other: 64 leaves 32 alone'); w('q1 = turn(p64, p32)'); same('q1','p32','32 stays'); 
w('# so their order leaves no sign; the order of 14 and 64, both in U, does')
S=lambda *a: reduce(lambda x,y:f'enact({x}, {y})',[f'w{v}' for v in a])
w(f's1 = enact({S(32,64)}, "sign")'); w(f's2 = enact({S(64,32)}, "sign")'); w(f's3 = enact({S(14,64)}, "sign")'); w(f's4 = enact({S(64,14)}, "sign")')
w('f1 = other(s1, s2)'); w('f2 = other(s3, s4)'); w('read cycle_flip = [f1]'); w('read u_flip = [f2]'); w('read nil = [0]'); w('prove force(nil, 0, cycle_flip, 0)'); w('prove force(nil, 0, u_flip, 1)')
w('# 3. what 35 reads goes 0, 1, 1, 0 round the cycle: it changes after every two acts. That is the sign of 35 with the two acts'); w('read r35 = compare(p35, cuts)'); w('read want = [0, 1, 1, 0]'); w('e35 = other(r35, want)'); w('prove force(none4, 0, e35, 0)')
w(f's5 = enact({S(35,32,64)}, "sign")'); w(f's6 = enact({S(32,64,35)}, "sign")'); w('f3 = other(s5, s6)'); w('read past_two = [f3]'); w('prove force(nil, 0, past_two, 1)')
w('# 4. U, from 7, 39: the hits 14, 11, 32, 14, 11, 32, and the same hits with each undone at once, 14, 11, 11, 14, 32, 32. Each act is a hit')
for nm,acts in (('l',(14,11,32,14,11,32)),('m',(14,11,11,14,32,32))):
    t='p39'; v=39
    for i,a in enumerate(acts):
        assert B(a,v); w(f'{nm}{i} = turn(p{a}, {t})'); v^=a; k+=1; w(f'd{k} = other(other({nm}{i}, {t}), p{a})'); w(f'read r{k} = compare(d{k}, bank)'); w(f'prove force(none, 0, r{k}, 0)'); t=f'{nm}{i}'
    assert v==39; same(t,'p39','all readings are back')
a=S(32,11,14,32,11,14,39); b=S(32,32,14,11,11,14,39)
w(f'sl = enact({a}, "sign")'); w(f'sm = enact({b}, "sign")'); w('# the same acts from the same start, all hits, all readings back, opposite signs'); w('fl = other(sl, sm)'); w('read loop_flip = [fl]'); w('prove force(nil, 0, loop_flip, 1)')
w('# two cases: the loop, and the undone one. All eight readings of the end are the same in both; they do not say which it was. The sign does')
for i,n in enumerate((1,2,4,8,16,32,64,128)): w(f'read g{i} = [{B(n,39)}, {B(n,39)}]')
w('read sign = [sl, sm]'); w('read which = [0, 1]'); M=', '.join(f'g{i}' for i in range(8)); w(f'refute covers([{M}], which)'); w(f'prove covers([{M}, sign], which)')
w('# 4b. and with three hits, one way round or the other: 14, 11, 32 and 32, 11, 14 on 39. Each act is a hit, both end at 2, the signs are opposite')
for nm,acts in (('u',(14,11,32)),('v',(32,11,14))):
    t='p39'; v=39
    for i,a in enumerate(acts):
        assert B(a,v); w(f'{nm}{i} = turn(p{a}, {t})'); v^=a; k+=1; w(f'd{k} = other(other({nm}{i}, {t}), p{a})'); w(f'read r{k} = compare(d{k}, bank)'); w(f'prove force(none, 0, r{k}, 0)'); t=f'{nm}{i}'
    assert v==2
same('u2','v2','one meaning both ways round'); same('u2','p2','it is 2')
w(f'su = enact({S(32,11,14,39)}, "sign")'); w(f'sv = enact({S(14,11,32,39)}, "sign")'); w('fr = other(su, sv)'); w('read round_flip = [fr]'); w('prove force(nil, 0, round_flip, 1)')
w('# 5. where 35 comes from: 32 on 3, or 128 on 163. No reading tells the two apart; a receipt does'); w('y1 = turn(p32, p3)'); w('y2 = turn(p128, p163)'); same('y1','y2','one meaning from two sources'); 
for i,n in enumerate((1,2,4,8,16,32,64,128)): w(f'read o{i} = [{B(n,35)}, {B(n,35)}]')
w('read source = [0, 1]'); w('read receipt = [0, 1]'); M2=', '.join(f'o{i}' for i in range(8)); w(f'refute covers([{M2}], source)'); w(f'prove covers([{M2}, receipt], source)')
w('# 6. two worlds after 7 went to 39: in one the next act is done, in the other not. What has been read so far is the same')
w('read seen3 = [1, 1]'); w('read seen35 = [0, 0]'); w('read goes_on = [0, 1]'); w('refute covers([seen3, seen35], goes_on)')
open(__file__.replace('gen_native.py','Native.obl'),'w').write('\n'.join(L)+'\n')
