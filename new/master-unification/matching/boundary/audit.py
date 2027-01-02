"""Replay the two issued charts, then test return and disposal on the same rows."""
from fractions import Fraction as F
from itertools import product
from math import comb
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

assert __debug__
reader = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2])
out.mkdir(exist_ok=True, parents=True)
receipts = {}


def sha(body):
    return hashlib.sha256(body).hexdigest()


def run(name, src):
    def check(text, opposite):
        key = name + ("-opposite" if opposite else "")
        file = out / (key + ".obl")
        file.write_text(text)
        cmd = [reader, "run", file]
        a, b = [subprocess.run(cmd, capture_output=True) for _ in range(2)]
        assert (a.returncode, a.stdout, a.stderr) == (b.returncode, b.stdout, b.stderr)
        assert a.returncode == 2 * opposite, (key, a.stderr[:300], a.stdout[:500])
        payload = json.loads(a.stdout)["payload"]
        assert payload["input"]["source_sha256"] == sha(file.read_bytes())
        body = payload["result"]
        js = body["judgments"]
        assert js and all(j["satisfied"] != opposite for j in js), key
        receipts[key] = dict(source=sha(file.read_bytes()), reply=sha(a.stdout),
                             count=len(js), exit=a.returncode)
        return body["values"], js

    values, js = check(src, False)
    opposite = re.sub(r"^(prove|refute) ", lambda m: "prove " if m[1] == "refute" else "refute ",
                      src, flags=re.M)
    _, rev = check(opposite, True)
    assert len(js) == len(rev)
    print(name, len(js), "judgments, twice per polarity, exits 0 and 2")
    return values, js


def save(name, data):
    (out / (name + ".json")).write_text(json.dumps(data, sort_keys=True, indent=2) + "\n")


def line(values):
    return "[" + ",".join(map(str, values)) + "]"


# Bind the guard to the two actual issued commands, with all 16 rows in seed order.
guard, _ = run("Guard", Path("../../stability/data/Guard.obl").read_text())
commands = json.loads(Path("../../stability/data/guard.json").read_text())["commands"]
seeds = range(16)
shifts = [sum(guard[f"m{i}"][x] << i for i in range(4)) for x in seeds]
for chart in "EU":
    effects, _ = run("Effect" + chart, Path(f"../../returning/data/Effect{chart}.obl").read_text())
    address, _ = run("Address" + chart, Path(f"../../stability/data/Address{chart}.obl").read_text())
    for x, pair in enumerate(commands):
        assert len(pair) == 2
        for j in range(4):
            for k, actor in enumerate(pair):
                assert effects[f"effect{j}"][actor] == address[f"a{k}p{j}"][x]
            assert address[f"emit{j}"][x] == guard[f"m{j}"][x]

states, js = run("States", Path("States.obl").read_text())
turns = states["future"]["transitions"]
assert turns == [[1, 0, 2], [0, 2, 1]]
assert states["armed"] == [0, 0, 1]
for row, c in zip(turns, "BA"):
    assert [states[f"t{c}{i}"]["coord"] for i in range(3)] == [[1, 3, 2][a] for a in row]
assert js[3]["evidence"]["collision"] == [0, 1]
save("states", js)

# First two disposal commands, current seed and raw low bit. The current
# disposal is later than the return, so it is irrelevant to this query.
cases = list(product(range(2), range(2), seeds, range(2)))
end = [turns[b][turns[a][0]] for a, b, x, y in cases]
src = f"model Third {{ case {len(cases)} }}\n"
for key, column in [
    ("armed", [states["armed"][s] for s in end]),
    ("p", [guard["x1"][x] for a, b, x, y in cases]),
    ("raw", [y for a, b, x, y in cases]),
    ("first", [address["a0p0"][x] for a, b, x, y in cases]),
    ("second", [address["a1p0"][x] for a, b, x, y in cases]),
]:
    src += f"read {key} = {line(column)}\n"
src += """read shift = other(first,second)
read discrepancy = other(shift,p)
read extra = change(armed,discrepancy)
read target = other(raw,shift)
read guess = other(other(raw,p),extra)
read error = other(target,guess)
read activeError = change(armed,error)
refute covers([raw,p],extra)
refute derive([raw,p],extra)
prove covers([armed,first,second,p],extra)
prove derive([armed,first,second,p],extra)
refute covers([raw,p,extra],target)
prove force(armed,1,error,0)
prove force(armed,0,error,"free")
prove force(armed,1,extra,"free")
prove force(armed,0,extra,0)
prove force(activeError,1,target,"infeasible")
"""
# The reader numbers attained joint rows in order of first visit.
def joint_key(i):
    a, b, x, y = cases[i]
    arm = states["armed"][end[i]]
    p = guard["x1"][x]
    return (arm, y, p, arm * (guard["m0"][x] ^ p))


