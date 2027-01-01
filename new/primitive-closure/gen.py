"""Writes the native files. The comparison tables of Square8 and Square6 are the peer's own (native/source, Origin 2bc940763, new/relational-origin/next/Actual8.obl and Actual6.obl), copied as they are."""
import re
from pathlib import Path
from itertools import product
H=Path(__file__).resolve().parent/'native'
row=lambda b:'['+', '.join('bit(%d)'%x for x in b)+']'
def put(n,L): (H/n).write_text('\n'.join(L)+'\n')
# 1. One encounter, both orders
put('Encounter.obl',['# One x and one y, other. Both orders of the one act: the same meaning, opposite signed words. Words 0 and 2 are the first way round, 1 and 3 the second; 2 and 3 are made with y.',
'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}',
'xy = produce(x, y)','yx = produce(y, x)','same = other(xy, yx)','read nothing = [bit(0), bit(0)]','read left_over = same',
'# what is told: the two mean the same','prove force([nothing], 0, left_over, 0)',
'word X = word("X")','word Z = word("Z")','word P = enact(X, Z)','word Q = enact(Z, X)','word P2 = enact(P, Z)','word Q2 = enact(Q, Z)',
's0 = enact(P, "sign")','s1 = enact(Q, "sign")','s2 = enact(P2, "sign")','s3 = enact(Q2, "sign")',
'read sign = [s0, s1, s2, s3]','read meaning = [0, 0, 1, 1]','read first = [0, 1, 0, 1]','read done = [1, 1, 1, 1]',
'# the meaning does not say the sign, and that something was done does not either','refute covers([meaning], sign)','prove force([meaning], 0, sign, "free")','prove force([meaning], 1, sign, "free")','prove force([done], 0, sign, "free")',
'# who was first does','prove covers([meaning, first], sign)',
'# the two ways round are opposite, here and after one more act','o1 = other(s0, s1)','o2 = other(s2, s3)','read opposite = [o1, o2, o1, o2]','prove force([done], 0, opposite, 1)'])
# 1b. Two acts on one thing, both orders
put('Orders.obl',['# Two acts on one x, in both orders. a and v are silent to each other; u is other to a. x is other to all three. `produce` is the making of two others: nothing if the two are silent.',
'model Orders {','  port [x, a, v, u]','  compare = [[0, 1, 1, 1], [1, 0, 0, 1], [1, 0, 0, 0], [1, 1, 0, 0]]','}','read nothing = [bit(0), bit(0), bit(0), bit(0)]',
'# a and v: both orders can be done, and both mean the same','av = produce(produce(x, a), v)','va = produce(produce(x, v), a)','g1 = other(av, va)','read both_same = g1','read there = av','prove force([nothing], 0, both_same, 0)','prove force([nothing], 0, there, "free")',
'# what stands between is not the same: comparing tells which act came first','g2 = other(produce(x, a), produce(x, v))','read between = g2','prove force([nothing], 0, between, "free")',
'# a and u, other to each other: after the one the other can not act. Both orders give nothing','au = produce(produce(x, a), u)','ua = produce(produce(x, u), a)','read first_a = au','read first_u = ua','prove force([nothing], 0, first_a, 0)','prove force([nothing], 0, first_u, 0)',
'# the words: silent actors leave no minus between the two orders, other actors would leave one','word X = word("XX")','word A = word("ZI")','word V = word("IZ")','word U = word("XI", "ZI")',
'c1 = other(enact(enact(X, A), "sign"), enact(enact(A, X), "sign"))','c2 = other(enact(enact(X, V), "sign"), enact(enact(V, X), "sign"))','c3 = other(enact(enact(A, V), "sign"), enact(enact(V, A), "sign"))','c4 = other(enact(enact(X, U), "sign"), enact(enact(U, X), "sign"))','c5 = other(enact(enact(A, U), "sign"), enact(enact(U, A), "sign"))','read words_like_ports = [c1, c2, c3, c4]','read wanted = [1, 1, 0, 1]','w = other(c5, 1)','read off = [other(c1, 1), other(c2, 1), c3, other(c4, 1)]','read off5 = [w, w, w, w]','prove force([nothing], 0, off, 0)','prove force([nothing], 0, off5, 0)',
'm1 = other(enact(enact(X, A, V), "sign"), enact(enact(X, V, A), "sign"))','m2 = other(enact(enact(X, A, U), "sign"), enact(enact(X, U, A), "sign"))','read minus_av = [m1, m1, m1, m1]','read minus_au = [m2, m2, m2, m2]','prove force([nothing], 0, minus_av, 0)','prove force([nothing], 0, minus_au, 1)'])
# 1c. Three acts on one thing (found by the Pusey session, step 282; written again here)
put('Three.obl',['# Three acts on one x. a, b, c are other to each other. x is other to a and c, and silent to b. `produce` is the making of two others: nothing if the two are silent, and nothing from nothing.',
'model Three {','  port [x, a, b, c]','  compare = [[0, 1, 0, 1], [1, 0, 1, 1], [0, 1, 0, 1], [1, 1, 1, 0]]','}','read nothing = [bit(0), bit(0), bit(0), bit(0)]',
'# both orders can be done to the end, and both mean the same','abc = produce(produce(produce(x, a), b), c)','cba = produce(produce(produce(x, c), b), a)','g1 = other(abc, cba)','read both_same = g1','read first_way = abc','read other_way = cba','prove force([nothing], 0, both_same, 0)','prove force([nothing], 0, first_way, "free")','prove force([nothing], 0, other_way, "free")',
'# b can not begin, and a can not follow c at once: these orders give nothing','bac = produce(produce(produce(x, b), a), c)','acb = produce(produce(produce(x, a), c), b)','read b_first = bac','read a_then_c = acb','prove force([nothing], 0, b_first, 0)','prove force([nothing], 0, a_then_c, 0)',
'# the words stand to each other as the ports do','word X = word("XI", "ZI", "IX")','word A = word("XI")','word M = word("XI", "ZI")','word C = word("ZI")',
'c1 = other(enact(enact(X, A), "sign"), enact(enact(A, X), "sign"))','c2 = other(enact(enact(X, M), "sign"), enact(enact(M, X), "sign"))','c3 = other(enact(enact(X, C), "sign"), enact(enact(C, X), "sign"))','c4 = other(enact(enact(A, M), "sign"), enact(enact(M, A), "sign"))','c5 = other(enact(enact(M, C), "sign"), enact(enact(C, M), "sign"))','c6 = other(enact(enact(A, C), "sign"), enact(enact(C, A), "sign"))','read off = [other(c1, 1), c2, other(c3, 1), other(c4, 1)]','read off2 = [other(c5, 1), other(c6, 1), other(c5, 1), other(c6, 1)]','prove force([nothing], 0, off, 0)','prove force([nothing], 0, off2, 0)',
'# and the two words are opposite. x comes first in both, so it is left out: the language takes three words in one act','m = other(enact(enact(A, M, C), "sign"), enact(enact(C, M, A), "sign"))','read minus = [m, m, m, m]','prove force([nothing], 0, minus, 1)'])
# 2. All sixteen cross patterns of two pairs x, y and z, w
L=['# Two pairs, x - y and z - w, in all sixteen patterns of the four cross comparisons (columns: 0000, 0001, ..., 1111 for xz, xw, yz, yw).','# Words on four cells: one X on each new cell, and Z on just those earlier cells whose word it is other to.','model Cross {','  case ['+', '.join('p'+''.join(map(str,m)) for m in product((0,1),repeat=4))+']','}']
cols={k:[] for k in ('xz','xw','yz','yw','joint','inside1','inside2')}
for k,(a,b,c,d) in enumerate(product((0,1),repeat=4)):
    G=[[0,1,a,b],[1,0,c,d],[a,c,0,1],[b,d,1,0]]
    w=[''.join('Z' if j<i and G[j][i] else 'X' if j==i else 'I' for j in range(4)) for i in range(4)]
    n='xyzw'
    for i in range(4): L.append('word %s%d = word("%s")'%(n[i],k,w[i]))
    L+=['word p%d = enact(x%d, y%d)'%(k,k,k),'word q%d = enact(z%d, w%d)'%(k,k,k)]
    def cmp(u,v,t): L.append('%s%d = other(enact(enact(%s%d, %s%d), "sign"), enact(enact(%s%d, %s%d), "sign"))'%(t,k,u,k,v,k,v,k,u,k))
    for u,v,t in (('x','z','xz'),('x','w','xw'),('y','z','yz'),('y','w','yw'),('p','q','joint'),('x','y','inside1'),('z','w','inside2')): cmp(u,v,t); cols[t].append('%s%d'%(t,k))
