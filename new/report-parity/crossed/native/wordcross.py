"""Replay WordCross, link to GroupCross, and independently check rotation matrices."""
import importlib.util
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


# Integer matrices acting on (real 0, real 1, imaginary 0, imaginary 1).
I = tuple(tuple(int(i==j) for j in range(4)) for i in range(4))
X = (I[1], I[0], I[3], I[2])
Z = ((1,0,0,0),(0,-1,0,0),(0,0,1,0),(0,0,0,-1))
iI = ((0,0,-1,0),(0,0,0,-1),(1,0,0,0),(0,1,0,0))


def mul(a,b):
    return tuple(tuple(sum(x*y for x,y in zip(r,c)) for c in zip(*b)) for r in a)


def add(a,b):
    return tuple(tuple(x+y for x,y in zip(r,s)) for r,s in zip(a,b))


def neg(a):
    return tuple(tuple(-x for x in row) for row in a)


def verify(v):
    basis = {"I":I,"X":X,"Z":Z,"J":mul(X,Z)}
    phases = [I,iI,neg(I),neg(iI)]
    labels = {mul(p,m): prefix+name for name,m in basis.items()
              for p,prefix in zip(phases,["+","+i","-","-i"])}
    check(len(labels)==16,"one-wire words")

    def actual(key):
        w = v[key]
        check(w["kind"]=="word" and w["sign"]==int(w["phase"]>=2),key)
        mask = "IXZJ"[int(w["x"])+2*int(w["z"])]
        return mul(phases[w["phase"]],basis[mask])

    for key in ["L1","R1","prep","R2"]:
        check(v[key]==[1,1,1],key)
    check(v["L2"]==[0,0,0],"left hold")
    print("actor  target  y=xa  left  right  square")
    for name in "XZJ":
        x = Z if name=="X" else X
        for code,phase in zip("pmin",[I,neg(I),iI,neg(iI)]):
            k = name+code
            a = mul(phase,basis[name])
            y = mul(x,a)
            l,r,q = mul(x,y),mul(mul(x,a),mul(y,a)),mul(a,a)
            check([actual(c+k) for c in "aylrq"]==[a,y,l,r,q],k)
            check(l==a and r==(neg(a) if q==I else a),k)
            print("  ".join(f"{labels[m]:>5}" for m in (a,x,y,l,r,q)))
        check(actual("swapL"+name)==neg(actual("l"+name+"p")) and
              actual("swapR"+name)==neg(actual("r"+name+"p")), "swap "+name)
    print("Swapping x and y negates both results for each of +X,+Z,+J.")
    check(v["split"]==[1,1,0,0,1,1,0,0,0,0,1,1],"sign split")
    check(actual("leftPlus")==neg(X) and actual("rightPlus")==X,"opposite y")
    check(actual("fixedR")==X and v["fixedSigns"]==[0,1,0],"fixed inputs")
    check(actual("conjX")==actual("conjIX")==neg(Z),"direct conjugates")
    print("At x=Z, y=ZX, changing only X to iX takes (+X,-X) to (+X,+X).")

    # Independent comparison only. The grammar has no operator sum.
    # Clear both factors of sqrt(2) in U_b^* x U_b, U_b=(I+b)/sqrt(2).
    total = 0
    for b in labels:
        if mul(b,b)!=neg(I) or b in phases:
            continue
        for x in labels:
            numerator = mul(mul(add(I,neg(b)),x),add(I,b))
            expected = x if mul(x,b)==mul(b,x) else mul(x,b)
            check(numerator==add(expected,expected),(labels[b],labels[x]))
            total += 1
    check(total==96,"rotation coverage")
    print("Independent integer matrices. Six noncentral square-minus actors times 16 inputs, all 96 rotations agree.")


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("WordCross"))
        for src,label in [(HERE.parent/"GroupCross.lean","WordCrossGroup"),
                          (HERE/"WordCrossRows.lean","WordCrossRows")]:
            data = src.read_bytes()
            print(f"{common.sha(data)}  {src.name}")
            run.lean(src.stem,data,label)
    print("PASS")


if __name__ == "__main__":
    main()
