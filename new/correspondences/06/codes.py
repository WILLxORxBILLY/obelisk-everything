"""Binary channel codes for matrix and three-index interrogation. Standard library."""
from functools import lru_cache
from itertools import product
from math import prod
from operator import xor
from functools import reduce

def total(xs):return reduce(xor,xs,0)
def bits(v):
    while v:
        t=v&-v
        yield t.bit_length()-1
        v^=t
def pack(bs):return sum(b<<i for i,b in enumerate(bs))
def combine(ws,u):return total(ws[i] for i in bits(u))
def rem(a,b):
    while a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

class Field:
    def __init__(self,b):
        self.q=1<<b
        f=next(a for a in range(self.q+1,2*self.q,2)
               if all(rem(a,j) for j in range(2,1<<(1+b//2))))
        self.mul=[[rem(total(x<<i for i in bits(y)),f) for x in range(self.q)] for y in range(self.q)]
        self.inv=[0]+[r.index(1) for r in self.mul[1:]]
    def ev(self,a,x):
        z=0
        for t in reversed(a):z=t^self.mul[x][z]
        return z
