"""Build the fixed, hash-checked numerical interventions for v6 b52ee004."""

import ast
import hashlib
import json
import re
from pathlib import Path

from obelisk_local.native import JOBS, PATCHES
from obelisk_local.snapshot import archive

ROOT = Path(__file__).resolve().parents[1] / "src/obelisk_local"
names = sorted(JOBS)
z = archive()
manifest = {j: {"files": {}, "inputs": {}, "example": {}} for j in JOBS}


def base(path):
    raw = z.read(("" if path.startswith("supplemental/") else "obelisk-v6/") + path)
    for a, b in PATCHES.get(path, ()):
        raw = raw.replace(a.encode(), b.encode())
    return raw


class Program:
    def __init__(self, index, other=None):
        self.index = index
        self.job = names[index]
        self.path = other if isinstance(other, str) else JOBS[names[other if other is not None else index]][0]
        self.data = base(self.path)
        self.lines = self.data.splitlines(keepends=True)
        self.t = ast.parse(self.data)
        self.defn = manifest[self.job]
        self.sites = self.defn["files"].setdefault(
            self.path, {"sha256": hashlib.sha256(self.data).hexdigest(), "sites": []}
        )["sites"]

    def add(self, key, line, orig, example=None, **kw):
        assert key not in self.defn["inputs"], (self.job, key)
        self.defn["inputs"][key] = {"source": self.path, "line": line, "original": orig[:120], **kw}
        if example is not None:
            self.defn["example"][key] = example

    def arg(self, key, pos, lo, hi, sample):
        self.add(key, 0, JOBS[self.job][1][pos], sample, min=lo, max=hi)
        self.sites.append({"name": key, "argument": pos})

    def span(self, key, line, a, b, example=None, *, extra="", limits=None):
        assert re.fullmatch("[a-zA-Z0-9_]+", key)
        old = self.data[a:b].decode()
        self.add(key, line, old, example, **({"min": limits[0], "max": limits[1]} if limits else {}))
        wrapper = f"__import__('obelisk_local.study_values',fromlist=['bind']).bind('{key}',({old}))"
        self.sites.append({"name": key, "start": a, "end": b, "text": extra + wrapper})

    def expr(self, key, line, text, example=None, limits=None):
        current = self.lines[line - 1]
        assert current.count(text.encode()) == 1, (self.index, line, text, current[:160])
        a = sum(map(len, self.lines[: line - 1])) + current.index(text.encode())
        self.span(key, line, a, a + len(text.encode()), example, limits=limits)

    def field(self, key, var, example=None, line=None, limits=None):
        matches = []
        for n in ast.walk(self.t):
            if line is not None and getattr(n, "lineno", None) != line:
                continue
            if isinstance(n, ast.Assign) and len(n.targets) == 1 and ast.unparse(n.targets[0]) == var:
                matches.append(n.value)
            elif isinstance(n, ast.For) and ast.unparse(n.target) == var:
                matches.append(n.iter)
        if not matches:
            raise ValueError((self.index, key, var, line))
        x = min(matches, key=lambda i: i.lineno)
        start = sum(map(len, self.lines[: x.lineno - 1])) + x.col_offset
        end = sum(map(len, self.lines[: x.end_lineno - 1])) + x.end_col_offset
        self.span(key, x.lineno, start, end, example, limits=limits)

    def parameters(self, func, **params):
        n = next(n for n in ast.walk(self.t) if isinstance(n, ast.FunctionDef) and n.name == func)
        line = n.body[0]
        if isinstance(line, ast.Expr) and isinstance(line.value, ast.Constant) and len(n.body) > 1:
            line = n.body[1]
        pos = sum(map(len, self.lines[: line.lineno - 1])) + line.col_offset
        for name, example in params.items():
            key = func + "_" + name
            assert name in [i.arg for i in n.args.args + n.args.kwonlyargs], (self.index, func, name)
            self.add(key, n.lineno, ast.unparse(n.args), example)
            self.sites.append(
                {
                    "name": key,
                    "start": pos,
                    "end": pos,
                    "text": f"{name}=__import__('obelisk_local.study_values',fromlist=['bind']).bind('{key}',{name}); ",
                }
            )


def f(i, name, value=None, line=None, key=None, limits=None, other=None):
    Program(i, other).field(key or name.lower(), name, value, line, limits)


def e(i, key, line, text, sample=None, limits=None, other=None):
    Program(i, other).expr(key, line, text, sample, limits)


def params(i, func, **kwargs):
    Program(i).parameters(func, **kwargs)


def arg(i, key, pos, lo, hi, sample):
    Program(i).arg(key, pos, lo, hi, sample)


def sparse(value, *indices):
    return {"edits": [{"indices": list(indices), "value": value}]}


for i, var, parent in [
    (0, "cyc", 0),
    (3, "cyc", 3),
    (4, "cycQ", 4),
    (7, "cyc", 0),
    (8, "cyc", 3),
    (9, "cyc", 10),
    (10, "cyc", 10),
]:
    f(
        i,
        var,
        [
            [-2, 0, 0, 2],
            [-2, 1, 0, 0],
            [-2, 1, 1, 2],
            [2, 1, 2, 1],
            [-2, 1, 2, 2],
            [-2, 1, 3, 2],
            [-2, 1, 4, 2],
            [-2, 1, 5, 2],
            [-2, 1, 6, 2],
            [2, 2, 1, 2],
            [2, 2, 3, 1],
        ]
        if i in (3, 4)
        else sparse(-2, 0, 0),
        key="cycle",
        other=parent,
    )
