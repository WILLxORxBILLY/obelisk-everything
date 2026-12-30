from pathlib import Path
import sys,json,re
def compatible(o):
    if isinstance(o,dict):return {k:compatible(v) for k,v in o.items()}
    if isinstance(o,list):return list(map(compatible,o))
    if isinstance(o,int) and abs(o)>2**53-1:return str(o)
    return o
src=Path('../report-08/index.html').read_text()
data={p.stem:compatible(json.loads(p.read_text())) for p in sorted(Path('certificates').glob('*.json'))}
src=src.replace('const D={','const D={"nine":'+json.dumps(data,separators=(',',':'))+',',1)
src=src.replace('Games, repair and realization · Obelisk 08','What survives an effect? · Obelisk 09')
src=src.replace('08</strong><a href="#bridge8">','09</strong><a href="#fibre9">Histories</a><a href="#cost9">Widths</a><a href="#game9">Late questions</a><a href="#toggle9">Toggles</a><a href="#fork9">Defect</a><a href="#clock9">Growth</a><a href="#bridge8">')
src=src.replace('obelisk-08-data','obelisk-09-data').replace('INTEGRATION 08','INTEGRATION 09')
src=src.replace('<h1>Which distinctions can a strategy use?</h1>','<h2>Which distinctions can a strategy use?</h2>')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace('</style>',Path('theme.css').read_text()+'</style>')
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Offline atlas 09 regenerated with exact integer and rational data')
