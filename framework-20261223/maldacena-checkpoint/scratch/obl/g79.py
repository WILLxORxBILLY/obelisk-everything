"""Writes the .obl text for the two results. It decides nothing: obelisk-lang does."""
import itertools,os,sys
OUT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'files'); os.makedirs(OUT,exist_ok=True)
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
# ---- 79a: one pair, two items; every two lists (x,y),(u,v): same table exactly when shared turns carry one to the other
cs=list(itertools.product((0,1),repeat=8)); f=F("79a_same_table_same_turns",256,"""# Step 79 on one other pair. Eight words only. Register: F8 (comparison), F15 (the test), F18 (the turn).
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
# ---- 79b: two pairs, one item: any nonzero to any other by at most two turns
cs=list(itertools.product((0,1),repeat=8)); f=F("79b_two_turns_are_enough",256,"""# Step 79 (and 22) on two other pairs, one item. Each case is two items x and u with four bits each.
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
# ---- 80a: one pair, two given items, any z: unmoved by every turn that leaves x and y alone <=> a sum of them
cs=list(itertools.product((0,1),repeat=6)); f=F("80a_made_is_a_sum",64,"""# Step 80 on one other pair. Each case is two given items x, y and one more item z.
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
# ---- 80b: two pairs, one given item
cs=list(itertools.product((0,1),repeat=8)); f=F("80b_one_given_item",256,"""# Step 80 on two other pairs, one given item t and one more item z. Steps 46 and 48 are this case.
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
# ---- 80c: what two others leave
cs=list(itertools.product((0,1),repeat=6)); f=F("80c_pair_leaves_its_sum",64,"""# Step 80, two items that are other, neither first. The turn by u + v exchanges u and v.
# So what they leave must be left alone by that turn. Claim: then it is nothing or u + v.""")
f.data("one",[1]*64)
for i,z in enumerate(["u1","u2","v1","v2","z1","z2"]): f.data(z,[c[i] for c in cs])
f.r("b_uv",B("u","v")); f.r("s1","other(u1, v1)"); f.r("s2","other(u2, v2)")
f.r("b_us","other(change(u1, s2), change(u2, s1))")
f.r("swapped",f.AND([eq("other(u1, change(b_us, s1))","v1"),eq("other(u2, change(b_us, s2))","v2")])); f.prove("force(b_uv, 1, swapped, 1)")
f.r("b_zs","other(change(z1, s2), change(z2, s1))"); f.r("is_nothing",f.AND(["other(one, z1)","other(one, z2)"])); f.r("is_sum",f.AND([eq("z1","s1"),eq("z2","s2")]))
f.r("made","other(other(is_nothing, is_sum), change(is_nothing, is_sum))"); f.r("even_handed","change(b_uv, other(one, b_zs))"); f.r("one_sided","change(b_uv, b_zs)")
f.prove("force(even_handed, 1, made, 1)"); f.prove("force(one_sided, 1, made, 0)"); f.prove('force(even_handed, 1, is_sum, "free")'); f.save()
# ---- 80d: all at once
cs=list(itertools.product((0,1),repeat=7)); f=F("80d_all_at_once",128,"""# Under steps 46 to 48: every item other to x adds itself to x at the same moment. One pair, items a, b, a + b.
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
