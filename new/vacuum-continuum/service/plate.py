"""Deterministically render the offline atlas and publication plate."""
from pathlib import Path
import json,sys
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
dest=Path(sys.argv[1])
dest.mkdir(exist_ok=True,parents=True)
raw=Path("report.json").read_text()
data=json.loads(raw)
(dest/'atlas.html').write_text(Path("atlas.in").read_text().replace("REPORT_DATA",raw.strip()))
mpl.rcParams.update({'svg.hashsalt':'n3-service','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,red,purple='#183c53','#00796f','#bc4623','#7656a4'
fig,(a,b,c)=plt.subplots(1,3,figsize=(14.8,5.7))
fig.subplots_adjust(left=.054,right=.982,top=.74,bottom=.22,wspace=.27)
fig.text(.024,.91,'The exchange signal in a storage price',size=23,weight='bold')
fig.text(.024,.84,'One extra reversible choice on the marked hit.  The two-step alphabet resolves the signal.  Internal memory grows in jumps.',size=12,color='#415f71')
for t,txt in zip((a,b,c),('A    Marked return 85 ↔ 86','B    Worst absolute error','C    Least internal allocation')):
    t.set_title(txt,loc='left',pad=11,size=12,weight='bold')
    t.grid(axis='y',color='#dae5e8')
    t.set_xlabel('Distinct copies per hit')
    t.set_xscale('log',base=2)
    t.set_xticks([1,4,16,64,256,1024,4096],labels=['1','4','16','64','256','1,024','4,096'])
    t.tick_params(axis='x',labelsize=9)
d=data['rows']
x=[r['N'] for r in d]
a.axhline(data['target'][-1],lw=1.3,color=ink,ls='--',label='Sea prediction')
a.plot(x,[r['marks'][-1][0]-r['base'][0] for r in d],'s:',color=red,ms=4,label='One step')
a.plot(x,[r['est'][-1] for r in d],'o-',color=teal,ms=5,label='Two steps')
a.legend(frameon=False,loc='center left')
b.set_yscale('log')
b.plot(x,[r['error'] for r in d],'o-',color=teal,ms=4,label='Observed')
b.plot(x,[np.nan if r['bound'] is None else r['bound'] for r in d],'--',color=ink,label='Proved upper bound')
b.legend(frameon=False)
c.set_yscale('log')
c.plot(x,[r['slots'] for r in d],'o-',ms=4,color=purple,label='Sum across subsets')
c.plot(x,[r['maximum'] for r in d],'o-',ms=4,color=teal,label='Largest local bank')
c.legend(frameon=False,loc='upper left')
fig.text(.024,.045,'A    One-step differences are integers.',size=10)
fig.text(.353,.045,'B    Seven commands and one marked edge.',size=10)
fig.text(.687,.045,'C    Half filling, one-step emission at minimum price.',size=10)
fig.savefig(dest/'response.svg',metadata={'Date':None})
p=dest/'response.svg'
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=115)
