"""Render a standalone instrument. Pass a destination path to compare a fresh build."""
from pathlib import Path
import json,sys
data=json.loads(Path('evidence/data.json').read_text())
clock=json.loads(Path('evidence/delays.json').read_text())
tri=json.loads(Path("evidence/triangles.json").read_text())
shared=json.loads(Path("evidence/shared.json").read_text())
out=Path(sys.argv[1] if len(sys.argv)>1 else 'index.html')
out.write_text(Path("template.html").read_text().replace("/*SHARED*/",json.dumps(shared,separators=(",",":"))).replace("/*TRI*/",json.dumps(tri,separators=(",",":"))).replace("/*DATA*/",json.dumps(data,separators=(',',':'))).replace("/*CLOCK*/",json.dumps(clock,separators=(',',':'))))
