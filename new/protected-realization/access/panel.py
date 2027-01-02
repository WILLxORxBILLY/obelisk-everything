from pathlib import Path
import sys,json
from playwright.sync_api import sync_playwright
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
out=Path(sys.argv[1])
mpl.rcParams.update({'svg.fonttype':'none','svg.hashsalt':'s4guest','font.family':'DejaVu Sans'})
ink='#123049'
aqua='#006e69'
f,ax=plt.subplots(figsize=(11.5,4.5))
f.patch.set_facecolor('#faf9f5')
ax.set(xlim=(-1,12.3),ylim=(-1.5,4))
ax.axis('off')
ax.text(-.9,3.45,'S4  /  One signed quarter turn',fontsize=21,color=ink,weight='bold')
ax.text(-.9,2.98,'Exact circuit identity    •    Four reset sites    •    No device data',fontsize=12,color=aqua)
for i in range(4):
    y=2.25-i*.75
    ax.plot([-.27,11.82],[y,y],color='#8fa4b2',lw=1.1)
    ax.text(-.8,y,f'q{i}',va='center',color=ink)
    ax.text(11.86,y,'c'+str(i),ha='left',va='center',color=ink)
def gate(x,y,g,col=ink):
    ax.text(x,y,g,ha='center',va='center',color='white',fontsize=12,bbox=dict(boxstyle='round,pad=.37',fc=col,ec=col))
for x,g in [(0,'S†'),(2,'H'),(3,'T'),(4,'H'),(6,'S')]:
    gate(x+.28,2.25,g,'#b24822' if g=='T' else ink)
for x in [1.28,5.28]:
    ax.plot([x,x],[2.25,1.5],color=ink)
    ax.scatter([x],[2.25],s=35,color=ink)
    gate(x,1.5,'X')
ax.axvline(7,.22,.73,ls='--',color='#73969e')
for y in [2.25,1.5]:
    gate(8,y,'H',aqua)
    gate(9,y,'Z',aqua)
for j in range(4):gate(10.92,2.25-.75*j,'M')
for x,t in [(.04,'Both circuits    ·    2 CX and 1 T'),(7.65,'X basis only'),(10.36,'All bits')]:
    ax.text(x,-.67,t,fontsize=11,color=ink)
ax.text(.04,-1.18,'Schedule    (Z then X) × 8   /   128 repetitions per batch   /   2,048 shots requested',fontsize=11,color=aqua)
f.tight_layout()
f.savefig(out/'tile.svg',metadata={'Date':None})
f.savefig(out/'tile.png',dpi=140)
v={}
for basis in 'ZX':
    for mode,loc in [('tile',out),('portable',Path('../laboratory')),('S4',Path('../device/pilot'))]:
        file=loc/f'{mode}_{basis}.qasm'
        v[mode+'_'+basis]=file.read_text()
html=Path('panel.in').read_text().replace('@@DATA@@',json.dumps(v))
(out/'guest.html').write_text(html)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in (380,1150):
        p=b.new_page(viewport={'width':width,'height':900})
        p.set_content(html)
        for k,raw in v.items():
            p.select_option('#format',k.split('_')[0])
            p.select_option('#axis',k[-1])
            assert p.locator('pre').text_content()==raw
        assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
    b.close()
print('six export texts verified on mobile and desktop')
