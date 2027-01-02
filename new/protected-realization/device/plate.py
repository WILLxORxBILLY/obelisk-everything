import sys,json
from pathlib import Path
from playwright.sync_api import sync_playwright
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
out=Path(sys.argv[1])
rows=json.loads((out/'distributed.json').read_text())[:8]
html=Path('lab.in').read_text().replace('DATA_ROWS',json.dumps(rows,separators=(',',':')))
(out/'lab.html').write_text(html)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (375,1250):
        page=browser.new_page(viewport={'width':w,'height':880})
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(html)
        for i in range(8):
            page.select_option('#grade',str(i))
            assert page.locator('line[stroke-width="10"]').count()==1
        assert '1.4142' in page.locator('#midscore').text_content()
        page.click('#end')
        assert '1.0000' in page.locator('#midscore').text_content()
        assert 'Clears' in page.locator('#status').text_content()
        page.select_option('#sites','28')
        assert 'Misses' in page.locator('#status').text_content()
        page.evaluate("$('b').value=0;score()")
        for mode,y in [('1','1.0000'),('0','0.5000'),('-1','0.0000')]:
            page.select_option('#mode',mode)
            assert y in page.locator('#score').text_content()
        assert '0.8026' in page.locator('#estimate').text_content()
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not errors
        page.close()
    browser.close()
print('browser 375 and 1250 px, eight axes, midpoint, both scopes, phase controls, modeled scores passed')
ink='#143747';teal='#007568';orange='#b44e22';gray='#d9e5e2'
mpl.rcParams.update({'svg.hashsalt':'eight-ring','font.size':11,'font.family':'DejaVu Sans','text.color':ink,'axes.labelcolor':ink,'xtick.color':ink,'ytick.color':ink})
fig=plt.figure(figsize=(13,8),facecolor='white')
fig.text(.055,.929,'A four-ion ring and a phase-sensitive test',fontsize=26,fontfamily='DejaVu Serif')
fig.text(.055,.877,'PROPOSED EXPERIMENT     /     Analytic predictions and simulated noise only. No hardware measurements.',color=teal,weight='bold')
def title(x,y,s):fig.text(x,y,s,weight='bold',size=14)
title(.055,.798,'A    One tunable interaction per actor')
ax=fig.add_axes([.05,.423,.42,.335])
ax.set_xlim(-1.1,2.1);ax.set_ylim(-.32,1.32);ax.axis('off')
for x,y,u,v in [(0,1,1,1),(1,1,1,0),(1,0,0,0),(0,0,0,1)]:
    ax.plot([x,u],[y,v],lw=6,c=teal,solid_capstyle='round')
for n,(x,y) in enumerate([(0,1),(1,1),(1,0),(0,0)]):
    ax.scatter(x,y,s=1100,c=ink,zorder=4)
    ax.text(x,y,str(n),ha='center',va='center',color='white',zorder=5,weight='bold')
for x,y,s,h in [(.5,1.235,'1 · YX      64 · ZY','center'),(1.24,.5,'2 · YX\n4 · ZY','left'),(.5,-.263,'8 · ZY      32 · YX','center'),(-.21,.5,'16 · XY\n128 · YZ','right')]:
    ax.text(x,y,s,ha=h,va='center',linespacing=1.7)
fig.text(.063,.393,'Pair letters follow ascending site order. Numbers are masks.',fontsize=10)
title(.525,.798,'B    The phase is visible in six settings')
ax=fig.add_axes([.67,.47,.287,.25])
ax.barh([2,1,0],[1,.5,0],color=[teal,orange,orange],height=.53)
ax.set_yticks([2,1,0],['Coherent K','Dephased','Phase reversed'])
ax.set_xlim(0,1.06);ax.set_xticks([0,.25,.5,.75,1]);ax.set_xlabel('Ideal witness W')
ax.axvline(.5625,ls='--',c=ink)
ax.spines[['right','top']].set_visible(False)
ax.plot([0],[0],'o',c=orange,clip_on=False)
fig.text(.534,.393,'All three give the same branch populations. Dashed line = 9/16.',fontsize=10)
title(.055,.316,'C    Transport can change the decision')
ax=fig.add_axes([.093,.087,.53,.19])
d=[r['depth'] for r in rows]
ax.axvspan(8,15,fc='#f6eee3')
ax.axhline(.6425+.04405,ls='--',lw=1.2,c=ink)
for k,c,m in [('active',teal,'o'),('full',orange,'s')]:
    ax.plot(d,[r[k] for r in rows],color=c,lw=2,marker=m,markersize=5)
ax.set_ylim(.3,1);ax.set_yticks([.4,.6,.8,1]);ax.set_xlim(1,15);ax.set_xticks(d)
ax.set_ylabel('Mean W');ax.set_xlabel('Effective transport depth');ax.spines[['right','top']].set_visible(False)
fig.text(.67,.247,'●   Ten active sites',color=teal,weight='bold')
fig.text(.67,.207,'■   All 28 sites',color=orange,weight='bold')
fig.text(.67,.088,'Dashed line includes the sampling debit.\nShading marks extrapolation beyond\nthe published depth-eight memory data.',fontsize=10.5,linespacing=1.5)
fig.savefig(out/'ring.png',dpi=185)
f=out/'ring.svg'
fig.savefig(f,metadata={'Date':None})
f.write_text('\n'.join(x.rstrip() for x in f.read_text().splitlines())+'\n')