f(1, "MAXD", 7, limits=(6, 8))
f(2, "uP", [0, 0, 0, 0, 0, "1/4"])
f(2, "z2")
f(5, "MAXD", 5, limits=(2, 9))
arg(6, "degree", 0, 1, 4, 2)
for i, line in [
    (11, 44),
    (12, 23),
    (14, 9),
    (15, 22),
    (38, 10),
    (41, 42),
    (44, 63),
    (49, 137),
    (59, 118),
    (60, 32),
    (64, 25),
    (73, 7),
    (77, 12),
    (81, 5),
    (97, 50),
]:
    f(
        i,
        "bins" if i == 44 else "n",
        [4, 8] if i in (38, 49, 60, 64) else [4] if i != 73 else [3, 5],
        line,
        "sizes",
    )
for i, ln in [(12, 24), (13, 27), (14, 10), (41, 59)]:
    f(i, "g", ["1/3", "2/3"] if i == 13 else None, ln, "strengths")
f(13, "t", line=32, key="times")
for i in [16, 17, 29, 34, 36]:
    arg(i, "size", 1, 2, 6 if i != 36 else 4, 3 if i != 36 else 2)
for i in [39, 61, 63]:
    arg(i, "first_size", 0, 4, 16, 8)
    arg(i, "second_size", 1, 4, 16, 12)
f(18, "d", sparse(["-1", "0", "1"], "coeffs"), 10, "polynomial")
f(19, "(n, k)", [[3, 5]], 21, "instances")
f(19, "g", line=26, key="strengths")
for i, line in [(20, 9), (21, 11), (22, 12)]:
    e(i, "size", line, "4", 3, (2, 6))
    e(i, "order", line, "6", 7 if i == 20 else 5, (6 if i == 20 else 1, 10))
f(20, "g")
f(22, "gx", key="holdout")
f(23, "(n, k)", [[3, 5]], 17, "instances")
f(24, "gs", ["1/4", "2/3"])
f(24, "fresh")
params(25, "gcd_degrees", n=3)

f(27, "n", [5, 6], key="sizes")
params(28, "run_case", g="1/3", n=None)
e(30, "base_mass", 8, "sp.Integer(1)", 2)
f(31, "sizes", [4])
f(32, "n", [3], 63, "sizes")
e(33, "rings", 109, "[1, 3, 5]", [1, 3, 7])
e(33, "faces", 109, "[3, 3]", [2, 5])
e(33, "eigenvalue", 109, "-2", -3)
f(35, "p", [1000003], 245, "primes")
f(37, "grid", ["1/16", "1/2", "3/4", "15/16"])
e(40, "contact_rate", 14, "F(1, 2)", "1/3")
f(42, "BENCHMARK_STRENGTHS", [0, "1/3", 1])
f(42, "PREP_I")
f(42, "PREP_II")
for i in (45, 51, 54):
    f(i, "SIZES", [8, 16])
f(46, "n", [3, 5], 147, "witness_sizes")
f(47, "SUBDIVISIONS", 128, limits=(8, 512))
for x in ["D", "GAIN", "SETTLING", "READ_ERROR", "SHARE_ERROR", "REFERENCES"]:
    f(48, x, "1/500" if x == "READ_ERROR" else None)
params(50, "radau", moments=None)
f(50, "PADS", sparse("1/3", 0, 1))
f(52, "BLOCK_STEPS", 64, limits=(4, 256))
f(52, "CHANNELS")
f(53, "EQUILIBRIUM", "1/8")
params(53, "rational_path", atoms=None, pad_mass=None)
f(55, "(beta_lo, beta_hi)", ["1/20000000000", "1/100"], 27, "bracket")
f(55, "a", line=25, key="pad_half_side")
f(56, "n", 8, 47, "order", (2, 24))
f(57, "(PRIVATE, SHARED)", [0.35, 0.55], 15, "centers")
f(57, "HALF_SIDE")
params(58, "containment", table=None)
f(58, "half", "1/3")
f(60, "K", 6, limits=(2, 16))
f(62, "PAIRS", [[4, 6], [5, 7], [4, 7], [6, 7]])
f(62, "SLOPE_SQUARED")
f(65, "PAD", "1/1050")
f(65, "CONE_ANGULAR")
f(65, "SHOULDERS")
f(66, "CONE_ANGULAR_WIDTH", "1/17")
f(67, "ANGULAR_ENERGY", 756)
params(67, "stiffness", shared_width=None, angular_energy=None, private_ratios=None)
for k in ["PRIVATE", "SHARED", "WIDTH", "RATIOS"]:
    f(68, k, "1/500" if k == "WIDTH" else None)
f(69, "t", [0.0, 0.0005, 0.005, 0.05], 39, "times")
f(70, "addresses", [[3, 4], [4, 6]])
f(71, "PAD_HALF_LENGTH", 0.0009)
f(72, "bracket", ["-1/20", "-1/40"])
f(75, "BASE_PAIRS", [[0, 1], [2, 3], [0, 3], [1, 2]])
params(75, "contact", pairs=None, exterior=None, interior=None)
f(76, "rows", sparse("1/3", 0, 0), 64, "readings")
for k in ["WRITE_TICKS", "RETURN_TICKS", "PAIRS"]:
    f(78, k, 3 if k == "WRITE_TICKS" else None)
f(82, "WRITES", [[0, 1], [2, 3], [0, 3], [1, 2]])


def specialize(i, symbols, expressions, example):
    p = Program(i)
    key = "point"
    p.add(key, len(p.lines), ",".join(symbols), example)
    tpl = ",".join("1.0" for _ in symbols)
    text = f"""
from obelisk_local.study_values import bind as _bind
from sympy import Rational as _R
_point = _bind('point', [{tpl}])
_subs = dict(zip([{",".join(symbols)}], map(lambda x:_R(str(x)),_point),strict=True))
print('Specialization',_subs,{{k:str(v.subs(_subs)) for k,v in [{",".join(f"('{x}',{x})" for x in expressions)}]}})
"""
    p.sites.append(
        {"name": key, "start": len(p.data), "end": len(p.data), "text": text.replace("1.0", "'1'")}
    )


