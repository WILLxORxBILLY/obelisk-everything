"""Reversal harness from Report 17 native/verify.py for the calibrated product test."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/"native"))
sys.path.insert(0,str(HERE.parent))
import replay
from replay import check,sha

BIN="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PIN="7ab899da03ee3840385e1df5b86ae789ceb7385a9146a128c62ebe3d72ae1bda"
def certified(args):
    binary=args.binary.resolve()
    path=HERE/'Counter.obl'
    check(sha(path.read_bytes())==PIN,"source pin")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        values=test.native("Counter")
        export=Path(d)/"Counter.lean"
        payload=json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof=payload["result"].pop("lean_kernel")
        baseline=json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Counter.raw.lean",raw)
        n=len(payload["result"]["judgments"])+1
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    return certified(args)

if __name__=='__main__':
    sys.path.insert(0,str(HERE))

    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    args=parser.parse_args()
    main(args)
    print("PASS")
