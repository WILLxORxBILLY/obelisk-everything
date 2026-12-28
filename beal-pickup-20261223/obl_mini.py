"""A small reader for the finite-table part of .obl, written for this pick-up.
It covers only what Four.obl uses:  model/case, read (table, other, change), and
prove/refute of force(R, r, q[, y]), covers(R, q), derive([R..], q).
Rules are F15 and F16 as written in sources/spec:
  R |- q   iff  R(x)=R(y) => q(x)=q(y)                      (covers / derive)
  R=r ||- q=y  iff  fibre nonempty and q = y on all of it   (force; "free", "infeasible")
This is NOT the obelisk-lang program (that one needs a crate that is not in this collection).
"""
import re, sys, json

def split_args(s):
    out, depth, cur = [], 0, ""
    for ch in s:
        if ch in "([": depth += 1
        if ch in ")]": depth -= 1
        if ch == "," and depth == 0: out.append(cur.strip()); cur = ""
        else: cur += ch
    if cur.strip(): out.append(cur.strip())
    return out

class Obl:
    def __init__(self): self.n = None; self.reads = {}; self.results = []
    def val(self, e):
        e = e.strip()
        if e in self.reads: return self.reads[e]
        if e.startswith("["):
            items = split_args(e[1:-1])
            if all(re.fullmatch(r"-?\d+", i) for i in items):
                v = [int(i) for i in items]; assert len(v) == self.n, "table length"; return v
            cols = [self.val(i) for i in items]
            return [tuple(c[k] for c in cols) for k in range(self.n)]
        m = re.fullmatch(r"(other|change)\((.*)\)", e)
        if m:
            a, b = [self.val(x) for x in split_args(m.group(2))]
            return [x ^ y if m.group(1) == "other" else x & y for x, y in zip(a, b)]
        raise ValueError("cannot read: " + e)
    def covers(self, R, q):
        seen = {}
        for k in range(self.n):
            if seen.setdefault(R[k], q[k]) != q[k]:
                first = next(i for i in range(self.n) if R[i] == R[k] and q[i] != q[k])
                return False, (first, k)
        return True, None
    def force(self, R, r, q, y=None):
        fib = {q[k] for k in range(self.n) if R[k] == r}
        status = "infeasible" if not fib else ("free" if len(fib) > 1 else next(iter(fib)))
        if y is None: return status not in ("infeasible", "free")
        return status == y
    def run(self, text):
        for line in text.splitlines():
            line = line.split("#")[0].strip()
            if not line: continue
            m = re.fullmatch(r"model\s+\w+\s*\{\s*case\s*\[(.*)\]\s*\}", line)
            if m: self.n = len(split_args(m.group(1))); continue
            m = re.fullmatch(r"read\s+(\w+)\s*=\s*(.*)", line)
            if m: self.reads[m.group(1)] = self.val(m.group(2)); continue
            m = re.fullmatch(r"(prove|refute)\s+(force|covers|derive)\((.*)\)", line)
            if not m: raise ValueError("cannot parse: " + line)
            want, kind, args = m.group(1) == "prove", m.group(2), split_args(m.group(3))
            if kind == "force":
                r = int(args[1]); y = None
                if len(args) == 4: y = args[3].strip('"') if args[3].startswith('"') else int(args[3])
                got = self.force(self.val(args[0]), r, self.val(args[2]), y); wit = None
            else:
                got, wit = self.covers(self.val(args[0]), self.val(args[1]))
            self.results.append((line[:110], got == want, wit))
        return self.results

if __name__ == "__main__":
    bad = 0
    for path in sys.argv[1:]:
        res = Obl().run(open(path).read())
        ok = sum(1 for r in res if r[1]); bad += len(res) - ok
        print(f"{path}: {ok}/{len(res)} judgments hold")
        for line, good, wit in res:
            print("   ", "ok  " if good else "FAIL", line, ("| least colliding cases: %s" % (wit,)) if wit else "")
    sys.exit(1 if bad else 0)
