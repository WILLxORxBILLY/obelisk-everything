# writes given.obl. Three start items p, q, r. Every table on them: 3 links, on or off, 8 tables. Every written-out making with up to 2 steps under it: 3 start items, then all pairs, then all pairs again.
# A case: a table and two things c, d. Asked: is c other to d?
import itertools
L0=[(0,),(1,),(2,)]
L1=L0+[(a,b) for a in L0 for b in L0]
def leaves(t):
    if len(t)==1: return 1<<t[0]
    return leaves(t[0])^leaves(t[1])
things=L1                      # 12 written-out things
kinds=[leaves(t) for t in things]
cases=[(tb,i,j) for tb in range(8) for i in range(len(things)) for j in range(i,len(things))]
def B(tb,u,v):
    pq,qr,pr=tb&1,tb>>1&1,tb>>2&1; m=[[0,pq,pr],[pq,0,qr],[pr,qr,0]]
    return sum((u>>a&1)*(v>>b&1)*m[a][b] for a in range(3) for b in range(3))%2
bit=lambda xs:'['+', '.join('bit(%d)'%x for x in xs)+']'
out=['# Written by given.py. A case: a table on three given things p, q, r (each two other or silent, 8 tables), and two things c, d with at most one step of making under them (12 things). %d cases.'%len(cases),
'# Asked: is c other to d? Kept: which two things are asked for (c and d by their number, 4 bits each), and the three links.',
'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}']
names=[]
for k in range(4): names.append('c%d'%k); out.append('read c%d = %s'%(k,bit([c[1]>>k&1 for c in cases])))
for k in range(4): names.append('d%d'%k); out.append('read d%d = %s'%(k,bit([c[2]>>k&1 for c in cases])))
for k,n in enumerate(['pq','qr','pr']): out.append('read %s = %s'%(n,bit([c[0]>>k&1 for c in cases])))
out.append('read any_link = %s'%bit([int(c[0]>0) for c in cases]))
out.append('read is_other = %s'%bit([B(c[0],kinds[c[1]],kinds[c[2]]) for c in cases]))
both=', '.join(names)
out+=['# the rules and the making alone do not tell','refute covers([%s], is_other)'%both,
'# with the three links given, all is told','prove covers([%s, pq, qr, pr], is_other)'%both,
'# leave any one link out, and it is not','refute covers([%s, qr, pr], is_other)'%both,'refute covers([%s, pq, pr], is_other)'%both,'refute covers([%s, pq, qr], is_other)'%both,
'# no link given: silence. Some link given: not settled by that alone']
first=0 if cases[0][0]==0 else 1
assert cases[0][0]==0
out+=['prove force([any_link], 0, is_other, 0)','prove force([any_link], 1, is_other, "free")']
open('given.obl','w').write('\n'.join(out)+'\n'); print(len(cases))
