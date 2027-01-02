from pathlib import Path
import sys,math
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
mpl.rcParams.update({'svg.hashsalt':'alternative','svg.fonttype':'none','font.family':'DejaVu Sans'})
p=(2-math.sqrt(2))/4
def h(k):
    return (math.sqrt(p*k/256)+math.sqrt((1-p)*(1-k/256)))**2
ink,green,red,paper='#132d48','#007465','#ad4119','#fbfaf6'
fig=plt.figure(figsize=(11,5.6),facecolor=paper)
fig.text(.065,.89,'What can a fidelity receipt tell us?',size=23,color=ink,weight='bold')
fig.text(.065,.827,'Coherent S4   /   256 shots per batch   /   Analytic limits only   /   Zero hardware runs',color=ink,size=11)
a=fig.add_axes([.116,.205,.52,.53],facecolor=paper)
for k in range(38,57):a.scatter(k,h(k),color=green if k<=50 else red,s=30,zorder=4)
a.axhline(h(51),color=red,lw=1,ls='--')
a.set_xlabel('Failures in one batch',color=ink,labelpad=8)
a.set_ylabel('Maximum squared overlap',color=ink,labelpad=10)
a.set_xticks([38,42,46,50,51,54,56])
a.tick_params(colors=ink,length=0,pad=6)
a.grid(axis='y',color='#d9e0df')
a.spines[:].set_visible(False)
for y,t,c,s in [(.68,'Strict cutoff',ink,12),(.584,'0.9951120094…',red,19),(.475,'Above it in all eight batches',ink,11),(.391,'F ≤ 400   ·   G ≤ 204',green,15),(.285,'At equality F can reach 401.',red,11)]:
    fig.text(.675,y,t,color=c,size=s,weight='bold' if s>11 else 'normal')
fig.text(.065,.064,'The score compares distributions. Establishing physical execution requires separate provider evidence.',size=10,color=ink)
fig.savefig(out/'limit.svg',metadata={'Date':None})
svg=out/'limit.svg'
svg.write_text(''.join(line.rstrip()+chr(10) for line in svg.read_text().splitlines()))
fig.savefig(out/'limit.png',dpi=140)
page=Path('limit.in').read_text()
(out/'limit.html').write_text(page)
with sync_playwright() as w:
    b=w.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in (380,1100):
        pg=b.new_page(viewport={'width':width,'height':920})
        pg.set_content(page)
        assert '0.995112009449' in pg.locator('#score').inner_text()
        pg.fill('input','50')
        assert '0.995772771112' in pg.locator('#score').inner_text()
        assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    b.close()
print('Arithmetic panel passes mobile and desktop checks')
