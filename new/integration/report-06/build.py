import json,sys
from pathlib import Path
src=Path('../report-05/index.html').read_text()
data={k:json.loads(Path('certificates/'+k+'.json').read_text()) for k in ['phase','controls','pairs','determinants']}
src=src.replace('const D={','const D={"six":'+json.dumps(data,separators=(',',':'))+',',1)
src=src.replace('Exact resets and reversible growth · Obelisk 05','Precision and closed memory · Obelisk 06')
src=src.replace('05</strong><a href="#banks">','06</strong><a href="#phase6">Precision</a><a href="#mechanism6">Nesting</a><a href="#pairs6">Pairs</a><a href="#banks">')
for j in range(14,0,-1):
    src=src.replace(f'{j:02} &nbsp; / &nbsp; ',f'{j+3:02} &nbsp; / &nbsp; ',1)
src=src.replace('section 12','section 15').replace('INTEGRATION 05','INTEGRATION 06').replace('obelisk-05-data','obelisk-06-data')
src=src.replace('<h1>Three memory regimes on one graph</h1>','<h2>Three memory regimes on one graph</h2>')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace('</style>',"""
.feature6{margin-top:18px;display:grid;grid-template-columns:1fr 1fr;align-items:center;gap:28px}
.keys6{display:flex;flex-wrap:wrap;gap:6px 14px;margin:14px 0}
#phase6 .card p,#mechanism6 .card p,#pairs6 .card p{margin-top:12px}
#phase6 .readout,#mechanism6 .readout,#pairs6 .readout{white-space:pre-line}
#heat6 [data-cell]:hover rect{stroke:#bb4c25;stroke-width:2}
@media(max-width:970px){.feature6{grid-template-columns:1fr;gap:12px}}
@media(max-width:620px){#pairs6 .gap5{flex-wrap:wrap}}
</style>""")
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 06 matches all embedded files')
