"""Assemble the standalone research instrument. All data and assets stay local."""
import sys,json,base64,subprocess
from pathlib import Path
out=Path(sys.argv[1])
def read(f):return json.loads(Path(f).read_text())
data={k:read('evidence/'+x+'.json') for k,x in [('t','truth'),('cert','certificate'),('r','result'),('stress','stress'),('m','meta'),('bill','costs')]}
data.update(cold=read('cold.json'),hist=read('../forced-continuation/evidence/report.json'))
def inject(name,dest):
    s=Path(name).read_text().replace('__DATA__',json.dumps(data,separators=(',',':')))
    # Embed the locally rendered CAD assembly for offline use.
    img=base64.b64encode((out/'Assembly.png').read_bytes()).decode()
    (out/dest).write_text(s.replace('__PHOTO__',img).replace('data:image/webp','data:image/png'))
inject('instrument.html','Obelisk.html')
if Path('plate.html').exists():inject('plate.html','Plate.html')
