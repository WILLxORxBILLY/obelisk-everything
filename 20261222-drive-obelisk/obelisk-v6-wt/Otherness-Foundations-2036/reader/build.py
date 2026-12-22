from pathlib import Path
import json,os
os.chdir(Path(__file__).resolve().parent.parent)
D={k:json.loads(Path('spread',s+'.json').read_text()) for k,s in [('spreads','V'),('linear','linear'),('weighted','weighted'),('uniform','uniform'),('petersen','petersen')]}
D['petersen']=next(row for row in D['petersen'] if row['sample'])
for n in ['groups','packings']:D[n]=json.loads(Path('tower',n+'.json').read_text())
Path('Read.html').write_text(Path('reader/template.html').read_text().replace('REPLACE_DATA',json.dumps(D,separators=(',',':'))).replace('REPLACE_JS',Path('reader/atlas.js').read_text()))
