"""Writes the .obl files for steps 75 and 77 (chain-obl) and for the Maldacena session's recovery and area results (checks/obl).
Agent-written, Dec 26, 2026. It decides nothing: obelisk-lang does. Usage: python3 gen_75_77.py OUTDIR"""
import itertools,os,sys
OUT=sys.argv[1]; os.makedirs(OUT,exist_ok=True)
col=lambda v:"["+", ".join(str(int(x)) for x in v)+"]"
class F:
    def __init__(s,name,n,head): s.n=n; s.k=0; s.name=name; s.L=[l for l in head.strip().split("\n")]+[f"model {name.split('_',1)[1].title().replace('_','')} {{ case {n} }}"]
    def c(s,t): s.L.append("# "+t)
    def data(s,nm,v): s.L.append(f"read {nm} = {col(v)}"); return nm
    def r(s,nm,e): s.L.append(f"read {nm} = {e}"); return nm
    def t(s,e): s.k+=1; return s.r(f"t{s.k}",e)
    def xor(s,*a):
        a=list(a); x=a[0]
        for y in a[1:]: x=f"other({x}, {y})"
        return x
    def AND(s,a): 
        x=a[0]
        for y in a[1:]: x=f"change({x}, {y})"
        return x
    def OR(s,a):
        x=a[0]
        for y in a[1:]: x=s.t(f"other(other({x}, {y}), change({x}, {y}))")
        return x
    def prove(s,e): s.L.append("prove "+e)
    def refute(s,e): s.L.append("refute "+e)
    def save(s): open(f"{OUT}/{s.name}.obl","w").write("\n".join(s.L)+"\n")
# ---- 75a: one pair, two items; every two lists (x,y),(u,v): same table exactly when shared turns carry one to the other
cs=list(itertools.product((0,1),repeat=8)); f=F("75a_same_table_same_turns",256,"""# Step 75 on one other pair. Eight words only. Register: F8 (comparison), F15 (the test), F18 (the turn).
# Each case is two lists of two items, (x, y) and (u, v). Items are labels: x = x1 a + x2 b, and so on.
# Claim: the two lists have the same table exactly when some shared list of turns carries (x, y) to (u, v).""")
nm=["x1","x2","y1","y2","u1","u2","v1","v2"]
f.data("one",[1]*256)
for i,z in enumerate(nm): f.data(z,[c[i] for c in cs])
f.c("the comparison of the two items in each list, and which of x, y, x + y are nothing")
def B(p,q): return f"other(change({p}1, {q}2), change({p}2, {q}1))"
f.r("b_xy",B("x","y")); f.r("b_uv",B("u","v"))
def nil(nm_,p,q): return f.r(nm_,f"change(other(one, {p}), other(one, {q}))")
for a,b in(("x","y"),("u","v")):
    nil(f"nil_{a}",a+"1",a+"2"); nil(f"nil_{b}",b+"1",b+"2"); nil(f"nil_{a}{b}",f"other({a}1, {b}1)",f"other({a}2, {b}2)")
eq=lambda p,q:f"other(one, other({p}, {q}))"
f.r("same_table",f.AND([eq("b_xy","b_uv"),eq("nil_x","nil_u"),eq("nil_y","nil_v"),eq("nil_xy","nil_uv")]))
f.c("the six results of turning by a, b and a + b: turn(a,x) = x + B(a,x) a changes x1 by x2, and so on")
G={"nothing":lambda p:(p+"1",p+"2"),"a":lambda p:(f"other({p}1, {p}2)",p+"2"),"b":lambda p:(p+"1",f"other({p}1, {p}2)"),"ab":lambda p:(p+"2",p+"1"),
   "b_then_a":lambda p:(p+"2",f"other({p}1, {p}2)"),"a_then_b":lambda p:(f"other({p}1, {p}2)",p+"1")}
hits=[]
for g,h in G.items():
    X=h("x");Y=h("y"); hits.append(f.r("by_"+g,f.AND([eq(X[0],"u1"),eq(X[1],"u2"),eq(Y[0],"v1"),eq(Y[1],"v2")])))
f.r("carried",f.OR(hits))
f.prove("force(same_table, 1, carried, 1)"); f.prove("force(same_table, 0, carried, 0)")
f.c("so a question that shared turns leave alone is read from the table; one they do not leave alone is not")
f.prove("covers(same_table, carried)")
f.c("each part of the table is needed: drop one and the claim fails")
f.r("no_b",f.AND([eq("nil_x","nil_u"),eq("nil_y","nil_v"),eq("nil_xy","nil_uv")])); f.r("no_sum",f.AND([eq("b_xy","b_uv"),eq("nil_x","nil_u"),eq("nil_y","nil_v")]))
f.r("b_alone",eq("b_xy","b_uv")); f.prove('force(b_alone, 1, carried, "free")')
f.prove('force(no_b, 1, carried, 1)')
f.save()
# ---- 75b: two pairs, one item: any nonzero to any other by at most two turns
cs=list(itertools.product((0,1),repeat=8)); f=F("75b_two_turns_are_enough",256,"""# Step 75 (and 22) on two other pairs, one item. Each case is two items x and u with four bits each.
# One turn carries x to u exactly when they are other (the actor is x + u). Two turns go through some z other to both.""")
f.data("one",[1]*256)
for i in range(4): f.data(f"x{i+1}",[c[i] for c in cs])
for i in range(4): f.data(f"u{i+1}",[c[4+i] for c in cs])
f.r("b_xu","other(other(change(x1, u2), change(x2, u1)), other(change(x3, u4), change(x4, u3)))")
f.r("nil_x",f.AND([f"other(one, x{i})" for i in(1,2,3,4)])); f.r("nil_u",f.AND([f"other(one, u{i})" for i in(1,2,3,4)]))
f.r("same_item",f.AND([eq(f"x{i}",f"u{i}") for i in(1,2,3,4)]))
f.c("B(x, z) for each of the fifteen z is a sum of bits of x")
W=[]
for z in itertools.product((0,1),repeat=4):
    if not any(z): continue
    J=[1,0,3,2]; tag="".join(map(str,z)); X=f.xor(*[f"x{J[i]+1}" for i in range(4) if z[i]]); U=f.xor(*[f"u{J[i]+1}" for i in range(4) if z[i]]); W.append(f.r("via_"+tag,f"change({X}, {U})"))
