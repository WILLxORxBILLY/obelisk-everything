"""Bernstein certificate for tau <= sigma at the critical diameter.

Run verify.py for the other half of the amplitude cube. Both verifiers may
use the same --work-dir. The signed spacing here is s/r and b is tau/sigma.
"""

import argparse
import hashlib
from functools import partial
from pathlib import Path
from tempfile import TemporaryDirectory

import numpy as np

from generate import gram, write_gram
from verify import Block, UNIT, compile_kernel, prepare

ZERO_FILE = "H00-centered.bin"
ZERO_DIGEST = "e4ccc042eebc6e86e0b240c7b1f6244682fb3f456bd643bbf5cca31ea91ac96d"
AXES = ("q", "b", "r", "t", "d")  # In chart coordinates: Q,b,U,V,W.
BLOW_UP = {"Q": 0, "b": 1, "V": 3, "W": 4}
CHARTS = ("amplitude", "imbalance", "mixed", *BLOW_UP)


def prepare_zero(directory):
    path = directory / ZERO_FILE
    if not path.is_file():
        directory.mkdir(parents=True, exist_ok=True)
        write_gram(path, *gram(0, 0, sigma_larger=True))
    with path.open("rb") as stream:
        assert hashlib.file_digest(stream, "sha256").hexdigest() == ZERO_DIGEST


def exterior_coordinates(data):
    # (sigma,tau)=(b*T,T) gives b^i*T^(i+j). On (T,b*T) this is b^j*T^(i+j).
    assert np.all(data["b"] <= data["t"])
    data["b"] = data["t"]-data["b"]
    return False


def chart_map(name):
    """Rows encode Q,b,r,T,D and the constant-row divisor as chart monomials."""
    Q,b,U,V,W = np.eye(5, dtype=int)
    if name == "amplitude":
        r,T,D,divisor = U+V,U,2*U+W,2*U
    elif name == "imbalance":
        r,T,D,divisor = U+V,U+W,2*U,2*U
    elif name == "mixed":
        r,T,D,divisor = U,U+V+W,2*U+V,2*U+V
    elif name == "small" or name in BLOW_UP:
        r,T,D,divisor = U,U+V,2*U+V+W,2*U+V
    else:
        raise ValueError(name)
    powers = np.array([Q,b,r,T,D,divisor])
    order = [0,2,1,3,4]
    if name in BLOW_UP:
        pivot = BLOW_UP[name]
        # Each of Q,b,V,W is the largest of the four times its own ratio.
        powers[:,pivot] = powers[:,list(BLOW_UP.values())].sum(axis=1)
        powers[-1,pivot] += 1
        if pivot in (3,4):
            powers[:,[0,pivot]] = powers[:,[pivot,0]]
            order = [pivot if i==0 else 0 if i==pivot else i for i in order]
    # |s|=r*Q. The uncovered high corner is inside the spectral criterion.
    spectral = powers[0]+powers[2]
    assert np.all((spectral==0) | (spectral==1)) and spectral.sum() <= 3
    return powers, [i for i in order if spectral[i]]


def apply_chart(data, powers, negative):
    negate = data["q"] % 2 == 1 if negative else False
    source = [data[key].astype(np.int16) for key in AXES]
    column = data["c"]
    # Divide the constant row once, and its diagonal entry twice.
    divides = (column<10).astype(np.int16)+(column==0)
    for axis, key in enumerate(AXES):
        exponents = sum(x*int(weight) for x,weight in zip(source,powers[:-1,axis]) if weight)
        exponents -= divides*int(powers[-1,axis])
        assert exponents.min() >= 0 and exponents.max() < 100
        data[key] = exponents
    return negate


def spectral_boxes(factors):
    box = [UNIT]*5
    for axis in factors:
        box[axis] = (0,31,32)
        yield tuple(box)
        box[axis] = (31,32,32)
    # All factors in the remaining box are >=31/32. Hence |s| >= (31/32)^3.


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work-dir", type=Path, required=True)
    parser.add_argument("--part", choices=("exterior", *CHARTS))
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    with TemporaryDirectory() as temp:
        kernel = compile_kernel(temp)
        if args.part in (None, "exterior"):
            prepare(args.work_dir)
            for e in (1,2,3):
                for site in range(4):
                    block = Block(args.work_dir,kernel,e,site,"exterior",source_map=exterior_coordinates)
                    block.q_box(UNIT)
                    print(f"Certified exterior E^{e} at site {site}", flush=True)
        if args.part == "exterior":
            return
        prepare_zero(args.work_dir)
        for name in CHARTS if args.part is None else (args.part,):
            powers, factors = chart_map(name)
            for negative in (False,True):
                mapping = partial(apply_chart, powers=powers, negative=negative)
                block = Block(args.work_dir,kernel,0,0,"exterior",source_map=mapping,filename=ZERO_FILE)
                for box in spectral_boxes(factors):
                    block.q_box(box[0],remaining=box[1:])
                print(f"Certified {name}, s {'<=' if negative else '>='} 0", flush=True)


if __name__ == "__main__":
    main()
