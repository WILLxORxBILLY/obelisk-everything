"""Fresh finite replay on the pinned dictionary. The Replay class is adapted
from new/report-parity/six/native/replay.py at bedf8ac9baff6e9af5736346cb8a198bada58865.
Only the --record option writes to the source directory.
"""
import argparse
from collections import Counter
import hashlib
from itertools import product
import json
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

PIN = "5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
HERE = Path(__file__).resolve().parent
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
        declared = [int(k) for k in re.findall(rb"^theorem j_(\d+)_",cert,flags=re.M)]
        expected = list(range(len(judgments)))
        if name=="Sharp":
            expected.insert(2,2)  # two requested build outputs J and K
        check(declared==expected, ("missing generated theorem",declared,expected))
        print(f"{sha(raw)}  raw export, certify exit 2. Omitted only the unused StandardComplexity import.")
        self.evidence(name+".cert.lean",cert)
        self.lean(name+"Cert",cert,name)
        return result["values"]


def kernel(folder):
    work = Path(folder)
    sources = (HERE/"modules.txt").read_text().splitlines()
    check(len(sources) == 20, "manifest length")
    for line in sources:
        name, path, digest = line.split()
        src = subprocess.check_output(["git", "show", PIN + ":" + path], cwd=HERE)
        check(sha(src) == digest, "pinned source " + path)
        target = work/(name.replace(".", "/")+".lean")
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(src)
        cmd = ["lean", "-j2", "-DwarningAsError=true", "-o", str(target.with_suffix(".olean")),
               str(target.relative_to(work))]
        p = subprocess.run(cmd, env=dict(os.environ, LEAN_PATH=folder), cwd=work, capture_output=True)
        check(p.returncode == 0 and b"sorryAx" not in p.stdout+p.stderr,
              (name, p.returncode, p.stdout, p.stderr))
    print("Rebuilt 20 modules with warnings as errors, manifest", sha((HERE/"modules.txt").read_bytes()))


def words(columns):
    return [sum(b << i for i,b in enumerate(row)) for row in zip(*columns,strict=True)]


def fibres(record, target):
    out = {}
    for a,b in zip(record,target,strict=True):
        out.setdefault(a, set()).add(b)
    return out


def moments(hist):
    a,b,c,d = hist
    return [q%2 for q in (a+b+c+d,c+d,b+d,d)]


def check_cubic(v):
    print("Record level | counts 00 01 10 11 | moments empty x y xy")
    rows = list(product(range(2), repeat=4))
    for i,(x,y,z,t) in enumerate(rows):
        expect = (x,y,z,t,y*z,(x*y*z)^t,x*((y*z)^t)^y,z*((x*y)^t)^x,(1-x)*z*t^y)
        actual = tuple(v[k][i] for k in "xyzthABCD")
        check(actual == expect, (i,expect,actual))
        for j in range(4):
            check(v[f"is{j:02b}"][i] == int(j==2*x+y), ("word",i,j))
    for key,target in zip("ABCD",[[2,2,2,2],[0,4,2,2],[1,1,3,3],[1,3,0,4]],strict=True):
        for r in (0,1):
            hist = [sum(a == r for a in v[key][4*j:4*j+4]) for j in range(4)]
            check(hist == (target if r else [4-n for n in target]), (key,r,hist))
            print(key,r,hist,moments(hist))