specialize(26, ["n"], ["lam", "residual"], [9])
specialize(144, "srhk", ["F", "disc", "det0"], ["1/2", "1/5", "1/6", "1/7"])
for k in ["WRITE_TICKS", "RETURN_TICKS", "PAIRS"]:
    f(74, k, 3 if k == "WRITE_TICKS" else None, other=78)
params(80, "unpack", box=sparse(-10, 2))
for i, var, ln in [
    (83, "data", 20),
    (146, "src", 9),
    (147, "data", 18),
    (149, "data", 16),
    (156, "data", 18),
]:
    f(i, var, sparse("3/4", "s" if i != 156 else "a", "lo"), ln, "constants")
    if i != 83:
        f(i, "rec", key="certificate")
for i in (84, 161):
    p = Program(i)
    # Independent input for the existing checker, keeping the original checkpoint intact.
    path = "engine/memory/bm010/" + (
        "computations/branch-cover-001/results.json" if i == 84 else "inputs/bm7-local-certificate.json"
    )
    if i == 84:
        p.expr(
            "branch",
            24,
            "ROOT/'computations/branch-cover-001/results.json'",
            sparse("0", "slabs", 0, "proposal", "parameter_midpoint", "lo_numerator"),
        )
        p.sites[-1]["text"] = "ROOT/'candidate.json'"
        p.sites[-1].update(
            fixture=path,
            destination="engine/memory/bm010/candidate.json",
            digest=hashlib.sha256(base(path)).hexdigest(),
        )
    else:
        p.add(
            "certificate",
            0,
            path,
            sparse(
                "7603085813364849986094160176674760893155404510039365830200870834655224782008197217234",
                "cases",
                1,
                "a_interval",
                "lo_numerator",
            ),
        )
        p.sites.append(
            {"name": "certificate", "fixture": path, "digest": hashlib.sha256(base(path)).hexdigest()}
        )
f(85, "data", sparse("0", "slabs", 0, "proposal", "parameter_midpoint", "lo_numerator"), 5, "anchor")
f(86, "stabilizers", [0, 51, 255, 204])
f(87, "PETERSEN", sparse([1, 0], 0))
for i, ln in [(88, 279), (89, 76), (91, 117), (92, 138)]:
    e(
        i,
        "generators",
        ln,
        "parse('1111 0022 0202')" if i < 90 else "parse(gens)",
        [[0, 0, 1, 1], [1, 3, 0, 2]],
    )
e(90, "generators", 337, "gens.split()", [[2, 0, 1, 0], [0, 0, 0, 1]])
p90 = manifest[names[90]]["files"][JOBS[names[90]][0]]["sites"][0]
p90["text"] = "__import__('obelisk_local.study_values',fromlist=['z4']).z4(gens.split())"
f(93, "(p, q)", [[7, 3], [5, 2]], 88, "slopes")
params(93, "fitted", T=None)
for i, ln in [(94, 33), (96, 21)]:
    f(i, "q_", [1, 2, 3, 4], ln, "denominators")
    f(i, "p_", key="numerators")
f(95, "K", 15000, limits=(10, 30000))
f(98, "FAMILIES", sparse([3, 0], "real", 3, 0))
f(98, "k", key="lengths")
f(99, "MARK", sparse([0, 1], 1))
for k in ["H4", "H8", "PAIRS4", "PAIRS8"]:
    f(100, k, "1/10" if k == "H4" else None)
f(101, "CS", [-2, "1/3", 2])
f(102, "phi", ["1/3", "1/2", 5])
f(103, "r", ["1/3", "1/2"], 106, "radii")
params(103, "triangles_holding", lam=None, steps=None)
f(104, "LAMS", [0, "1/4", 1])
e(105, "axis", 83, "[[0, 1], [1, 0]]", [[0, -1], [-1, 0]])
f(106, "GRID", [-3, -1, 0, "1/2", 2])
f(106, "GENS")
f(107, "VALS", [-1, "1/3", 1])
f(108, "READINGS", sparse(["3/5", ["4/5", 0]], 0))
f(109, "pts", sparse([4, 1], 6), 208, "ports")
f(109, "vs", line=646, key="vectors")
params(110, "pyth_vectors", limit=5)
f(111, "n", [2, 3], 61, "ranks")
f(112, "nz", [7, 6, 5, 4, 3, 2, 1])
for i, parent, line in [
    (113, 114, 33),
    (114, 114, 33),
    (115, 115, 151),
    (116, 116, 62),
    (123, 123, 26),
    (129, 129, 63),
    (132, 132, 98),
    (133, 133, 96),
]:
    e(
        i,
        "seed",
        line,
        "20261210" if i < 129 else {129: "46", 132: "1", 133: "7"}[i],
        123 if i < 129 else 9,
        (0, 1000000000),
        parent,
    )
f(114, "phi")
f(115, "test")
f(115, "rng", line=108, key="integers")
f(116, "ts")
f(117, "R", [-2, -1, 0, 1, 2])
f(118, "ghz", [0, 7, 49, 42, 54, 45, 27, 28])
f(119, "PORTS", [0, 1, 2, 3])
for i in [120, 127]:
    for var in ["X", "Z", "J"]:
        f(i, var, [[0, -1], [-1, 0]] if var == "X" else None)
params(121, "run", ns=[2, 4])
for i in (122, 126):
    f(i, "ALL_EDGES", [[0, 1], [1, 2], [2, 0], [0, 3], [3, 4], [4, 1]])
    f(i, "PORTS")
