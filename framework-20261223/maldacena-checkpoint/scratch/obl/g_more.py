import itertools,sys; sys.path.insert(0,'<scratch>/obl')
from g79 import F,col,OUT
eq=lambda p,q:f"other(one, other({p}, {q}))"
cs=list(itertools.product((0,1),repeat=8)); f=F("79c_only_charged_items_act",256,"""# Step 79 with one premise stripped: "any item may act". Two other pairs; only items with charge 1 may act (steps 23 and 61).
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
L=["I","X","Z","Y"]; bits={"I":(0,0),"X":(1,0),"Z":(0,1),"Y":(1,1)}; f=F("m23_crossing_is_the_other_pairs",16,"""# Uses the older words `word` and `enact`. Three cells. The exchange reading of cells 1, 2 is the pool of the words aa; that of cells 1, 3 is the pool of bb.
# Each case is one pair (a, b), with a on cells 1 and 2 and b on cells 1 and 3.
# Claim: the two orders of the product differ by a sign exactly when a and b are other. So the two pools fail to be silent by the other pairs only.""")
cs=list(itertools.product(L,repeat=2)); f.data("one",[1]*16)
for i,(k,j) in enumerate(((0,0),(0,1),(1,0),(1,1))): f.data(["a1","a2","b1","b2"][i],[bits[c[k]][j] for c in cs])
sg=[[],[]]
for k,(a,b) in enumerate(cs):
    f.L.append(f'word p{k} = word("{a}{a}I")'); f.L.append(f'word q{k} = word("{b}I{b}")'); f.L.append(f"word pq{k} = enact(p{k}, q{k})"); f.L.append(f"word qp{k} = enact(q{k}, p{k})")
    f.L.append(f'word same{k} = enact(pq{k}, enact(qp{k}, "inv"))'); f.L.append(f's{k} = enact(same{k}, "sign")'); sg[0].append(f"s{k}")
f.r("orders_differ","["+", ".join(sg[0])+"]"); f.r("are_other","other(change(a1, b2), change(a2, b1))"); f.prove("force(one, 1, other(orders_differ, are_other), 0)"); f.prove('force(one, 1, orders_differ, "free")'); f.save()
