"""tracker #235: run the brief's checks from the worktree root, one log per check in this run folder, and print each
exit code. Usage (from the repository root): python3 records/runs/20261114-c008-reading/tools/run_checks.py [name ...]"""
import hashlib, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[4]
OUT = Path(__file__).resolve().parents[1] / "logs"
CHECKS = {
    "claims_register-check": ["python3", ".github/scripts/claims_register.py", "check"],
    "claims_register-check-statements": ["python3", ".github/scripts/claims_register.py", "check", "--statements"],
    "check_proofs": ["python3", ".github/scripts/check_proofs.py"],
    "check_baseline": ["python3", ".github/scripts/check_baseline.py"],
    "check_docs": ["python3", ".github/scripts/check_docs.py"],
    "make-check": ["make", "check"],
    "check_all": ["python3", ".github/scripts/check_all.py"],
}
OUT.mkdir(exist_ok=True)
for name in sys.argv[1:] or CHECKS:
    proc = subprocess.run(CHECKS[name], cwd=ROOT, capture_output=True, text=True)
    text = proc.stdout + proc.stderr
    (OUT / f"{name}.log").write_text(text, encoding="utf-8")
    tail = " | ".join(text.strip().splitlines()[-2:])[:400]
    print(f"{name}: exit {proc.returncode}; sha256 {hashlib.sha256(text.encode()).hexdigest()[:16]}; {tail}")
