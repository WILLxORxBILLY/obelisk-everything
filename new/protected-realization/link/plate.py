from pathlib import Path
from itertools import product
import sys
from playwright.sync_api import sync_playwright
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
out=Path(sys.argv[1])
mpl.rcParams.update({'svg.hashsalt':'S4-link','svg.fonttype':'none','font.family':'DejaVu Sans'})
ink,green,red,paper='#162d44','#006957','#a1391e','#fbfaf5'
fig=plt.figure(figsize=(12,6.4),facecolor=paper)
ax=fig.add_axes([0,0,1,1])
ax.set(xlim=(0,12),ylim=(0,6.4));ax.axis('off')
def text(x,y,label,size=11,col=ink,bold=False,align='left'):
    ax.text(x,y,label,ha=align,va='center',size=size,color=col,weight='bold' if bold else 'normal')
text(.56,5.98,'S4     /     TWO DISTRIBUTED PROCESSORS     /     THEORETICAL PROTOCOL     /     NO SHOTS',10,green,True)
text(.56,5.36,'How two Bell pairs carry one coherent gate',23,ink,True)
text(.56,4.84,'Separate processors run local operations. Only Bob needs a local decision before readout.',12)
for x,name in [(2.8,'Pair 1'),(6.1,'Pair 2'),(9.56,'Local analysis')]:
    text(x,4.23,name,12,ink,True,'center')
for y,who,ops in [(3.67,'Alice',['YX turn by π/8   →   u','Controlled Y   →   w','Measure q0, q2']),(2.74,'Bob',['Controlled X   →   v','XX turn by vπ/4   →   t','Measure q1, q3'])]:
    text(.46,y,who,12,green,True)
    ax.plot([1.42,11],[y,y],lw=2,color=green,zorder=0)
    for x,op in zip([2.8,6.1,9.56],ops):
        ax.add_patch(FancyBboxPatch((x-1.38,y-.28),2.76,.56,boxstyle='round,pad=.05,rounding_size=.1',fc='#e3f0ea',ec=green))
        text(x,y,op,11,ink,False,'center')
ax.plot([.55,11.4],[2.1,2.1],lw=1,color='#c6ccc9')
text(.56,1.76,'Merge after readout',13,ink,True)
text(.56,1.29,'Flip c0 by t ⊕ vw in either basis. In Z also flip c1 by u ⊕ vw.',12,green,True)
text(.56,.89,'The extra vw term corrects the −3π/8 branch. Every branch is retained.',11)
text(.56,.39,'For 2,048 trials     •     4,096 Bell pairs     •     8,192 flag bits     •     8,192 data and spectator bits',11,red,True)
for ext in ('svg','png'):
    fig.savefig(out/('link.'+ext),dpi=150,metadata={'Date':None} if ext=='svg' else {})
p=out/'link.svg';p.write_text(''.join(x.rstrip()+chr(10) for x in p.read_text().splitlines()))
page=Path('panel.in').read_text()
(out/'panel.html').write_text(page)
with sync_playwright() as s:
    b=s.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in (360,1100):
        w=b.new_page(viewport={'width':width,'height':1050})
        w.set_content(page)
        for u,v,h,t in product(range(2),repeat=4):
            for i,n in zip('uvwt',(u,v,h,t)):
                if w.locator('#'+i).text_content()!=str(n):w.locator('#'+i).click()
            assert w.locator('#angle').text_content().endswith('= '+str(1-4*v*h))
            a=t^(v&h)
            assert w.locator('td').all_text_contents()==list(map(str,['Z',a,u^(v&h),u^t,'X',a,0,a]))
            assert w.evaluate('document.documentElement.scrollWidth<=innerWidth')
        w.close()
    b.close()
print('32 interactive checks passed at 360 and 1100 pixels.')
