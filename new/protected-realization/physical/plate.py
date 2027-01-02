from pathlib import Path
import sys,numpy as np
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from playwright.sync_api import sync_playwright
from matplotlib.patches import FancyArrowPatch
mpl.rcParams.update({'svg.hashsalt':'one-turn','font.size':11,'font.family':'DejaVu Sans','text.color':'#153547',
    'axes.labelcolor':'#153547','xtick.color':'#153547','ytick.color':'#153547'})
out=Path(sys.argv[1])
ink='#153547';green='#007464';rust='#b14c21';gray='#d9e5e2'
fig=plt.figure(figsize=(13,8),facecolor='white')
fig.text(.055,.925,'What one original turn can supply',fontfamily='DejaVu Serif',size=26)
fig.text(.055,.875,'Two independent access assumptions give an exact CCZ state. The verification layer protects its transfer into three Steane blocks.',size=11)
def title(x,y,s):fig.text(x,y,s,fontsize=14,weight='bold')
title(.055,.792,'A    Repeatable stop')
title(.537,.792,'B    Compact signed port')
ax=fig.add_axes([.101,.46,.34,.27])
t=np.arange(401)/400
p=np.sin(t*np.pi)**2*12.5
ax.fill_between(t,p,color='#dcefe8')
ax.plot(t,p,color=green,lw=2.8)
ax.set_ylim(0,14);ax.set_xlim(0,1)
ax.scatter([.5],[12.5],s=55,c=rust,zorder=3)
ax.set_xticks([0,.25,.5,.75,1],['0','¼','½','¾','1']);ax.set_yticks([0,3.125,6.25,9.375,12.5],['0','3.125','6.25','9.375','12.5'])
ax.spines[['top','right']].set_visible(False);ax.grid(axis='y',color=gray);ax.set_axisbelow(True)
ax.set_ylabel('Success per batch (%)');ax.set_xlabel('Fraction of a uniform turn')
ax.text(.5,5.7,'6 starts per batch\n48 starts per success\nat half duration',ha='center',va='center',color=green)
ax=fig.add_axes([.53,.43,.42,.31]);ax.set_xlim(0,10);ax.set_ylim(-.25,4.6);ax.axis('off')
for j,(x,label) in enumerate([(0.85,'Input u v'),(4.9,'After turn 1'),(8.85,'After CX')]):
    ax.text(x,4,label,ha='center',weight='bold')
for i,(u,v) in enumerate([(0,0),(0,1),(1,0),(1,1)]):
    y=3.15-i*.92
    for x,s in [(0.85,f'{u} {v}'),(4.9,f'{u^v} {v}  {u*v}'),(8.85,f'{u} {v}  {u*v}')]:
        ax.text(x,y,s,va='center',ha='center',family='DejaVu Sans Mono',size=13,color=(rust if i==3 and x>1 else ink))
    for l,r in [(1.65,3.55),(6.25,7.6)]:ax.add_patch(FancyArrowPatch((l,y),(r,y),color=green,mutation_scale=12,arrowstyle='-|>'))
fig.text(.548,.386,'Zero-sign inputs. The last column of each triple is the sign.',size=10)
title(.055,.303,'C    One verified resource, eight raw inputs')
ax=fig.add_axes([.055,.103,.887,.155]);ax.axis('off');ax.set_xlim(-1,13);ax.set_ylim(-1,3.4)
for k,label in enumerate(['x','y','z']):
    ax.text(-.52,2-k,label,va='center',ha='center',weight='bold')
    for i in range(8):
        ax.scatter(i,2-k,s=355,fc=(rust if i==5 else green),ec='white')
        ax.text(i,2-k,str((i>>k)&1),color='white',size=10,ha='center',va='center')
for i in range(8):ax.text(i,-.78,str(i),ha='center',fontsize=9)
ax.text(7.9,2.18,'A bad raw triple can affect one column.',weight='bold',size=11)
ax.text(7.9,1.14,'Six Bell parities reject its 63 nonidentity')
ax.text(7.9,.21,'Pauli errors at each of eight positions.')
fig.text(.055,.042,'Rows show the three logical X masks on the cube. Orange marks a possible fault position. An error on an output site can still require correction.',size=10,color=green)
fig.savefig(out/'physical.png',dpi=175)
f=out/'physical.svg'
fig.savefig(f,metadata={'Date':None})
f.write_text('\n'.join(x.rstrip() for x in f.read_text().splitlines())+'\n')
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (375,1250):
        page=browser.new_page(viewport={'width':w,'height':850})
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(Path('lab.html').read_text())
        assert '7,680' in page.locator('#cost').text_content()
        page.click('#end')
        assert '∞' in page.locator('#cost').text_content()
        page.click('#mid')
        page.select_option('#width','4440')
        assert '384' in page.locator('#cost').text_content()
        page.uncheck('#verified')
        assert '48' in page.locator('#cost').text_content()
        for a in ['full','omit','compact']:
            page.select_option('#port',a)
            assert ('Blocked' in page.locator('#verdict').text_content())==(a=='full')
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert page.evaluate("""Array.from({length:64},(_,x)=>{
        for(let i=0;i<3;i++) $('e'+i).selectedIndex=x>>(2*i)&3;
        syndrome();return $('syndrome').textContent.includes('Accept')}).filter(Boolean).length""")==1
        assert not errors
        page.close()
    browser.close()
print('offline 375/1250 px, endpoint, charts, loads and 64 rejection patterns passed')
