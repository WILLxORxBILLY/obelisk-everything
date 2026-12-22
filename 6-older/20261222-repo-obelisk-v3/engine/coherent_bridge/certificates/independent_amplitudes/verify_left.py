"""Critical pullback for ordered spacings s+r <= 0. The third internal axis is s."""

import argparse
from functools import partial
import hashlib
from pathlib import Path
from tempfile import TemporaryDirectory

import numpy as np

from generate import gram, write_gram
from verify import Block, UNIT, compile_kernel
from verify_reversed import CHARTS, apply_chart, chart_map

HERE = Path(__file__).resolve().parent
FAR_CHARTS = ("amplitude", "imbalance", "mixed", "small")


def verified_input(directory, e, site):
    name = f"H{e}{site}.bin"
    path = directory / name
    if not path.exists():
        directory.mkdir(parents=True, exist_ok=True)
        write_gram(path, *gram(site, e, left_face=True))
    manifest = dict(line.split()[::-1] for line in (HERE/"left-coefficients.sha256").read_text().splitlines())
    with path.open("rb") as stream:
        assert hashlib.file_digest(stream, "sha256").hexdigest() == manifest[name]


def coordinates(data, *, negative, near_larger=False, powers=None):
    # Input b counts the near amplitude and t counts both amplitudes.
    assert np.all(data["t"] >= data["b"])
    if powers is None:
        data["t"] -= data["b"]  # independent amplitude exponents
        return data["q"] % 2 == 1 if negative else False
    if near_larger:
        data["b"] = data["t"]-data["b"]
    return apply_chart(data, powers, negative)


def boxes(factors):
    # The omitted corner has 4*|r|^2 > 3, with |r| the smaller interior magnitude.
    n = len(factors)
    cuts = {2: ((15,16),(15,16)), 3: ((31,32),(31,32),(119,128))}[n]
    numerator = denominator = 1
    box = [UNIT]*5
    for axis,(p,d) in zip(factors,cuts):
        numerator *= p
        denominator *= d
        box[axis] = (0,p,d)
        yield tuple(box)
        box[axis] = (p,d,d)
    assert 4*numerator**2 > 3*denominator**2


def check_chart(directory, kernel, order, name, negative):
    verified_input(directory, 0, 0)
    powers, factors = chart_map(name)
    mapping = partial(coordinates, negative=negative, near_larger=(order=="near"), powers=powers)
    block = Block(directory,kernel,0,0,"exterior",source_map=mapping)
    for index,box in enumerate(boxes(factors)):
        block.q_box(box[0],remaining=box[1:])
        print(f"Certified {order} {name} negative={negative} box={index}", flush=True)


def exterior(directory, kernel, negative):
    for e in (1,2,3):
        for site in range(4):
            verified_input(directory,e,site)
            block = Block(directory,kernel,e,site,"exterior",source_map=partial(coordinates,negative=negative))
            block.q_box(UNIT)
            print(f"Certified E^{e} site={site} negative={negative}",flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work-dir",required=True,type=Path)
    parts = ["exterior"]+[f"{order}-{name}" for order,names in (("far",FAR_CHARTS),("near",CHARTS)) for name in names]
    parser.add_argument("--part",choices=parts)
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    directory = args.work_dir/"left-face"
    with TemporaryDirectory() as tmp:
        kernel=compile_kernel(tmp)
        for part in parts if args.part is None else [args.part]:
            for negative in (False,True):
                if part == "exterior":
                    exterior(directory,kernel,negative)
                else:
                    order,name=part.split("-")
                    check_chart(directory,kernel,order,name,negative)


if __name__ == "__main__":
    main()