f(123, "PAIRS")
f(124, "RHOS", ["-1/3", 0, "1/2"])
f(125, "vals", [-1, 0, 1])
params(128, "all_games", lo=-2, hi=2)
f(128, "games")
params(129, "corr", V=None, edges=None, a=None, b=None)
f(130, "n", [3, 5], 55, "sizes")
f(130, "t", line=57, key="table")
f(131, "d", [3, 4, 6], 77, "dimensions")
params(132, "action_AB", A=None, B=None)
for i in range(134, 141):
    j = 0 if i == 138 else 3 if i == 140 else 2
    arg(i, "trials", j, 1, 4, None)
    arg(i, "seed", j + 1, 0, 1000000, 234)
    if i in [134, 135]:
        arg(i, "rank", 0, 1, 4, None)
    if i == 140:
        arg(i, "rows", 0, 2, 4, None)
        arg(i, "columns", 1, 2, 5, None)
    if i != 138:
        arg(i, "dimension", j - 1, 2, 7, None)
    if i != 138:
        f(i, "Xs" if i < 138 else "X", line=65 if i == 137 else None, key="initial")
    if i in [134, 135]:
        params(i, "solve_blocks", blocks=None, iters=None)
    if i == 136:
        params(i, "run_parts", parts=None, iters=None)
    if i == 137:
        params(i, "run", parts=None, iters=None)
    if i == 138:
        params(i, "analyse", B=None, S=None)
    if i == 139:
        params(i, "solve_chart", base=None, dirs=None, iters=None, tol=None)
    if i == 140:
        params(i, "solve", iters=None, tol=None)
    f(i, "U", key="samples")
e(141, "seed", 6, "129", 193, (0, 1000000))
f(141, "R", limits=(1, 3))
f(141, "(row, B0, B)", key="solution")
f(142, "phi", [15, 35, 45, 75], 16, "angles")
e(143, "steps", 43, "(0.05, 0.025)", [0.1, 0.05])
f(145, "f", [0, 0.33, 0.67, 1], 28, "fractions")
params(145, "model", r=None, h=None, k=None)
for i in (148, 159):
    arg(i, "nodes", 5, 1, 50, 3)
f(150, "(left, right)", ["0.755", "0.764"], 8, "interval")
f(150, "N", limits=(1, 90))
f(151, "center", ["0.7601"])
f(151, "halfwidth")
for i in [152, 153, 154, 155, 160]:
    parent = 155 if i == 160 else i
    e(i, "radius", 63 if parent < 154 else 55, "'1/1000'", "1/1200", other=parent)
    f(i, "rec", key="certificate", other=parent)
    f(i, "axes", other=parent)
    if i in [152, 153]:
        f(i, "DUAL_SIGNS")
for i in [157, 158]:
    f(i, "rho", [0.0009], key="radii")
    f(i, "rec", key="certificate")
f(162, "U", [[0, 1], [0, -1], [1, 0], [-1, 0]])
f(163, "SQ_W", sparse("1/3", 0, 0))
f(163, "m", line=312, key="sizes")
f(164, "SHORT_WORDS", sparse([1, 0, 1], 4))
e(165, "radii", 66, "range(6)", [0, 2, 4, 5])
f(166, "(u, v)", [0.33, 0.42], key="coordinates")
f(166, "m", limits=(4, 32))
f(167, "row", sparse([0, 1], 1))
f(168, "C", "69/100")
f(169, "C", "73/100")
f(169, "H")
f(170, "first", sparse([0, 1], 1))
for i in (171, 172):
    f(i, "BETA", sparse(1, 1, 1), other=172)
f(173, "D", 3, limits=(1, 4))
f(174, "K", [[0, 0], [1, 1]])
for i in [171, 175]:
    p = Program(i, 175)
    p.expr("gt_bits", 509, "CBAR_TABLE", [0, 1, 5, 7] if i == 175 else None)
    p.sites[-1]["text"] = "__import__('obelisk_local.study_values',fromlist=['bits']).bits('gt_bits',4096)"
    p.defn["inputs"]["gt_bits"]["original"] = (
        "Set bits of the 4096-bit GT cochain, positions 256*u + 16*v + w"
    )
    p.expr("d_bits", 348, "d_pt(a, b, c, d)")
    p.sites[-1]["text"] = (
        "((__import__('obelisk_local.study_values',fromlist=['bits']).bits('d_bits',4096) >> (512*d_idx(a)+64*d_idx(b)+8*d_idx(c)+d_idx(d))) & 1)"
    )
    p.defn["inputs"]["d_bits"]["original"] = "Set bits of the D8 cochain, positions 512*a+64*b+8*c+d"
f(177, "(TL, TR, tp, a, b, c)", [[0.009, 0.005, 0.7, 4, 4, 4]], key="cases")
f(178, "(TL, TR, a, b, c)", [[0.35, 0.18, 4, 4, 4]], key="cases")
params(179, "run", tp=0.6, TL=None, TR=None, Ls=[12, 24, 36, 48], Nk=None)
f(180, "t", [0.16, 0.33, 1.2], 26, "times")
f(181, "tp", ["1/3", "3/4"], 88, "transmissions")
f(181, "T_eq", key="temperatures")
for var in ("BASE", "EXTRA", "TIMES"):
    f(182, var, [0.125, 0.375, 0.75] if var == "TIMES" else None)
params(183, "make_circle", rad=3.5, npts=None)
params(183, "holonomy_loop", loop_pts=None, V0=None)
f(176, "d_32", "5/3", key="loop_weight")

f(43, "SIZES", [12, 32, 64])
e(79, "sizes", 257, "args.size or SIZES", [8])
f(14, "L", key="generator")
f(14, "R", key="reading")
f(14, "ts", key="times")
f(61, "PRIMES")
params(63, "gap", t=None)
for i in (148, 159):
    f(i, "initial", key="boxes")
    f(i, "gate")
    f(i, "src", key="constants")