keys = list(dict.fromkeys(map(joint_key, range(len(cases)))))
assert len(keys) == 12
for i, (arm, y, p, z) in enumerate(keys):
    value = str(y ^ p ^ z) if arm else ('"infeasible"' if z else '"free"')
    src += f"prove force([armed,raw,p,extra],{i},target,{value})\n"
for i in range(12, 16):
    src += f'prove force([armed,raw,p,extra],{i},target,"infeasible")\n'
bank, js = run("Third", src)
for i, (a, b, x, y) in enumerate(cases):
    assert bank["target"][i] == (y ^ (shifts[x] & 1))
    assert bank["discrepancy"][i] == (x & 1) * (1 - ((x >> 2) & 1))
    assert bank["extra"][i] == int((a, b) == (0, 1)) * bank["discrepancy"][i]
for i, j in enumerate(js[-16:]):
    fib = [k for k in range(len(cases)) if keys.index(joint_key(k)) == i]
    if not fib:
        assert j["evidence"]["status"] == "infeasible"
    elif j["evidence"]["status"] == "forced":
        assert j["evidence"]["least_witness"] == min(fib)
        assert {bank["target"][k] for k in fib} == {j["evidence"]["value"]}
    for bit, key in enumerate(["least_false", "least_true"]):
        rows = [k for k in fib if bank["target"][k] == bit]
        if j["evidence"]["status"] == "free":
            assert j["evidence"][key] == min(rows)
for k, cols, target in [(0, ("raw", "p"), "extra"), (4, ("raw", "p", "extra"), "target")]:
    pair = next([i, j] for i in range(len(cases)) for j in range(i+1, len(cases))
                if all(bank[c][i] == bank[c][j] for c in cols) and bank[target][i] != bank[target][j])
    assert pair == js[k]["evidence"]["collision"]
    print(cols, "to", target, "first twin", pair, [cases[t] for t in pair])
save("third", dict(attained=keys, judgments=js))
q = F(sum(bank["extra"]), len(cases))
assert q == F(1, 16) and (1-q)**47 < F(1, 20) < (1-q)**46
print("third-call mismatch", q, "first 95% detection budget for this attack", 47)

# Actual 16x16 contact. With kicks bypassed, hidden zero passes for every i.
def contact(i, j):
    return j, i ^ j


assert len({contact(i, j) for i, j in product(seeds, repeat=2)}) == 256
assert all(contact(i, 0)[0] == 0 for i in seeds)
for armed in range(2):
    for old in seeds:
        count = [0] * 16
        for x, y in product(seeds, repeat=2):
            p = (x >> 1) & 1
            extra = armed * ((shifts[x] & 1) ^ p)
            kick = (y & 1) ^ p ^ extra
            _, new = contact(y ^ shifts[x], old ^ kick)
            count[new] += 1
        assert count == [((32 if armed else 24) if (j ^ old) % 2 == 0 else (0 if armed else 8))
                         for j in seeds]
    print("armed", armed, "16 exact population rows, low bit contrast", F(1+armed, 2))

# Exhaust all deterministic two-state, two-action controllers. Each entry is
# an ordinary transition to 0 or 1, or the first wrong return (absorbing 2).
def fails(machine, word):
    s = 0
    for x in word:
        s = machine[2*s+x]
        if s == 2:
            return True
    return False


for table in product(range(3), repeat=4):
    first = [w for w in product(range(2), repeat=2) if fails(table, w)]
    assert first or not any(fails(table, w) for w in product(range(2), repeat=6))
print("81 deterministic tables, cold two-call versus six-call coverage")

# Exact integer checks beyond support. Each state/input row assigns integer
# weights to state 0, state 1 and failure out of two equally likely branches.
def misses(machine, word):
    u, v = 1, 0
    for x in word:
        a, b = machine[x]
        c, d = machine[2+x]
        u, v = u*a + v*c, u*b + v*d
    return 2**len(word)-u-v


rows = [(a, b) for a in range(3) for b in range(3-a)]
trials = 0
for table in product(rows, repeat=4):
    numerator = sum(misses(table, w) for w in product(range(2), repeat=2))
    for n in range(1, 6):
        factor = max(2**j * comb(n, j) for j in range(1, min(n, 2)+1))
        for w in product(range(2), repeat=n):
            assert 16*misses(table, w) <= 2**n * factor * numerator
            trials += 1
print(len(rows)**4, "stochastic tables,", trials, "service words checked against the finite bound")
for n in range(1, 6):
    for N in range(2*n-1, 2*n+5):
        for d in (1, 2, 16):
            assert max(comb(N, j)*d**j for j in range(1, n+1)) == comb(N, n)*d**n
            for p in (F(1, 7), F(1, 23), F(1, 997)):
                q = (p/d)**n
                reach = sum(comb(N, j)*p**j*(1-p)**(N-j) for j in range(n, N+1))
                assert (1-p)**(N-n) <= reach / (q*comb(N, n)*d**n) <= 1
print("rare trigger, 270 exact ratios, n=1 to 5")
save("receipts", receipts)
print("total", sum(v["count"] for k,v in receipts.items() if not k.endswith("-opposite")))
