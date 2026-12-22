"""Verify all Bernstein block matrices of the independent-amplitude certificate.

    python verify.py --work-dir /path/to/scratch
Use --part for a single zero-exterior chart or the twelve exterior blocks.
"""

import argparse
import ctypes
from fractions import Fraction
from functools import cache
import hashlib
from math import comb
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

import numpy as np
from scipy.sparse import csr_matrix

from generate import generate

HERE = Path(__file__).resolve().parent
UNIT = (0, 1, 1)


def halves(interval):
    low, high, denominator = interval
    return ((2*low, low+high, 2*denominator), (low+high, 2*high, 2*denominator))


def compile_kernel(directory):
    target = Path(directory) / "enclosure.so"
    subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", "-shared", "-fPIC",
                    "-fno-fast-math", "-ffp-contract=off", HERE/"enclosure.cpp", "-o", target],
                   check=True)
    kernel = ctypes.CDLL(str(target))
    double = np.ctypeslib.ndpointer(dtype=np.float64, flags="C_CONTIGUOUS")
    integer = np.ctypeslib.ndpointer(dtype=np.int32, flags="C_CONTIGUOUS")
    kernel.arithmetic_supported.argtypes = []
    kernel.arithmetic_supported.restype = ctypes.c_bool
    assert kernel.arithmetic_supported()
    kernel.certify.argtypes = [ctypes.c_long, ctypes.c_int, double, double]
    kernel.certify.restype = ctypes.c_long
    kernel.transform_axis.argtypes = [ctypes.c_int, ctypes.c_long, double, double, double]
    kernel.transform_axis.restype = None
    kernel.sparse_dot.argtypes = [ctypes.c_int, integer, integer, double, double,
                                  double, double, double, double]
    kernel.sparse_dot.restype = None
    return kernel


@cache
def bernstein(degree, interval):
    left, right, den = interval
    # For x**j, average the products of j entries chosen without replacement
    # from i copies of the right endpoint and degree-i copies of the left.
    rows = [[Fraction(sum(comb(i,k)*comb(degree-i,j-k)*right**k*left**(j-k)
                          for k in range(max(0,j-degree+i),min(i,j)+1)),
                      comb(degree,j)*den**j) for j in range(degree+1)]
            for i in range(degree+1)]
    high = np.array(rows, dtype=float)
    tail = np.array([[float(x-Fraction(float(x))) for x in row] for row in rows])
    return high, tail


def sparse_dot(kernel, pointers, index, high, low, weight, tail):
    out = np.empty(len(pointers)-1)
    remainder = np.empty_like(out)
    kernel.sparse_dot(len(out), pointers, index, high, low, weight, tail, out, remainder)
    return out, remainder


def chart_powers(chart, r, tau, d):
    u = r+tau+2*d
    if chart == "exterior":
        return (r, tau, d), (0,0,0)
    if chart == "0":
        return (u, r, d), (2,0,0)
    if chart == "1":
        return (u, r, tau), (2,0,0)
    if chart == "2":
        return (u, tau+d, d), (2,1,0)
    if chart == "3":
        return (u, tau+d, tau), (2,1,0)
    raise ValueError(chart)


def prepare(directory):
    manifest = dict(line.split()[::-1] for line in (HERE/"coefficients.sha256").read_text().splitlines())
    names = {f"H{e}{site}.bin" for e in range(4) for site in range(4 if e else 1)}
    assert set(manifest) == names
    if any(not (directory/name).exists() for name in names):
        generate(directory)
    for name, expected in manifest.items():
        with (directory/name).open("rb") as stream:
            assert hashlib.file_digest(stream, "sha256").hexdigest() == expected, name


