"""Write the core results as native .obl programs: ports with a compare matrix (F2, F3),
other (F4, F7), turn (F18), compare (F8), case domains of items, force (F16), covers (F15).
No table is computed outside the language: Python only chooses names, start profiles and
the reading, and writes them as other() of ports.  Run: python3 obl_native.py *.obl"""
import os
OUT = os.path.dirname(os.path.abspath(__file__))
def sym_model(name, m):
    ports = [f"{c}{i}" for i in range(1, m + 1) for c in "ef"]
    D = [[0] * (2 * m) for _ in range(2 * m)]
    for i in range(m): D[2*i][2*i+1] = D[2*i+1][2*i] = 1
    return ports, f"model {name} {{\n  port [{','.join(ports)}]\n  compare = {D}\n}}\n".replace(", ", ",")
def expr(v, ports):                       # a profile given by its anchor bits, as other() of ports
    names = [ports[j] for j in range(len(ports)) if (v >> j) & 1]
    if not names: return f"other({ports[0]},{ports[0]})"
    e = names[-1]
    for n in reversed(names[:-1]): e = f"other({n},{e})"
    return e
def B(x, y, m):
    return sum(((x >> 2*i) & 1) * ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) * ((y >> 2*i) & 1) for i in range(m)) % 2
def T(a, x, m): return x ^ (a if B(a, x, m) else 0)
def actors(gram):
    G = {(0, 1): gram[0], (0, 2): gram[1], (1, 2): gram[2]}; acts = []
    for i in range(3):
        a = 1 << (2 * i)
        for j in range(i):
            if G[(j, i)]: a |= 1 << (2 * j + 1)
        acts.append(a)
    return acts
def orbit(word, x, m):
    o = [x]
    while True:
        z = o[-1]
        for a in reversed(word): z = T(a, z, m)
        if z == x: return o
        o.append(z)
def pick(word, period, m, two_sided):
    for x in range(1, 1 << (2*m)):
        o = orbit(word, x, m)
        if len(o) != period: continue
        for l in range(1, 1 << (2*m)):
            s = [B(l, z, m) for z in o]
            if 0 < sum(s) < len(s) and (not two_sided or all(s[j] == s[j-1] or s[(j+1) % len(s)] == s[j] for j in range(len(s)))):
                return x, l
def write(fname, comment, body):
    open(os.path.join(OUT, fname), "w").write("".join("// " + c + "\n" for c in comment) + body)

def orbit_program(name, gram, period, judgments, comment, two_sided=True):
    m = 3; ports, head = sym_model(name, m); word = actors(gram)
    x, l = pick(word, period, m, two_sided)
    lines = [head]
    for k, a in enumerate(word, 1): lines.append(f"a{k} = {expr(a, ports)}\n")
    lines.append(f"x0 = {expr(x, ports)}\nl = {expr(l, ports)}\n")
    for k in range(1, period): lines.append(f"x{k} = turn(a1,turn(a2,turn(a3,x{k-1})))\n")
    xs = [f"x{k}" for k in range(period)]
    lines.append(f"back = turn(a1,turn(a2,turn(a3,x{period-1})))\n")
    lines.append(f"case now_c = [{','.join(xs)}]\ncase next_c = [{','.join(xs[1:] + ['back'])}]\n")
    lines.append(f"case before_c = [{','.join([xs[-1]] + xs[:-1])}]\ncase before2_c = [{','.join(xs[-2:] + xs[:-2])}]\n")
    lines.append("read now = compare(l,now_c)\nread next = compare(l,next_c)\nread before = compare(l,before_c)\nread before2 = compare(l,before2_c)\n")
    lines.append("read back_is_x0 = compare(l,[back,x0])\nread unit = other(back_is_x0,other(back_is_x0,back_is_x0))\n")
    write(f"{name}.obl", comment, "".join(lines) + "".join(j + "\n" for j in judgments))

