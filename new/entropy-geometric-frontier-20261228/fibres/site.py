"""Keep the original 3D chart in the new offline lab. No network or iframes."""
from pathlib import Path
import os,base64,json
from fractions import Fraction
from decimal import Decimal as Dec, getcontext
os.chdir(Path(__file__).resolve().parent)
old=Path('../triangle/template.html').read_text()
head=old.split('</style>')[0].replace('Entropy and action • Obelisk 26','The cost of a fair return • Obelisk 43')
root=old[old.index('<section id="root">'):old.index('<section id="move">')].strip()
root=root.replace('01 &nbsp;','02 &nbsp;').replace('At depth d','Load a record from the phase panels or move independently. At depth d')
scene=old.split('<script>\n')[1].split('function pair(){')[0]
scene=scene.replace('294 names · 4,382 words · original C = 4/147 bit. ','At the counted coordinates. ').replace('Shell residual 64U − 3r⁴','Shell residual 3r⁴ − 64U').replace('fmt(64*u-3*r**4)','fmt(3*r**4-64*u)')
scene=scene.replace("At equilibrium S = C maximum = 0.600876 bit.","At equality of the sum bound S = C ≈ 0.600876 bit. Radius alone does not fix C.")
body=Path("lab.html").read_text().replace('@root@',root)
pics=sorted(Path('atlas').glob('??-*.svg'))
assert len(pics)==12
body=body.replace('@plates@','\n'.join('<details><summary>'+p.stem.replace('-',' · ').title()+'</summary><figure><img src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'" alt="'+p.stem+'"></figure></details>'for p in pics))
js=scene.replace('@data@',Path('../mass/mass.json').read_text().strip())+Path('atlas.js').read_text()
for n in ("packet","bill","native/tests","slices","append/data","calls"):
    js=js.replace('@'+n+'@',Path(n+'.json').read_text().strip())
style="""
#matrix button{padding:5px 7px;font-size:15px}#matrix td{padding:6px 2px;text-align:center}#flaglap{cursor:pointer}#parts td{white-space:nowrap}#matrix,#orders,#calls,#cuttable{overflow:auto}#matrix tr:first-child td{font-size:12px}
#parts,#cells,#broad,#scores,#wireGrid,#waitgrid{overflow:auto;max-height:340px}#span circle{cursor:pointer}.controls button:disabled{opacity:.3}label{min-width:0}td:first-child{text-align:left}.stats{min-width:0}.stats b{font-size:clamp(17px,2vw,25px)}tr.hot{background:#ffdfb9}
.grid{grid-template-columns:repeat(8,1fr)}#hist{max-height:250px;overflow:auto}#hist button{font-family:monospace;letter-spacing:.06em;font-size:15px;padding:6px}
#lap svg{cursor:pointer}#lap text{font-size:14px}section{scroll-margin-top:56px}summary{cursor:pointer}figure{margin:8px 0}img{max-width:100%}
@media(max-width:600px){.pair>div{padding:12px}td{font-size:13px;padding:5px 3px}.controls{gap:8px}select{font-size:14px}.grid{grid-template-columns:repeat(4,1fr)}}
"""
Path('atlas/Atlas.html').write_text(head+style+'</style><body>'+body+'<script>\n'+js+'</script></body></html>\n')
