"""A reader for the native .obl profile dialect (the one in obl-direction-29580 and
obl-complete-edition), checked against the obelisk-lang engine's own JSON output.

Supported words: model { port [..]  compare = [[..]]  case [..] }, other, change, turn,
compare, case, read, line (ignored), force, covers.  Semantics as the register states them:
  F2/F3  a port's profile is its row of compare (D(a,-));
  F4/F7  other = pointwise disagreement (XOR); F9 change = pointwise product;
  F8     B(u, v) = sum over v's anchors of u's answers (well defined on profiles);
  F18    turn(a, x) = x + B(a, x) a;
  F15/F16 force and covers judged case by case.
A value keeps its profile (answers over ports) and its anchor set (F13: derivation is kept
apart from meaning; two values with one profile stay two values)."""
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

class Prof:
    def __init__(self, ans, anch): self.ans, self.anch = tuple(ans), frozenset(anch)
    def __add__(self, o): return Prof([a ^ b for a, b in zip(self.ans, o.ans)], self.anch ^ o.anch)

class Prog:
    def __init__(self, text):
        self.ports, self.D, self.cases, self.env, self.results = [], None, None, {}, []
        text = re.sub(r"//.*", "", text)
        m = re.search(r"model\s+\w+\s*\{(.*?)\}\s*\n", text, re.S)
        body = m.group(1)
        pm = re.search(r"port\s*\[([^\]]*)\]", body)
        if pm: self.ports = [p.strip() for p in pm.group(1).split(",") if p.strip()]
        cm = re.search(r"compare\s*=\s*(\[\[.*?\]\])", body, re.S)
        if cm: self.D = json.loads(cm.group(1))
        km = re.search(r"case\s*\[([^\]]*)\]", body)
        if km: self.cases = [c.strip() for c in km.group(1).split(",")]
        for i, p in enumerate(self.ports):
            self.env[p] = Prof(self.D[i], {i}) if self.D else None
        for line in text[m.end():].splitlines():
            line = line.strip()
            if not line: continue
            self.stmt(line)

    def B(self, u, v):
        return sum(u.ans[j] for j in v.anch) % 2

    def ev(self, e):
        e = e.strip()
        if e.startswith('"'): return e.strip('"')
        if re.fullmatch(r"-?\d+", e): return int(e)
        if e.startswith("["):
            items = split_args(e[1:-1])
            if items and all(re.fullmatch(r"\d", i) for i in items): return [int(i) for i in items]
            return [self.ev(i) for i in items]
        m = re.fullmatch(r"(\w+)\((.*)\)", e, re.S)
        if m:
            f, args = m.group(1), [self.ev(a) for a in split_args(m.group(2))]
            if f == "other": return self.pw(args, lambda a, b: a ^ b)
            if f == "change": return self.pw(args, lambda a, b: a & b)
            if f == "turn":
                a, x = args[0], args[1]
                return x + a if self.B(a, x) else x
            if f == "compare":
                a, t = args
                if isinstance(t, list): return [self.B(a, c) for c in t]
                return self.B(a, t)
            if f == "line": return ("line",)
            raise NotImplementedError(f)
        return self.env[e]

    def pw(self, args, op):
        a, b = args
        if isinstance(a, Prof): return a + b if op(1, 1) == 0 else NotImplemented
        return [op(x, y) for x, y in zip(a, b)]

    def stmt(self, line):
        m = re.fullmatch(r"(prove|refute)\s+(force|covers|build|derive|compose)\((.*)\)", line)
        if m:
            mode, head, args = m.group(1), m.group(2), split_args(m.group(3))
            if head == "force":
                r, v, t = self.ev(args[0]), self.ev(args[1]), self.ev(args[2])
                s = self.ev(args[3]) if len(args) > 3 else "forced"
                fib = [i for i in range(len(r)) if r[i] == v]
                vals = {t[i] for i in fib}
                status = "infeasible" if not fib else ("free" if len(vals) == 2 else vals.pop())
                ok = (status in (0, 1)) if s == "forced" else (status == s)
                self.results.append((head, mode, ok if mode == "prove" else not ok))
            elif head == "covers":
                src = self.ev(args[0]); tgt = self.ev(args[1])
                if src and not isinstance(src[0], list): src = [src]
                seen, ok = {}, True
                for i in range(len(tgt)):
                    k = tuple(s[i] for s in src)
                    if seen.setdefault(k, tgt[i]) != tgt[i]: ok = False
                self.results.append((head, mode, ok if mode == "prove" else not ok))
            else:
                self.results.append((head, mode, None))      # not supported here
            return
        m = re.fullmatch(r"(read|case|line)?\s*(\w+)\s*=\s*(.*)", line)
        if m:
            try: self.env[m.group(2)] = self.ev(m.group(3))
            except (NotImplementedError, KeyError): self.env[m.group(2)] = None

def run(path):
    return Prog(open(path).read()).results

if __name__ == "__main__":
    for p in sys.argv[1:]:
        res = run(p)
        print(f"{p}: {sum(1 for r in res if r[2])}/{len(res)} judgments hold" + ("" if all(r[2] for r in res) else f"  {res}"))