orbit_program("Quarter", (1, 0, 1), 4,
    ["prove force(now,0,next,\"free\")", "prove force(now,1,next,\"free\")", "refute covers(now,next)",
     "prove covers([now,before],next)"],
    ["Beal B14 premise, from the primitives. Three F18 turns by actors on a chain of positive comparisons",
     "(compare(a1,a2) = compare(a2,a3) = 1, compare(a1,a3) = 0), repeated (F20). The items of now_c are the",
     "successive turned profiles; the reading is the comparison with l (F3 lifted by F8).",
     "F16: each value of 'now' leaves 'next' free. F15: 'now' with 'before' covers 'next'."])
orbit_program("Sixth", (1, 0, 0), 6,
    ["prove force(now,0,next,\"free\")", "prove force(now,1,next,\"free\")", "refute covers([now,before],next)",
     "prove covers([now,before,before2],next)"],
    ["A positive pair and a silent actor (compare(a1,a2) = 1, a3 silent to both), repeated (F20).",
     "F16: each value of 'now' leaves 'next' free, but two readings do not cover 'next'; three do."])

# Section 10, claim 2: the reading by x's former value is the turn's own coefficient (F18 with F2 self-silence)
ports = ["a", "b"]; head = "model StepSeen {\n  port [a,b]\n  compare = [[0,1],[1,0]]\n}\n"
body = [head, "both = other(a,b)\nneither = other(a,a)\n"]
judg = []
for xname in ["a", "b", "both"]:
    acts = ["a", "b", "both", "neither"]
    body.append(f"case act_{xname} = [{','.join(acts)}]\n")
    body.append(f"case turned_{xname} = [{','.join(f'turn({y},{xname})' for y in acts)}]\n")
    body.append(f"read coef_{xname} = compare({xname},act_{xname})\nread old_{xname} = compare({xname},turned_{xname})\n")
    body.append(f"read self_{xname} = compare({xname},[{xname},{xname},{xname},{xname}])\n")
    judg += [f"prove covers(coef_{xname},old_{xname})", f"prove covers(old_{xname},coef_{xname})",
             f"prove force(coef_{xname},1,old_{xname},1)", f"prove force(coef_{xname},0,old_{xname},0)",
             f"prove force(coef_{xname},1,self_{xname},0)"]
write("StepSeen.obl",
      ["Section 10, claim 2. For each profile x and every actor y on the charge plane (F5):",
       "coef = compare(x, y), the coefficient of the turn T_y x = x + B(y,x) y (F18; B symmetric, F2);",
       "old = compare(x, T_y x), the reading of the turned profile by x's former value (F8);",
       "self = compare(x, x) = 0 (F2 self-silence). The turn changes x exactly when old reads 1."],
      "".join(body) + "".join(j + "\n" for j in judg))

# Section 10, claim 3 / the boundary of reducibility: a silent port is indiscernible from neither and every turn fixes it
head = "model Silent {\n  port [a,b,z]\n  compare = [[0,1,0],[1,0,0],[0,0,0]]\n}\n"
body = head + ("neither = other(a,a)\nboth = other(a,b)\n"
    "case pair = [z,neither]\nread by_a = compare(a,pair)\nread by_b = compare(b,pair)\nread by_z = compare(z,pair)\n"
    "read by_both = compare(both,pair)\nread which = [0,1]\nread unit = [1,1]\n"
    "case turned = [turn(a,z),turn(b,z),turn(both,z),z]\nread t_a = compare(a,turned)\nread t_b = compare(b,turned)\n"
    "read t_z = compare(z,turned)\nread pos = [0,1,0,1]\nread pos2 = [0,0,1,1]\n"
    "case moved = [turn(b,a),a]\nread m_a = compare(a,moved)\nread m_b = compare(b,moved)\nread changed = [1,0]\n")
judg = ["prove force(unit,1,by_a,0)", "prove force(unit,1,by_b,0)", "prove force(unit,1,by_z,0)", "prove force(unit,1,by_both,0)",
        "refute covers([by_a,by_b,by_z,by_both],which)",
        "refute covers([t_a,t_b,t_z],pos)", "refute covers([t_a,t_b,t_z],pos2)",
        "prove covers([m_a,m_b],changed)"]
