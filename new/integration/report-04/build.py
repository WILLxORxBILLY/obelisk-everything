from pathlib import Path
import json,sys
def read(f):return json.loads(Path(f+'.json').read_text())
src=Path('../report-03/index.html').read_text()
plus=dict(separation=read('certificates/separation'),collision=read('certificates/collision'),clocks=read('data/clocks'),reset=read('data/reset'),price=read('certificates/price'))
src=src.replace('const D={','const D={"four":'+json.dumps(plus,separators=(',',':'))+',',1)
src=src.replace('Conditional reuse and hidden information · Obelisk 03','Growth under partial control · Obelisk 04')
src=src.replace('03</strong><a href="#split">','04</strong><a href="#orbit">Growth</a><a href="#overwrite">Resets</a><a href="#price4">Rigidity</a><a href="#split">')
for j in range(8,0,-1):
    src=src.replace(f'0{j} &nbsp; / &nbsp; ',f'{j+3:02} &nbsp; / &nbsp; ',1)
src=src.replace('scale in section 06','scale in section 09')
src=src.replace('INTEGRATION 03','INTEGRATION 04').replace('obelisk-03-data','obelisk-04-data')
src=src.replace('<main>','<main>\n'+Path('plates.html').read_text()).replace('</script>',Path('atlas.js').read_text()+'</script>')
src=src.replace(' </style>',"""
.comparison{width:100%;border-collapse:collapse;font-size:14px;margin:15px 0 24px}
.comparison td,.comparison th{padding:12px 7px;border-bottom:1px solid var(--line);text-align:left}
.gap4{margin:13px 0}.prime{background:var(--pale);padding:9px 12px;border-radius:8px}.prime.hit{background:var(--gold)}
#orbit p,#overwrite p,#price4 p{margin-top:13px}#orbit select{max-width:100%}
@media(max-width:620px){.comparison td,.comparison th{padding:10px 3px;font-size:12px}.gap4 input{min-width:75px;width:80px}}
</style>""")
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Atlas 04 matches embedded sources')