f.r("two_turns",f.OR(W)); f.r("carried","other(other(same_item, two_turns), change(same_item, two_turns))")
f.r("same_table",eq("nil_x","nil_u")); f.prove("force(same_table, 1, carried, 1)")
f.r("both_something","change(other(one, nil_x), other(one, nil_u))"); f.prove("force(both_something, 1, two_turns, 1)")
f.c("one turn is not always enough"); f.r("one_turn","other(other(same_item, b_xu), change(same_item, b_xu))"); f.prove('force(both_something, 1, one_turn, "free")'); f.save()
# ---- 77a: one pair, two given items, any z: unmoved by every turn that leaves x and y alone <=> a sum of them
cs=list(itertools.product((0,1),repeat=6)); f=F("77a_made_is_a_sum",64,"""# Step 77 on one other pair. Each case is two given items x, y and one more item z.
# If something is made from x and y without choosing, every turn that leaves x and y alone must leave it alone.
# Claim: z passes that test exactly when z is nothing, x, y or x + y.""")
f.data("one",[1]*64)
for i,z in enumerate(["x1","x2","y1","y2","z1","z2"]): f.data(z,[c[i] for c in cs])
br=[]
for a,rd in(("a",lambda p:p+"2"),("b",lambda p:p+"1"),("ab",lambda p:f"other({p}1, {p}2)")):
    f.r(f"leaves_given_{a}",f.AND([f"other(one, {rd('x')})",f"other(one, {rd('y')})"])); br.append(f.r(f"told_apart_{a}",f"change(leaves_given_{a}, {rd('z')})"))
f.r("moved",f.OR(br))
sm=[f.r("is_nothing",f.AND(["other(one, z1)","other(one, z2)"])),f.r("is_x",f.AND([eq("z1","x1"),eq("z2","x2")])),f.r("is_y",f.AND([eq("z1","y1"),eq("z2","y2")])),f.r("is_sum",f.AND([eq("z1","other(x1, y1)"),eq("z2","other(x2, y2)")]))]
f.r("a_sum",f.OR(sm)); f.prove("force(moved, 0, a_sum, 1)"); f.prove("force(moved, 1, a_sum, 0)"); f.save()
# ---- 77b: two pairs, one given item
cs=list(itertools.product((0,1),repeat=8)); f=F("77b_one_given_item",256,"""# Step 77 on two other pairs, one given item t and one more item z. Steps 46 and 48 are this case.
# Claim: z is left alone by every turn that leaves t alone exactly when z is nothing or t. So nothing made from t alone is other to t.""")
f.data("one",[1]*256)
for i in range(4): f.data(f"t_{i+1}",[c[i] for c in cs])
for i in range(4): f.data(f"z{i+1}",[c[4+i] for c in cs])
br=[]; J=[1,0,3,2]
for e in itertools.product((0,1),repeat=4):
    if not any(e): continue
    tg="".join(map(str,e)); br.append(f.r("tells_"+tg,f"change(other(one, {f.xor(*[f't_{J[i]+1}' for i in range(4) if e[i]])}), {f.xor(*[f'z{J[i]+1}' for i in range(4) if e[i]])})"))
