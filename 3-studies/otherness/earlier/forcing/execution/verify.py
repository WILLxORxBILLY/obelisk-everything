"""Independent exact examples of clean reversible term evaluation (Python 3.9+)."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Enable assertions to run this check.")
root = Path(__file__).resolve().parents[1]
S = run_path(str(root / "recursion" / "verify.py"))["S"]
i, o, e = None, F(0), F(1)
d = S(i, o, e)
frame = (o, i, e, d)
inputs = ("x", "y", "z")

# Each instruction is (fixed port, fixed port or control wire, target wire).
# An expression is a triple, a wire name or a fixed port. Inputs are read-only.
def read(v, x):
    return v[x] if isinstance(x, str) else x


def run(gates, start):
    v = start.copy()
    for a, b, target in gates:
        assert not isinstance(a, str) and target not in inputs and b != target
        v[target] = S(a, read(v, b), v[target])
    return v


def prepare(x):
    return [(o, x, "c"), (i, "c", "h"), (o, "h", "r"), (o, x, "r")]


def use(target):
    return [(e, "r", target), (i, "c", target)]


def copy(x, target):
    p = prepare(x)
    return p + use(target) + p[::-1]


def single(x, y, z, target):
    # Share the preparation for the two changes of frame. Undo the
    # changes on both wires, then erase the temporary copy of y.
    load = copy(y, "t")
    orient = prepare(x) + use("t")[::-1] + use(target)[::-1]
    controlled = orient + [(o, "t", target)] + orient[::-1]
    assert len(controlled) == 17
    return copy(z, target) + load + controlled + load[::-1]


def value(expr, v):
    if isinstance(expr, tuple):
        return S(*(value(t, v) for t in expr))
    return read(v, expr)


def size(expr):
    return 1 + sum(map(size, expr)) if isinstance(expr, tuple) else 0


def choose(expr, n, name):
    # Descend until no child is bigger than 2n/3. Replace only the
    # selected occurrence, including when the same subtree occurs twice.
    j = max(range(3), key=lambda k: size(expr[k]))
    cut = expr[j]
    if 3 * size(cut) > 2 * n:
        cut, replacement = choose(cut, n, name)
    else:
        replacement = name
    return cut, expr[:j] + (replacement,) + expr[j + 1:]


def compile_term(expr, target="out", depth=0):
    n = size(expr)
    if n == 0:
        return copy(expr, target), 0
    if n == 1:
        return single(*expr, target), 0
    wire = "w" + str(depth)
    sub, rest = choose(expr, n, wire)
    m = size(sub)
    assert n <= 5 * m and 3 * m <= 2 * n and size(rest) == n - m
    a, da = compile_term(sub, wire, depth + 1)
    b, db = compile_term(rest, target, depth + 1)
    return a + b + a[::-1], 1 + max(da, db)


def check(expr, trials):
    gates, depth = compile_term(expr)
    n = size(expr)
    if n:
        assert len(gates) <= 47 * n**2
        assert 5**depth <= n * 4**depth  # depth <= floor(log base 5/4 of n)
    else:
        assert len(gates) == 10 and depth == 0
    blank = dict(out=o, t=o, c=i, h=o, r=e)
    blank.update({"w" + str(k): o for k in range(depth)})
    assert {target for _, _, target in gates} <= blank.keys()
    for trial in trials:
        start = {**blank, **dict(zip(inputs, trial))}
        finish = run(gates, start)
        assert finish == {**start, "out": value(expr, start)}
        assert run(reversed(gates), finish) == start
    print(f"Term size {n:2}, {len(gates):4} gates, {4+depth} scratch ports allocated")
    return gates


def main():
    base = check(inputs, product(frame, repeat=3))
    assert len(base) == 47
    # The inverse must work even off the initialized workspace slice.
    labels = inputs + ("out", "t", "c", "h", "r")
    states = (i, F(-3, 2), o, e, F(5, 3), d, F(2), F(-4))
    for k in range(len(states)):
        v = dict(zip(labels, states[k:] + states[:k]))
        assert run(reversed(base), run(base, v)) == v
        assert run(base, run(reversed(base), v)) == v
    print("All 64 named triples and eight off-initialization states passed.")
    small = [*zip(frame, frame[::-1], frame[1:] + frame[:1]),
             (F(-2), F(1, 3), F(3)), (e, e, e), (i, i, o)]
    branch = (("z", "x", i), (e, "y", "x"), ("x", o, "z"))
    skew = "x"
    for k in range(16):
        pair = (inputs[k % 3], frame[k % 4])
        j = k % 3
        skew = pair[:j] + (skew,) + pair[j:]
    for expr in ("x", d, ("x", "x", "z"), (i, o, e),
                 ("x", (i, (o, "x", i), o), e), branch,
                 (branch, branch, inputs), (branch, inputs, branch), skew):
        check(expr, small)
    print("Read-only leaves, clean outputs and reverse execution verified.")


if __name__ == "__main__":
    main()
