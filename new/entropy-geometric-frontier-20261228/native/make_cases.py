"""Generate deterministic native source from explicit case products. No randomness."""
from itertools import product
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
WRITE = sys.argv[1:] == ['--write']


def fixture(name, rows, rules, fields, claims):
    pre = f"# {rules}\nmodel {name} {{ case {len(rows)} }}\n"
    columns = zip(*rows, strict=True)
    for field, vals in zip(fields.split(), columns, strict=True):
        pre += f"read {field} = " + str(list(vals)) + "\n"
    contents = pre + claims
    path = HERE / (name + ".obl")
    if WRITE:
        path.write_text(contents)
    else:
        assert contents == path.read_text(), path


def back(a, b, c, d, u, v):
    if a != b and c != d:
        return 0
    if a == b and c == d and a != c:
        return 1 - u * v
    return u * v


bits = list(product(range(2), repeat=6))
fixture("Return", [(*row, 1, back(*row)) for row in bits],
        "F10-F12, F15-F17. Fresh synthesis of the signed expectation. See README.",
        "a b c d u v one expected", """
read ab = other(a,b)
read cd = other(c,d)
read bothSplit = change(ab,cd)
read neitherSplit = change(other(one,ab),other(one,cd))
read flipped = change(neitherSplit,other(a,c))
read rare = change(u,v)
read answer = other(change(other(one,bothSplit),rare),flipped)
read zero = other(one,one)
prove force(zero,0,other(answer,expected),0)
prove force(bothSplit,1,answer,0)
prove force(flipped,1,answer,"free")
refute covers([ab,cd,u,v],answer)
prove covers([bothSplit,flipped,rare],answer)
prove derive([bothSplit,flipped,rare],answer)
refute derive([bothSplit,rare],answer)
""")

fixture("Twins", [(*row, 4*row[0]+2*row[1]+row[2]) for row in bits],
        "F11-F12, F15-F17. x is the first triple. The second triple is hidden.",
        "x1 x2 x3 y1 y2 y3 x", """
read f = other(other(change(x1,y1),change(x2,y2)),change(x3,y3))
read near = other(f,change(y1,y2))
read g = other(f,change(change(y1,y2),y3))
prove covers(x,[x1,x2,x3])
prove covers([x1,x2,x3],x)
refute perp([x1,x2,x3])
prove perp([x1,x2,x3,y1,y2,y3])
refute covers(x,f)
refute covers(x,g)
prove covers([f,y1,y2],near)
refute covers([f,y1,y2],g)
prove covers([f,y1,y2,y3],g)
refute derive([x1,x2,x3],g)
""" + "".join(f'prove force(x,{i},f,{0 if i==0 else chr(34)+"free"+chr(34)})\n'
              f'prove force(x,{i},g,"free")\n' for i in range(8)))

fixture("Crossing294",
        [(i, h, int(i>=286), int(269<=i<286), 0, 1) for i in range(294) for h in (0,1)],
        "F10-F12, F15-F17. Host-supplied matched contexts. Each occurs twice.",
        "context hidden curved flatOne passive one", """
read zero = other(one,one)
read target = other(flatOne,change(curved,hidden))
read low = other(flatOne,change(curved,zero))
read high = other(flatOne,change(curved,one))
read pivotal = other(low,high)
read status = [curved,flatOne]
prove force(zero,0,other(curved,pivotal),0)
prove force(status,0,target,0)
prove force(status,1,target,1)
prove force(status,2,target,"free")
prove force(passive,0,curved,"free")
refute force(passive,0,curved)
refute covers(passive,curved)
prove covers([passive,pivotal],curved)
prove covers(context,status)
refute covers(context,target)
prove covers([context,hidden],target)
refute covers([passive,curved,hidden],target)
""")
