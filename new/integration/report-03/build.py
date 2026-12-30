from pathlib import Path
import json,sys
def read(f):return json.loads(Path(f+'.json').read_text())
src=Path('../report-02/index.html').read_text()
plus=dict(growth=read('data/growth'),rows=read('certificates/rows'),front=read('certificates/frontier'),tests=read('certificates/profiles'),controls=read('data/controls'))
src=src.replace('const D={','const D={"three":'+json.dumps(plus,separators=(',',':'))+',',1)
src=src.replace('Prediction and reversible memory · Obelisk 02','Conditional reuse and hidden information · Obelisk 03')
src=src.replace('02</strong><a href="#lift">Prediction','03</strong><a href="#split">Splitting</a><a href="#each">Every row</a><a href="#partial">Partial controls</a><a href="#lift">Prediction')
for n,title in enumerate(['Physical realization','closed terminal pulse','Stateful reversible capacity','arithmetic and search','operational limits'],1):
    src=src.replace(f'0{n} &nbsp; / &nbsp; '+title,f'0{n+3} &nbsp; / &nbsp; '+title)
src=src.replace('INTEGRATION 02','INTEGRATION 03').replace('obelisk-02-data','obelisk-03-data')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace('</style>','nav{flex-wrap:wrap;gap:13px}#toggles button{min-width:33px} #partial .smallrow, #split .smallrow{margin:14px 0} .readout{white-space:pre-wrap} </style>')
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 03 matches embedded sources')