for t,c in cols.items(): L.append('read r_%s = [%s]'%(t,', '.join(c)))
pat=list(product((0,1),repeat=4))
L+=['read given_xz = '+row([m[0] for m in pat]),'read given_xw = '+row([m[1] for m in pat]),'read given_yz = '+row([m[2] for m in pat]),'read given_yw = '+row([m[3] for m in pat]),
'read all_other = '+row([int(all(m)) for m in pat]),'read alike = '+row([int(len(set(m))==1) for m in pat]),'read any = '+row([0]*16)]
L+=['# the words do what the pattern says, and each pair is other inside']+['e_%s = other(r_%s, given_%s)\nread off_%s = e_%s\nprove force([any], 0, off_%s, 0)'%((t,)*6) for t in ('xz','xw','yz','yw')]+['prove force([any], 0, r_inside1, 1)','prove force([any], 0, r_inside2, 1)']
L+=['# r_joint: is what x and y make other to what z and w make? It is the sum of the four.','sum = other(other(r_xz, r_xw), other(r_yz, r_yw))','gap = other(sum, r_joint)','read off = gap','prove force([any], 0, off, 0)','prove covers([r_xz, r_xw, r_yz, r_yw], r_joint)',
'# where the four are alike, what the pairs make is silent: no act between them. So also where all four are other, the one pattern with a common minus','prove force([alike], 0, r_joint, 0)','prove force([all_other], 1, r_joint, 0)',
'# elsewhere it is open, and what the pairs make does not tell the pattern with the minus','prove force([alike], 1, r_joint, "free")','refute covers([r_joint], all_other)','prove force([r_joint], 0, all_other, "free")','prove force([r_joint], 1, all_other, 0)']
put('Cross.obl',L)
# 3. Origin's squares, from the real tables
def square(n,x,a,v,lap,first,second,gate):
    t=(H/'source'/('Actual%d.obl'%n)).read_text(); ports=re.search(r'port \[([^\]]*)\]',t).group(1).split(','); cmpr=re.search(r'compare = (\[\[.*?\]\])',t).group(1)
    one=lambda p: row([int(q==p) for q in ports]); N=len(ports)
    L=['# The square of Origin 59 and 62 on rank %d, from the real table (source/Actual%d.obl). left = %d, aux = 3; the actors are %d and %d. Targets %s.'%(n,n,x,a,v,', '.join(map(str,lap))),
    'model Square {','  port ['+', '.join(ports)+']','  compare = '+cmpr,'}','read nothing = '+row([0]*N),'read at_3 = '+one('aux'),
    '# the one order and the other','ka = turn(v%d, left)'%a,'end_a = turn(v%d, ka)'%v,'kb = turn(v%d, left)'%v,'end_b = turn(v%d, kb)'%a,
    'gap = other(end_a, end_b)','read ends_differ = gap','prove force([nothing], 0, ends_differ, 0)',
    '# the two actors are silent to each other. So both orders can be done, and the native words have no minus between them (Audit47.two_orders_no_minus)','still = other(turn(v%d, v%d), v%d)'%(a,v,v),'read actors_silent = still','prove force([nothing], 0, actors_silent, 0)',
    '# each act moves what it acts on','m1 = other(ka, left)','m2 = other(kb, left)','read moved1 = m1','read moved2 = m2','prove force([nothing], 0, moved1, "free")','prove force([nothing], 0, moved2, "free")',
    '# what the handoff holds, the displaced value, is not the same after the two orders','gap2 = other(ka, kb)','read held_differ = gap2','prove force([nothing], 0, held_differ, "free")',
    '# the gate: does 3 tell the two actors apart? and how does 3 read the displaced value after each order?','both = other(v%d, v%d)'%(a,v),'read gate = both','read held1 = ka','read held2 = kb',
    'prove force([at_3], 1, gate, %d)'%gate,'prove force([at_3], 1, held1, %d)'%first,'prove force([at_3], 1, held2, %d)'%second,
    '# a whole lap: both held values are back, as if nothing had been done','l1 = turn(v%d, turn(v%d, turn(v%d, turn(v%d, left))))'%(v,a,v,a),'l2 = turn(v%d, turn(v%d, turn(v%d, turn(v%d, ka))))'%(a,v,a,v),'b1 = other(l1, left)','b2 = other(l2, ka)','read lap_left = b1','read lap_live = b2','prove force([nothing], 0, lap_left, 0)','prove force([nothing], 0, lap_live, 0)']
    put('Square%d.obl'%n,L)
