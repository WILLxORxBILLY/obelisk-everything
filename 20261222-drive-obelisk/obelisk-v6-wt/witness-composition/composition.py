"""Composition on signed witness records. Bits are elements of {0,1}."""
from dataclasses import dataclass
from typing import Tuple


@dataclass(frozen=True)
class Record:
    data: Tuple[int, ...]
    y: int
    k: int

    def __post_init__(self):
        if any(v not in (0,1) for v in (*self.data,self.y,self.k)):
            raise ValueError('Expected binary entries')

    def turn(self):
        return Record(self.data,1^self.y,self.k^self.y)


@dataclass(frozen=True)
class Joint:
    data: Tuple[int, ...]
    phases: Tuple[int, ...]
    sign: int


def signed(*parts):
    """The quotient visible to joint disagreement probes."""
    if not parts:
        raise ValueError('Supply at least one record')
    return Joint(tuple(x for w in parts for x in w.data),
                 tuple(w.y for w in parts), sum(w.k for w in parts) % 2)


def balance(joint):
    """Additional decision to share an oriented phase, for fixed factor widths."""
    y,k = 0,joint.sign
    for low in joint.phases:
        k ^= y & low
        y ^= low
    return Record(joint.data,y,k)


def variable_comparison(B, a, b, p, t, s):
    """B is a binary pairing on bit masks in one completed space.
    The intermediate names may be formal expressions in the original probes.
    """
    if not B(a,p) or not B(b,p):
        raise ValueError('p must detect both directions')
    def project(v,x):
        flipped = x ^ v if B(x,v) else x
        return x ^ flipped
    return B(project(a,t),project(p,project(b,s)))