def check_selector(v):
    bank = [v[f"pnt{i}"] for i in range(8) if i]
    for i,u in enumerate(product(range(2),repeat=6)):
        x,y,z = (u[j]*u[j+1] for j in (0,2,4))
        check([col[i] for col in bank] == [x,y,x^y,z,x^z,y^z,x^y^z], ("case",i))
    target = words([bank[i] for i in (0,1,3)])
    counts = Counter()
    for mask in range(128):
        ids = [a for a in range(1,8) if (mask>>(a-1))&1]
        selected = [bank[i-1] for i in ids]
        r = words(selected) if selected else [0]*64
        classes = fibres(r,target)
        size = len(classes)
        check(size in (1,2,4,8) and all(len(a)*size==8 for a in classes.values()),mask)
        rank = size.bit_length()-1
        cost = sum(any(i & bit for i in ids) for bit in (1,2,4))
        counts[rank,cost] += 1
    print("All 128 panels by (rank, used blocks)",sorted(counts.items()))
    check(counts == {(0,0):1,(1,1):3,(1,2):3,(1,3):1,(2,2):12,(2,3):16,(3,3):92},counts)
    # Odd multiplicity support of the rows. Work over three columns only.
    sigs = {i:sum(1<<(3*a+b) for a in range(3) for b in range(3)
                   if (i>>a)&(i>>b)&1) for i in range(1,8)}
    null = []
    for mask in range(128):
        gram = 0
        for i in range(1,8):
            if (mask>>(i-1))&1:
                gram ^= sigs[i]
        if not gram:
            null.append(mask)
    check(null==[0,127],null)
    print("Gram-zero masks on seven nonzero 3-bit rows",null)
    # First two blocks only. Restrict the full bank to e=f=0.
    masks = {k:sum(b<<i for i,b in enumerate(v[k][::4]))
             for k in ("a","b","c","d","pnt1","pnt2","pnt3")}
    span = {0,65535}
    for k in "abcd":
        span |= {x^masks[k] for x in span}
    one = {a^(b&c) for a,b,c in product(span,repeat=3)}
    y = [x & 3 for x in target[::4]]
    def maximum(w):
        return max(map(len, fibres([(w>>j)&1 for j in range(16)],y).values()))
    hist = Counter(maximum(w) for w in one)
    best = {w for w in one if maximum(w)==2}
    check(best == {masks[k]^c for k in ("pnt1","pnt2") for c in (0,65535)},best)
    check(masks["pnt3"] not in one,"mixed XOR at one change")
    print("First two blocks only. At most one change",len(one),"functions.",
          "Largest fibre support and count",sorted(hist.items()))
    print("Optimal one-bit records exactly pnt1, pnt2 and their complements.")


def check_sharp(v):
    for i,(a,b,c,d) in enumerate(product(range(2),repeat=4)):
        j = a*(b^c^(b*c)^(b*c*d))
        word = 2*a*b+a*c
        check([v[k][i] for k in ("a","b","c","d","t","td","J","K","u","v")] ==
              [a,b,c,d,b*c,b*c*d,j,j^1^a,a*b,a*c],i)
        check(all(v[f"is{k:02b}"][i]==int(k==word) for k in range(4)),i)
    for r in (0,1):
        diff = []
        for mask in range(16):
            curves = []
            for key in "JK":
                hist = [sum((i&mask)==mask and v[key][i]==r and v[f"is{word:02b}"][i]
                            for i in range(16)) for word in range(4)]
                curves.append([h%2 for h in hist])
                if not mask:
                    print(key,r,hist)
            if curves[0]!=curves[1]:
                diff.append((mask,curves[0],curves[1]))
        check([m for m,_,_ in diff]==[7],diff)
        print("Only differing multiplier at level",r,": bcd",diff)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--kernel", type=Path, help="use an already compiled Lean dictionary")
    parser.add_argument("--record", action="store_true", help="refresh generated evidence")
    args = parser.parse_args()
    with TemporaryDirectory() as folder, TemporaryDirectory() as tmp:
        if not args.kernel:
            kernel(folder)
            args.kernel = Path(folder)
        run = Replay(args,tmp)
        check_sharp(run.native("Sharp"))
        check_cubic(run.native("Saturation"))
        run.lean("Cubic", (HERE/"Cubic.lean").read_bytes(), "Cubic")
        check_selector(run.native("Selector"))
    print("PASS")


if __name__ == "__main__":
    main()
