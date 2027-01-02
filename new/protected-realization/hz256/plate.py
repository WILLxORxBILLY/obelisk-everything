from protocol import *
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from playwright.sync_api import sync_playwright
from math import exp,log
out=Path(sys.argv[1])
ink='#142f47'
teal='#02796e'
rust='#a84216'
grey='#506577'
paper='#fafaf6'
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'svg.fonttype':'none','svg.hashsalt':'hz256',
                     'text.color':ink,'xtick.color':grey,'ytick.color':grey,'axes.labelcolor':grey})
fig=plt.figure(figsize=(12,7),facecolor=paper)
fig.text(.06,.91,'Eight batches cancel quadratic drift',size=23,weight='bold')
fig.text(.06,.86,'S4   /   256 shots per batch   /   1,024 shots per basis   /   Analytic bounds only   /   No hardware results',size=11,color=grey)
for j,a in enumerate(ORDER):
    x=.108+.111*j
    fig.text(x,.777,'0'+str(j+1),ha='center',size=10,color=grey)
    fig.text(x,.703,a,ha='center',size=15,weight='bold',color='white',
             bbox=dict(boxstyle='round,pad=.45',fc=teal if a=='Z' else ink,ec='none'))
for i,l in enumerate(['Z then X','X then Z','X then Z','Z then X']):
    fig.text(.163+.222*i,.63,l,ha='center',color=grey)
fig.text(.06,.538,'Matched batch moments',weight='bold',size=14)
fig.text(.48,.538,'Upper bounds on false positive probability',weight='bold',size=14)
for j,row in enumerate([('Ordinal index j','Z','X'),('Batches','4','4'),('Sum of j','14','14'),('Sum of j²','70','70'),('Sum of j³','368','416')]):
    for k,(x,t) in enumerate(zip([.06,.30,.38],row)):
        fig.text(x,.46-j*.066,t,size=11,color=rust if j==4 else ink,weight='bold' if j==0 else 'normal')
fig.text(.06,.11,'Indices start at zero. Cubic drift remains.',color=grey)
ax=fig.add_axes([.55,.158,.373,.318],facecolor=paper)
ax.spines[:].set_visible(False)
ax.grid(axis='y',color='#dce2df')
ax.tick_params(length=0,pad=5)
ax.set_xlabel('Bound on absolute third differences',labelpad=8)
ax.set_yscale('log')
ax.set_xlim(0,.04)
ax.set_ylim(.000075,.035)
ls=[i/5000 for i in range(201)]
for k,alpha,c,label in [(400,.008,teal,'F ≤ 400'),(391,.002,ink,'G ≤ 391')]:
    def p(l):
        x=k/2048
        q=.23-l/4
        return exp(2048*(x*log(q/x)+(1-x)*log((1-q)/(1-x))))
    ax.plot(ls,list(map(p,ls)),lw=2.3,color=c,label=label)
    ax.axhline(alpha,color=c,ls=':',lw=1.5)
    ax.scatter([.026],[p(.026)],s=42,color=c,zorder=8)
ax.axvline(.026,color=rust,linestyle='--')
ax.set_xticks([0,.01,.02,.026,.035],['0','.010','.020','.026','.035'])
ax.legend(loc='upper left',frameon=False,ncol=2,fontsize=9)
fig.text(.48,.043,'Dotted lines mark the two error budgets. Readout bias is bounded at 2% per setting.',size=9,color=grey)
fig.savefig(out/'schedule.svg',metadata={'Date':None})
fig.savefig(out/'schedule.png',dpi=150)
page=Path('bounds.in').read_text()
for a in 'ZX':
    page=page.replace('@@'+a+'@@',(HERE.parent/'laboratory'/f'portable_{a}.qasm').read_text())
(out/'bounds.html').write_text(page)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (390,1240):
        p=b.new_page(viewport={'width':w,'height':930})
        p.set_content(page)
        assert p.locator('#order').inner_text().replace(' ','').replace('\n','')==ORDER
        assert '0.007914' in p.locator('#f').inner_text()
        p.fill('#l','0')
        assert '0.000728' in p.locator('#f').inner_text()
        p.fill('#e','40')
        assert 'exceeded' in p.locator('#f').inner_text()
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    b.close()
print('offline bounds panel checked on two widths')
