"""Writes 09_order_is_direction.obl. obelisk-lang decides every judgment."""
L=["# Step 47 and the order sign. One other pair a, b and c = a + b. A crossing is an other pair (u, v), acting on u + v.",
"# After a move W, compare u with W(v), and v with W(u). If the two answers differ, the move gives the pair a direction.",
"model OnePair {\n  port [a, b]\n  compare = [[0, 1], [1, 0]]\n}","n = other(a, a)","ia = other(a, n)","ib = other(b, n)","ic = other(a, b)","read which = [0, 1]"]
I=['ia','ib','ic'];pairs=[('ia','ib'),('ib','ic'),('ic','ia')];k=0;n=0
def add(W,u,v,mode):
    global k,n
    L.append(f"s_{k} = compare({u}, {W(v)})");L.append(f"t_{k} = compare({v}, {W(u)})");L.append(f"read r_{k} = [s_{k}, t_{k}]");L.append(f"{mode} covers(r_{k}, which)");k+=1;n+=1
L.append("# no turn, and one turn by any actor (done once or twice): no crossing gets a direction")
for u,v in pairs: add(lambda x:x,u,v,'refute')
for p in I:
    for u,v in pairs: add(lambda x:f"turn({p}, {x})",u,v,'refute')
    for u,v in pairs: add(lambda x:f"turn({p}, turn({p}, {x}))",u,v,'refute')
L.append("# two different actors, first p and then q: every crossing gets a direction")
for p in I:
    for q in I:
        if p!=q:
            for u,v in pairs: add(lambda x:f"turn({q}, turn({p}, {x}))",u,v,'prove')
L.append("# the other order gives the opposite direction, at every crossing")
for p,q in pairs:
    for u,v in pairs:
        L.append(f"x_{k} = compare({u}, turn({q}, turn({p}, {v})))");L.append(f"y_{k} = compare({u}, turn({p}, turn({q}, {v})))");L.append(f"read o_{k} = [x_{k}, y_{k}]");L.append(f"prove covers(o_{k}, which)");k+=1;n+=1
open('09_order_is_direction.obl','w').write("\n".join(L)+"\n");print(n,'judgments')