write("Silent.obl",
      ["Section 10, claim 3, and the boundary of reducibility (Otherness-Invariant: K_g, the differences no",
       "response sees). z is a port silent to every port. No comparison tells z from neither (the zero",
       "profile); no comparison tells the turns of z apart from z, so no turn moves it. A port with a",
       "positive partner is moved, and comparisons see the move."],
      body + "".join(j + "\n" for j in judg))

# Section 11 (reading I) on the 4-point model of WHY-A-STEP: three items, every pair positive (F2, F4: rank 2)
head = "model Trace {\n  port [a,b,c]\n  compare = [[0,1,1],[1,0,1],[1,1,0]]\n}\n"
body = head + ("t = turn(a,b)\n"
    "case pair = [t,c]\nread by_a = compare(a,pair)\nread by_b = compare(b,pair)\nread by_c = compare(c,pair)\n"
    "read by_t = compare(t,pair)\nread which = [0,1]\nread unit = [1,1]\n"
    "case after = [turn(a,t),turn(a,c)]\nread after_b = compare(b,after)\nread after_c = compare(c,after)\n")
judg = ["prove force(unit,1,by_a,1)", "prove force(unit,1,by_b,1)", "prove force(unit,1,by_c,0)", "prove force(unit,1,by_t,0)",
        "refute covers([by_a,by_b,by_c,by_t],which)",
        "refute covers([after_b,after_c],which)"]
write("Trace.obl",
      ["Section 11, reading I. Performing a against b (positive) gives the trace t = turn(a,b), an item with",
       "the profile of c (a + b = c here) and no port of its own. Every comparison gives t and c the same",
       "answer: both compare positively with a and with b, silently with c and t. So no comparison tells",
       "the trace from c (F13: derivation is not in the profile), and whatever positive comparison c takes",
       "part in, t takes part in with the same answer. Turning the trace by a (a later step that needs t)",
       "again gives answers that no comparison tells from turning c."],
      body + "".join(j + "\n" for j in judg))

# The central invariant (F19 crossing): T_a T_x = T_{T_a x} T_a on every probe
head = "model Crossing {\n  port [e1,f1,e2,f2]\n  compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]\n}\n"
a, x = "other(e1,e2)", "other(f1,e2)"
probes = ["e1", "f1", "e2", "f2", "other(e1,f2)", "other(f1,e2)"]
body = head + f"a = {a}\nx = {x}\ntx = turn(a,x)\n"
body += f"case lhs = [{','.join(f'turn(a,turn(x,{p}))' for p in probes)}]\n"
body += f"case rhs = [{','.join(f'turn(tx,turn(a,{p}))' for p in probes)}]\n"
judg = []
for q in ["e1", "f1", "e2", "f2"]:
    body += f"read l_{q} = compare({q},lhs)\nread r_{q} = compare({q},rhs)\n"
    judg += [f"prove covers(l_{q},r_{q})", f"prove covers(r_{q},l_{q})"]
body += f"case wrong = [{','.join(f'turn(x,turn(a,{p}))' for p in probes)}]\n"
for q in ["e1", "f1", "e2", "f2"]: body += f"read w_{q} = compare({q},wrong)\n"
body += f"read unit = [1,1,1,1,1,1]\nread a_x = compare(a,[x,x,x,x,x,x])\n"
judg += ["refute force(unit,1,other(l_e1,w_e1),0)"]
judg += ["prove force(unit,1,a_x,1)"] + [f"prove force(unit,1,other(l_{q},r_{q}),0)" for q in ["e1", "f1", "e2", "f2"]]
write("Crossing.obl",
      ["The central invariant of the foundations (F19): T_a T_x = T_{T_a x} T_a. For a positive pair",
       "(a_x: compare(a,x) = 1 on every case) the two sides agree on every probe and every reading.",
       "The right side uses tx = turn(a,x), the trace of",
       "performing a against x, as an actor: the crossing itself puts the trace to work as a new factor.",
       "Control: the other order, T_x T_a, differs from the left side on some probe."],
      body + "".join(j + "\n" for j in judg))
print("written")
