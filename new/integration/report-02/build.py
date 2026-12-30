"""Extend the verified Bloch exhibit with the two new plates."""
from pathlib import Path
import json,sys
base=Path('../report-01')
def load(p):return json.loads(Path(p).read_text())
d=load(base/'data/experiment.json')
numbers=load('certificates/refinement.json')
d['physical']=dict(exact=load('certificates/exact.json'),clock=load('data/clock.json'),
    delta=numbers['lower']/numbers['scale'],eta=float(load('certificates/unused.json')['eta'].split()[0][1:]))
page=(base/'template.html').read_text().replace('What must survive a hidden transition? · Obelisk 01','Prediction and reversible memory · Obelisk 02')
page=page.replace('01</strong><a href="#experiment">Experiment','02</strong><a href="#lift">Prediction</a><a href="#clocks">Pulse</a><a href="#experiment">Bloch')
page=page.replace('INTEGRATION 01','INTEGRATION 02').replace('obelisk-01-data','obelisk-02-data')
for i in [3,2,1]:
    page=page.replace('<small>0%d &nbsp; / &nbsp; '%i,'<small>0%d &nbsp; / &nbsp; '%(i+2),1 if i==1 else -1)
page=page.replace('04 &nbsp; / &nbsp; one-step','02 &nbsp; / &nbsp; one-step').replace('05 &nbsp; / &nbsp; terminal','03 &nbsp; / &nbsp; terminal')
page=page.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('plots.js').read_text()+'</script>')
page=page.replace('</style>','.readout{overflow-wrap:anywhere}#lift label{font-size:13px}button:disabled{opacity:.5}#clocks input{min-width:80px} </style>')
page=page.replace('__DATA__',json.dumps(d,separators=(',',':'),allow_nan=False))
if '--write' in sys.argv:Path('index.html').write_text(page)
assert page==Path('index.html').read_text()
print('Offline HTML matches all sources')