f.r("moved",f.OR(br)); f.r("is_nothing",f.AND([f"other(one, z{i})" for i in(1,2,3,4)])); f.r("is_t",f.AND([eq(f"z{i}",f"t_{i}") for i in(1,2,3,4)]))
f.r("a_sum","other(other(is_nothing, is_t), change(is_nothing, is_t))"); f.prove("force(moved, 0, a_sum, 1)"); f.prove("force(moved, 1, a_sum, 0)")
f.r("b_zt","other(other(change(z1, t_2), change(z2, t_1)), other(change(z3, t_4), change(z4, t_3)))"); f.prove("force(moved, 0, b_zt, 0)"); f.save()
# ---- 77c: what two others leave
cs=list(itertools.product((0,1),repeat=6)); f=F("77c_pair_leaves_its_sum",64,"""# Step 77, two items that are other, neither first. The turn by u + v exchanges u and v.
# So what they leave must be left alone by that turn. Claim: then it is nothing or u + v.""")
f.data("one",[1]*64)
for i,z in enumerate(["u1","u2","v1","v2","z1","z2"]): f.data(z,[c[i] for c in cs])
f.r("b_uv",B("u","v")); f.r("s1","other(u1, v1)"); f.r("s2","other(u2, v2)")
f.r("b_us","other(change(u1, s2), change(u2, s1))")
f.r("swapped",f.AND([eq("other(u1, change(b_us, s1))","v1"),eq("other(u2, change(b_us, s2))","v2")])); f.prove("force(b_uv, 1, swapped, 1)")
f.r("b_zs","other(change(z1, s2), change(z2, s1))"); f.r("is_nothing",f.AND(["other(one, z1)","other(one, z2)"])); f.r("is_sum",f.AND([eq("z1","s1"),eq("z2","s2")]))
f.r("made","other(other(is_nothing, is_sum), change(is_nothing, is_sum))"); f.r("even_handed","change(b_uv, other(one, b_zs))"); f.r("one_sided","change(b_uv, b_zs)")
f.prove("force(even_handed, 1, made, 1)"); f.prove("force(one_sided, 1, made, 0)"); f.prove('force(even_handed, 1, is_sum, "free")'); f.save()
# ---- 77d: all at once
cs=list(itertools.product((0,1),repeat=7)); f=F("77d_all_at_once",128,"""# Under steps 46 to 48: every item other to x adds itself to x at the same moment. One pair, items a, b, a + b.
# p, q, r say which of the three counts are odd. Each case also has two items x and y.
# Claim: two different items never become one exactly when at most one count is odd.""")
f.data("one",[1]*128)
for i,z in enumerate(["p","q","r","x1","x2","y1","y2"]): f.data(z,[c[i] for c in cs])
for z in "xy":
    f.r(f"b_{z}_ab",f"other({z}1, {z}2)")
    f.r(f"new_{z}1",f"other({z}1, other(change(p, {z}2), change(r, b_{z}_ab)))"); f.r(f"new_{z}2",f"other({z}2, other(change(q, {z}1), change(r, b_{z}_ab)))")
