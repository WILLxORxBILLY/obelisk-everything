"""Orthographic outlines from the released STEP model via Open CASCADE HLR."""
from pathlib import Path
from cadquery.occ_impl.exporters.svg import getSVG
import cadquery as cq
import re
part=cq.importers.importStep("Contact-solid.step").val()
def view(direction,hidden):
    s=getSVG(part,dict(projectionDir=direction,width=480,height=520,marginLeft=0,marginTop=0,showAxes=False,showHidden=hidden,strokeWidth=.32,strokeColor=(16,43,47),hiddenColor=(141,159,163)))
    print(s[193:340])
    return s[s.index('<g '):s.rindex('</svg>')]
V=[view(a,h) for a,h in [((0,-1,0),True),((0,0,1),False),((-1.15,-1.5,.76),False)]]
s=['''<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="910" viewBox="0 0 1600 910">
<rect width="1600" height="910" fill="#faf9f5"/>
<style>text{font-family:monospace;fill:#123138;font-size:17px}.bold{font-weight:bold;fill:#006d64}.rule{fill:none;stroke:#638685;stroke-width:1}.dim{stroke:#aa461a;fill:none;stroke-width:1.5}</style>
<path class="rule" d="M34 34H1566V876H34Z M34 140H1566 M34 620H1566 M34 814H1566 M542 140V620 M1040 140V814"/>
<text x="68" y="81" style="font:36px Georgia,serif">Contact assembly   /   K₅</text>
<text x="68" y="115">OBELISK   •   CORRESPONDENCES 11   /   FIVE COMPLEMENTARY AXES</text>
<text x="1518" y="80" text-anchor="end" class="bold">O–11   /   MODEL 01</text>
<text x="1518" y="115" text-anchor="end">DIMENSIONS IN mm    •    NTS</text>
<text x="65" y="180" class="bold">A    ELEVATION   /   HIDDEN EDGES</text>
<text x="572" y="180" class="bold">B    PLAN</text>
<text x="1070" y="180" class="bold">C    AXONOMETRIC</text>''']
for i,(x,y)in enumerate([(126,234),(636,218),(1120,222)]):
    s.append(f'<g transform="translate({x},{y})">{V[i]}</g>')
def dim(x,y,X,Y,label):
    s.append(f'<path class="dim" d="M{x} {y}L{X} {Y} M{x-6} {y+6}l12 -12 M{X-6} {Y+6}l12 -12"/>')
    t='rotate(-90)' if X==x else ''
    s.append(f'<text transform="translate({(x+X)/2} {(y+Y)/2}) {t}" y="-7" text-anchor="middle" style="fill:#aa461a">{label}</text>')
s.append('<path class="rule" d="M86 234H298 M86 518.03H298 M126 383V574 M486 383V574 M596 218H813 M596 542.2H813 M636 344V577 M996 344V577" opacity=".65"/>')
dim(126,566,486,566,'152.00');dim(95,234,95,518.03,'119.92')
dim(636,569,996,569,'119.92');dim(605,218,605,542.2,'108.00')
s.append('''<text x="67" y="661" class="bold">NODE CENTRES   /   X, Y, Z</text><text x="67" y="703">36   (0, 0, 68)        100   (0, 0, −68)</text>
<text x="67" y="739">67   (−30√3, 30, 0)     99   (30√3, 30, 0)</text>
<text x="67" y="775">96   (0, −60, 0)    •    Ø20, other nodes Ø16</text>
<text x="555" y="661" class="bold">STRUTS   /   NOMINAL DIAMETERS</text>
<text x="555" y="703">Ø7.80   U   3, 35    •    V   4, 68</text>
<text x="555" y="739">Ø4.50   Six remaining profiles</text>
<text x="555" y="775">U   Single band    /    V   Double band</text>
<text x="1070" y="661" class="bold">TOPOLOGY   /   FUSED BODY</text>
<text x="1070" y="703">5 joints    10 struts    1 shell</text>
<text x="1070" y="739">10 − 5 + 1 = 6 independent cycles</text>
<text x="1070" y="775">Euler characteristic of surface   −10</text>
<text x="67" y="851">Section-free STEP projections   /   Display dimensions only   /   Intersecting solids in the assembly   /   No fit or load specification</text></svg>''')
Path('Drawing.svg').write_text(''.join(s))
