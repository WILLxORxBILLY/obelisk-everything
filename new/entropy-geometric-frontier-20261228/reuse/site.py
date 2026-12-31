"""Keep the original 3D chart in the new offline lab. No network or iframes."""
from pathlib import Path
import os,base64,json
from fractions import Fraction
from decimal import Decimal as Dec, getcontext
os.chdir(Path(__file__).resolve().parent)
old=Path('../triangle/template.html').read_text()
head=old.split('</style>')[0].replace('Entropy and action • Obelisk 26','The price of a reusable answer • Obelisk 34')
root=old[old.index('<section id="root">'):old.index('<section id="move">')].strip()
root=root.replace('01 &nbsp;','02 &nbsp;').replace('At depth d','Load a receipt to compare it with this section. These controls move the point independently. At depth d')
scene=old.split('<script>\n')[1].split('function pair(){')[0]
scene=scene.replace('294 names · 4,382 words · original C = 4/147 bit. ','At the counted coordinates. ').replace('Shell residual 64U − 3r⁴','Shell residual 3r⁴ − 64U').replace('fmt(64*u-3*r**4)','fmt(3*r**4-64*u)')
body=Path('body.html').read_text().replace('@root@',root)
pics=sorted(Path('atlas').glob('??-*.svg'))
assert len(pics)==10
body=body.replace('@plates@','\n'.join('<details><summary>'+p.stem.replace('-',' · ').title()+'</summary><figure><img src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'" alt="'+p.stem+'"></figure></details>'for p in pics))
js=scene.replace('@data@',Path('../mass/mass.json').read_text().strip())+Path('atlas.js').read_text()
js=js.replace("@audit@",Path("../purify/audit.json").read_text().strip())
js=js.replace("@cycle@",Path("cycle.json").read_text().strip())
js=js.replace("@panel@",Path("panel.json").read_text().strip()).replace("@tape@",Path("native/coupling.json").read_text().strip())
html=head+'label{min-width:0}td:first-child{text-align:left}#fractions table{table-layout:fixed}#fractions td:first-child{width:105px;overflow-wrap:normal}.stats{min-width:0}.stats b{font-size:clamp(18px,2.2vw,26px)} @media(max-width:480px){select{font-size:14px}td{max-width:160px}}\n</style><body>'+body+'<script>\n'+js+'</script></body></html>\n'
Path('atlas/Atlas.html').write_text(html)
