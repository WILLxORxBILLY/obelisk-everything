"""Exact checks against the original four-column quotient. Python 3."""
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"frontier"))
from trace import echelon, reduce_class
from index_check import bag

def step(x):
    a,b,c,d,e,f=x
    return f,a,b,c^f,d,e

def back(x):
    a,b,c,d,e,f=x
    return b,c,d^a,e,f,a

def move(x,letter):
    count={"a":0,"b":1,"s":-2,"t":2}[letter.lower()]
    if letter.isupper():
        count=-count
    for _ in range(abs(count)):
        x=(step if count>0 else back)(x)
    return x

def check():
    seed=(1,0,0,0,0,0)
    cycle=[seed]
    for _ in range(8):
        cycle.append(step(cycle[-1]))
    assert len(set(cycle))==9 and step(cycle[-1])==seed
    cols=echelon(bag("a"),bag("bbs"))
    zero=(0,)*4
    reps=[reduce_class(bag("b"*i),cols) for i in range(9)]
    assert len(set(reps))==9 and reps[0]==zero
    for i,x in enumerate(cycle):
        print(i,''.join(map(str,x)),reps[i])
        for c in 'abstABST':
            rep=reduce_class(tuple(p+q for p,q in zip(reps[i],bag(c))),cols)
            assert reps[cycle.index(move(x,c))]==rep
    print("All 72 signed transitions verified.")
    joint=set()
    for x in product(range(2),range(18),range(2),range(2)):
        profile=tuple((sum(x)-v)%2 for v in x)
        joint.add((profile,reduce_class(x,cols)))
    assert len(joint)==144
    print("16 recursive profiles x 9 residue classes =",len(joint))
    # Every monic binary polynomial of degree d defines a shift register.
    for d in range(1,7):
        valid=[]
        for mask in range(1<<d):
            v=1
            for n in range(1,10):
                v <<= 1
                if v>>d:
                    v ^= (1<<d)|mask
                if v==1:
                    if n==9:
                        valid.append(mask)
                    break
        assert valid==([9] if d==6 else [])
        print("degree",d,"period-nine feedback masks",valid)
if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    check()
