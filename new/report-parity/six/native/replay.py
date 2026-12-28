"""Replay SixGaps.obl and its finite Lean bridge. Python 3.10+, Lean 4.36 on
PATH, an existing kernel directory with ForceDictionary.olean, and the archived
obelisk-lang build are required. Ordinary replay never alters the source tree.
Use --record only to create or refresh the local evidence files.
"""
import argparse
from collections import Counter
from fractions import Fraction
import hashlib
from itertools import combinations, product
import json
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
SEVEN_HASH = "d3a190c8cbed9b2576c3f875daee9f5b6ad7845167af0cfb21d05a79413e6bc7"
FLAGS = ["-j1", "-DwarningAsError=true", "-DmaxRecDepth=100000", "-DmaxHeartbeats=4000000"]


def check(condition, detail):
    if not condition:
        raise ValueError(detail)


def sha(data):
    return hashlib.sha256(data).hexdigest()


class Replay:
    def __init__(self, args, folder):
        self.work = Path(folder)
        self.binary = args.binary.resolve()
        self.record = args.record
        self.env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(self.work), str(args.kernel.resolve())]))
        version = self.run("lean", "--version")[0].decode().strip()
        check("version 4.36.0," in version, version)
        print(version)
        print("Lean flags", *FLAGS)

    def run(self, *argv, code=0):
        r = subprocess.run(argv, cwd=self.work, env=self.env, capture_output=True, timeout=600)
        check(r.returncode == code, (argv, r.returncode, (r.stdout+r.stderr)[-1200:]))
        return r.stdout, r.stderr

    def evidence(self, name, data):
        file = HERE/name
        if self.record:
            file.write_bytes(data)
        else:
            check(file.read_bytes() == data, f"Replay mismatch for {name}")
        print(f"{sha(data)}  {name}")

    def lean(self, module, data, label):
        check(not re.search(rb"\b(sorry|admit|native_decide|axiom|run_cmd|unsafe)\b",data),module)
        (self.work/(module+".lean")).write_bytes(data)
        stdout, stderr = self.run("lean", *FLAGS, "-o", module+".olean", module+".lean")
        log = stdout+stderr
        check(b"sorryAx" not in log and b"declaration uses" not in log, module)
        reports = re.findall(r"depends on axioms: \[([^]]*)\]", log.decode())
        for names in reports:
            check(set(names.split(", ")) <= {"propext", "Quot.sound", "Classical.choice"}, names)
        count = len(reports) + log.count(b"does not depend on any axioms")
        check(count == data.count(b"#print axioms ") > 0, module)
        self.evidence(label+".lean.log", log)
        print(f"Lean exit 0 for {module}. {count} axiom reports, all standard or empty.")

    def native(self, name):
        src = (HERE/(name+".obl")).read_bytes()
        print(f"{sha(src)}  {name}.obl")
        (self.work/(name+".obl")).write_bytes(src)
        out, _ = self.run(self.binary, "run", name+".obl")
        self.evidence(name+".json", out)
        payload = json.loads(out)["payload"]
        check(payload["input"]["source_sha256"] == sha(src),name)
        result = payload["result"]
        judgments = result["judgments"]
        lines = src.splitlines(keepends=True)
        tests = [i for i,s in enumerate(lines) if s.startswith((b"prove ",b"refute "))]
        check(len(tests)==len(judgments)>0 and all(j["satisfied"] for j in judgments), name)
        for k,i in enumerate(tests):
            changed = list(lines)
            word, tail = lines[i].split(b" ",1)
            changed[i] = (b"refute " if word==b"prove" else b"prove ")+tail
            (self.work/"Control.obl").write_bytes(b"".join(changed))
            trial,_ = self.run(self.binary,"run","Control.obl",code=2)
            rows = json.loads(trial)["payload"]["result"]["judgments"]
            check(len(rows)==len(tests) and [j["index"] for j in rows if not j["satisfied"]]==[k],(name,k))
        print(f"{name} exit 0. {len(tests)} judgments. All {len(tests)} single reversals returned 2 at the changed index.")
        _, error = self.run(self.binary,"certify",name+".obl","Raw.lean",code=2)
        check(b"unknown module prefix 'StandardComplexity'" in error,error)
        raw = (self.work/"Raw.lean").read_bytes()
        check(raw.count(b"StandardComplexity")==1, "unexpected dependency")
        cert = raw.replace(b"import StandardComplexity\n",b"")
        check(b"StandardComplexity" not in cert,"unexpected import")
        check(cert.count(b"theorem j_")==len(judgments),"missing generated theorem")
        print(f"{sha(raw)}  raw export, certify exit 2. Omitted only the unused StandardComplexity import.")
        self.evidence(name+".cert.lean",cert)
        self.lean(name+"Cert",cert,name)
        return result["values"]


