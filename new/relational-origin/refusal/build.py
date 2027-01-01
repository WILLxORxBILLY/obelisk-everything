from pathlib import Path
import sys
def read(file):return Path(file).read_text()
out=read("shell.html").replace("__DATA__",read("data.json")).replace("__SCRIPT__",read("scene.js")+"\n"+read("path.js"))
path=Path('../refusal.html')
if '--write' in sys.argv:path.write_text(out)
assert out==path.read_text() and 'https://' not in out
print('Self-contained HTML matches data and sources')