f(143, "(bv, bu)", line=12, key="boundary")
f(143, "(bv, bu)", line=25, key="comparison_boundary")
f(17, "xs", key="nodes")
f(17, "gx", key="holdout")
f(17, "O0", key="reading")
f(21, "O0", key="reading")
f(22, "xs", key="nodes")
f(22, "O0", key="reading")
f(24, "coeffs", key="witness")
f(24, "ridx", key="row_indices")
f(38, "L", key="generator")
f(60, "(Lsym, V, R)", line=23, key="system")
f(173, "sing", key="singular_vectors")
f(109, "X", key="swap")
f(109, "Z", key="sign")
f(175, "GT_WITNESSES", key="cycles")
# These are numeric computations, not import, path, persistence or reporting functions.
# Install hooks only when the corresponding parameter appears in the request.
functions = {
    0: "slant",
    1: "umul qmul mul zmul act hnf_rows smith matvec transpose zspan_contains build dQi",
    2: "psi Ufrom",
    3: "ext sgn lens",
    4: "umul qmul mul d4 cross1 solve_cycle cross_left d3",
    5: "el add neg mmul actQ spanQ dQi dR dmat delta coh",
    6: "umul qmul mul zmul act hnf_rows smith matvec transpose zspan_contains build",
    7: "cup_pair",
    8: "contrib desc",
    9: "bits",
    10: "gmul sigma tmul toG ext cross_left analyse",
    11: "_bareiss_det _exact_rank _inv _lean_L0 _nullspace",
    12: "info Qperm",
    13: "setup D MI",
    15: "two",
    16: "rank_q det_q padd_shift pmul_scalar padd pmul peval build_rows choose_rows lagrange",
    17: "run_one",
    25: "sym_matrix canonical_sheets gcd_degrees",
    27: "matvec defect bonds witnesses residual",
    28: "mm krylov_exact krylov_mod run_case formula",
    29: "L_E_closed L_IT_closed closed_form_PO_inv matrices",
    30: "pencil",
    31: "bezout",
    32: "cells pencil data",
    33: "pencil stacked kernel",
    34: "coords integer_pencil primes_below charpoly_mod pencil_poly vp newton root_valuations poly_gcd_deg",
    35: "trim pmod pdivmod pgcd interp peval det_mod solve_mod sylvester_res deriv sheet_data pmul psub at_taper sgn_at",
    36: "cells pencil charpoly_int masses_nonzero F_poly reflection_holds trace_powers rho_values interpolate",
    37: "ev spec",
    38: "sensors mixed",
    39: "grid sample",
    40: "contact_generator axis_column open_square initial four_bin_rows",
    41: "sheet laws",
    42: "generator pooled prepare mv mm rank expm_apply fine_pooled",
    43: "aperture equilibrium forecast_equilibrium returns row_gaps conductances",
    44: "check",
    45: "heat_rows reduce_mod certified_rank single_cell_ratio corner_formula two_rate",
    46: "modular_det residue_det addresses difference_rows apply_rows",
    47: "fitted_host compare",
    48: "observed ranges",
    49: "poisson stochastic_rows scaled_interval heat_reads self_read clock cross_clock first_resolved",
    50: "inner_by_moments value multiply_linear recurrence radau path_from_measure construct",
    51: "edges fixtures input_vector equilibrium residue certificate",
    52: "graph kernel upper_units compare",
    53: "rational_path jump_rows decreasing_exponential",
    54: "drive energies add multiply derivative divide_coordinate divide_sum integrate_triangle continuum",
    55: "numerical_witness",
    56: "monopole_gap",
    57: "patch_quadrature physical_pad layer_integrals both_directions monopole_difference",
    58: "containment recover",
    59: "difference shell_bin exact_host",
    60: "exterior vis",
    61: "modmat _mat_mul_mod krylov blind in_blind",
    62: "inverse_radius_integral components readings",
    63: "gap",
    64: "build",
    65: "interval flat_fit cone_pad certify",
    66: "enclosing_millionths certify",
    67: "grid tents stiffness two_cell_parameters read_probability native_read_probability assemble",
    68: "analytic tent lobe_pair simpson_nodes exact_quadrature overlap_squared",
    70: "responses cross_ratio ratio_from_overlap",
    71: "rematched_flat deformed_flat fixture_integrals transfer power_ratio",
    72: "unchanged_extents required_tangential outward sign_change",
    74: "band_powers incremental_gram principal_minors reciprocal_root_bounds coherent_power",
    75: "solve contact basis readings",
    76: "determinant signature calibrate observations",
    77: "pad_hits power_differences",
    78: "port_matrix powers energy simulate",
    79: "product bracket contains_zero decimal_box pad_contact classify evaluate",
    80: "unpack distance relation",
    81: "dd within",
    82: "contact geometry observations prod sub add div ab",
    86: "commutes carrier",
    87: "wedge pairing form_assignments",
    88: "span pair_momenta",
    89: "span current_blocks supports",
    90: "digits encode add q beta bq bb lift supports against",
    91: "span z11",
    92: "span exact_numerator",
    93: "zeta beta fitted kappa",
    94: "kappa_hex_pred",
    95: "zeta beta",
    96: "g_norm",
    97: "verdict",
    98: "br transport_matrix mm det tr apply hol P",
    99: "rails coarsest braid",
    100: "mm inverse hmax step_table divider",
    101: "points flow conj shadow min_divider sweep",
    102: "shadow inverse report is_character",
    103: "in_triangle diamond edge_grid triangles_holding",
    104: "par step factorises case",
    105: "c cadd cmul mat mm madd dag kron scal proj anticommute internal_channel",
    106: "mm inv in_reading points shadow min_divider bracket run",
    107: "flow mm xval shadow min_div",
    108: "circle mu divides",
    109: "mul tr val det contact pythagorean_dirs tl_from_ports",
    110: "mmul kron mconj madd rank realvec herm_basis fixed_dim fixed_basis pyth_vectors",
    111: "monos sq1_mono rank restrict essential_dim",
    112: "om addG jmap make solve_f2 faces",
    114: "R mul kron add",
    115: "mul add sub tr det inv comm app br sq element fix cross",
    116: "br num den ratio app det det4 concyclic_det",
    117: "br",
    118: "symp ycount support",
    120: "kron mul neg tr w",
    121: "artanh_series ln_bounds xlogx_bounds f_bounds fp_bounds H_sign tangent_bracket certify_n",
    122: "degs components regular_parts ecost rep pot cycle_vector",
    124: "prod_s law h marginal",
    125: "app cross quad rest norm field",
    126: "br el comm trmul omega resultant meet degs comb3",
    127: "kron mul tr tp lin",
    128: "E is_ess_def ess_set swap all_games port_sharing",
    129: "corr shift oplus D b1",
    130: "Q chi_info hidden_table block_entropy_bits rank",
    131: "k_root_optimum quadratic_closed_form forgetting_defect prod_signs",
    132: "mul sub add tr det2 comm inv q action_AB duality quot T proj",
    133: "sigma is_level dim_of rand_sub perp comb hook U_family X_family extension_space maximal",
    134: "solve_blocks",
    135: "solve_blocks chart_r",
    136: "run_parts chart",
    137: "rho smin chart gf_coords chart_bases rechart_gf rechart run",
    138: "rank inter null analyse",
    139: "solve_chart verify",
    140: "sig_batch grad_batch sumzero_basis solve verify",
    142: "ratio best_vertex_beta",
    145: "model",
    146: "interval intersect maximize",
    147: "iv intersect point maxup",
    148: "enc_iv addp cross numerator linexp con poly_bounds merge covered",
    149: "dec",
    152: "dec absI point upper",
    153: "dec absI point upper",
    154: "dec absI point upper",
    155: "dec absI point upper",
    156: "iv intersect point maxup",
    157: "dec add_prob",
    158: "dec add_prob",
    159: "enc_iv addp cross numerator linexp con poly_bounds merge covered",
    162: "Ltarget err",
    163: "mat_mul mat_det mat_rank mat_inv",
    164: "bisect_sqrt mat_mul col_stoch bounded_readout gate_sixty_A gate_sixty_B diamond_mat rot_sq_TA rot_sq_TB rot_sq_P word_mat",
    165: "checkbit pair T step occ assignments rate",
    167: "determinant",
    168: "nonnegative weight equality_faces corners cut weight_polytope intervals definite negative",
    169: "scalar moment paired classify energy",
    170: "rotate dot delta",
    172: "digits encode add q beta span perp isotropic_subgroups self_dual_codes group_type residual shadow ramond_trace residue_rank",
    173: "bq bb span2 basis q4 add4 beta4 lift lifts_of",
    174: "kmul act_word act_bits class_key to_word in_code fixed_odd_codes",
    175: "d_mul d_conj d_w d_pt d_rep_mask d_beta d_omega_g is_coboundary_mod1 enumerate_H3_classes count_minimal_boundaries gt_omega_half gt_closed4 gt_solve_gf2_coboundary",
    176: "qd_pow_delta qd_rank nc_pairings loops loop_table ldlt_pivots frac_rank quad_form mat_mul_qi",
    177: "trans setup hmat Jmod",
    178: "corr K J eta",
    179: "s run",
    181: "mat_mul_frac mat_pow_frac cheb_frac excess_frac pull_frac lor_frac det_form_frac",
    182: "cells_of protocol errors",
    183: "holonomy_loop make_circle comm_norm",
}


