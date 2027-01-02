"""Reproduce the vector plate and standalone atlas from checked JSON."""
import os
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import json
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import PercentFormatter
from matplotlib.patches import Polygon
from matplotlib import rcParams
from math import comb
data={p:json.loads(Path(p+'.json').read_text()) for p in ['gate','bounds','cascade','trie','spectrum']}
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('/*DATA*/',json.dumps(data,separators=(',',':'))))
ink,teal,rust,blue,gray='#14293f','#00746d','#bb4729','#3c5ead','#506579'
rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.spines.top':False,'axes.spines.right':False,'xtick.color':gray,'ytick.color':gray,
    'axes.edgecolor':'#a7b9c4','pdf.fonttype':42,'svg.hashsalt':'scale2'})
fig,axs=plt.subplots(2,2,figsize=(12,8.5))
fig.subplots_adjust(left=.09,right=.96,top=.793,bottom=.145,hspace=.73,wspace=.3)
fig.text(.065,.947,'OBELISK    /    MULTISCALE GEOMETRY AND LEARNING                                       02    •    LIVE RESTORATION',color=teal,size=10,weight='bold')
fig.text(.065,.885,'What does it cost to change an answer?',size=23,weight='bold')
def title(ax,t):
    ax.set_title(t,loc='left',fontsize=13,fontweight='bold',pad=11)
    ax.grid(axis='y',alpha=.2)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=5)
a,b,c,d=axs.flat
title(a,'A    Unresolved signed answers')
for r,color in [(3,rust),(5,blue),(8,teal)]:
    k=2**r-1
    x=range(9)
    def h(i):return sum(comb(r,j) for j in range(1,min(r,i)+1))
    y=[1-(1+[0,r,r+2*h(2)][i] if i<3 else 1+3*h(i))/(1+3*k) for i in x]
    a.plot(x,y,'o-',ms=4,lw=2,c=color,label=f'{r} masks')
a.set(xlim=(-.15,8.15),xlabel='Continuation depth',ylim=(-.05,1.06))
a.yaxis.set_major_formatter(PercentFormatter(1))
a.legend(frameon=False,fontsize=9,loc='upper right')
title(b,'B    Exact drive boundary for a dark receiver')
x,y=np.array(data['gate']['boundary']).T
b.set_yscale('log')
b.fill_between(x,y,2e4,color='#d7efed')
b.fill_between(x,.8,y,color='#fbe7df')
b.plot(x,y,c=ink,lw=2)
b.set(xlabel='Loop coupling  γ',ylabel='Half-budget  Q',ylim=(1,10000),xlim=(.565,.8))
b.text(.675,900,'Overwrite possible',color=teal,weight='bold')
b.text(.584,3,'Trapped',color=rust,weight='bold')
b.scatter([.7,.7],[8,12],color=[rust,teal],s=23,zorder=4)
title(c,'C    Four writes on a single device')
for k,lab,col in [('weak','γ = 0.2',rust),('independent','γ = 0',gray),('strong','γ = 2',teal)]:
    y=np.hstack([v['trace'] for v in data['gate'][k]])
    c.plot(np.arange(1,len(y)+1)/83,y,lw=2,c=col,label=lab)
for i,t in enumerate(['+','−','+','−']):
    c.text(.5+i,1.45,t,color=ink,weight='bold',ha='center',size=14)
    if i:c.axvline(i,c=gray,lw=.7,alpha=.5)
c.set(xlim=(0,4),ylim=(-1.4,1.75),xticks=range(5),xlabel='Completed writes  ·  target signs above',ylabel='Receiver  z₀')
c.legend(ncol=3,loc='lower left',fontsize=8,frameon=True,bbox_to_anchor=(0,.125))
title(d,'D    Margin through the 36-gate replay')
vals=[abs(v[-2])*1000 for v in data['cascade']['gates']]
d.bar(np.arange(1,37),vals,color=[blue if v[-1] else teal for v in data['cascade']['gates']],width=.78)
d.axhline(7,c=ink,lw=1.8,ls='--')
d.text(2,5,'Certified floor  7',size=10,weight='bold',bbox=dict(fc='white',ec='none',pad=2))
d.set(xlim=(0,37),ylim=(0,14),xticks=[1,6,12,18,24,30,36],xlabel='Gate in execution order  ·  teal 0, blue 1',ylabel='Absolute mean  × 10³')
fig.text(.067,.049,'A   All nonempty mask patterns, two sites each, uniform basis loss.      B   Continuous control, exact formula sampled on a log scale.',fontsize=9,color=gray)
fig.text(.067,.023,'C–D   Discrete six-port model. Quiet and probe intervals omitted in C. Mean margins in D exclude sampling noise. No hardware data.',fontsize=9,color=gray)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=175)
