"""Keep the original 3D chart in the new offline lab. No network or iframes."""
from pathlib import Path
import os,base64,json
from fractions import Fraction
from decimal import Decimal as Dec, getcontext
os.chdir(Path(__file__).resolve().parent)
old=Path('../triangle/template.html').read_text()
head=old.split('</style>')[0].replace('Entropy and action • Obelisk 26','What a history can hide • Obelisk 38')
root=old[old.index('<section id="root">'):old.index('<section id="move">')].strip()
root=root.replace('01 &nbsp;','02 &nbsp;').replace('At depth d','Load an observed record from section 01 or move independently. At depth d')
scene=old.split('<script>\n')[1].split('function pair(){')[0]
scene=scene.replace('294 names · 4,382 words · original C = 4/147 bit. ','At the counted coordinates. ').replace('Shell residual 64U − 3r⁴','Shell residual 3r⁴ − 64U').replace('fmt(64*u-3*r**4)','fmt(3*r**4-64*u)')
body=(Path('lab.html').read_text()+'<h2>Original packet and production ledger</h2><section id="law">'+Path('../process/body.html').read_text().split('<section id="law">')[1].replace('Report 37','Report 38')).replace('@root@',root)
pics=sorted(Path('atlas').glob('??-*.svg'))
assert len(pics)==11
body=body.replace('@plates@','\n'.join('<details><summary>'+p.stem.replace('-',' · ').title()+'</summary><figure><img src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'" alt="'+p.stem+'"></figure></details>'for p in pics))
js=scene.replace('@data@',Path('../mass/mass.json').read_text().strip())+Path('../process/atlas.js').read_text()+Path('atlas.js').read_text()
js=js.replace("@descent@",Path("../marked/descent.json").read_text().strip()).replace("@pull@",Path("../marked/data.json").read_text().strip())
for name in ("rounds","visits","audit","stationary"):js=js.replace("@"+name+"@",Path("../process/"+name+".json").read_text().strip())
for p in ("axis","native/edges","fixtures/seeds","fixtures/roles","geometry","limits","charge"):
    js=js.replace("@"+p.split("/")[-1]+"@",Path(p+".json").read_text().strip())
style="""#trace .stats,#filter .stats{grid-template-columns:repeat(3,minmax(0,1fr))}#trace label{min-width:115px}#trace svg,#filter svg{max-height:310px}#filter .stats{grid-template-columns:1fr 1fr} #trace .stats b{font-size:19px}
label{min-width:0}td:first-child{text-align:left}.stats{min-width:0}.stats b{font-size:clamp(18px,2.2vw,26px)}
#cells{max-height:290px;overflow:auto}#cells tr:first-child{position:sticky;top:0;background:#ecf2ee}#chart text{font-size:13px}
#grid{cursor:crosshair;display:block}section{scroll-margin-top:55px}.controls label{flex-basis:auto}#rec{min-width:140px}#fields{max-width:720px}#exact{max-height:230px;overflow:auto} @media(max-width:480px){select{font-size:14px}td{max-width:145px}}
"""
Path('atlas/Atlas.html').write_text(head+style+'</style><body>'+body+'<script>\n'+js+'</script></body></html>\n')
