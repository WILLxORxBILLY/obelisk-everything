"""Witness fixture controls. Shared replay and certificate checks follow atlas/native/verify.py."""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2]/"native"))
import replay
from replay import check, sha

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
SOURCE = "f631335cf676141b5c97d3e3e76926f8c2d2308148619093889314d3ef616dc9"
WORDS = list(product((0,1), repeat=3))
FIXES = {"F":[], "Z":[(1,0)], "T":[(2,1)], "D":[(1,0),(2,1)]}


def gamma(n):
    return "0"*(n.bit_length()-1) + format(n,"b")


def encode(cnf):
    return gamma(3)+gamma(1)+gamma(len(cnf)+1)+"".join(
        gamma(len(c)+1)+"".join(f"{i:02b}{a}" for i,a in c) for c in cnf)


def decode(bits):
    it = iter(bits)
    def g():
        n = 1
        k = 0
        while next(it)=="0":
            k += 1
        for _ in range(k):
            n = 2*n+int(next(it))
        return n
    check((g(),g())==(3,1),"V,k")
    clauses = [[(int(next(it)+next(it),2),int(next(it))) for _ in range(g()-1)]
               for _ in range(g()-1)]
    check(next(it,None) is None,"extra data")
    return clauses


def statistics(models):
    return {"count":len(models), "parity":len(models)%2, "exists":bool(models),
            "positive_mass":sum(2+z for _,z,_ in models),
            "signed_mass":sum(1-2*z for _,z,_ in models)}


def fixture(v,tag,b):
    name = tag+str(b)
    cnf = [[(0,b)],[(1,0),(2,1)],[(1,1),(2,0)]] + [[u] for u in FIXES[tag]]
    bits = encode(cnf)
    check(decode(bits)==cnf and len(bits)==33+6*len(FIXES[tag]),name)
    accepted = [int(all(any(row[i]==a for i,a in c) for c in cnf)) for row in WORDS]
    check(v[name]==accepted,name)
    models = [row for row,ok in zip(WORDS,accepted,strict=True) if ok]
    check(models==[(b,z,z) for z in (0,1) if (tag=="F" or tag=="ZT"[z])],name)
    per = [statistics([row for row in models if row[0]==x]) for x in (0,1)]
    if tag=="F":
        for j,(x,z,t) in enumerate(WORDS):
            check(v[f"par{b}"][j]==per[x]["parity"],"parity")
            check(v[f"any{b}"][j]==int(per[x]["exists"]),"existence")
            for a,d in product((0,1),repeat=2):
                check(v[f"f{b}{a}{d}"][j]==accepted[4*x+2*a+d],"substitution")
    values = statistics(models)
    print(name,len(bits),"bits",len(cnf),"clauses",*values.values())
    return {"clauses":cnf, "bits":bits, "encoded_bits":len(bits), "solutions":models,
            "truth":accepted, "per_prefix":per, **values}


def span(v,cols):
    out = {0}
    for a in cols:
        vec = sum(bit << i for i,bit in enumerate(v[a]))
        out |= {z^vec for z in out}
    return out


def controls(v):
    check([tuple(v[a][j] for a in 'xzt') for j in range(8)]==WORDS,"word order")
    check(v["eqBit"]==[1^z^t for x,z,t in WORDS],"affine comparison")
    print("Table columns after clause count: count parity exists positive_mass signed_mass")
    fixtures = {tag+str(b):fixture(v,tag,b) for tag in FIXES for b in (0,1)}
    # Each paid product introduces at most one extra dimension into the initial span.
    raw = ["one","x","z","t"]
    check(len(span(v,raw))==16,"raw rank")
    cost = {}
    for tag,keys,products,visible,states in [
            ("base",["F0","F1"],1,["x","eqBit"],3),
            ("all",list(fixtures),3,["x","z","t"],5)]:
        lower = len(span(v,raw+keys)).bit_length()-1-4
        check(lower==products,tag)
        records = [tuple(v[a][j] for a in visible) for j in range(8)]
        goals = [tuple(v[a][j] for a in keys) for j in range(8)]
        check(len(set(goals))==states and states>2**(len(visible)-1),tag)
        check(len(set(zip(records,goals)))==len(set(records)),tag)
        cost[tag] = {"columns":keys,"joint_output_patterns":states,
                     "minimum_products_for_wires":lower,
                     "zero_cost_decoder_inputs":visible,"minimum_decoding_width":len(visible)}
        print(tag,"additional rank",lower,"joint patterns",states,"decoding width",len(visible))
    # Check each step found by the interpreter against the explicit three-product construction.
    for j,(x,z,t) in enumerate(WORDS):
        eq = 1^z^t
        f1 = x*eq
        z1 = f1*(1-z)
        z0 = eq*(1-z)^z1
        check([v[a][j] for a in fixtures]==[eq^f1,f1,z0,z1,eq^f1^z0,f1^z1,0,0],j)
    return {"variables":["x","z","t"],"assignments":WORDS,"fixtures":fixtures,
            "weight_by_z":{"positive_mass":[2,3],"signed_mass":[1,-1]},"cost":cost}


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    path = HERE/"Witness.obl"
    check(sha(path.read_bytes())==SOURCE,"source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args,d)
        v = test.native("Witness")
        test.evidence("fixtures.json",(json.dumps(controls(v),indent=2)+"\n").encode())
        # Second pass checks the raw export with StandardReplay on LEAN_PATH.
        export = Path(d)/"Witness.lean"
        payload = json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw = export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Witness.raw.lean",raw)
        judgments = payload["result"]["judgments"]
        counts = Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):24,("prove","build"):7,("refute","build"):2,
                       ("prove","covers"):4,("refute","covers"):4},counts)
        n = len(judgments)
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        prices = [j["evidence"]["gates_used"] for j in judgments
                  if (j["mode"],j["head"])==("prove","build")]
        check(prices==[0,1,0,1,1,0,0],prices)
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        print("7 successful builds, 2 zero-budget refutations, 8 coverage and 24 force checks.")
        print("PASS")


if __name__=="__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
