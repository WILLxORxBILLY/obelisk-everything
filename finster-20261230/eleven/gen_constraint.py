"""Writes 7_constraint.obl (text only; obelisk-lang decides every judgment). Every number after the raw answers is built from other (sum) and change (carry)."""
prof={'g1':['p1'],'g2':['p2'],'g3':['p1','p2','p3'],'g4':['p1','p2','p4'],'g5':['p1','p2','p3','p4']}
def fold(op,xs):
    t=xs[0]
    for x in xs[1:]: t=f'{op}({t}, {x})'
    return t
W=[(g,s) for g in prof for s in (0,1)]; L=['# The two quantities of the action for the ten words: causal action and size. Cases: x runs over the ten words (profile, sign).','# For each word y: c = are the profiles other, s = do the signs differ. For trace 4: causal Lagrangian = 32 if same, 0 if not ; size |xy| = 12 if same, 4 if not.','model Touch {','  port [p1, p2, p3, p4]','  case ['+', '.join(f'x{k}' for k in range(10))+']','  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]','}','zero = other(p1, p1)']
for g,ps in prof.items(): L.append(f'{g} = '+(fold('other',ps) if len(ps)>1 else f'other({ps[0]}, zero)'))
L+=['read nil = ['+', '.join(['0']*10)+']','read one = ['+', '.join(['1']*10)+']','read name = ['+', '.join(map(str,range(10)))+']','read sx = ['+', '.join(str(s) for _,s in W)+']']; n=0
for g in prof: L.append(f'read c_{g} = ['+', '.join(f'compare({g}, {h})' for h,_ in W)+']')
same=[];opp=[];oth=[]
for g,s in W:
    t=f'{g}{"m" if s else "p"}'; L+=[f'read d_{t} = other(sx, {"one" if s else "nil"})',f'read same_{t} = change(other(one, c_{g}), other(one, d_{t}))',f'read opp_{t} = change(other(one, c_{g}), d_{t})']; same.append('same_'+t);opp.append('opp_'+t);oth.append('c_'+g)
def count(xs,nm,B):
    global n; bits=['nil']*B
    for x in xs:
        c=x; new=[]
        for b in bits: n+=1; L.append(f'read {nm}s{n} = other({b}, {c})'); L.append(f'read {nm}k{n} = change({b}, {c})'); new.append(f'{nm}s{n}'); c=f'{nm}k{n}'
        bits=new
    return bits
L.append('# size: |xy|^2 = 144 = 9*16 if same, 16 if not.  Sum over the ten words y, in units of 16, is 18: the size is 288 for every word x')
T=count([x for x in same for _ in range(9)]+opp+oth,'t',5)
L+=[f'prove force(nil, 0, {b}, {18>>i&1})' for i,b in enumerate(T)]
L.append('# causal action, in units of 2: 16 if same, 0 if not.  causal + size/8, in units of 2 (size/8 = 2 per unit of 16): the sum is 34, that is 68, for every word x')
U=count([x for x in same for _ in range(16)],'u',5); L+=[f'prove force(nil, 0, {b}, {16>>i&1})' for i,b in enumerate(U)]
V=count([x for x in same for _ in range(25)]+opp+oth,'v',6); L+=[f'prove force(nil, 0, {b}, {34>>i&1})' for i,b in enumerate(V)]
L+=['# the causal part is carried by the pair (x,x) alone: different words are spacelike','read self = ['+', '.join('1' if w==W[0] else '0' for w in W)+']','prove covers(same_g1p, self)','prove covers(self, same_g1p)','# but the size also needs the nine others: the causal record alone does not hold it (18 is not 9)','# (a set of one word has size 9 units, not 18)']
P=count([x for x in same for _ in range(9)],'p',5); L+=[f'refute force(nil, 0, {P[0]}, 0)',f'prove force(nil, 0, {P[0]}, 1)',f'prove force(nil, 0, {P[3]}, 1)',f'refute force(nil, 0, {P[4]}, 1)']
open('7_constraint.obl','w').write('\n'.join(L)+'\n')
