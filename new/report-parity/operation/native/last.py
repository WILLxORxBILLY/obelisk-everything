"""Reconstruct the 44 common acts in sequence, then expose each remaining alternative."""
from pathlib import Path
from runpy import run_path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
g = run_path(str(HERE/"gates.py"))
rank = run_path(str(HERE.parent/"rank.py"))
common = g["common"]
c = g["c"]
seq,values,_ = rank["prefix"]()


def source():
    text = ["# Input bank indices 0..9 in the order of Ten.initial. Both sides",
            "# append the very same 44 ordered products, then test two differences.",
            "model Last {","  port [A,B,C,D,E]",
            "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for m in c.ALL[5:]:
        a,b = g["name"](m)
        text.append(f"{a}{b} = produce({a},{b})")
    for k,label in enumerate("LR"):
        names = [g["name"](p[k]) for p in c.START]
        replies = []
        for i,(a,b) in enumerate(seq,10):
            replies.append(f"compare({names[a]},{names[b]})")
            text.append(f"{label}{i} = produce({names[a]},{names[b]})")
            names.append(f"{label}{i}")
        text.append(f"read acts{label} = ["+",\n  ".join(replies)+"]")
        text.append("prove force(["+",".join("0" for _ in seq)+f"],0,acts{label},1)")
        text.append(f"read finish{label} = [compare({names[0]},{names[4]}),compare({names[0]},{names[7]})]")
        text.append(f"prove force([1,0],1,finish{label},{1-k})")
        text.append(f"prove force([1,0],0,finish{label},{k})")
    return ("\n".join(text)+"\n").encode()


if __name__=="__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        if args.record:
            (HERE/"Last.obl").write_bytes(source())
        common.check((HERE/"Last.obl").read_bytes()==source(),"native source")
        v = run.native("Last")
        for k,label in enumerate("LR"):
            common.check(v["acts"+label]==[1]*44 and v["finish"+label]==[1-k,k],label)
        print("All 44 gates positive in both assignments. Positions (0,4) and (0,7) separate in opposite directions.")
    print("PASS")