class Block:
    def __init__(self, directory, kernel, e, site, chart, *, source_map=None, filename=None):
        self.kernel = kernel
        self.n = (10,6,3,1)[e]
        dtype = np.dtype([(i, "u1") for i in ("r","q","b","t","d","c","p")] +
                         [("lo","<u8"), ("mid","<u8"), ("hi","<i8")])
        data = np.fromfile(directory/(filename or f"H{e}{site}.bin"), dtype=dtype)
        neg = data["hi"]<0
        assert (data["hi"] == np.where(neg,-1,0)).all()
        lo = np.where(neg, ~data["lo"], data["lo"])
        mid = np.where(neg, ~data["mid"], data["mid"])
        assert int(mid.max()).bit_length() <= 41
        high = ((mid<<12) | (lo>>52)).astype(float)*2.**52
        low = ((lo % np.uint64(2**52))+neg.astype(np.uint64)).astype(float)
        high, low = np.where(neg,-high,high), np.where(neg,-low,low)
        if source_map is not None:
            negate = source_map(data)
            np.negative(high, out=high, where=negate)
            np.negative(low, out=low, where=negate)

        names = ("r","t","d","c","p","b")
        shape = tuple(int(data[i].max())+1 for i in names)
        keys = np.ravel_multi_index(tuple(data[i] for i in names), shape)
        grouped, row = np.unique(keys, return_inverse=True)
        self.nq = int(data["q"].max())+1
        self.nb = shape[-1]
        assert max(self.nq,self.nb) < 100
        size = (len(grouped), self.nq)
        self.high = csr_matrix((high,(row,data["q"])), shape=size)
        self.low = csr_matrix((low,(row,data["q"])), shape=size)
        assert self.high.nnz == len(data) and np.array_equal(self.high.indices,self.low.indices)
        self.magnitude = abs(self.high+self.low)

        no_b, self.b_group = np.unique(grouped//self.nb, return_inverse=True)
        self.b_start = np.r_[0,np.cumsum(np.bincount(self.b_group))].astype(np.int32)
        self.b_index = (grouped % self.nb).astype(np.int32)
        r,t,d,column,component = np.unravel_index(no_b, shape[:-1])
        powers, divisor = chart_powers(chart,r,t,d)
        # In row-major upper-triangle order, the first n entries are row 0.
        divides = ((column<self.n).astype(int)+(column==0)) if e == 0 else 0
        powers = tuple(x-divides*m for x,m in zip(powers,divisor))
        assert min(x.min() for x in powers) >= 0
        self.width = self.n*(self.n+1)
        self.shape = tuple(int(x.max())+1 for x in powers)+(self.width,)
        assert max(self.shape[:3]) < 100
        self.keys = np.ravel_multi_index((*powers,2*column+component), self.shape)
        assert len(np.unique(self.keys)) == len(self.keys)

    def radial_transform(self, array, axis, interval):
        weights = bernstein(self.shape[axis]-1, interval)[0]
        x = np.ascontiguousarray(array.swapaxes(0,axis))
        out = np.empty_like(x)
        self.kernel.transform_axis(len(x), x.size//len(x), weights, x, out)
        return out.swapaxes(0,axis)

    def radial_box(self, raw, magnitude, box, depth=0):
        values, bounds = raw, magnitude
        for axis, interval in enumerate(box):
            values = self.radial_transform(values,axis,interval)
            bounds = self.radial_transform(bounds,axis,interval)
        failed = self.kernel.certify(values.size//self.width, self.n,
                                     np.ascontiguousarray(values), np.ascontiguousarray(bounds))
        if failed < 0:
            return
        index = np.unravel_index(failed, self.shape[:3])
        axes = [i for i,k in enumerate(index) if 0<k<self.shape[i]-1]
        if depth >= 7 or not axes:
            raise ArithmeticError((box,index))
        split = max(axes,key=lambda i: (box[i][1]-box[i][0])/box[i][2])
        for half in halves(box[split]):
            self.radial_box(raw,magnitude,box[:split]+(half,)+box[split+1:],depth+1)

    def b_box(self, q_high, q_low, q_abs, interval, depth=0, radial=(UNIT,)*3):
        weights, tails = bernstein(self.nb-1, interval)
        try:
            for row, tail in zip(weights,tails):
                values, _ = sparse_dot(self.kernel,self.b_start,self.b_index,q_high,q_low,row,tail)
                abs_sum = np.bincount(self.b_group, weights=q_abs*row[self.b_index],
                                      minlength=len(self.keys))
                raw, bounds = np.zeros(self.shape), np.zeros(self.shape)
                raw.ravel()[self.keys] = values
                bounds.ravel()[self.keys] = abs(values)+1e-14*abs_sum
                self.radial_box(raw,bounds,radial)
        except ArithmeticError:
            if depth >= 2:
                raise
            for half in halves(interval):
                self.b_box(q_high,q_low,q_abs,half,depth+1,radial)

    def q_box(self, interval, depth=0, remaining=(UNIT,)*4):
        weights, tails = bernstein(self.nq-1, interval)
        try:
            for row, tail in zip(weights,tails):
                high, low = sparse_dot(self.kernel,self.high.indptr,self.high.indices,
                                       self.high.data,self.low.data,row,tail)
                self.b_box(high,low,self.magnitude@row,remaining[0],radial=remaining[1:])
        except ArithmeticError:
            if depth >= 4:
                raise
            for half in halves(interval):
                self.q_box(half, depth+1, remaining)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work-dir", required=True, type=Path)
    parts = ("exterior","0","1","2","3")
    parser.add_argument("--part", choices=parts)
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    prepare(args.work_dir)
    with TemporaryDirectory() as temp:
        kernel = compile_kernel(temp)
        for chart in parts if args.part is None else (args.part,):
            if chart == "exterior":
                for e in (1,2,3):
                    for site in range(4):
                        Block(args.work_dir,kernel,e,site,chart).q_box(UNIT)
                        print(f"Certified exterior block E^{e} site={site}", flush=True)
                continue
            block = Block(args.work_dir,kernel,0,0,chart)
            for half in halves(UNIT):
                block.q_box(half,1)
                print(f"Certified chart {chart} on q in {half[0]}/2 to {half[1]}/2",flush=True)


if __name__ == "__main__":
    main()
