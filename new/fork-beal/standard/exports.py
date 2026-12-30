"""Check unedited CLI certificates against the independent StandardReplay dependency."""
from contextlib import redirect_stdout
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from replay import HERE, digest, replay


def require(cond, info):
    if not cond:
        raise ValueError(info)


def check(binary, work, env):
    print("obelisk-lang",digest(binary.read_bytes()))
    print("Dependency supplied as StandardComplexity.lean containing import StandardReplay")
    (work/"StandardComplexity.lean").write_text("import StandardReplay\n")
    subprocess.run(["lean","-j2","-DwarningAsError=true","-o","StandardComplexity.olean",
                    "StandardComplexity.lean"],cwd=work,env=env,check=True)
    count = total = 0
    for group in ["native","polar"]:
        for path in sorted((HERE.parent/group).glob("*.obl")):
            name = path.stem
            raw = name+".lean"
            (work/path.name).write_bytes(path.read_bytes())
            receipt = subprocess.check_output([binary,"certify",path.name,raw],cwd=work,env=env)
            p = json.loads(receipt)["payload"]
            expected = json.loads(path.with_suffix(".json").read_bytes())["payload"]
            k = p["result"].pop("lean_kernel")
            expected["result"].pop("lean_kernel", None)
            require(expected == p and p["result"]["all_satisfied"], name)
            data = (work/raw).read_bytes()
            require(digest(data) == k["certificate_sha256"], name)
            require(data.count(b"import StandardComplexity\n")==1, name)
            require(data.replace(b"import StandardComplexity\n",b"") ==
                    path.with_suffix(".cert.lean").read_bytes(), name)
            log = path.with_suffix(".lean.log").read_text().splitlines()
            require(k["axiom_output"] == log, name)
            n = k["theorems_checked"]
            m = len(p["result"]["judgments"])
            require(n == data.count(b"#print axioms ") == m+(name=="Sharp"), name)
            print(name, "exit 0", m, "judgments", n, "theorems", "raw SHA256", digest(data),flush=True)
            count += n
            total += m
    require((count,total) == (112,111), (count,total))
    print("PASS", total, "judgments", count, "theorems")


if __name__ == "__main__":
    math,binary = [Path(a).resolve() for a in sys.argv[1:]]
    with TemporaryDirectory() as tmp:
        work = Path(tmp)
        with (work/"build.log").open("w") as f, redirect_stdout(f):
            replay(math,work)
        paths = [work,math/".lake/build/lib/lean",*sorted((math/".lake/packages").glob("*/.lake/build/lib/lean"))]
        check(binary,work,dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths))))