def hook(i, fn, other=None, prefix="call_"):
    p = Program(i, other)
    funcs = [n for n in p.t.body if isinstance(n, ast.FunctionDef) and n.name == fn]
    if not funcs:
        raise ValueError((i, fn))
    node = funcs[0]
    args = [
        a.arg
        for a in node.args.args + node.args.kwonlyargs
        if a.arg.lower()
        not in {
            "rng",
            "path",
            "dest",
            "output",
            "filename",
            "name",
            "self",
            "cls",
            "cap",
            "timeout",
            "seconds",
            "check",
            "sympy_check",
            "check_cocycle",
            "check_stack",
            "verbose",
            "maker",
            "mk",
            "host",
            "file",
            "mod",
            "kind",
            "fn",
            "f_fn",
            "p_fn",
            "cocycle_fn",
            "pi_fn",
            "base_psi_fn",
        }
    ]
    if not args:
        return
    key = prefix + fn
    p.add(key, node.lineno, ast.unparse(node.args), parameters=args)
    a = sum(map(len, p.lines[: node.lineno - 1]))
    p.sites.append(
        {
            "name": key,
            "start": a,
            "end": a,
            "text": f"@__import__('obelisk_local.study_values',fromlist=['probe']).probe('{key}')\n",
        }
    )


for i, funcs in functions.items():
    for fn in funcs.split():
        hook(i, fn)
for i, children in [
    (113, range(114, 130)),
    (171, [172, 173, 175, 176]),
    (141, [137]),
    (7, [0]),
    (8, [3]),
    (9, [10]),
    (74, [78]),
    (160, [153, 155]),
]:
    for other in children:
        for fn in functions.get(other, "").split():
            hook(i, fn, other, "call_" + names[other] + "_")

# Additional numerical readouts from the pinned checker before historical witness assertions.
for i in (171, 175):
    p = Program(i, 175)
    for key, line, text in [
        (
            "gt_bits",
            702,
            "print('GT GF(2) coboundary test by subgroup mask (order <= 8)', {m:gt_solve_gf2_coboundary([x for x in range(32) if (m>>x)&1],gt_omega_half) for m in subs if m.bit_count()<=8},flush=True)",
        ),
        ("d_bits", 350, "print('D8 loop pairing',j_val,flush=True)"),
    ]:
        a = sum(map(len, p.lines[: line - 1]))
        p.sites.append({"name": key, "start": a, "end": a, "text": "    " + text + "\n"})


