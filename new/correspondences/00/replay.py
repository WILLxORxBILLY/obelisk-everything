from pathlib import Path
import hashlib, subprocess, sys
import xml.etree.ElementTree as ET

here=Path(__file__).resolve().parent
for line in (here/'SHA256SUMS').read_text().splitlines():
    digest,name=line.split('  ',1)
    if hashlib.sha256((here/name).read_bytes()).hexdigest()!=digest:
        raise SystemExit('Digest mismatch for '+name)
for s in ('walk.svg','spin.svg'):
    if ET.parse(here/s).getroot().tag!='{http://www.w3.org/2000/svg}svg':
        raise SystemExit('Unexpected plate format')
out=subprocess.check_output([sys.executable,'-I',str(here/'check.py')],text=True)
if out!=(here/'expected.txt').read_text():
    raise SystemExit('Replay output mismatch')
print(out,end='')
print('PASS payload, SVG and exact replay')
