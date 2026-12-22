"""Certificates for the four comparisons needed to test a proposed detector."""
from typing import NamedTuple

class Trial(NamedTuple):
    first: tuple
    advanced: tuple
    baseline: int
    reversed: int
    mixed: int

    @property
    def detects_sign(self):
        return self.baseline != self.reversed

    @property
    def distinguishes(self):
        return tuple(a != b for a,b in (self.first, self.advanced))


def inspect(question, left, right, turn_left, turn_right):
    """Test F(x,y) at fixed probe, in both candidate locations and contexts."""
    u,v=turn_left(left),turn_right(right)
    j=turn_left(u)
    def read(x,y):
        bit=question(x,y)
        if type(bit) not in (int,bool) or bit not in (0,1):
            raise ValueError('A binary reading is required')
        return int(bit)
    base=read(left,right)
    first=read(u,right),read(left,v)
    advanced=read(j,right),read(u,v)
    return Trial(first,advanced,base,advanced[0],base^first[0]^first[1]^advanced[1])

def obstruction(values, question):
    """Find a nonzero mixed rectangle or certify flatness on a finite square."""
    values=tuple(values)
    if not values:
        raise ValueError('Supply a nonempty alphabet')
    o=values[0]
    row=[question(o,y) for y in values]
    for x in values:
        left=question(x,o)
        for y,top in zip(values,row):
            if row[0]^left^top^question(x,y):
                return ((o,o),(x,o),(o,y),(x,y))
    return None