def readout(i, name, line):
    p = Program(i)
    node = next(
        x
        for x in ast.walk(p.t)
        if isinstance(x, ast.Assign) and x.lineno == line and ast.unparse(x.targets[0]) == name
    ).value
    a = sum(map(len, p.lines[: node.lineno - 1])) + node.col_offset
    b = sum(map(len, p.lines[: node.end_lineno - 1])) + node.end_col_offset
    original = p.data[a:b].decode()
    key = "result_" + str(line)
    text = f"__import__('obelisk_local.study_values',fromlist=['record']).record('{key}',({original}))"
    if any(a <= site.get("start", -1) < b for site in p.sites):
        # Preserve independent substitutions within the original right-hand side.
        a = b
        text = f"; __import__('obelisk_local.study_values',fromlist=['record']).record('{key}',{name})"
    p.sites.append({"name": key, "start": a, "end": b, "text": text, "readout": True})
    p.defn.setdefault("readouts", {})[key] = {"line": line, "variable": name}


for i, var, line in [
    (3, "ch", 22),
    (4, "c3cyc", 47),
    (30, "fpoly", 35),
    (40, "actual", 192),
    (43, "runs", 173),
    (45, "result", 151),
    (47, "data", 148),
    (49, "data", 162),
    (50, "(intervals, q)", 189),
    (51, "result", 119),
    (52, "result", 164),
    (53, "graph", 188),
    (54, "values", 143),
    (55, "small_tilt_hi", 49),
    (57, "(dipoles, monopoles)", 132),
    (62, "refined", 59),
    (65, "actual", 215),
    (66, "(A, B, C)", 54),
    (74, "(powers, coherent_power_observed)", 101),
    (75, "(a, b)", 52),
    (76, "result", 78),
    (78, "cert", 223),
    (79, "(result[kind], uncertain)", 235),
    (82, "(l, h, s)", 127),
    (83, "iv", 21),
    (88, "res", 281),
    (89, "(_, gl, gr)", 76),
    (91, "(K, const, _)", 117),
    (92, "red", 139),
    (94, "hex_pts", 40),
    (96, "pts", 31),
    (108, "mus", 42),
    (113, "(ok11, ch)", 58),
    (150, "result", 14),
    (163, "T", 166),
    (167, "active", 35),
    (168, "threshold", 191),
    (169, "h", 26),
    (170, "V", 89),
    (171, "fresh", 9),
    (173, "odd_by_rank", 132),
    (174, "result", 185),
    (175, "val", 711),
    (176, "G3_32", 377),
]:
    readout(i, var, line)


# The comparison file is always the historical four-block catalogue.
p = Program(173)
p.sites.append(
    {
        "name": "d",
        "start": sum(map(len, p.lines[:135])),
        "end": sum(map(len, p.lines[:136])),
        "text": "    orbits, cat = 0, [0] * 5  # pinned d=4 comparison data\n",
    }
)


# Selected transitive helpers. These module paths are fixed by the pinned inventory.
def helper(i, idx, funcs):
    path = sorted(z.namelist())[idx].removeprefix("obelisk-v6/")
    assert path.endswith(".py")
    for fn in funcs.split():
        hook(i, fn, path, "call_" + Path(path).stem + "_")


helper(143, 2071, "solve scheme_residual stress_energy_residual gaussian_goursat")
helper(
    166,
    2079,
    "ring_shift polarized_ring_bridge polar_isometry companion_winding_number contour_winding_number disordered_ring_cut domain_wall_bridge chiral_scattering_matrix port_reflection_polarity fourier_coarsening_isometry cone_taper_pyramid taper_pyramid_diagnostics",
)
helper(180, 2075, "stochastic_map markov_step configs site_op eta translation critical_ising kramers_wannier")
for i in [182, 183]:
    helper(i, 2069, "_grid _radial_modes resolved_matrices basis_values observables")
    helper(
        i,
        2074,
        "potential profile_and_gradient cone_quadrature smooth_operators normalized_values smooth_ring conditioning",
    )
helper(183, 2067, "build_apex_interior interior_transfer")
helper(
    183,
    2068,
    "singular_mode renormalized_energy sector_quadrature apex_channel validated_spectrum singular_distance lifted_projector extended_operators axisymmetric_parts axisymmetric_spectrum",
)
helper(
    183,
    2073,
    "cone_host meridional_amplitude hat angular_matrices meridional_matrices native_operators roughness pairing_generator gate footprint_columns ring_cells",
)
helper(43, 1648, "cut_cylinder")
helper(56, 1684, "angle_slopes magnitude_bounds decimal_bounds")
helper(59, 1691, "flat_comparisons flat_controls partner_comparisons shell_comparisons")
helper(66, 1707, "tent_pieces cone_integrals")
helper(70, 1717, "timing_certificate")
for i in [150, 151]:
    helper(i, 1900, "point interval intersect hull equations jac norm mulvec inspect")
    helper(i, 1902, "tr equations propose")
for i in (94, 96):
    for idx, functions_in_cell in [
        (2125, "zeta beta"),
        (2130, "sqfree_part primes_of kappa_pred r2"),
        (2131, "cone_R"),
        (2132, "factor kappa_pred2"),
    ]:
        helper(i, idx, functions_in_cell)
    f(i, "alpha_irr", key="irrational_slope", other=sorted(z.namelist())[2126].removeprefix("obelisk-v6/"))
helper(94, 2136, "cone_R_hex Lchi3")
helper(94, 2137, "per_height_hex S_brute")
f(96, "alpha2", key="second_slope", other=sorted(z.namelist())[2127].removeprefix("obelisk-v6/"))
for i in [11, 12, 13, 14, 15, 38, 40, 42, 60, 61, 63, 73]:
    helper(i, 1688, "rings Cone3D Cone3DExactArea FlatMeridian OrderedTable MatchedCylinder WeightedTable")
for i in [11, 12, 13, 14, 15, 38, 40, 73]:
    for fn in ("generator", "pooled", "fine_pooled", "prepare", "expm_apply"):
        hook(i, fn, 42, "call_evaluate_")
for i in (17, 19, 20, 21, 22, 23, 24):
    for fn in ("build_rows", "rank_q", "det_q", "choose_rows", "peval", "lagrange", "fine_pooled", "L0L1"):
        hook(i, fn, 16, "call_allg2_")
