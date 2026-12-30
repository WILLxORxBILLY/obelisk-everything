"""Check raw .obl certificates against the independent dependency from standard/."""
from contextlib import redirect_stdout
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import os
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0,str(HERE.parents[1]/"standard"))
from replay import replay, digest


def check(binary, work, env):
    print("obelisk-lang",digest(binary.read_bytes()))
    print("StandardComplexity imports the new StandardReplay dependency.")
    total = 0
    for path in sorted(HERE.glob("*.obl")):
        name = path.stem
        cert = work/(name+".lean")
        output = subprocess.check_output([binary,"certify",path,cert],cwd=work,env=env)
        receipt = json.loads(output)["payload"]
        k = receipt["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        data = cert.read_bytes()
        count = len(receipt["result"]["judgments"])
        if not (receipt == baseline and receipt["result"]["all_satisfied"] and
                data.count(b"import StandardComplexity\n")==1 and
                data.replace(b"import StandardComplexity\n",b"")==path.with_suffix(".cert.lean").read_bytes() and
                k["certificate_sha256"] == digest(data) and
                k["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines() and
                k["theorems_checked"] == count):
            raise ValueError(name)
        total += count
        print(name,"exit 0",count,"judgments",count,"theorems","raw SHA256",digest(data),flush=True)
    if total != 62:
        raise ValueError(total)
    print("PASS",total,"judgments and theorems")


if __name__ == "__main__":
    binary = Path(sys.argv[1]).resolve()
    with TemporaryDirectory() as t:
        work = Path(t)
        env = dict(os.environ)
        if sys.argv[2] != "--installed":
            math = Path(sys.argv[2]).resolve()
            with (work/"build.log").open("w") as log, redirect_stdout(log):
                replay(math,work)
            paths = [work,math/".lake/build/lib/lean",*sorted((math/".lake/packages").glob("*/.lake/build/lib/lean"))]
            env["LEAN_PATH"] = os.pathsep.join(map(str,paths))
            (work/"StandardComplexity.lean").write_text("import StandardReplay\n")
            subprocess.run(["lean","-j2","-DwarningAsError=true","-o","StandardComplexity.olean",
                            "StandardComplexity.lean"],cwd=work,env=env,check=True)
        check(binary,work,env)
