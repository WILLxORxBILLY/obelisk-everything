import itertools,sys; sys.path.insert(0,'<scratch>/obl')
from g79 import F,col,OUT
eq=lambda p,q:f"other(one, other({p}, {q}))"
# ---- 80e: one after the other, from one a and one b
f=F("80e_one_after_the_other",2,"""# Under steps 46 to 48 and 69. One a and one b. Each acts on the other once, one after the other, and rewrites it.
# Case 0: a goes first. Case 1: b goes first.
# Claim: both orders leave one other pair of two items, and nothing merges. So the comparisons can not tell which went first,
# and they can not tell that anything happened. Rewriting is not excluded from this start. That a step leaves an item (decision 2) is supplied.""")
f.data("one",[1,1]); f.data("a_first",[1,0]); f.r("b_first","other(one, a_first)")
f.c("a = (1,0), b = (0,1). First act: b gains a, or a gains b")
f.r("a1_1","one"); f.r("a1_2","b_first"); f.r("b1_1","a_first"); f.r("b1_2","one")
f.r("still_other","other(change(a1_1, b1_2), change(a1_2, b1_1))"); f.prove("force(one, 1, still_other, 1)")
f.c("second act: the other one acts back")
f.r("a2_1","other(a1_1, change(a_first, b1_1))"); f.r("a2_2","other(a1_2, change(a_first, b1_2))"); f.r("b2_1","other(b1_1, change(b_first, a1_1))"); f.r("b2_2","other(b1_2, change(b_first, a1_2))")
f.r("pair_after","other(change(a2_1, b2_2), change(a2_2, b2_1))"); f.prove("force(one, 1, pair_after, 1)"); f.refute("covers(pair_after, a_first)")
f.c("the items did change, and a record of which went first tells the two worlds apart"); f.prove("covers([a2_1, a2_2, b2_1, b2_2], a_first)"); f.save()
# ---- recovery = covers. five-cell code
def cmpw(lab,cells,names):   # comparison of a fixed word with an unknown loss on `cells`; names[cell]=(xbit,zbit)
    t=[]
    for c in cells:
        if lab[c] in "XY": t.append(names[c][1])
        if lab[c] in "ZY": t.append(names[c][0])
    return t
def xs(t): 
    if not t: return "nil"
    e=t[0]
    for y in t[1:]: e=f"other({e}, {y})"
    return e
chk=["XZZXI","IXZZX","XIXZZ","ZXIXZ"]; L={"x":"XXXXX","z":"ZZZZZ"}
for lost,nm,mode in((2,"m21a_five_cells_three_kept","prove"),(3,"m21b_five_cells_two_kept","refute")):
    N=4**lost; cs=list(itertools.product((0,1),repeat=2*lost)); f=F(nm,N,f"""# Recovery is covers. Register: F15, F17. The five-cell code: checks XZZXI and its turns round the ring; questions XXXXX and ZZZZZ.
# {lost} cells are lost. Each case is one word that the lost cells could have done. The record: how it compares with the four checks.
# Claim: with {5-lost} cells kept, the question is {'recovered, for every choice of cells' if mode=='prove' else 'not recovered, for any choice of cells'}.""")
    f.data("nil",[0]*N)
    for i in range(lost): f.data(f"p{i+1}x",[c[2*i] for c in cs]); f.data(f"p{i+1}z",[c[2*i+1] for c in cs])
    for S in itertools.combinations(range(5),lost):
        nmz={c:(f"p{i+1}x",f"p{i+1}z") for i,c in enumerate(S)}; tg="".join(str(c+1) for c in S); f.c(f"lost cells {', '.join(str(c+1) for c in S)}")
        for k,w in enumerate(chk): f.r(f"c{k+1}_{tg}",xs(cmpw(w,S,nmz)))
        for q,w in L.items(): f.r(f"q{q}_{tg}",xs(cmpw(w,S,nmz))); f.L.append(f"{mode} covers([{', '.join(f'c{k+1}_{tg}' for k in range(4))}], q{q}_{tg})")
    f.save()
