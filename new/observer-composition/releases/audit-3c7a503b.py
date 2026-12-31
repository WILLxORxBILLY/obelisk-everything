"""Independent standard-library audit of the released tape. Pass the unzipped root."""
import sys, hashlib, lzma, json, struct, re
from pathlib import Path
from functools import lru_cache
if not __debug__:
    raise RuntimeError("Run without optimization")
root = Path(sys.argv[1]) / "new/observer-composition/ground"
src = lzma.decompress((root/"Marked.obl.xz").read_bytes())
tape = lzma.decompress((root/"marked.bin.xz").read_bytes())
body = src.decode().splitlines()
entry = json.loads((root/"live.json").read_text())["actual"]
assert hashlib.sha256(src).hexdigest() == entry["source"]
assert hashlib.sha256(tape).hexdigest() == entry["binary"]
ops = list(struct.iter_unpack("<HHB",tape))
mid = 112607
n = 9822
assert len(ops) == 2*mid and ops[:mid] == ops[mid:][::-1]
assert len({(d,s) for d,s,k in ops}) == 30474
assert sum(k for d,s,k in ops) == 85248
assert max(d for d,s,k in ops) == n-1
assert all(64 < d < n and 0 <= s < n and d!=s and k in (0,1) for d,s,k in ops)
# Double-and-add multiplication modulo Z^6 + Z + 1.
def product(a,b):
    z = 0
    for i in range(6):
        if (b>>i)&1:
            z ^= a
        a <<= 1
        if a >= 64:
            a ^= 67
    return z
def tr(x):
    ans = 0
    for i in range(6):
        ans ^= x
        x = product(x,x)
    assert ans in (0,1)
    return ans
trace = [tr(i) for i in range(64)]
@lru_cache(None)
def q(x):
    assert 0 <= x < (1<<22)
    return ((x & (x>>4) & 15).bit_count() + trace[product((x>>8)&63,(x>>14)&63)]
            + (x>>20 & x>>21 & 1)) % 2
def b(x,y):
    return q(x)^q(y)^q(x^y)
dual = range(64)
dual = [next(i for i in dual if sum(tr(product(i,1<<j))<<j for j in range(6)) == 1<<k)
        for k in range(6)]
axes = ([1<<i for i in range(8)] + [i<<14 for i in dual[:4]] +
        [i<<8 for i in dual] + [i<<14 for i in dual[4:]] + [2**21,2**20])
difference = [0,1,-1,-2,2,0,-1,0,3,2,-4,1,0,-5,4,-1,-2,3,3,-3,0]
A = [max(-i,0) for i in difference]
A[0] += 5
B = [a+i for a,i in zip(A,difference)]
C = [0,1,5,8,7,2,12,0,7,2,6,2,2,3,0,2,0,1,2,3,1]
names = ["p"+str(i) for i in range(64)]
header = axes+A+B
assert body[1].strip() == "port ["+",".join(names)+"]"
assert json.loads(body[2].split("=")[1]) == [[b(i,j) for j in header] for i in header]
assert body[4] == "nilp = other(p0,p0)"
def parse(lines):
    refs = ["nilp"] + names + ["nilp"]*(n-65)
    pos = 0
    publish = None
    for line in lines:
        if line.startswith("case show"):
            assert line == "case show = ["+",".join(publish+refs)+"]"
            break
        left,expr = line.split(" = ")
        end = int(left[1:])
        assert left == "w"+str(end) and pos < end <= len(ops)
        d = ops[pos][0]
        for i in range(end-1,pos-1,-1):
            node = re.fullmatch(r"(turn|other)\((\w+),(.+)\)",expr)
            assert node
            name,arg,expr = node.groups()
            dest,s,k = ops[i]
            assert (d,arg,int(name=="turn")) == (dest,refs[s],k)
        assert refs[d] == expr
        refs[d] = left
        pos = end
        if pos == mid:
            publish = [refs[i] for i in [127]+targets]
    assert pos == 2*mid and publish
targets = list(range(65,103))+[125,126]
parse(body[5:])
for a,c in [("p5","p3"),("other","turn")]:
    changed = body[5:]
    changed[0] = changed[0].replace(a,c,1)
    try:
        parse(changed)
    except AssertionError:
        continue
    raise AssertionError("mutation accepted")
