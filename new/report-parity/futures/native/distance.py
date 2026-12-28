"""Check the single switched pair on all signed inputs. Run with
python3 -IB distance.py KERNEL BINARY, Lean 4.36 on PATH.
"""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations,product
from pathlib import Path
from tempfile import TemporaryDirectory
import json

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1]/"six"/"native"
MAKERS = HERE.parents[1]/"makers"/"native"
spec = spec_from_file_location("signed",PRIOR/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul, minus, one = common.check,signed.mul,signed.MINUS,signed.ORIGIN


def check_table(run,data):
    words = {k:signed.unpack(v) for k,v in data.items() if isinstance(v,dict) and v["kind"]=="word"}
    # Build the oriented edges directly from the five star words in Distance.
    # For i>0 the negative square gives g_i^(-1) = -g_i.
    star = [one]+[words[f"e0{i}"] for i in range(1,6)]
    check(all(mul(w,w)==minus for w in star[1:]),"star squares")
    edge = {f"{i}{j}":mul(one if i==0 else mul(minus,star[i]),star[j])
            for i,j in combinations(range(6),2)}
    bank = list(edge.values())+[mul(minus,w) for w in edge.values()]
    label = {w[:2]:e for e,w in edge.items()}
    check(len(set(bank))==30 and len(label)==15,"signed words")

    # Confirm agreement with the earlier realization, without using its table
    # or any crossing counts as inputs to the simulation.
    (run.work/"Volume.obl").write_bytes((MAKERS/"Volume.obl").read_bytes())
    raw,_ = run.run(run.binary,"run","Volume.obl")
    check(raw==(MAKERS/"Volume.json").read_bytes(),"Volume receipt")
    src = json.loads(raw)["payload"]["result"]["values"]
    check(all(signed.unpack(src["e"+e])==w for e,w in edge.items()),"Volume edges")
    check(all(edge[k[1:]]==w for k,w in words.items() if k.startswith("e")),"native edges")

    def name(w):
        return label[w[:2]]

    old,new = {},{}
    for x,a in product(bank,repeat=2):
        p,q = mul(x,a),mul(a,x)
        active = p!=q
        check(active==(len(set(name(x))&set(name(a)))==1),"activity")
        old[x,a] = p if active else x
        new[x,a] = q if {name(x),name(a)}=={"02","12"} else old[x,a]
    check(sum(old[k]!=new[k] for k in old)==8,"changed entries")
    for a in bank:
        check({new[x,a] for x in bank}==set(bank),"permutation")
        for x in bank:
            if new[x,a]!=x:
                check(new[x,a]==mul(minus,new[a,x]),"order reversal")

    def crossing(t,x,y,a):
        return t[t[x,y],a],t[t[x,a],t[y,a]]

    inputs,vertices,outputs = Counter(),Counter(),Counter()
    for x,y,a in product(bank,repeat=3):
        l0,r0 = crossing(old,x,y,a)
        check(l0==r0,"original crossing")
        left,right = crossing(new,x,y,a)
        check(name(left)==name(right)==name(l0),"label")
        if left!=right:
            labels = tuple(map(name,(x,y,a)))
            inputs[labels] += 1
            support = "".join(sorted(set("".join(labels))))
            vertices[support] += 1
            outputs[name(left)] += 1
    check(set(inputs.values())=={8},"dependence on signs")
    check(vertices=={"012":32,"0123":192,"0124":192,"0125":192},"vertex counts")
    check(len(inputs)==76 and sum(inputs.values())==608,"distance")
    print("One unordered active pair switched, 8 signed products changed.")
    print("All right turns permute 30 states. Opposite active orders differ.")
    print("27,000 signed crossings. Original 0 failures. Modified",sum(inputs.values()),"failures.")
    print("Signed failures by vertex set:",dict(sorted(vertices.items())))
    print("Signed failures by output:",dict(sorted(outputs.items())))
    print(len(inputs),"failing label triples, each failing on all eight sign choices.")

    for k,x,y,a in [("3","01","02","12"),("4","02","03","12")]:
        left,right = crossing(new,edge[x],edge[y],edge[a])
        check(words["left"+k]==left==words["control"+k],"unchanged left")
        check(words["right"+k]==right==mul(minus,left),"switched right")
        check(words["unmodified"+k]==one and words["ratio"+k]==minus,k)
    check(words["original"]==old[edge["02"],edge["12"]] and
          words["switched"]==new[edge["02"],edge["12"]],"pair")
    check(words["switchRatio"]==minus and words["silentOrder"]==one,"ratios")
    for actor in ("01","02"):
        for c in (edge[actor],mul(minus,edge[actor])):
            moved = [int(new[new[x,c],c]!=x) for x in bank]
            check(moved==data["square"+actor]*2,"moved readings")
        print("Squared turn by either sign of",actor,"moves",sum(moved),"of 30 states.")
    check(sum(data["square01"])==8 and sum(data["square02"])==6,"different supports")


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        check_table(run,run.native("Distance"))
        source = (HERE/"DistanceRows.lean").read_bytes()
        print(common.sha(source)," DistanceRows.lean")
        run.lean("DistanceRows",source,"DistanceRows")
    print("PASS")
