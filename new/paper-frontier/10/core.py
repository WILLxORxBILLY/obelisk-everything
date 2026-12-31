"""Controlled preparations. The two names stand for independent copies of a cube."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import sys
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'07-walk'))
sys.path.insert(0,str(root/'08'))
from pairfold import trace,rows,cells,advance,F
from orders import four
assert __debug__
def rect(i,j):
    assert i>j>=1
    return [(i,j,1),(i-1,j-1,1),(i-1,j,-1),(i,j-1,-1)]
trades=[rect(3,1),four()]
worlds=list(product(range(2),repeat=2))
def store(n,w):
    a=[[0]*n for _ in range(n)]
    for bit,D in zip(w,trades):
        for i,j,s in D:
            if s==2*bit-1:a[n-1-i][n-1-j]+=1
    assert sum(map(sum,a))==6
    return a
def signals(n,T):
    return [trace(store(n,w),T)for w in worlds]
def numerators(n=6,T=12):
    histories=signals(n,T)
    return [[[int(4**t*h[t][i])for h in histories]for i in range(n//2)]for t in range(T+1)]
B=[22,41,73,134,97,146,148,104]
E=[1<<i for i in range(8)]
U=[14,13,11,7]+E[4:]
def hit(x,y):return sum((b&y).bit_count()for i,b in enumerate(B) if x>>i&1)%2
def turn(x,y):return y^(x*hit(x,y))
def echo(F,x,y,returning=None):
    z=0
    for v,w in zip(F,F if returning is None else returning):
        z^=turn(w,turn(x,turn(v,y)))^y
    return z
def same(F,x,y):
    z=0
    for v in F:z^=v*(hit(v,x)*hit(v,y))
    return z
def dual(x):
    return sum(hit(x,e)<<i for i,e in enumerate(E))
def product_word(F,x,y):
    return same(F,inv[x],inv[y])
inv={dual(x):x for x in range(256)}
assert len(inv)==256
def xor(items):
    a=0
    for i in items:a^=i
    return a