# four-cell code, two kept: half is shared
cs=list(itertools.product((0,1),repeat=4)); f=F("m21c_four_cells_two_kept",16,"""# The four-cell code: checks XXXX and ZZZZ. Cells 3 and 4 are lost, cells 1 and 2 are kept.
# Claim: the questions X3X4 and Z3Z4 are recovered from cells 1 and 2. The questions X2X3 and Z2Z3 are not.
# So each side of a cut can hold the same two answers, and those two questions are silent to each other.""")
for i,z in enumerate(["p3x","p3z","p4x","p4z"]): f.data(z,[c[i] for c in cs])
f.r("c_x","other(p3z, p4z)"); f.r("c_z","other(p3x, p4x)")
f.prove("covers([c_x, c_z], other(p3z, p4z))"); f.prove("covers([c_x, c_z], other(p3x, p4x))"); f.refute("covers([c_x, c_z], p3z)"); f.refute("covers([c_x, c_z], p3x)"); f.save()
# ---- loop rule on four vertices, all joined
E=list(itertools.combinations(range(4),2)); cs=list(itertools.product((0,1),repeat=6)); f=F("m22a_lines_cross_evenly",64,"""# The loop rule. Four vertices, every two joined by an edge; a line is on an edge or not. 64 cases.
# The record: at each vertex, is the number of line ends odd? Claim: the record says whether an odd number of lines crosses any cut.
# So when every vertex is even, every cut is crossed an even number of times.""")
for i,e in enumerate(E): f.data(f"e{e[0]+1}{e[1]+1}",[c[i] for c in cs])
f.data("one",[1]*64)
for v in range(4): f.r(f"odd{v+1}",xs([f"e{e[0]+1}{e[1]+1}" for e in E if v in e]))
f.r("loops",f.AND([f"other(one, odd{v+1})" for v in range(4)]))
for A in [(0,),(1,),(2,),(3,),(0,1),(0,2),(0,3)]:
    tg="".join(str(a+1) for a in A); f.r(f"cross{tg}",xs([f"e{e[0]+1}{e[1]+1}" for e in E if (e[0] in A)!=(e[1] in A)])); f.prove(f"covers([odd1, odd2, odd3, odd4], cross{tg})"); f.prove(f"force(loops, 1, cross{tg}, 0)")
f.save()
# ---- least area is an AND
cs=list(itertools.product((0,1),repeat=4)); f=F("m22b_least_area_is_a_change",16,"""# The one-hub model. Ring edges r1 (vertices 1,2), r2 (2,3), r3 (3,4), r4 (4,1); the loop rule gives the spokes s1..s4.
# Cut {1, 2} from {3, 4}. The hub can be put on either side; the least surface crosses the smaller number of spokes: 0, 1 or 2.
# Side {1, 2} reads r4, r1, r2. Side {3, 4} reads r2, r3, r4.""")
f.data("one",[1]*16)
for i in range(4): f.data(f"r{i+1}",[c[i] for c in cs])
f.r("s1","other(r4, r1)"); f.r("s2","other(r1, r2)"); f.r("s3","other(r2, r3)"); f.r("s4","other(r3, r4)")
f.r("two_here","change(s1, s2)"); f.r("two_there","change(s3, s4)"); f.r("odd_here","other(s1, s2)"); f.r("odd_there","other(s3, s4)")
f.c("the two sides always agree on odd or even"); f.prove("force(one, 1, other(odd_here, odd_there), 0)")
f.r("least_two","change(two_here, two_there)"); f.r("least_one","odd_here")
f.c("both sides can read 'one', and neither side can read 'two'")
f.prove("covers([r4, r1, r2], least_one)"); f.prove("covers([r2, r3, r4], least_one)"); f.refute("covers([r4, r1, r2], least_two)"); f.refute("covers([r2, r3, r4], least_two)")
f.c("with the crossing edges empty it is exactly change(r1, r3): a paid crossing of one private reading from each side")
f.r("empty","change(other(one, r2), other(one, r4))"); f.prove("force(empty, 1, other(least_two, change(r1, r3)), 0)")
f.c("least repair: one more bit, and the parity check of the ring is that bit"); f.r("ring_odd","other(other(r1, r2), other(r3, r4))")
f.prove("covers([r4, r1, r2, ring_odd], least_two)"); f.prove("covers([r2, r3, r4, ring_odd], least_two)")
f.c("the price, in the older words: one change is enough and none is not"); f.prove("build([r1, r3], [change(r1, r3)], 1)"); f.refute("build([r1, r3], [change(r1, r3)], 0)"); f.save()
