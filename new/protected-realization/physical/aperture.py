"""Exact eight-symbol synthesis on a relocatable four-site data aperture."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from bank import *
from compiler import rotation
from verify import gate
import numpy as np
from collections import deque
from itertools import product
from functools import reduce
from operator import matmul

# A signed Pauli is (x,z,sign) meaning (-1)^sign X^x Z^z.
def pauli(x,z,s):
    m=np.zeros((16,16),dtype=np.int64)
    for i in range(16):m[i^x,i]=(-1)**(s^parity(i&z))
    return m
I=np.eye(16,dtype=np.int64)
def matrix(w):
    r=I
    n=0
    for a in w:
        assert a in E
        r=(I+pauli(*xz(a),phase(a)))@r
        n+=1
        while n>=2 and not (r%2).any():r=r//2;n-=2
        assert n<=5 and abs(r).max()<16
    return r,n
def route():
    # Uniform cost for conjugating with a positive letter and its seventh power.
    d={a:[a] for a in E}
    todo=deque(E)
    for _ in range(512):
        if not todo:break
        y=todo.popleft()
        for a in E:
            z=P(a,y)
            if z not in d:
                d[z]=[a]*7+d[y]+[a]
                todo.append(z)
    assert len(d)==240
    return d
d=route()
def rot(x,z,s):
    v=next(v for v in A if xz(v)==(x,z))
    return d[v|((phase(v)^s)<<8)]
def one(x,z):
    v=next(v for v in V if xz(v)==(x,z))
    w=[a for a in E if v&a for _ in range(2)]
    if not np.array_equal(matrix(w)[0],pauli(x,z,0)):w+=[1]*4
    return w
def binary(xt,zt):
    # exponent J_2 (1-Z_0)(1-P_1) / 4, multiplied by pi
    return sum([rot(4^xt*j,4^i^zt*j,i^j) for i,j in product((0,1),repeat=2)],[])
def words():
    return dict(H=rot(1,1,0)+one(1,0),X=one(1,0),Z=one(0,1),CX=binary(2,0),CZ=binary(0,2))
def check():
    for v,w in d.items():
        a=v&255
        m,n=matrix(w)
        assert n==1 and np.array_equal(m,I+pauli(*xz(a),phase(a)^(v>>8)))
    for k,w in words().items():
        m,n=matrix(w)
        assert n==(k=='H') and np.array_equal(m,gate((k,0,1) if k.startswith('C') else (k,0)))
        print(k,'positive turns',len(w))
    print('240 signed axes and five full matrices checked, including both borrowed sites')
if __name__=='__main__':
    check()
    Path(sys.argv[1]).write_text(json.dumps(words(),sort_keys=True)+'\n')
