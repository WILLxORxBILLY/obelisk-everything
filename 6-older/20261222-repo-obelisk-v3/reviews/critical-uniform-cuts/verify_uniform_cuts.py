#!/usr/bin/env python3
"""Independent reconstruction of the two reported uniform quartic cuts.

Run: python3 verify_uniform_cuts.py
Dependencies: sympy and mpmath. No python-flint dependency is required.
This is not the absent original Perplexity checker or its claimed hash.
"""

from pathlib import Path
import json
import platform
import subprocess
import sys

import mpmath
from mpmath import iv
import sympy as sp


ROOT = Path(__file__).resolve().parent


def exact_defect_identities():
    y = sp.symbols("y", real=True)
    denominator = 4*y**4-4*y**2+9
    du = 4*(2*y**4+y**2+6)/(9*denominator)
    dv = 4*(-4*y**4+10*y**2+3)/(9*denominator)
    cross_re = 4*y/denominator
    cross_im_over_sqrt2 = -4*(1-y*y)/(3*denominator)
    c_abs2 = (4+2*y*y)/denominator
    assert sp.cancel(dv-(sp.Rational(4,3)*c_abs2-sp.Rational(4,9))) == 0
    assert sp.cancel(sp.Rational(4,9)-du-4*(1-y*y)*(3-2*y*y)/(9*denominator)) == 0
    assert sp.cancel(du*dv-cross_re**2-2*cross_im_over_sqrt2**2
                     -32*y*y*(1-y*y)/(81*denominator)) == 0
    # Reconstruct the original defect's coefficients, with gamma=p+i*sqrt(2)*q.
    p, q, a, b = sp.symbols("p q a b", real=True)
    e = 2-2*y*y
    left = 1/(1+2*(y-1)**2)-sp.Rational(1,9)
    right = 1/(1+2*(y+1)**2)-sp.Rational(1,9)
    original = ((a+b)*(left+right)/2+p*(left-right)
                +e*(1-e)*(b-a)/(3*denominator)+8*e*q/(3*denominator))
    reconstructed = du*a+dv*b+2*(cross_re*p-2*cross_im_over_sqrt2*q)
    assert sp.cancel(original-reconstructed) == 0
    print("PASS exact endpoint-defect identities and PSD determinant.")


def scalar_covers():
    iv.dps = 30
    Q = lambda n, d=1: iv.mpf(n)/d
    counts = 512
    results = {}
    for label, budget, threshold in (
        ("budget_half", Q(1,2), Q(1,1000)),
        ("moment_19_40", Q(1), Q(1,10000)),
    ):
        lower = None
        minimizing_box = None
        for i in range(counts):
            left = Q(1,2)+Q(i,6*counts)
            right = Q(1,2)+Q(i+1,6*counts)
            overlap = iv.mpf([left.a,right.b])
            mu = ((Q(427,1000)*overlap+Q(360,1000))**2
                  if label == "budget_half" else Q(19,40))
            bracket = (1+budget)*mu-(budget+Q(2,3))*overlap+Q(2,9)
            # These two covers stay on the positive-bracket branch.
            assert bracket.a > 0
            defect_cap = (Q(4,3)*overlap
                          +Q(4,3)*iv.sqrt(budget*(Q(4,3)*overlap-Q(4,9))))
            margin = (2*bracket**2-Q(4,27)*(Q(2,3)-overlap)
                      -Q(11,2700)*defect_cap)
            assert margin.a > threshold
            if lower is None or margin.a < lower:
                lower = margin.a
                minimizing_box = i
        results[label] = {
            "boxes": counts,
            "minimum_lower_endpoint": str(lower),
            "minimizing_box_index": minimizing_box,
            "certified_threshold": "1/1000" if label == "budget_half" else "1/10000",
        }
        print(f"PASS {label}: {counts} closed boxes; minimum lower endpoint {lower}")
    return results


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    exact_defect_identities()
    subprocess.run([sys.executable,str(ROOT/"check_feature_witness.py"),
                    "--output",str(ROOT/"feature_witness_result.json")],
                   check=True,stdout=subprocess.DEVNULL)
    witness = json.loads((ROOT/"feature_witness_result.json").read_text())
    assert witness["status"] == "PASS"
    print("PASS supporting vector: exact rational Sturm proof on the full closed interval [-1,1].")
    covers = scalar_covers()
    result = {
        "status": "PASS",
        "method": "Independent reconstruction: exact rational identities, exact Sturm counts, and outward intervals",
        "source_commit": "a2321fc9b2202ff3b21fa2a3f172cd71cd48687c",
        "source_sha256": witness["source_sha256"],
        "domain": {"overlap": ["1/2","2/3"],"levels": ["-1","1"],"finite_dimension": "arbitrary"},
        "scalar_covers": covers,
        "software": {"python": platform.python_version(),"sympy": sp.__version__,"mpmath": mpmath.__version__,"interval_dps": iv.dps},
        "non_claims": ["Does not authenticate or replay the absent original Perplexity checker.",
                       "Does not close the high-budget, low-second-moment complement.",
                       "Does not certify the reported random-sample percentage as a volume statement."]
    }
    (ROOT/"result.json").write_text(json.dumps(result,indent=2)+"\n")
    print("All independent uniform-cut checks passed.")


if __name__ == "__main__":
    main()
