from pathlib import Path
import json,csv,gzip,base64
d=json.loads(Path('data/results.json').read_text())
d['winners']=list(csv.DictReader(open('data/cuts.csv')))
d['choi']=json.loads(Path('data/choi.json').read_text())
s=Path('viewer.html').read_text()
old=gzip.compress(Path('../24/atlas/index.html').read_bytes(),compresslevel=9,mtime=0)
for token,data in [('DATA',json.dumps(d,separators=(',',':'))),('PREV',base64.b64encode(old).decode())]:
    assert s.count('/*'+token+'*/')==1
    s=s.replace('/*'+token+'*/',data)
Path('atlas/index.html').write_text(s)
