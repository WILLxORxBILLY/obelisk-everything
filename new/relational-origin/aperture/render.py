from pathlib import Path
import sys
p=Path('../aperture.html')
t=Path('atlas.in').read_text()
for k in ('twins','joint'):
    t=t.replace('@@'+k+'@@',Path(k+'.json').read_text().rstrip())
if '--write' in sys.argv:p.write_text(t)
assert p.read_text()==t
print('Offline atlas and both packets reproduced')