square(8,7,32,64,(7,39,103,71,7),0,1,1); square(6,7,32,16,(7,39,55,23,7),1,1,0)
# 4. Recombined: which (sector, left-over) can be found at all
cases=[]
for keep in (0,1):
    for s in (0,1):
        r=(0,1) if keep else (0,0)
        for c in (0,1):
            for z in (0,1):
                amp=(1 if z==r[0] else 0)+(-1 if s else 1)*(-1 if c else 1)*(1 if z==r[1] else 0)
                if amp: cases.append((keep,s,c,z))
put('Recombine.obl',['# Two orders of the same two acts, routed in two sectors and recombined. told: is what is left over different after the two orders? minus: is the one word minus the other? sector: where it is found; over: with what left-over. Only what can be found at all is listed (the exact sums are not 0).',
'model Recombine {','  case ['+', '.join('k%d_s%d_c%d_z%d'%c for c in cases)+']','}']+['read %s = %s'%(n,row([c[i] for c in cases])) for i,n in enumerate(('told','minus','sector','over'))]+
['# nothing left that differs: the sector says the sign','prove force([told, sector], 0, minus, 0)','prove force([told, sector], 1, minus, 1)','# something left that differs: neither the sector, nor the sector with the left-over, says it','prove force([told, sector], 2, minus, "free")','prove force([told, sector], 3, minus, "free")','refute covers([told, sector, over], minus)'])
