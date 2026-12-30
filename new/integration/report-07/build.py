from pathlib import Path
import json,sys
src=Path('../report-06/index.html').read_text()
data={k:json.loads(Path('certificates/'+k+'.json').read_text()) for k in ['precision','contact','jordan','rate']}
src=src.replace('const D={','const D={"seven":'+json.dumps(data,separators=(',',':'))+',',1)
src=src.replace('Precision and closed memory · Obelisk 06','Boundary geometry and quantum precision · Obelisk 07')
src=src.replace('06</strong><a href="#phase6">','07</strong><a href="#joins7">Boundary</a><a href="#guards7">Guards</a><a href="#scale7">Crossover</a><a href="#decide7">Splits</a><a href="#phase6">')
for j in range(17,0,-1):
    src=src.replace(f'{j:02} &nbsp; / &nbsp; ',f'{j+4:02} &nbsp; / &nbsp; ',1)
src=src.replace('section 15','section 19').replace('INTEGRATION 06','INTEGRATION 07').replace('obelisk-06-data','obelisk-07-data')
src=src.replace('<h1>How expensive is a smaller error?</h1>','<h2>Earlier finite budgets at moderate precision</h2>')
src=src.replace('The quantum crossover is still open.','See section 03 for the new unrestricted transition. These finite comparisons retain the Report 06 construction.')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace('</style>',"""
main>section:nth-child(-n+4) .card p{margin-top:12px}
main>section:nth-child(-n+4) .readout{white-space:pre-line}
main>section:nth-child(-n+4) label{font-size:13px}
main>section:nth-child(-n+4) select{padding:7px}
main>section:nth-child(-n+4) .plot{max-width:600px;margin:auto}
#joins7 .card,#guards7 .card,#decide7 .card,#scale7 .card{min-width:0}
#joins7 .readout,#guards7 .readout,#decide7 .readout,#scale7 .readout{min-height:54px}
</style>""")
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 07 matches embedded files')
