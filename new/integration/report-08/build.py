from pathlib import Path
import sys,json
src=Path('../report-07/index.html').read_text()
data={k.stem:json.loads(k.read_text()) for k in sorted(Path('certificates').glob('*.json'))}
src=src.replace('const D={','const D={"eight":'+json.dumps(data,separators=(',',':'))+',',1)
src=src.replace('Boundary geometry and quantum precision · Obelisk 07','Games, repair and realization · Obelisk 08')
src=src.replace('07</strong><a href="#joins7">','08</strong><a href="#bridge8">Theorem</a><a href="#play8">Games</a><a href="#design8">Commitment</a><a href="#clock8">Carrier</a><a href="#signed8">Return</a><a href="#power8">Powers</a><a href="#limit8">Release</a><a href="#joins7">')
for j in range(21,0,-1):
    src=src.replace(f'{j:02} &nbsp; / &nbsp; ',f'{j+6:02} &nbsp; / &nbsp; ',1)
src=src.replace('section 19','section 25').replace('section 03','section 09').replace('INTEGRATION 07','INTEGRATION 08').replace('obelisk-07-data','obelisk-08-data')
src=src.replace('<h1>What survives a shared boundary?</h1>','<h2>What survives a shared boundary?</h2>')
src=src.replace('main>section:nth-child(-n+4)',':is(#joins7,#guards7,#scale7,#decide7)')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text().replace('<section id="clock8"', '<section class="op8">'+Path('design.html').read_text()+'</section><section id="clock8"')).replace('</script>',Path('atlas.js').read_text().replace('})()',Path('design.js').read_text()+'})()')+'</script>')
src=src.replace('</style>',"""
.op8 .card p{margin:11px 0 6px}
.op8 .readout{white-space:pre-line;margin:11px 0;font-size:13px;line-height:1.6;overflow-wrap:anywhere}
.op8 label{font-size:14px;margin:12px 0 0}
.op8 input{min-width:90px;flex-grow:1;accent-color:var(--teal)}
.op8 select{padding:7px;max-width:100%;font:inherit;color:var(--ink)}
.op8 article{min-width:0}
.op8 .plot{max-width:575px;margin:6px auto;display:block}
.strip8{margin-top:14px;display:grid;grid-template-columns:2fr 3fr;gap:22px;align-items:center;overflow-wrap:anywhere}
.strip8 h3{margin:8px 0}.strip8>div{min-width:0}
@media(max-width:800px){.strip8,.op8 .pair{grid-template-columns:minmax(0,1fr)}.op8{padding:20px 12px}.op8 .card{padding:15px 12px}}
</style>""")
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 08 includes all certificates and previous fixtures')
