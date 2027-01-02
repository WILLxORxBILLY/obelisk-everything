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

data={p:json.loads(Path(p+'.json').read_text()) for p in ['geometry','finite','audit']}
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('/*DATA*/',json.dumps(data,separators=(',',':'))))
ink,green,red,blue,gray='#142b42','#00736e','#bd4626','#355daf','#536b7f'
rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.spines.top':False,'axes.spines.right':False,'xtick.color':gray,'ytick.color':gray,
    'axes.edgecolor':'#a7b9c4','pdf.fonttype':42,'svg.hashsalt':'scale'})
fig,axs=plt.subplots(2,2,figsize=(12,8.5))
fig.subplots_adjust(left=.085,right=.96,top=.815,bottom=.124,hspace=.62,wspace=.31)
fig.text(.067,.946,'OBELISK     /     MULTISCALE GEOMETRY AND LEARNING                                      01    •    FORMAL INTERFACE',color=green,size=10,weight='bold')
fig.text(.067,.89,'Which distinctions survive a change of scale?',size=23,weight='bold')
def title(ax,t):
    ax.set_title(t,loc='left',color=ink,fontsize=13,weight='bold',pad=14)
    ax.grid(axis='y',color='#dde6e9',lw=.8)
    ax.set_axisbelow(True)
ax=axs[0,0]
title(ax,'A    One readout, four control scales')
x=np.arange(4)
for j,c in [(0,'#bdd1dc'),(1,blue),(2,green)]:
    vals=[np.log2(r['depths'][j]) for r in data['finite']['refinement'][:4]]
    ax.bar(x+(j-1)*.25,vals,width=.23,color=c,label=['Now','One turn','All futures'][j])
    if j==2:
        for n,v in enumerate(vals):
            ax.text(n+.25,v+.25,str(round(2**v)),ha='center',color=green,weight='bold')
ax.set(xticks=x,xticklabels=['6','3 + 3','2 + 2 + 2','Six singles'],ylabel='log₂ (classes)',ylim=(0,14),yticks=[0,3,6,9,12])
ax.legend(loc='upper left',ncol=2,frameon=False,fontsize=9)
ax.set_xlabel('Group sizes   ·   labels give final class counts')
ax=axs[0,1]
title(ax,'B    Best squared sign error after compression')
for k,color,mark in [(1,blue,'s'),(2,green,'o'),(4,red,'^')]:
    b=np.arange(2*k+1)
    ax.plot(b,1-2.**(b-2*k),marker=mark,color=color,label=f'{k} group'+('s' if k>1 else ''),lw=2)
ax.set(ylabel='Mean squared error',xlabel='Retained bits beyond the shared reply',xticks=range(9),ylim=(-.04,1.05))
ax.legend(frameon=False,loc='lower right',bbox_to_anchor=(.785,.10),fontsize=9)
ax=axs[1,0]
title(ax,'C    Missing connection drives frame error')
mat=np.asarray(data['geometry']['frames'])
for c,color in [(0,red),(.5,blue),(1,green)]:
    _,t,e,read,bound=mat[mat[:,0]==c].T
    ax.plot(t,e,label=['Omitted','Half','Full'][int(2*c)],color=color,lw=2.25)
    if c!=1: ax.plot(t,bound,color=color,lw=1.25,ls='--')
ax.plot([],[],color=gray,ls='--',label='Bounds')
ax.legend(frameon=False,ncol=2,loc='upper left',fontsize=9)
ax.set(xlabel='Time in model units   ·   angular rate 0.8',ylabel='Amplitude error (2-norm)',xlim=(0,3),ylim=(-.04,1.8))
ax=axs[1,1]
title(ax,'D    Reading a retained relationship')
arms=data['geometry']['sectors']+data['geometry']['controls']
vals=[r['signal'] for r in arms]
ax.axhline(0,color=gray,lw=.8)
ax.bar(range(6),vals,width=.67,color=[green,red,red,green,gray,gray])
for i,v in enumerate(vals):
    ax.text(i,v+(.013 if v>=-1e-9 else -.021),f'{v:+.3f}' if abs(v)>1e-9 else '0',ha='center',weight='bold',size=9)
ax.set(ylabel='Calibrated cross-velocity',ylim=(-.16,.16),xticks=range(6),xticklabels=['00','01','10','11','γ = 0','Reset'],xlabel='Reply and context (p, u)   ·   split pulses')
fig.text(.067,.045,'A   Six independent preparations     /     B   Uniform codes and character probes     /     C–D   Mathematical implementations, no fitted data',size=9,color=gray)
for fmt in ['pdf','png']:
    fig.savefig('plate.'+fmt,dpi=190)
