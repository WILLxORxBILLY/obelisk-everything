"""Writes 6_touch.obl (text only; obelisk-lang decides every judgment). Every number after the raw answers is built from other (sum) and change (carry)."""
prof={'g1':['p1'],'g2':['p2'],'g3':['p1','p2','p3'],'g4':['p1','p2','p4'],'g5':['p1','p2','p3','p4']}
def fold(op,xs):
    t=xs[0]
    for x in xs[1:]: t=f'{op}({t}, {x})'
    return t
W=[(g,s) for g in prof for s in (0,1)]; L=['# Why the bound is touched, and where. Cases: x runs over the ten words (profile, sign).','# For each word y: c = are the profiles other, s = do the signs differ. 64 L(x,y) = 50 if same, 2 if not (kappa = 1/8).','model Touch {','  port [p1, p2, p3, p4]','  case ['+', '.join(f'x{k}' for k in range(10))+']','  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]','}','zero = other(p1, p1)']
for g,ps in prof.items(): L.append(f'{g} = '+(fold('other',ps) if len(ps)>1 else f'other({ps[0]}, zero)'))
L+=['read nil = ['+', '.join(['0']*10)+']','read one = ['+', '.join(['1']*10)+']','read name = ['+', '.join(map(str,range(10)))+']','read sx = ['+', '.join(str(s) for _,s in W)+']']; n=0
for g in prof: L.append(f'read c_{g} = ['+', '.join(f'compare({g}, {h})' for h,_ in W)+']')
same=[];opp=[];oth=[]
for g,s in W:
    t=f'{g}{"m" if s else "p"}'; L+=[f'read d_{t} = other(sx, {"one" if s else "nil"})',f'read same_{t} = change(other(one, c_{g}), other(one, d_{t}))',f'read opp_{t} = change(other(one, c_{g}), d_{t})']; same.append('same_'+t);opp.append('opp_'+t);oth.append('c_'+g)
def count(xs,nm):
    global n; bits=[None]*4; bits=['nil']*4
    for x in xs:
        c=x; new=[]
        for b in bits: n+=1; L.append(f'read {nm}s{n} = other({b}, {c})'); L.append(f'read {nm}k{n} = change({b}, {c})'); new.append(f'{nm}s{n}'); c=f'{nm}k{n}'
        bits=new
    return bits
L.append('# count the relations of x to the ten words with other (sum) and change (carry)')
A,B,C=count(same,'a'),count(opp,'b'),count(oth,'e')
L.append('# always exactly one same, one opposite, eight other: the sum of the ten actions is 50 + 9*2 = 68 for every word, so the mean is 6.8')
for bits,val in ((A,1),(B,1),(C,8)): L+=[f'prove force(nil, 0, {b}, {val>>i&1})' for i,b in enumerate(bits)]
L+=['# the three relations are three different records: neither answer alone tells them apart','read rel = ['+', '.join('0' if w==W[0] else ('1' if w[0]==W[0][0] else '2') for w in W)+']  # relation of x to the word +g1','prove covers([c_g1, d_g1p], rel)','refute covers(c_g1, rel)','refute covers(d_g1p, rel)','# the ten answers together name the word','prove covers(['+', '.join(f'c_{g}' for g in prof)+', sx], name)','refute covers(['+', '.join(f'c_{g}' for g in prof)+'], name)']
open('6_touch.obl','w').write('\n'.join(L)+'\n')
