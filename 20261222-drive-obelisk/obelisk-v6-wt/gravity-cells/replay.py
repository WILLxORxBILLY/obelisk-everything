"""Reproduce finite readings before allowing the independent readout."""
from pathlib import Path
import hashlib
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Assertions required")
root = Path(__file__).resolve().parent
def execute(script):
    return subprocess.check_output([sys.executable, "-B", "-W", "error", script],cwd=root)

def sha(buf):
    return hashlib.sha256(buf).hexdigest()

assert sha((root/'protocol.md').read_bytes())==(root/'protocol.sha256').read_text().split()[0]
print("Frozen protocol matches its digest.")
buf=execute('emit.py')
assert buf==(root/'readings.json').read_bytes()
print("Identical generated readings:",sha(buf))
for file in ("score.py","wires.py","continuum.py","dimensions.py"):
    print("\n"+file)
    print(execute(file).decode(),end="")

