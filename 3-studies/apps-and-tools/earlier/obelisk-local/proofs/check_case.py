"""Optional local kernel replay of a finite support. There is no Lean endpoint in MCP."""
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
if not sys.flags.isolated or Path(sys.prefix).resolve() != ROOT.parent / ".runtime":
    raise SystemExit("Run .runtime/bin/python -I -B proofs/check_case.py < examples/recovery.json")
from obelisk_local.boundary import MAX_REQUEST, Invalid, decode, request
from obelisk_local.isolate import isolated


def main():
    tool, data = request(decode(sys.stdin.buffer.read(MAX_REQUEST+1)))
    if tool not in ("finite_model","recovery","analyze"):
        raise Invalid("Choose recovery, finite_model or analyze.")
    answer = isolated(tool,data)
    if tool == "analyze":
        answer = answer["current"]
    pairs = sorted(set(zip(answer["classes"],answer["target_ids"], strict=True)))
    if len(pairs)>96:
        raise Invalid("This optional replay supports 96 distinct record-target pairs.")
    if any(type(v) is not int or not 0<=v<=511 for pair in pairs for v in pair):
        raise Invalid("Expected bounded numeric labels.")
    if answer["verdict"] not in ("recovers","collision"):
        raise Invalid("No decidable verdict.")
    # Only validated natural numbers enter the Lean template.
    support = "["+",".join(f"({x},{y})" for x,y in pairs)+"]"
    expected = "true" if answer["verdict"] == "recovers" else "false"
    source = f"""import Otherness
open Obeliskal
abbrev rows : List (Nat × Nat) := {support}

theorem this_table : verify rows Prod.fst Prod.snd = {expected} := by
  decide
#print axioms this_table
"""
    lean = shutil.which("lean")
    if not lean:
        raise Invalid("The optional replay requires Lean 4.36.0 on PATH.")
    with TemporaryDirectory() as tmp:
        work=Path(tmp)
        (work/"Obelisk").mkdir()
        for mod in ["Obelisk/Recovery","Otherness"]:
            shutil.copyfile(ROOT/(mod+".lean"),work/(mod+".lean"))
        shutil.copyfile(ROOT/"lean-toolchain", work/"lean-toolchain")
        (work/"Case.lean").write_text(source)
        env={"PATH":os.environ["PATH"],"HOME":str(Path.home()),"LEAN_PATH":str(work)}
        for mod in ["Obelisk/Recovery","Otherness","Case"]:
            proc = subprocess.run([lean,"-j1","-DwarningAsError=true","-o",mod+".olean",mod+".lean"],
                                  cwd=work,env=env,timeout=45,check=False,
                                  capture_output=True,text=True)
            report=proc.stdout+proc.stderr
            if proc.returncode or any(x in report for x in ("sorryAx","ofReduceBool","ofReduceNat")):
                raise Invalid("Kernel replay failed. Check the toolchain and size of the supplied table.")
    print("Checked finite support in Lean:",answer["verdict"],"over",len(pairs),"distinct pairs.")
    print("Python supplies the model, record and target IDs. Lean checks the Boolean verdict on these IDs.")


if __name__=="__main__":
    try:
        main()
    except (Invalid,subprocess.TimeoutExpired) as exc:
        raise SystemExit(str(exc)) from None
