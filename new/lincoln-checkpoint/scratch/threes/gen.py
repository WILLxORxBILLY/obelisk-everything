# Writes .obl text only; obelisk-lang evaluates turn, compare, other, change and decides.
out=["# The law of threes. Repeat 'b, then a'. When is everything back where it started? Two pairs, all 16 profiles.",
"model Frame {\n  port [p1, p2, p3, p4]\n  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]\n}","v0 = other(p1, p1)"]
for v in range(1,16):
    e="v0"
    for b in range(4):
        if v>>b&1: e=f"other(p{b+1}, {e})"
    out.append(f"v{v} = {e}")
out.append("case all = [" + ", ".join(f"v{v}" for v in range(16)) + "]")
out.append("read zero = compare(v0, all)")
for i in range(1,5): out.append(f"read c{i} = compare(p{i}, all)")
for name,a,b,per in (("same","p1","p1",1),("silent","p1","p3",2),("other","p1","p2",3)):
    for v in range(16): out.append(f"{name}_0_{v} = other(v{v}, v0)")
    for n in range(1,7):
        for v in range(16): out.append(f"{name}_{n}_{v} = turn({a}, turn({b}, {name}_{n-1}_{v}))")
        out.append(f"case {name}at{n} = [" + ", ".join(f"{name}_{n}_{v}" for v in range(16)) + "]")
        for i in range(1,5): out.append(f"read {name}{n}d{i} = other(compare(p{i}, {name}at{n}), c{i})")
        o=f"{name}{n}d1"
        for i in range(2,5):
            out.append(f"read {name}{n}o{i} = other(other({o}, {name}{n}d{i}), change({o}, {name}{n}d{i}))"); o=f"{name}{n}o{i}"
        out.append(f"{'prove' if n%per==0 else 'refute'} force(zero, 0, {o}, 0)")
out.append("# Follow one thing for 12 rounds. Its place tells whether 3 divides the round; parity and a count by four do not.")
out.append("w0 = other(p1, v0)")
for n in range(1,13): out.append(f"w{n} = turn(p1, turn(p2, w{n-1}))")
out.append("case walk = [" + ", ".join(f"w{n}" for n in range(1,13)) + "]")
out.append("read at1 = compare(p1, walk)\nread at2 = compare(p2, walk)")
out.append(f"read threes = {[int(n%3==0) for n in range(1,13)]}")
out.append(f"read parity = {[n%2 for n in range(1,13)]}")
out.append(f"read fours = {[n%4 for n in range(1,13)]}")
out.append("prove covers([at1, at2], threes)\nrefute covers(parity, threes)\nrefute covers(fours, threes)\nprove force(parity, 1, threes, \"free\")")
open("threes_law.obl","w").write("\n".join(out)+"\n")
open("threes_force.obl","w").write('''# Can the law of threes count copies? Rounds 0 to 3 of the process, one pair, one of each meaning at the start.
model Rounds {
  case [r0, r1, r2, r3]
}
# the frame is the same in every round: one pair, three meanings
read frame = [0, 0, 0, 0]
# copies of each meaning (Threes.lean): actor and target kept apart, then each pair once
read copies_apart = [1, 3, 19, 723]
read copies_once = [1, 2, 5, 26]
read three_apart = [0, 1, 0, 0]
read three_once = [0, 0, 0, 0]
read threes_apart = [0, 1, 0, 1]
read threes_once = [0, 0, 0, 0]
prove covers(copies_apart, three_apart)
prove covers(copies_once, three_once)
prove force(frame, 0, three_apart, "free")
prove force(frame, 0, threes_apart, "free")
prove force(frame, 0, three_once, 0)
prove force(frame, 0, threes_once, 0)
# does a count of three last? lasts = this round has three AND the next one has
read next_three_apart = [1, 0, 0, 0]
read lasts = change(three_apart, next_three_apart)
prove force(frame, 0, lasts, 0)
# meanings: always three
read meanings = [3, 3, 3, 3]
read three_meanings = [1, 1, 1, 1]
prove force(frame, 0, three_meanings, 1)
''')
