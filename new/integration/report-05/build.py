import json,re,sys
from pathlib import Path
def read(k):return json.loads(Path(k+'.json').read_text())
src=Path('../report-04/index.html').read_text()
d=dict(stretched=read('certificates/stretched'),graphs=read('data/graphs'),blocks=read('data/blocks'),radial=read('data/radial'),price=read('certificates/price'),potential=read('certificates/potential'))
src=src.replace('const D={','const D={"five":'+json.dumps(d,separators=(',',':'))+',',1)
src=src.replace('Growth under partial control · Obelisk 04','Exact resets and reversible growth · Obelisk 05')
src=src.replace('04</strong><a href="#orbit">','05</strong><a href="#banks">Banks</a><a href="#blocks5">Blocks</a><a href="#selectors5">Selectors</a><a href="#orbit">')
for j in range(11,0,-1):
    src=src.replace(f'{j:02} &nbsp; / &nbsp; ',f'{j+3:02} &nbsp; / &nbsp; ',1)
src=src.replace('section 09','section 12').replace('in chapter 08.','in Report 04, chapter 08.').replace('For every positive error below 2/5','For every error below 2/5 including zero')
src=src.replace('INTEGRATION 04','INTEGRATION 05').replace('obelisk-04-data','obelisk-05-data')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace('</style>',"""
.wrap5,.gap5{margin:13px 0;flex-wrap:wrap;gap:8px}.wrap5{justify-content:flex-start}.wrap5 button{min-width:38px}
#banks p,#blocks5 p,#selectors5 p{margin-top:13px}#map5 .plot{max-width:520px;margin:auto}
@media(max-width:620px){.gap5 input{min-width:68px;width:80px}.wrap5 button{padding:7px 8px}#case5{max-width:100%}}
</style>""")
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 05 matches embedded files')