def Q(x):
    return int(bool(x & 3)) ^ int(bool(x & 12))


def B(x,y):
    # Symplectic cross terms in each pair, packed with L as the low bit.
    return (((x & 5) & (y >> 1)).bit_count() + ((y & 5) & (x >> 1)).bit_count()) % 2


def rows(values, names):
    columns = [values[key] for key in names]
    return [sum(b << i for i,b in enumerate(row)) for row in zip(*columns,strict=True)]


def bridge(run, seven_source, values):
    source = seven_source.read_bytes()
    check(sha(source)==SEVEN_HASH, "unexpected SevenIdeal source")
    (run.work/"SevenIdeal.obl").write_bytes(source)
    other,_ = run.run(run.binary,"run","SevenIdeal.obl")
    prior = json.loads(other)["payload"]["result"]["values"]
    keys = ["lowL","lowR","upperB","upperC"]
    check(all(prior[k]==values[k] for k in keys), "original columns")
    ideals = rows(values,keys)
    # An upper member forces both lower members.
    check(ideals==[i for i in range(16) if not i&12 or (i&3)==3],"ideals")
    centered = rows(values,["a0","a1","b0","b1"])
    check(centered==[i^3 for i in ideals],"translation")
    check(rows(values,["x","y","u","v"])==list(range(16)),"cube")
    check(values["quadratic"]==list(map(Q,range(16))),"quadratic")
    check(values["selected"]==list(map(Q,centered)), "support on seven")
    six = rows(values,["sx","sy","su","sv"])
    check(six==sorted(set(centered)-{0})==[i for i in range(16) if Q(i)],"level set")
    first = rows(values,["x0","y0","u0","v0"])
    second = rows(values,["x1","y1","u1","v1"])
    pairs = list(zip(first,second,strict=True))
    check(pairs==list(combinations(six,2)), "unordered pairs")
    gaps = rows(values,["dx","dy","du","dv"])
    check(gaps==[x^y for x,y in pairs] and sorted(gaps)==list(range(1,16)),"gap bijection")
    check(values["polar"]==[B(x,y) for x,y in pairs]==values["gapQ"]==list(map(Q,gaps)),"polar")
    check(all(B(x,y)==Q(x)^Q(y)^Q(x^y) for x,y in product(range(16),repeat=2)), "polarization")
    print(f"{SEVEN_HASH}  SevenIdeal.obl. Four columns match, lr translated to 0.")
    print("Codes L+2R+4B+8C. Original, translated, selected:", ideals, centered, six)
    print("Unordered gaps from combinations(six,2):", gaps)
    print("Polarization checked on all 256 ordered pairs. Six within-plane edges and nine cross-plane edges.")
    # This is an extra probability model. Nothing in the .obl program chooses weights.
    counts = Counter(x^y for x,y in product(six,repeat=2))
    check(counts[0]==6 and all(counts[g]==2 for g in range(1,16)),"ordered multiplicities")
    print("If independently uniform on six, collision",Fraction(counts[0],36),
          "and each nonzero gap",Fraction(counts[1],36),
          "or",Fraction(counts[1],36-counts[0]),"given distinct draws.")


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("kernel",type=Path)
    p.add_argument("binary",type=Path)
    p.add_argument("--record",action="store_true")
    return p


def main():
    p = parser()
    p.add_argument("seven",type=Path,help="path to new/report-parity/SevenIdeal.obl")
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = Replay(args,tmp)
        values = run.native("SixGaps")
        bridge(run,args.seven,values)
        lean = (HERE/"GapRows.lean").read_bytes()
        print(f"{sha(lean)}  GapRows.lean")
        run.lean("GapRows",lean,"GapRows")
    print("PASS")


if __name__ == "__main__":
    main()
