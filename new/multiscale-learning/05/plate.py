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
data={p:json.loads(Path(p+'.json').read_text()) for p in ['field','net','coast','scale','closure','margins','certificate']}
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('/*DATA*/',json.dumps(data,separators=(',',':'))))
ink,teal,rust,blue,gray='#14293f','#00746d','#bb4729','#3c5ead','#506579'
rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.spines.top':False,'axes.spines.right':False,'xtick.color':gray,'ytick.color':gray,
    'axes.edgecolor':'#a7b9c4','pdf.fonttype':42,'svg.hashsalt':'scale2'})
fig,axs=plt.subplots(2,2,figsize=(12,8.5))
fig.subplots_adjust(left=.09,right=.963,top=.798,bottom=.148,hspace=.73,wspace=.32)
fig.text(.065,.947,'OBELISK    /    MULTISCALE GEOMETRY AND LEARNING                                      05    •    CHARGE AND REPAIR',color=teal,size=10,weight='bold')
fig.text(.065,.888,'Stored charge computes a turn and its inverse',size=21,weight='bold')
def title(ax,t):
    ax.set_title(t,loc='left',fontsize=12.5,fontweight='bold',pad=11)
    ax.grid(axis='y',alpha=.2)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=6)
a,b,c,d=axs.flat
colors=[teal,rust,blue]
names=['Product n','Update d','Return r']
title(a,'A    A finite reservoir drives all three writes')
q=np.array(data['coast']['runs'][6]['trace'])
for j,(col,name) in enumerate(zip(colors,names)):
    y=q[:,1+2*j:3+2*j].max(axis=1)
    a.semilogx(q[:,0],2-j+y*.20,color=col,lw=1.9)
    a.text(1,2-j+.19,name,fontsize=9,color=col)
a.set(xlim=(.05,100),ylim=(-.2,2.9),yticks=[0,.66,1,1.66,2,2.66],yticklabels=['0','3.3','0','3.3','0','3.3'],ylabel='High rail (V)  ·  offset traces',xlabel='Time (ms)   ·   logarithmic axis   ·   input 110')
title(b,'B    Restore each missing relationship')
z=np.array(data['net']['cases'][0]['trace'][6])
for j,col in enumerate(colors):
    node=z[:,2*j:2*j+2].max(axis=1)
    b.plot(2*np.arange(len(node)),2-j+.20*node,color=col,lw=2)
    b.axvspan(730+180*j,810+180*j,color=col,alpha=.08)
b.set(xlim=(675,1300),ylim=(-.2,2.9),yticks=[.3,1.3,2.3],yticklabels=names[::-1],xlabel='Time in cycle (µs)   ·   shading marks erase commands')
title(c,'C    The original field rates suffice')
tr=np.array(data['field'][0]['trace'])
c.axvspan(16,32,color=teal,alpha=.09)
c.plot(tr[:,0],tr[:,1],lw=2,color=teal,label='Receiver')
c.plot(tr[:,0],tr[:,4],lw=2,color=blue,ls='--',label='Loaded output')
c.plot(tr[:,0],tr[:,5]/10,lw=1.6,color=rust,label='Field norm / 10')
c.set(xlim=(0,56),ylim=(-1.85,2.35),xlabel='Model time   ·   k = 6, α = 1   ·   AND(1,1)',ylabel='Normalized state')
c.legend(loc='upper right',fontsize=8.5,frameon=False)
title(d,'D    One extra contact trades time for energy')
for case,col in zip(data['scale'],[rust,teal]):
    _,x,y=np.array(case['runs']).T
    d.scatter(x,y,s=30,color=col,alpha=.32)
    d.scatter([x.mean()],[y.mean()],s=65,edgecolors='white',color=col,zorder=3)
    d.text(x.mean(),y.mean()+.52,case['name']+'   ·   '+str(case['m'])+' MOSFETs',color=col,ha='center',fontsize=9,weight='bold')
d.set(xlim=(8.5,17),ylim=(1,8.5),xlabel='Settling time (µs)   ·   all 16 initial words',ylabel='Tank draw over 300 µs (µJ)')
fig.text(.065,.05,'A   Precharged level-1 network.     B   Cyclic network with external commands.     C   Separate 18-mode model with a reciprocal load.',fontsize=9,color=gray)
fig.text(.065,.023,'D   Two autonomous networks with identical public seeds. Solid points are means. These are conditional calculations and simulations.',fontsize=9,color=gray)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=175)