for i, other in [
    (15, 61),
    (38, 61),
    (69, 67),
    (69, 68),
    (73, 61),
    (77, 75),
    (77, 78),
    (81, 79),
    (81, 82),
    (97, 100),
]:
    for fn in functions[other].split():
        hook(i, fn, other, "call_" + names[other] + "_")

f(119, "AGENTS")
f(123, "ws", key="weights")
f(180, "N", line=36, key="sites")
f(180, "(t1, t2)", key="step_pairs")
f(97, "PAIRS4", other=100)
f(97, "PAIRS8", other=100)
f(97, "H4", other=100)
f(97, "H8", other=100)

# Arbitrary sparse F2-valued four-cochains on the 32-element group.
for i in (175, 171):
    p = Program(i, 175)
    p.add("gt_support", 502, "List all [u,v,w,z] where the four-cochain is 1/2, group elements 0..31")
    a = sum(map(len, p.lines[:502]))
    p.sites.append(
        {
            "name": "gt_support",
            "start": a,
            "end": a,
            "text": "    return F(__import__('obelisk_local.study_values',fromlist=['support']).support((u,v,w,z)),2)\n",
        }
    )
    a = sum(map(len, p.lines[:701]))
    p.sites.append(
        {
            "name": "gt_support",
            "start": a,
            "end": a,
            "text": next(t["text"] for t in p.sites if t["name"] == "gt_bits" and t["start"] == a),
        }
    )


# The two cover verifiers take an explicit state. Leave their saved states and
# source checkpoint untouched. Substitute only their fixed candidate paths.
for i, line, family in ((83, 29, "bm009"), (84, 23, "bm010")):
    p = Program(i)
    path = f"engine/memory/{family}/computations/quadratic-cover-001/results.json"
    p.expr("cover", line, "ROOT/'computations/quadratic-cover-001/results.json'")
    p.sites[-1].update(
        text="ROOT/'candidate_cover.json'",
        fixture=path,
        digest=hashlib.sha256(base(path)).hexdigest(),
        destination=f"engine/memory/{family}/candidate_cover.json",
    )

# Record the measured values before a historic equality or inequality can stop a run.
readout(85, "(l, u)", 10)
readout(85, "x", 11)
readout(97, "cert", 41)
for i, line, expression, label in [
    (160, 14, "json.loads(output.read_text())", "computed_certificate"),
    (169, 21, "C / (5 + C)", "minimum_weight"),
    (168, 214, "W", "weight_matrix"),
]:
    p = Program(i)
    pos = sum(map(len, p.lines[: line - 1])) + p.lines[line - 1].index(expression.encode())
    text = f"__import__('obelisk_local.study_values',fromlist=['record']).record('{label}',{expression})"
    p.sites.append(
        {"name": label, "start": pos, "end": pos + len(expression.encode()), "text": text, "readout": True}
    )
    p.defn.setdefault("readouts", {})[label] = {"line": line, "variable": expression}


p = Program(161)
path = "engine/memory/bm010/computations/local-replay-data-001/results.json"
p.add("local_data", 0, path)
p.sites.append({"name": "local_data", "fixture": path, "digest": hashlib.sha256(base(path)).hexdigest()})


# Use the same analysis function on a supplied basis without requiring the
# random search to find that particular matrix. Preserve the original search.
p = Program(138)
p.add("basis", 44, "1 to 14 independent sum-zero rows of length 16 (real or [re,im])")
pos = sum(map(len, p.lines[:43]))
p.sites.append(
    {
        "name": "basis",
        "start": pos,
        "end": pos,
        "text": """    from obelisk_local.study_values import bind as _bind, record as _record
    _basis = _bind('basis', np.zeros((5,16),dtype=complex))
    if not (1 <= len(_basis) <= 14 and _basis.shape[1]==16 and np.linalg.matrix_rank(_basis)==len(_basis) and np.max(np.abs(_basis.sum(axis=1))) < 1e-9):
        raise ValueError('Expected independent sum-zero basis rows of length 16')
    _analysis = analyse(_basis,np.random.default_rng(seed))
    print('Submitted basis',_record('basis_analysis',_analysis),flush=True)
""",
    }
)
p.defn.setdefault("readouts", {})["basis_analysis"] = {"line": 44, "variable": "analyse(basis)"}


def finish():
    assert (
        hashlib.sha256(" ".join(names).encode()).hexdigest()
        == "6a02c8c54882d026dd1f552751e8e3907984cb9f0bb38d363e2dd4be31011ed1"
    )
    for job, entry in manifest.items():
        assert entry["example"], job
        for path, record in entry["files"].items():
            data = base(path)
            for site in record["sites"]:
                if "start" in site:
                    ast.parse(
                        data[: site["start"]] + site["text"].encode() + data[site["end"] :], filename=job
                    )
    raw = json.dumps(manifest, sort_keys=True, indent=1).encode() + b"\n"
    (ROOT / "_studies.json").write_bytes(raw)
    import csv

    with (ROOT.parents[1] / "docs/study_inputs.tsv").open("w") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(("job", "key", "kind", "parameters", "source", "line"))
        for job in sorted(manifest):
            for key, spec in sorted(manifest[job]["inputs"].items()):
                writer.writerow(
                    (
                        job,
                        key,
                        "invocation" if "parameters" in spec else "data",
                        ",".join(spec.get("parameters", ())),
                        spec["source"],
                        spec["line"],
                    )
                )

    p = ROOT / "study.py"
    p.write_text(
        re.sub('DIGEST = "[^"]+"', 'DIGEST = "' + hashlib.sha256(raw).hexdigest() + '"', p.read_text())
    )
    print(len(manifest), "studies", sum(len(x["inputs"]) for x in manifest.values()), "inputs")


if __name__ == "__main__":
    finish()
