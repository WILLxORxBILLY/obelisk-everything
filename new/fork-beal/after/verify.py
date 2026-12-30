"""Compile all new proofs against freshly built dependencies and verify the logs."""
from pathlib import Path
import os
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
LEAN = "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9"
earlier = "Protected Cube Dual Degree Uniform Gates Expansion Joint Last".split()
current = """Flag Promise Probes Activation Wrap Cap Cover Join Separate Local
Count Avoid Signs Occupancy Wide Edge""".split()


def check(ok, message):
    if not ok:
        raise ValueError(message)


def run(*cmd, cwd=HERE, env=None):
    trial = subprocess.run(cmd, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if trial.returncode:
        raise RuntimeError((cmd,trial.stdout.decode()[-2400:]))
    return trial.stdout


def main(math):
    check(run("git","-C",math,"rev-parse","HEAD").decode().strip()==MATHLIB, "mathlib pin")
    version = run("lean","--version").decode().strip()
    check(LEAN in version, "Lean pin")
    check(set(current)=={p.stem for p in HERE.glob("*.lean")}, "source manifest")
    print(version,MATHLIB,sep="\n")
    with TemporaryDirectory() as tmp:
        paths = [tmp,math/".lake/build/lib/lean",*sorted((math/".lake/packages").glob("*/.lake/build/lib/lean"))]
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,paths)))
        flags = ["lean","-j2","-DwarningAsError=true"]
        for root,names in [(HERE.parent,earlier),(HERE,current)]:
            count = 0
            for name in names:
                src = (root/(name+".lean")).read_text()
                check(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|run_cmd)\b",src),name)
                log = run(*flags,"-o",Path(tmp)/(name+".olean"),name+".lean",cwd=root,env=env)
                check(log==(root/"logs"/(name+".log")).read_bytes(),name+" reports differ")
                deps = re.findall(rb"depends on axioms: \[([^]]*)\]",log)
                for xs in deps:
                    check(set(xs.split(b", ")) <= {b"propext",b"Classical.choice",b"Quot.sound"},name)
                n = len(deps)+log.count(b"does not depend on any axioms")
                check(n==src.count("#print axioms ")>0,name+" incomplete")
                count += n
                print(name,n,"reports",flush=True)
            print(len(names),"modules,",count,"reports")
        mixed = Path(tmp)/"Together.lean"
        mixed.write_text("".join("import "+name+"\n" for name in earlier+current))
        check(run(*flags,mixed,env=env)==b"", "joint import")
    print("Joint import passed")


if __name__=="__main__":
    main(Path(sys.argv[1]).resolve())
