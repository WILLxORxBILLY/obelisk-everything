import sys
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
mpl.rcParams.update({'svg.hashsalt':'evidence','svg.fonttype':'none','font.family':'DejaVu Sans'})
fig,ax=plt.subplots(figsize=(12,5.4))
fig.patch.set_facecolor('#f9faf7')
ax.axis('off')
ax.set_xlim(0,12)
ax.set_ylim(0,6)
ink,green,red='#122e46','#006d67','#a04022'
def label(x,y,s,size=12,c=ink,w='normal',align='left'):
    ax.text(x,y,s,ha=align,va='center',size=size,color=c,weight=w)
label(.25,5.53,'One missing bit can change both decisions',23,w='bold')
label(.25,4.93,'Arithmetic counterexample    /    2,047 known outcomes    /    No device measurements',12)
label(.25,4.15,'First seven batches',14,w='bold')
label(4.35,4.15,'Last X batch',14,w='bold')
label(8.55,4.15,'One undisclosed parity',14,w='bold')
for y,s,t,u,c in [(3.3,'F subtotal    351','49 odd in 255','Even      F = 400   G = 391',green),(2.48,'G subtotal    342','206 even in 255','Odd        F = 401   G = 392',red)]:
    label(.25,y,s,13)
    label(4.35,y,t,13)
    label(8.55,y,u,12,c,'bold')
ax.plot([.25,11.7],[1.88,1.88],lw=1,color='#afc4c8')
label(.25,1.32,'The two completions exchange counts 1 and 2 between two labels. Both have identical entropy.',12)
label(.25,.62,'Score arithmetic needs labeled counts. Physical origin also needs independent provider evidence.',12,green,'bold')
fig.tight_layout()
fig.savefig(out/'boundary.svg',metadata={'Date':None})
fig.savefig(out/'boundary.png',dpi=135)
html=Path('explorer.in').read_text()
(out/'explorer.html').write_text(html)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (390,1100):
        p=b.new_page(viewport={'width':w,'height':850})
        p.set_content(html)
        assert '400' in p.locator('#out').inner_text()
        p.locator('#odd').click()
        assert '401' in p.locator('#out').inner_text() and '392' in p.locator('#out').inner_text()
        p.locator('#missing').click()
        assert 'undetermined' in p.locator('#out').inner_text()
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    b.close()
print('offline arithmetic exhibit tested at 390 and 1100 pixels')