print("4096 comparison entries, 225214 nested calls, release and return references verified. Both mutations rejected.")
# Independent ordered 6 by 6 symmetric walk with doubled masses.
def panel(x):
    grid = [[0]*6 for _ in range(6)]
    it = iter(x)
    for i in range(6):
        for j in range(i,6):
            a = next(it)
            grid[i][j] += a
            grid[j][i] += a
    ans = []
    for t,count in enumerate([3,2,3,2],1):
        grid = [[grid[max(i-1,0)][j]+grid[min(i+1,5)][j] +
                 grid[i][max(0,j-1)]+grid[i][min(j+1,5)] for j in range(6)] for i in range(6)]
        for k in range(1,count+1):
            val = sum(sum(row[:k]) for row in grid[:k])
            assert val % 2 == 0
            ans.append(val//2 * (4**(5-t)))
    return ans
def simulate(x):
    boot = [0]+axes+x+B+[0]*(n-65)
    z = boot.copy()
    events = []
    changes = 0
    for i,(dst,s,k) in enumerate(ops,1):
        old = z[dst]
        actor = z[s]
        if k == 0 or b(old,actor):
            z[dst] ^= actor
        changes += old != z[dst]
        if k and dst in targets:
            assert b(old,actor) and q(actor) == 1 and q(old) == q(z[dst])
            if i <= mid:
                assert old == 1 and dst == targets[len(events)]
                events.append([i,z[dst]])
            else:
                assert z[dst] == 1
        if i == mid:
            assert z[127] == 1
            cells = [z[j] for j in targets]
            assert cells == [w for _,w in events]
            chunks = []
            for w in cells:
                actor = w^1
                y = actor>>4 & 15
                assert y&1 and (actor>>8 & 63)==y and (actor>>14 & 63)==product(26,y)
                assert (actor>>20) == 3*trace[product(product(26,y),y)]
                chunks.append((actor>>1 & 7)+8*(y>>1))
            obtained = [sum(chunks[4*j+k]<<(6*k) for k in range(4)) for j in range(10)]
            assert obtained == [13*u+v for u,v in zip(panel(x),panel(C))]
            if x==A:
                assert events == entry["events"] and obtained == entry["scalars"]
    assert z == boot
    if x==A:
        assert changes == 53900
    print("Accepted, 40 effective charged writes and full undo", obtained, "changed", changes)
    return cells
a,c = simulate(A), simulate(B)
assert a[:4] != c[:4] and a[4:] == c[4:]
print("A release replacing the first four A cells by the four B cells equals the genuine B release.")
print("Tape SHA-256", hashlib.sha256(tape).hexdigest())

# Recover each launch from the charge-bearing cells, common margins and known offset.
# Rebuild the inverse from an independent ordered walk, using exact rational arithmetic.
from fractions import Fraction
pairs = [(i,j) for i in range(6) for j in range(i,6)]
def margins(x):
    return [sum(v for pair,v in zip(pairs,x) if pair[t]==j) for t in range(2) for j in range(6)]
assert margins(A) == margins(B)
def decoded(cells):
    blocks = []
    for i in range(10):
        four = cells[4*i:4*i+4]
        sixes = [(v>>1 & 7) | (v>>2 & 56) for v in four]
        blocks.append(sum(v<<(6*j) for j,v in enumerate(sixes)))
    known = panel(C)
    rhs = [Fraction(a-b,13) for a,b in zip(blocks,known)]
    assert all(t.denominator==1 for t in rhs)
    cols = []
    for i in range(21):
        v = [int(i==j) for j in range(21)]
        cols.append(margins(v)[:11]+panel(v))
    rows = [list(map(Fraction,row))+[Fraction(val)] for row,val in zip(zip(*cols),margins(A)[:11]+rhs)]
    for j in range(21):
        k = next(i for i in range(j,21) if rows[i][j])
        rows[j],rows[k] = rows[k],rows[j]
        rows[j] = [x/rows[j][j] for x in rows[j]]
        for i in range(21):
            if i!=j:
                rows[i] = [y-rows[i][j]*x for x,y in zip(rows[j],rows[i])]
    return [r[-1] for r in rows]
assert decoded(a)==A and decoded(c)==B
assert decoded(c[:4]+a[4:])==B and decoded(a[:4]+c[4:])==A
print("All four releases invert exactly to their indicated 21 masses, using one common set of margins.")
