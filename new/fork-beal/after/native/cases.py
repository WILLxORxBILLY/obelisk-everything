"""Generate the four short .obl programs. The generator never reads a Lean export."""
from functools import reduce
from itertools import combinations, product


def header(name, n):
    rows = list(product(range(2), repeat=n))
    yield f"# All {2**n} cases in lexicographic order on {'abcde'[:n]}."
    yield "model " + name + " { case [" + ",".join(f"p{i}" for i in range(len(rows))) + "] }"
    for j,c in enumerate('abcde'[:n]):
        yield f"read {c} = [" + ",".join(str(row[j]) for row in rows) + "]"


def other(*args):
    return reduce(lambda a,b:f"other({a},{b})",args)


def pairwise():
    yield from header("Pairwise",4)
    for u,v in combinations('abcd',2):
        yield f"read {u}{v} = change({u},{v})"
        yield f"prove build([{u},{v}],[{u}{v}],1)"


def drop(name,n):
    yield from header(name,n)
    core = 'abc' if n == 4 else 'abcde'
    yield "# One majority gate per pair. Pass the low bit as free XOR."
    yield "read p = other(a,change(other(a,b),other(a,c)))"
    yield "prove build([a,b,c],[p],1)"
    yield "read low = other(a,other(b,c))"
    yield "prove build([a,b,c],[low],0)"
    if n == 5:
        yield "read z = other(low,change(other(low,d),other(low,e)))"
        yield "prove build([low,d,e],[z],1)"
        yield "read q = change(p,z)"
        yield "prove build([p,z],[q],1)"
    else:
        yield "read q = change(p,d)"
        yield "prove build([p,d],[q],1)"
    yield "# Split the high layer by the free differences against the last core input."
    products = []
    for i,c in enumerate(core[:-1]):
        yield f"read g{i} = change(q,other({c},{core[-1]}))"
        yield f"prove build([q,{c},{core[-1]}],[g{i}],1)"
        products.append(f'g{i}')
    last = other('q',*products)
    for i in range(len(core)):
        formula = last if i == len(core)-1 else other(last,f'g{i}')
        yield f"read y{i} = {formula}"
        yield f"prove build([q,{','.join(products)}],[y{i}],0)"
    if n == 4:
        yield "read y3 = change(p,low)"
        yield "prove build([p,low],[y3],1)"


def prefix():
    yield from header("FourWords",4)
    yield "# Signs a,b,c,d of the four unit clauses on variables A,B,C,D."
    yield "# A fifth variable E is unconstrained. Both E values work under the unique prefix."
    yield "read one = [" + ",".join(["1"]*16) + "]"
    yield "read equalFirst = other(one,other(a,c))"
    yield "read equalSecond = other(one,other(b,d))"
    yield "read eq = change(equalFirst,equalSecond)"
    yield "prove build([equalFirst,equalSecond],[eq],1)"
    yield "read h = other(d,eq)"
    yield "prove build([d,eq],[h],0)"
    def lit(v,z):
        return v if z else other("one",v)
    for i,j in product(range(2),repeat=2):
        yield f"read word{i}{j} = change({lit('a',i)},{lit('b',j)})"
        yield f"read whole{i}{j} = change({lit('c',i)},{lit('d',j)})"
        yield f"read omit{i}{j} = change({lit('c',i)},{lit('h',j)})"
    for i in range(4):
        for j in range(4):
            yield f'prove force(whole{i:02b},1,word{j:02b},"free")'
            value = '0' if i == j else '"free"'
            yield f'prove force(omit{i:02b},1,word{j:02b},{value})'


def programs():
    for name,lines in [('Pairwise', pairwise()), ('DropFour',drop('DropFour',4)),
                       ('DropFive',drop('DropFive',5)), ('FourWords',prefix())]:
        yield name, ('\n'.join(lines)+'\n').encode()
