"""Maintainer-only extraction of trusted arithmetic from the pinned memory collection.

No request can reach this script. It strips drivers, fixture reads, argument parsing,
printing and output files before creating ordinary importable Python source.
"""

import ast
from pathlib import Path
from textwrap import indent

from obelisk_local.snapshot import archive

DIR = Path(__file__).resolve().parents[1] / "src/obelisk_local/_native/boundary"
DIR.mkdir(exist_ok=True)
(DIR / "__init__.py").write_text(
    '"""Pinned, adapted boundary-memory arithmetic. See scripts/vendor_boundary.py."""\n'
)


def read(file, prefix="bm010/checks/"):
    with archive() as z:
        return z.read("obelisk-v6/engine/memory/" + prefix + file + ".py").decode()


def part(text, start, end=None):
    return text[text.index(start) : text.index(end, text.index(start)) if end else None]


def save(name, s):
    # The historical product ab = 1/sqrt(3) remains the default. Supply a rational
    # product to vary both retentions consistently through differentiation and replay.
    if name == "arith":
        s = s.replace("def pencil(a,r,h):", "def pencil(a,r,h,ab=None):").replace(
            "b=1/(Iv(3).sqrt()*a)", "b=1/(Iv(3).sqrt()*a) if ab is None else Iv(ab)/a"
        )
        s = s.replace("def equations(box,stationary):", "def equations(box,stationary,ab=None):")
        s = s.replace(
            "def root_certificate(rec,stationary):", "def root_certificate(rec,stationary,ab=None):"
        )
        s = s.replace("equations(mid,stationary)", "equations(mid,stationary,ab)").replace(
            "equations(box,stationary)", "equations(box,stationary,ab)"
        )
        s = s.replace("Ad.variable(h,2))", "Ad.variable(h,2),ab)").replace(
            "O=pencil(a,r,h)", "O=pencil(a,r,h,ab)"
        )
    if name == "branch":
        s = s.replace("def equations(A,Y):", "def equations(A,Y,ab=None):").replace(
            "c.Ad.variable(Y[1],2))", "c.Ad.variable(Y[1],2),ab)"
        )
        s = s.replace(
            "def inspect(record):", "def inspect(record,ab=None):\n eq_at=lambda A,Y: equations(A,Y,ab)"
        )
        pre, body = s.split(" A=dec(record['parameter_interval'])")
        s = (
            pre
            + " A=dec(record['parameter_interval'])"
            + body.replace("equations(", "eq_at(").replace("c.pencil(A,*domain)", "c.pencil(A,*domain,ab=ab)")
        )
    if name == "proposal":
        s = s.replace("def equations(a,r,h):", "def equations(a,r,h,ab=None):").replace(
            "b=1/(mp.sqrt(3)*a)",
            "b=1/(mp.sqrt(3)*a) if ab is None else mp.mpf(ab.numerator)/ab.denominator/a",
        )
        s = (
            s.replace("def propose(left,right):", "def propose(left,right,ab=None,seed=None):")
            .replace("(mp.mpf('.019435'),mp.mpf('.01725'))", "seed or (mp.mpf('.019435'),mp.mpf('.01725'))")
            .replace("lambda r,h:equations(a,r,h)", "lambda r,h:equations(a,r,h,ab)")
            .replace("v.equations(am,mid)", "v.equations(am,mid,ab)")
        )
    if name == "bounds":
        s = s.replace("for k in ['a','r','h']])", "for k in ['a','r','h']],ab=rec['product'])")
    # Drop the remaining print calls and reject any retained file / process operations.
    mod = ast.parse(s)
    for f in ast.walk(mod):
        if (
            isinstance(f, ast.Expr)
            and isinstance(f.value, ast.Call)
            and isinstance(f.value.func, ast.Name)
            and f.value.func.id == "print"
        ):
            f.value = ast.Constant(None)
        if isinstance(f, ast.Name) and f.id in {
            "Path",
            "argparse",
            "sys",
            "open",
            "exec",
            "eval",
            "os",
            "__import__",
        }:
            raise RuntimeError((name, f.id))
        if isinstance(f, ast.Attribute) and f.attr in {"read_text", "write_text"}:
            raise RuntimeError((name, f.attr))
    result = ast.unparse(mod)
    (DIR / (name + ".py")).write_text(
        "# Generated arithmetic from pinned v6. See scripts/vendor_boundary.py.\n" + result + "\n"
    )


def wrap(name, params, body, ret):
    return f"def {name}({params}):\n" + indent(body.strip("\n") + "\nreturn " + ret + "\n", "    ")


def clean(body):
    return "\n".join(line for line in body.splitlines() if ".read_text()" not in line)


save(
    "hadamard",
    part(read("four_state_hadamard", ""), "from fractions", "def run_four_state")
    + part(read("four_state_hadamard", ""), "def sylvester_hadamard", "def run_hadamard"),
)
save("sixty", part(read("four_state_sixty", ""), "from fractions", "def verify_rotated_square_cutoff"))
save(
    "arith",
    "import math,mpmath as mp,numpy as np\nfrom fractions import Fraction\n"
    + part(read("bm7_interval", "bm010/inputs/"), "SCALE=", "def jacobian"),
)
save("branch", "from . import arith as c\n" + part(read("branch_interval"), "I=c.Iv;"))
save(
    "proposal",
    "from . import branch_interval as v\n".replace("branch_interval", "branch")
    + "from fractions import Fraction as F\nimport mpmath as mp\n"
    + part(read("branch_proposal"), "I=mp.eye"),
)
preamble = """from . import arith as c
from fractions import Fraction as F
import numpy as np
from scipy.linalg import qr
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
"""
out = preamble
out += wrap(
    "capacity",
    "s,r,h,k",
    part(read("core_capacity", "bm009/checks/"), "def model", "rows=[]"),
    "model(r,h,k)",
)
out += wrap(
    "contact",
    "rec",
    clean(part(read("asymmetric_contact"), "I=c.Iv;", "out={")),
    "{k:report(v) for k,v in fields.items()}",
)
out += wrap(
    "gates",
    "rec,src,iterations",
    clean(part(read("gate_confinement"), "I=c.Iv;", "out={")).replace("range(8)", "range(iterations)"),
    "steps[-1]",
)
out += wrap(
    "images", "rec,data,gate", clean(part(read("image_confinement"), "I=c.Iv;", "ap=argparse")), "out"
)
for tag in ["", "dual_"]:
    out += wrap(
        tag + "propose",
        "rec,radius",
        clean(part(read("propose_" + tag + "image"), "def dec", "results=[]")),
        "dict(attempt=attempt(float(radius)),active_labels=labels,selected_columns=cols)",
    )
    proof = clean(part(read("certify_" + tag + "image_peak"), "I=c.Iv;", "out={"))
    proof = proof.replace(
        "pr=[z for z in proposal['results'] if z['rho']==0.001][0]", "pr=proposal['attempt']"
    ).replace("rho=I('1/1000')", "rho=I(radius)")
    out += wrap(
        tag + "verify",
        "rec,proposal,radius",
        proof,
        "dict(lower=str(min(lower)),neumann_margin=str(wmargin),correction_margin=str(qmargin),denominator_power=85,orientation=boxarea.encoded(),correction_bounds=[z.encoded() for z in q],preconditioner=[[z.encoded() for z in row] for row in C],neumann_vector=[z.encoded() for z in w])",
    )
cover = part(read("quadratic_cover"), "G=10**15", "def initial_state")
out += wrap("relaxation", "src,gate,box,orientation", clean(cover), "Model(box,orientation)")
save("bounds", out)