f.r("differ",f"other(one, {f.AND([eq('x1','y1'),eq('x2','y2')])})"); f.r("become_one",f"change(differ, {f.AND([eq('new_x1','new_y1'),eq('new_x2','new_y2')])})")
f.r("two_odd","other(other(change(p, q), change(p, r)), change(q, r))"); f.prove("force(two_odd, 0, become_one, 0)"); f.prove('force(two_odd, 1, become_one, "free")')
f.c("the start of step 58: one a, one b, no a + b. Then a and b become one")
f.r("start",f.AND(["p","q","other(one, r)","x1","other(one, x2)","other(one, y1)","y2"])); f.prove("force(start, 1, become_one, 1)"); f.save()
# ---- one after the other, and the earlier results
# ---- 77e: one after the other, from one a and one b
f=F("77e_one_after_the_other",2,"""# Under steps 46 to 48 and 69. One a and one b. Each acts on the other once, one after the other, and rewrites it.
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
for lost,nm,mode in((2,"20a_five_cells_three_kept","prove"),(3,"20b_five_cells_two_kept","refute")):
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
cs=list(itertools.product((0,1),repeat=4)); f=F("20c_four_cells_two_kept",16,"""# The four-cell code: checks XXXX and ZZZZ. Cells 3 and 4 are lost, cells 1 and 2 are kept.
# Claim: the questions X3X4 and Z3Z4 are recovered from cells 1 and 2. The questions X2X3 and Z2Z3 are not.
# So each side of a cut can hold the same two answers, and those two questions are silent to each other.""")
for i,z in enumerate(["p3x","p3z","p4x","p4z"]): f.data(z,[c[i] for c in cs])
f.r("c_x","other(p3z, p4z)"); f.r("c_z","other(p3x, p4x)")
f.prove("covers([c_x, c_z], other(p3z, p4z))"); f.prove("covers([c_x, c_z], other(p3x, p4x))"); f.refute("covers([c_x, c_z], p3z)"); f.refute("covers([c_x, c_z], p3x)"); f.save()
# ---- loop rule on four vertices, all joined
E=list(itertools.combinations(range(4),2)); cs=list(itertools.product((0,1),repeat=6)); f=F("21a_lines_cross_evenly",64,"""# The loop rule. Four vertices, every two joined by an edge; a line is on an edge or not. 64 cases.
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
cs=list(itertools.product((0,1),repeat=4)); f=F("21b_least_area_is_a_change",16,"""# The one-hub model. Ring edges r1 (vertices 1,2), r2 (2,3), r3 (3,4), r4 (4,1); the loop rule gives the spokes s1..s4.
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
# ---- one premise stripped, and the crossing identity
cs=list(itertools.product((0,1),repeat=8)); f=F("75c_only_charged_items_act",256,"""# Step 75 with one premise stripped: "any item may act". Two other pairs; only items with charge 1 may act (steps 23 and 61).
# The charge is that of step 59's world: ten of the fifteen items have charge 1. Each case is two items x and u.
# Claim: having the same table is then not enough. Having the same table and the same charge is. The least repair is one bit.""")
f.data("one",[1]*256)
for i in range(4): f.data(f"x{i+1}",[c[i] for c in cs])
for i in range(4): f.data(f"u{i+1}",[c[4+i] for c in cs])
for p in "xu": f.r(f"q_{p}",f"other(other(other({p}1, {p}2), change({p}1, {p}2)), change({p}3, {p}4))"); f.r(f"nil_{p}",f.AND([f"other(one, {p}{i})" for i in(1,2,3,4)]))
f.r("b_xu","other(other(change(x1, u2), change(x2, u1)), other(change(x3, u4), change(x4, u3)))"); f.r("same_item",f.AND([eq(f"x{i}",f"u{i}") for i in(1,2,3,4)]))
f.c("one turn: the actor is x + u, and its charge is q(x) + q(u) + B(x, u)"); f.r("one_turn","change(b_xu, other(other(q_x, q_u), b_xu))")
f.c("two turns through z: both actors are charged exactly when x, z and u have the same charge")
J=[1,0,3,2]; W=[]
for z in itertools.product((0,1),repeat=4):
    if not any(z): continue
    tg="".join(map(str,z)); qz=((z[0]|z[1])+z[2]*z[3])%2; same=(lambda p:f"q_{p}" if qz else f"other(one, q_{p})")
    W.append(f.r("via_"+tg,f"change(change({f.xor(*[f'x{J[i]+1}' for i in range(4) if z[i]])}, {f.xor(*[f'u{J[i]+1}' for i in range(4) if z[i]])}), change({same('x')}, {same('u')}))"))
f.r("carried",f.OR(["same_item","one_turn"]+W)); f.r("same_table",eq("nil_x","nil_u")); f.r("same_charge",eq("q_x","q_u"))
f.prove('force(same_table, 1, carried, "free")'); f.r("same_both","change(same_table, same_charge)"); f.prove("force(same_both, 1, carried, 1)"); f.prove("force(same_charge, 0, carried, 0)")
f.refute("covers(same_table, carried)"); f.prove("covers([same_table, same_charge], carried)"); f.save()
# crossing readings, older words `word` and `enact`
L=["I","X","Z","Y"]; bits={"I":(0,0),"X":(1,0),"Z":(0,1),"Y":(1,1)}; f=F("22_crossing_is_the_other_pairs",16,"""# Uses the older words `word` and `enact`. Three cells. The exchange reading of cells 1, 2 is the pool of the words aa; that of cells 1, 3 is the pool of bb.
# Each case is one pair (a, b), with a on cells 1 and 2 and b on cells 1 and 3.
# Claim: the two orders of the product differ by a sign exactly when a and b are other. So the two pools fail to be silent by the other pairs only.""")
cs=list(itertools.product(L,repeat=2)); f.data("one",[1]*16)
for i,(k,j) in enumerate(((0,0),(0,1),(1,0),(1,1))): f.data(["a1","a2","b1","b2"][i],[bits[c[k]][j] for c in cs])
sg=[[],[]]
for k,(a,b) in enumerate(cs):
    f.L.append(f'word p{k} = word("{a}{a}I")'); f.L.append(f'word q{k} = word("{b}I{b}")'); f.L.append(f"word pq{k} = enact(p{k}, q{k})"); f.L.append(f"word qp{k} = enact(q{k}, p{k})")
    f.L.append(f'word same{k} = enact(pq{k}, enact(qp{k}, "inv"))'); f.L.append(f's{k} = enact(same{k}, "sign")'); sg[0].append(f"s{k}")
f.r("orders_differ","["+", ".join(sg[0])+"]"); f.r("are_other","other(change(a1, b2), change(a2, b1))"); f.prove("force(one, 1, other(orders_differ, are_other), 0)"); f.prove('force(one, 1, orders_differ, "free")'); f.save()
# ---- step 79: refusing comes after performing (checks/obl)
cs=list(itertools.product((0,1),repeat=6)); f=F("23_refusing_comes_after_performing",64,"""# Step 79. The law noCopy refuses the pair (u, v) when they are other and some item already means u + v. One pair, items u, v, w.
# Claim: it cannot know that without having performed the comparison of u and v, and finding it positive. So it has fired what it refuses.""")
f.data("one",[1]*64)
for i,z in enumerate(["u1","u2","v1","v2","w1","w2"]): f.data(z,[c[i] for c in cs])
for p,q in("uv","uw","vw"): f.r(f"b_{p}{q}",f"other(change({p}1, {q}2), change({p}2, {q}1))")
f.r("refuses",f.AND(["b_uv",eq("w1","other(u1, v1)"),eq("w2","other(u2, v2)")]))
f.c("the three comparisons are enough to know when it refuses, and the whole of what it needs"); f.prove("covers([b_uv, b_uw, b_vw], refuses)")
f.c("before anything is read it cannot tell"); f.data("nothing_read",[0]*64); f.refute("covers(nothing_read, refuses)")
f.c("from silent answers alone it never refuses"); f.r("all_silent",f.AND(["other(one, b_uv)","other(one, b_uw)","other(one, b_vw)"])); f.prove("force(all_silent, 1, refuses, 0)")
f.c("whenever it refuses, all three comparisons are positive, the refused one among them")
for p in("uv","uw","vw"): f.prove(f"force(refuses, 1, b_{p}, 1)")
f.c("it does not help to skip the refused pair: the other two do not say that u and v were never compared, they already say u and v are other")
f.r("found_w","change(b_uw, b_vw)"); f.r("differ",f"other(one, {f.AND([eq('u1','v1'),eq('u2','v2')])})"); f.r("found_and_differ","change(found_w, differ)"); f.prove("force(found_and_differ, 1, b_uv, 1)")
f.save()
# ---- steps 79 and 81: no judgment tells the runs apart (checks/obl)
def same_judgments(name,items,head):
    N=len(items); f=F(name,N,head); Bf=lambda a,b:int(a!=0 and b!=0 and a!=b)
    f.data("one",[1]*N); f.data("nothing_kept",[0]*N); f.data("vs_x",[Bf(1,i) for i in items]); f.data("vs_y",[Bf(2,i) for i in items]); f.r("vs_sum","other(vs_x, vs_y)")
    f.c("the sixteen questions that other, change and the constant can build from the two comparisons"); T=[]
    for c in itertools.product((0,1),repeat=4):
        parts=[p for k,p in zip(c,("one","vs_x","vs_y","change(vs_x, vs_y)")) if k] or ["nothing_kept"]; nm="q"+"".join(map(str,c)); f.r(nm,f.xor(*parts)); T.append((nm,c))
    f.c("each question against each record"); val=lambda c,i:(c[0]+c[1]*Bf(1,i)+c[2]*Bf(2,i)+c[3]*Bf(1,i)*Bf(2,i))%2
    for rn,rec in(("nothing_kept",lambda i:0),("vs_x",lambda i:Bf(1,i)),("vs_y",lambda i:Bf(2,i)),("vs_sum",lambda i:Bf(1,i)^Bf(2,i)),("[vs_x, vs_y]",lambda i:(Bf(1,i),Bf(2,i)))):
        for nm,c in T:
            ok=all(val(c,i)==val(c,j) for i in items for j in items if rec(i)==rec(j)); f.L.append(f"{'prove' if ok else 'refute'} covers({rn}, {nm})")
    f.save()
same_judgments("24a_the_run_that_stops",[1,2,3,3],"""# Steps 79 and 81. From one x and one y, under the law that makes no copy: one x, one y, two items meaning x + y, and then it stops.
# The 80 judgments below are the same text, with the same verdicts, as in 24b, where every comparison is made and the run goes on.""")
same_judgments("24b_the_run_that_goes_on",[1]*5+[2]*5+[3]*2,"""# Steps 58, 79 and 81. From one x and one y, with every comparison made: after two rounds five x, five y, two items meaning x + y.
# The 80 judgments below are the same text, with the same verdicts, as in 24a, where the run stopped at four items.""")
f=F("24c_the_first_step_shows",2,"""# Step 57. Before the first step: one x and one y. "x and y disagree here" is then true of everything present.
# In 24a and 24b, after the first step, it is not. So the first step can be told by a question; later ones can not.""")
f.data("one",[1,1]); f.data("vs_x",[0,1]); f.data("vs_y",[1,0]); f.prove("force(one, 1, other(vs_x, vs_y), 1)"); f.save()
# ---- step 81, several pairs: four things in a row, each other to the next one only (checks/obl)
def row_run(rule,rounds):
    b=lambda n,i:(n>>i)&1
    Bf=lambda x,y:(b(x,0)&b(y,1))^(b(x,1)&b(y,0))^(b(x,2)&b(y,3))^(b(x,3)&b(y,2))
    R=[(m,m) for m in (1,2,5,8)]  # a thing is its construction, so a repeat adds none (step 85); listing repeats too, 25c has 64 entries
    for _ in range(rounds):
        have={d for _,d in R}; R=R+[(u[0]^v[0],(u[1],v[1])) for u in R for v in R if Bf(u[0],v[0]) and rule([m for m,_ in R],u[0],v[0]) and (u[1],v[1]) not in have]
    return [m for m,_ in R],Bf
def row_file(name,rule,head):
    R,Bf=row_run(rule,2); f=F(name,len(R),head); an=dict(zip("abcd",(1,2,5,8))); f.data("nothing_kept",[0]*len(R))
    for k,a in an.items(): f.data("vs_"+k,[Bf(a,m) for m in R])
    f.c("231 judgments: 11 things to keep against 21 questions. The text of the questions is the same in 25a, 25b and 25c")
    qs=[]
    for r in (1,2,3,4):
        for c in itertools.combinations("abcd",r): qs.append((f.xor(*["vs_"+k for k in c]),lambda m,c=c:sum(Bf(an[k],m) for k in c)%2))
    for i,j in itertools.combinations("abcd",2): qs.append((f"change(vs_{i}, vs_{j})",lambda m,i=i,j=j:Bf(an[i],m)&Bf(an[j],m)))
    for K in [()]+[(k,) for k in "abcd"]+list(itertools.combinations("abcd",2)):
        kn="nothing_kept" if not K else ("vs_"+K[0] if len(K)==1 else "["+", ".join("vs_"+k for k in K)+"]")
        for e,q in qs:
            seen={}; ok=all(seen.setdefault(tuple(Bf(an[k],m) for k in K),q(m))==q(m) for m in R)
            (f.prove if ok else f.refute)(f"covers({kn}, {e})")
    f.save()
row_file("25a_row_a_sum_left_out",lambda R,u,v:len(R)<5,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: make comparisons while fewer than five things are present. It names nothing, and it stops after one round.
# a + (b + c) and two more sums of others are left out. 6 of the 231 verdicts differ from 25b and 25c.""")
row_file("25b_row_copies_refused",lambda R,u,v:(u^v) not in R,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: refuse a comparison whose sum is already there (noCopy). After two rounds, 34 things. No sum is left out.
# All 231 verdicts are the same as in 25c, where every comparison is made.""")
row_file("25c_row_all_made",lambda R,u,v:True,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: make every comparison. After two rounds, 58 things. A repeat is one more event and no new thing (step 85); with repeats listed, 64 entries.
# All 231 verdicts are the same as in 25b, where copies are refused.""")
# ---- step 85: a repeat is one more event and no new thing (checks/obl)
cs=list(itertools.product(range(4),repeat=2)); f=F("27_a_repeat_is_an_event",16,"""# Step 85. One x and one y. Each case is a run: x with y was compared n times and y with x was compared m times, n and m from 0 to 3.
# Things: what has been made, each construction once ("an item is a derivation"). Events: one for every time a comparison was made.
# Which comparisons were made settles how many things mean x + y. It does not settle how many events do. How often settles both.""")
for k in (0,1): f.data(f"n{k}",[n>>k&1 for n,m in cs])
for k in (0,1): f.data(f"m{k}",[m>>k&1 for n,m in cs])
f.c("was it made at all: n is not 0, m is not 0")
f.r("made_xy",f.OR(["n0","n1"])); f.r("made_yx",f.OR(["m0","m1"]))
f.c("the number of things that mean x + y, in binary: 0, 1 or 2")
f.r("things0","other(made_xy, made_yx)"); f.r("things1","change(made_xy, made_yx)")
f.c("the number of events that mean x + y, n + m, in binary: 0 to 6")
f.r("events0","other(n0, m0)"); f.r("c0","change(n0, m0)"); f.r("events1","other(other(n1, m1), c0)"); f.r("events2",f.OR(["change(n1, m1)","change(c0, other(n1, m1))"]))
f.c("which comparisons were made settles the things, and none of the event count")
for t in ("things0","things1"): f.prove(f"covers([made_xy, made_yx], {t})")
for t in ("events0","events1","events2"): f.refute(f"covers([made_xy, made_yx], {t})")
f.c("when both were made, the number of things is 2 and the event count is open in every place")
f.r("both","change(made_xy, made_yx)"); f.prove("force(both, 1, things1, 1)"); f.prove("force(both, 1, things0, 0)")
for t in ("events0","events1","events2"): f.prove(f'force(both, 1, {t}, "free")')
f.c("how often, which the trace keeps (F20), settles everything")
for t in ("things0","things1","events0","events1","events2"): f.prove(f"covers([n0, n1, m0, m1], {t})")
f.save()
# ---- step 85: what makes an entry a new thing (checks/obl). perp proves that every case is told apart from every other
X,Z=(1,0,0),(0,1,0); mulw=lambda p,q:(p[0]^q[0],p[1]^q[1],p[2]^q[2]^(p[1]&q[0]))
def entry(nm):
    ids={"x":(0,0,0,0),"y":(0,1,0,0),"[x,y]":(1,0,0,1),"[y,x]":(1,1,0,0),"[[x,y],y]":(1,0,1,1)}  # made or start; left (2 bits); right
    w={"x":X,"y":Z,"[x,y]":mulw(X,Z),"[y,x]":mulw(Z,X),"[[x,y],y]":mulw(mulw(X,Z),Z)}[nm]; return w,ids[nm]
def new_file(name,L,head,J):
    f=F(name,len(L),head); E=[entry(n) for n in L]; f.c("the entries, in the order they were made: "+", ".join(L))
    f.c("comparisons with x and with y (F3)"); f.data("vs_x",[w[1] for w,_ in E]); f.data("vs_y",[w[0] for w,_ in E])
    f.c("the order sign (step 26)"); f.data("sign",[w[2] for w,_ in E])
    f.c("how it was built: a start or made, its left part (two bits), its right part"); 
    for k,n in enumerate(("made","left0","left1","right")): f.data(n,[i[k] for _,i in E])
    f.c("when it was made"); 
    for k in range(3): f.data(f"when{k}",[t>>k&1 for t in range(len(L))])
    C="vs_x, vs_y"; lv={"comparisons":C,"sign too":C+", sign","construction too":C+", sign, made, left0, left1, right","when too":C+", sign, made, left0, left1, right, when0, when1, when2"}
    for k,ok in J: f.c(k+(": every entry is told apart" if ok else ": two entries are hidden twins")); (f.prove if ok else f.refute)(f"perp([{lv[k]}])")
    f.save()
new_file("28a_the_first_time",["x","y","[x,y]"],"""# Step 85. Is [x,y] a new thing, the first time x is compared with y? Yes: the comparisons alone tell it from x and from y.""",[("comparisons",1)])
new_file("28b_the_other_order",["x","y","[x,y]","[y,x]"],"""# Step 85. Is [y,x] a new thing beside [x,y]? Not by comparisons. By the order sign it is, and by construction.""",[("comparisons",0),("sign too",1),("construction too",1)])
new_file("28c_the_same_again",["x","y","[x,y]","[y,x]","[x,y]"],"""# Step 85. The same comparison is made again. Is the second [x,y] a new thing?
# Not by comparisons, not by the sign, not by construction. Only a reading of when it was made tells it from the first.""",[("comparisons",0),("sign too",0),("construction too",0),("when too",1)])
new_file("28d_a_correction",["x","y","[x,y]","[[x,y],y]"],"""# Step 85, invariant 14: "A correction creates a new accountable occurrence." x is changed by y and then changed back.
# The result means x again. It is built in another way, so it is a new thing without any reading of when. A correction is not a repeat.""",[("comparisons",0),("sign too",0),("construction too",1)])
# F21: what every future can still tell. Each case is a history: x with y compared n times, y with x m times, 0 to 3 (3 stands for 3 or more)
cs=list(itertools.product(range(4),repeat=2)); f=F("29_what_the_state_keeps",16,"""# Step 85 and F21: "State = the coarsest record R on traces with R |- Q_h for all futures". One x and one y.
# Each case is a history: x with y was compared n times and y with x was compared m times (0 to 3; 3 stands for 3 or more).
# What is seen: which constructions are present. The futures: do nothing more, compare x with y, compare y with x, or both.""")
f.c("how often, in binary")
for k in (0,1): f.data(f"n{k}",[n>>k&1 for n,m in cs])
for k in (0,1): f.data(f"m{k}",[m>>k&1 for n,m in cs])
f.c("how often after one more")
for k in (0,1): f.data(f"n{k}_next",[min(n+1,3)>>k&1 for n,m in cs])
for k in (0,1): f.data(f"m{k}_next",[min(m+1,3)>>k&1 for n,m in cs])
f.c("what is seen now: is [x,y] there, is [y,x] there; and what is seen after one more of each")
def orr(nm,a,b): return f.r(nm,f"other(other({a}, {b}), change({a}, {b}))")
orr("see_xy","n0","n1"); orr("see_yx","m0","m1"); orr("see_xy_next","n0_next","n1_next"); orr("see_yx_next","m0_next","m1_next")
fut="[see_xy, see_yx, see_xy_next, see_yx_next]"
f.c("which constructions are present settles what every future shows")
for t in ("see_xy","see_yx","see_xy_next","see_yx_next"): f.prove(f"covers([see_xy, see_yx], {t})")
f.c("and it is no more than the futures show, so it is the state")
for t in ("see_xy","see_yx"): f.prove(f"covers({fut}, {t})")
f.c("how often is not in the state: no future shows it")
for t in ("n0","n1","m0","m1"): f.refute(f"covers({fut}, {t})")
f.c("where both are present, how often is open"); f.r("both","change(see_xy, see_yx)")
for t in ("n0","n1","m0","m1"): f.prove(f'force(both, 1, {t}, "free")')
f.c("nor whether it was made more than once"); f.prove('force(see_xy, 1, n1, "free")')
f.save()
# ---- steps 26e, 54 and 89: what counts as a step (checks/obl)
f=F("32_there_and_back",5,"""# Steps 26e and 89. x is changed by y, and then changed back by y. Is the result the same as x?
# By comparisons: yes, now and after every later turn (26e). By how it was built: no (89). F13, O13.1: "In the pure fragment no
# observable distinguishes a from [[a,b],b] except cost and trace." The entries: x, y, [x,y], [y,x], [[x,y],y].""")
M=[1,2,3,3,1]; Bq=lambda a,b:int(a!=0 and b!=0 and a!=b); Tq=lambda a,v:v^a if Bq(a,v) else v
f.c("comparisons with x and with y, now"); f.data("vs_x",[Bq(1,v) for v in M]); f.data("vs_y",[Bq(2,v) for v in M])
f.c("the same two comparisons after a turn by x, by y, by x then y, and by y then x")
seqs=(("x",(1,)),("y",(2,)),("xy",(1,2)),("yx",(2,1)))
for nm,s in seqs:
    N=M
    for a in s: N=[Tq(a,v) for v in N]
    for k,an in ((1,"x"),(2,"y")): f.data(f"vs_{an}_after_{nm}",[Bq(k,v) for v in N])
f.c("how it was built: a start or made, left part (two bits), right part"); 
for nm,v in zip(("made","left0","left1","right"),([0,0,1,1,1],[0,1,0,1,0],[0,0,0,0,1],[0,0,1,0,1])): f.data(nm,v)
f.data("is_back",[0,0,0,0,1])
f.c("what the comparisons say now settles what they say after every turn")
allc=["vs_x","vs_y"]+[f"vs_{an}_after_{nm}" for nm,_ in seqs for an in "xy"]
for c in allc[2:]: f.prove(f"covers([vs_x, vs_y], {c})")
f.c("so no comparison, now or later, tells the thing that came back from x"); f.refute(f"covers([{', '.join(allc)}], is_back)"); f.data("one",[1]*5); f.r("like_x","change(other(one, vs_x), vs_y)"); f.prove('force(like_x, 1, is_back, "free")'); f.refute("perp([vs_x, vs_y])")
f.c("how it was built does"); f.prove("covers([made, left0, left1, right], is_back)"); f.prove("perp([made, left0, left1, right])")
f.save()
cs=list(itertools.product((0,1),repeat=10)); f=F("33_two_readings_five_things",1024,"""# Step 54 and the state. Each case is a way to answer two yes-or-no questions about five things: p1 and q1 are the answers for the first, and so on.
# Whatever the answers are, two of the five things are twins: this is forced. For four things it is not. So by two readings at most
# four things are ever told apart, and a run by two readings has few steps. WhatIsAStep.lean has every number of readings.""")
f.data("one",[1]*1024)
for i in range(5): f.data(f"p{i+1}",[c[2*i] for c in cs]); f.data(f"q{i+1}",[c[2*i+1] for c in cs])
f.c("things i and j get the same two answers")
def tw(i,j): return f.r(f"same{i}{j}",f"change(other(one, other(p{i}, p{j})), other(one, other(q{i}, q{j})))")
P=[tw(i,j) for i,j in itertools.combinations(range(1,6),2)]
f.r("twins_among_five",f.OR(P)); f.r("twins_among_four",f.OR([p for p in P if "5" not in p]))
f.prove("force(one, 1, twins_among_five, 1)"); f.prove('force(one, 1, twins_among_four, "free")'); f.refute("covers(one, twins_among_four)"); f.prove("covers(one, twins_among_five)")
f.save()
# ---- the supplied list: which reading settles which item (checks/obl)
def ladder():
    mulw=lambda p,q:(p[0]^q[0],p[1]^q[1],p[2]^q[2]^(p[1]&q[0])); com=lambda p,q:(p[0]&q[1])^(p[1]&q[0])
    st=[("x",(1,0,0)),("y",(0,1,0))]; runs=[((),st)]; out=[]
    def nm(c): return c if isinstance(c,str) else "["+nm(c[0])+","+nm(c[1])+"]"
    allr=[runs[0]]; layer=runs
    for _ in range(3):
        nxt=[]
        for acts,items in layer:
            uniq={c:w for c,w in items}
            for a,u in uniq.items():
                for b,v in uniq.items():
                    if com(u,v): nxt.append((acts+((a,b),),items+[((a,b),mulw(u,v))]))
        allr+=nxt; layer=nxt
    E=[]
    for acts,items in allr:
        for t,(c,w) in enumerate(items): E.append(dict(c=c,w=w,t=t,often=sum(1 for d,_ in items if d==c)))
    seen={}; U=[]
    for e in E:
        k=(e["c"],e["t"],e["often"])
        if k not in seen: seen[k]=1; U.append(e)
    ids={c:i for i,c in enumerate(dict.fromkeys(e["c"] for e in U))}; bits=lambda n:max(1,(n-1).bit_length()); kb=bits(len(ids))
    acts_n=lambda c:0 if isinstance(c,str) else 1+acts_n(c[0])+acts_n(c[1])
    f=F("34_what_each_reading_settles",len(U),f"""# The supplied list and the view (F21). Every run of up to three comparisons from one x and one y ({len(allr)} runs).
# Each case is a thing in such a run, with when it was made and how often it was made by then ({len(U)} different cases).
# Four levels of reading: comparisons (F3); the order sign too (step 26); how it was built too (F13); when it was made and how often too (F20).
# For each item that a step calls supplied, which level is the first that settles it?""")
    f.c("level 1: comparisons with x and with y"); f.data("vs_x",[e["w"][1] for e in U]); f.data("vs_y",[e["w"][0] for e in U])
    f.c("level 2: the order sign"); f.data("sign",[e["w"][2] for e in U])
    f.c("level 3: how it was built, as a number in binary (one number for each construction)")
    for k in range(kb): f.data(f"built{k}",[ids[e["c"]]>>k&1 for e in U])
    f.c("level 4: when it was made (its place in the run), and how often it was made")
    for k in range(3): f.data(f"when{k}",[e["t"]>>k&1 for e in U])
    f.data("made_again",[int(e["often"]>1) for e in U])
    f.c("the items: is it a trace (step 59: what a second pair needs)"); f.data("is_a_trace",[int(not isinstance(e["c"],str)) for e in U])
    f.c("which of its two makers came first in the pair (26f, 47): does its first maker compare as x does?")
    f.data("first_maker_is_like_x",[0 if isinstance(e["c"],str) else int(dict((c["c"],c["w"]) for c in U)[e["c"][0]][:2]==(1,0)) for e in U])
    f.c("how many comparisons are behind it: is the number odd, is it more than one"); f.data("odd_behind",[acts_n(e["c"])%2 for e in U]); f.data("more_than_one_behind",[int(acts_n(e["c"])>1) for e in U])
    L=[["vs_x","vs_y"]]; L.append(L[0]+["sign"]); L.append(L[1]+[f"built{k}" for k in range(kb)]); L.append(L[2]+["when0","when1","when2","made_again"])
    names=("comparisons","the sign too","how it was built too","when and how often too")
    T=["sign","is_a_trace","first_maker_is_like_x","odd_behind","more_than_one_behind","when0","when1","when2","made_again"]
    val=lambda r,i:next(l for l in f.L if l.startswith(f"read {r} = ")).split("[")[1].rstrip("]").split(", ")[i]
    cols={r:next(l for l in f.L if l.startswith(f"read {r} = ")).split("[")[1].rstrip("]").split(", ") for r in set(sum(L,[])+T)}
    tab={}
    for n,lv in zip(names,L):
        f.c("kept: "+n)
        for t in T:
            s={}; ok=all(s.setdefault(tuple(cols[r][i] for r in lv),cols[t][i])==cols[t][i] for i in range(len(U))); tab[(n,t)]=ok
            (f.prove if ok else f.refute)(f"covers([{', '.join(lv)}], {t})")
    f.save(); return tab,len(allr),len(U),names,T
LAD=ladder()
