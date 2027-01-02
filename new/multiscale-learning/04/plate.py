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
data={p:json.loads(Path(p+'.json').read_text()) for p in ['audit','certificate','chain','checks','spice','gap']}
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('/*DATA*/',json.dumps(data,separators=(',',':'))))
ink,teal,rust,blue,gray='#14293f','#00746d','#bb4729','#3c5ead','#506579'
rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.spines.top':False,'axes.spines.right':False,'xtick.color':gray,'ytick.color':gray,
    'axes.edgecolor':'#a7b9c4','pdf.fonttype':42,'svg.hashsalt':'scale2'})
fig,axs=plt.subplots(2,2,figsize=(12,8.5))
fig.subplots_adjust(left=.09,right=.963,top=.798,bottom=.148,hspace=.73,wspace=.32)
fig.text(.065,.947,'OBELISK    /    MULTISCALE GEOMETRY AND LEARNING                                      04    •    CONTINUOUS MEMORY',color=teal,size=10,weight='bold')
fig.text(.065,.888,'A stored comparison drives the next turn',size=21,weight='bold')
def title(ax,t):
    ax.set_title(t,loc='left',fontsize=12.5,fontweight='bold',pad=11)
    ax.grid(axis='y',alpha=.2)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=6)
a,b,c,d=axs.flat
title(a,'A    Electrical update and inverse')
T=np.array(data['chain']['trace'])
for j,lab,col in [(1,'Product',teal),(2,'Update',rust),(3,'Return',blue)]:
    a.plot(T[:,0],T[:,j],lw=2.2,color=col,label=lab,ls='--' if j==1 else '-')
a.set(xlim=(48,55),ylim=(-1.5,2.2),xlabel='Local time  ·  input changes from 111 to 100 at 50',ylabel='Receiver coordinate')
a.legend(frameon=False,ncol=3,loc='upper left',fontsize=8)
a.axvline(50,color=gray,alpha=.55,lw=.8)
title(b,'B    Two detector identities separate the wells')
z,y,l,h=np.array(data['checks']['curve']).T
b.axvspan(-1.55,-.95,color=blue,alpha=.09)
b.axvspan(.95,1.55,color=teal,alpha=.09)
b.plot(z,y,color=teal,lw=2.5,label='Reflection')
b.fill_between(z,l,h,color=teal,alpha=.17)
b.fill_between(z,.9*.0315,1.1*.0315+.001,color=rust,alpha=.33)
b.axhline(.0315,color=rust,lw=1.6,label='Reference tap')
b.set(xlim=(-2,2),ylim=(-.01,.41),xlabel='Receiver coordinate  ·  shaded wells are certified',ylabel='Normalized intensity')
b.legend(frameon=False,fontsize=9,loc='upper left')
title(c,'C    One reused cell, 24 decisions')
for i,row in enumerate(data['audit']['history']):
    scores=np.cumsum([0]+[2*int(x)-1 for x in row['marks'][32:]])
    c.plot(scores,color=rust if scores[-1]<0 else teal,lw=1.1,alpha=.52)
    c.plot(len(scores)-1,scores[-1],'o',ms=4,color=ink)
c.set(xlabel='Marks after 32 arrivals discarded per write',ylabel='Channel 1 minus channel 0',yticks=[-16,-8,0,8,16],ylim=(-18,18),xlim=(0,29))
title(d,'D    Cost of removing the timestamp')
from scipy.stats import poisson
n=np.arange(1,46)
d.semilogy(n,poisson.sf(n-1,7),lw=2.3,color=blue,label='Guard failure bound')
d.semilogy(n,np.maximum(0,poisson.sf(n-1,7))+1/(1+3**16),color=rust,lw=2,ls='--',label='Including decision')
d.scatter(32,data['certificate']['risk'],s=40,color=rust,zorder=5)
d.annotate('32 discarded',(32,data['certificate']['risk']),(32,2e-4),ha='center',fontsize=9,arrowprops=dict(arrowstyle='->',color=gray))
d.set(xlim=(0,45),ylim=(1e-15,2),xlabel='Discarded marks  ·  stopping boundaries ±16',ylabel='Failure bound')
d.legend(frameon=False,fontsize=8.5,loc='lower left')
fig.text(.065,.05,'A   Three cells in ngspice.     B   Diagonal response with transfer and detection uncertainty.     C   Simulated marks, seed 20270103.',fontsize=9,color=gray)
fig.text(.065,.023,'D   Poisson guard budget 7 and conditional mark accuracy ≥ 3/4. The bounds assume sustained input and eventual detector service.',fontsize=9,color=gray)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=175)
