"""Replay all six finite examples, all reversals and all unmodified exports.
Pass the dictionary directory separately. Install StandardReplay on LEAN_PATH
as described under ../../standard/README.md for the raw certificate pass.
"""
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"


def check(ok, what):
    if not ok:
        raise ValueError(what)


def main(binary, kernel):
    check(sha256(binary.read_bytes()).hexdigest() == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    paths = sorted(HERE.rglob("*.obl"))
    check(len(paths)==6,paths)
    for script in ("verify.py","equal/shift.py","width/width.py"):
        work = (HERE/script).parent
        out = subprocess.check_output([sys.executable,"-IB",HERE/script,binary,"--kernel",kernel],cwd=work)
        check(out==(work/"verify.log").read_bytes(),script)
        print(script,"matched full log including reversals",flush=True)
    print("Raw export with the independent StandardReplay dependency")
    count = 0
    with TemporaryDirectory() as d:
        for path in paths:
            export = Path(d)/(path.stem+".lean")
            raw = subprocess.check_output([binary,"certify",path,export],cwd=d)
            body = json.loads(raw)["payload"]
            proof = body["result"].pop("lean_kernel")
            saved = json.loads(path.with_suffix(".json").read_bytes())["payload"]
            saved["result"].pop("lean_kernel",None)
            data = export.read_bytes()
            digest = sha256(data).hexdigest()
            n = len(body["result"]["judgments"])
            check(body==saved and body["result"]["all_satisfied"],path)
            check(data.count(b"import StandardComplexity\n")==1 and
                  data.replace(b"import StandardComplexity\n",b"")==path.with_suffix(".cert.lean").read_bytes(),path)
            check(proof["certificate_sha256"]==digest and digest in (path.parent/"exports.log").read_text()
                  and proof["theorems_checked"]==n
                  and proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),path)
            count += n
            print(path.stem,n,"judgments and raw theorems",digest,flush=True)
    check(count==103,count)
    print("PASS",count,"judgments, reversals and unedited theorem checks each")


if __name__=="__main__":
    main(Path(sys.argv[1]).resolve(),Path(sys.argv[2]).resolve())
