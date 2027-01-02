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
data={p:json.loads(Path(p+'.json').read_text()) for p in ['audit','certificate','analysis_checks','cascade']}
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('/*DATA*/',json.dumps(data,separators=(',',':'))))
ink,teal,rust,blue,gray='#14293f','#00746d','#bb4729','#3c5ead','#506579'
rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.spines.top':False,'axes.spines.right':False,'xtick.color':gray,'ytick.color':gray,
    'axes.edgecolor':'#a7b9c4','pdf.fonttype':42,'svg.hashsalt':'scale2'})
fig,axs=plt.subplots(2,2,figsize=(12,8.5))
fig.subplots_adjust(left=.09,right=.963,top=.798,bottom=.148,hspace=.73,wspace=.32)
fig.text(.065,.947,'OBELISK    /    MULTISCALE GEOMETRY AND LEARNING                                      03    •    SAMPLED MEMORY',color=teal,size=10,weight='bold')
fig.text(.065,.888,'A read can reverse the sign and still preserve the bit',size=21,weight='bold')
def title(ax,t):
    ax.set_title(t,loc='left',fontsize=12.5,fontweight='bold',pad=11)
    ax.grid(axis='y',alpha=.2)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=6)
a,b,c,d=axs.flat
title(a,'A    Quiet repair of the weakest coordinate')
from scipy.integrate import solve_ivp
def flow(t,z):
    x=np.tanh(z)
    return z-z**3+2*(1-x*x)*np.roll(x,1)*np.roll(x,2)
for x,lab,col in [(-.82,'Repaired',teal),(-1,'Tie',gray),(-1.18,'Lost',rust)]:
    t=np.linspace(0,5,200)
    res=solve_ivp(flow,[0,5],[x,1.,1.3],atol=1e-11,rtol=1e-10,t_eval=t)
    a.plot(t,res.y[0],label=lab,color=col,lw=2.4)
a.legend(frameon=False,loc='upper left',fontsize=8.5)
a.set(xlim=(0,5),ylim=(-1.4,1.4),xlabel='Quiet time  ·  other coordinates start at 1 and 1.3',ylabel='First coordinate')
title(b,'B    Read and return on the same negative word')
for i,col,lab in [(1,rust,'Overload  6'),(0,teal,'Operating read  4.5')]:
    w=data['audit'][i]
    t=np.r_[np.arange(12)*.01,.11+.04*np.arange(1,151)]
    y=[w['before'][0]]+[u[0] for u in w['trace']]
    b.plot(t,y,label=lab,color=col,lw=2.4)
    b.scatter(.11,y[11],s=35,edgecolor='white',color=col,zorder=4)
b.axhline(0,c=gray,alpha=.45,lw=.8)
b.axvline(.11,c=gray,alpha=.7,lw=.9,ls='--')
b.annotate('Tap at 0.11',(.11,.14),(.58,.43),fontsize=9,arrowprops=dict(arrowstyle='->',color=gray))
b.set(xlim=(0,2.5),ylim=(-1.45,1.45),xlabel='Elapsed time  ·  full cycle ends at 6.11',ylabel='Receiver')
b.legend(loc='center right',frameon=False,fontsize=8.8)
title(c,'C    Evidence from actual sampled signs')
for i,col in [(16,rust),(0,teal),(17,blue)]:
    z=data['cascade']['gates'][i][3]
    v=np.r_[0,np.cumsum([2*int(s)-1 for s in z])]
    c.step(range(len(v)),v,where='post',color=col,lw=1.8,label=f'Gate {i+1}')
    c.plot(len(z),v[-1],'o',c=col,ms=5)
for level in [10,-10]:c.axhline(level,c=ink,alpha=.65,ls='--',lw=1)
c.set(xlim=(0,62),ylim=(-12,12),xlabel='Tap number',ylabel='Ones minus zeros')
c.legend(loc='center right',frameon=False,fontsize=8.8)
title(d,'D    Worst-case chance of a wrong decision')
s=data['analysis_checks']['channel']
x,y=np.array(s['fixed']).T
d.semilogy(x,y,color=gray,lw=2,label='Fixed count')
k,y,m,u=np.array(s['sequential']).T
d.semilogy(u,y,'o-',color=teal,lw=2,ms=4,label='Sequential')
d.scatter(u[9],y[9],s=70,color=rust,zorder=3)
d.annotate('Stop at ±10',(u[9],y[9]),(34,.00018),arrowprops=dict(arrowstyle='->',color=gray),fontsize=9)
d.set(xlim=(0,81),ylim=(3e-7,1),xlabel='Taps  ·  expected upper bound for sequential rule',ylabel='Error bound')
d.legend(loc='lower right',frameon=False,fontsize=8.5)
fig.text(.065,.05,'A   Continuous law, γ = 2.     B   Discrete v3 replay, same write, different probe amplitudes.     C   Seed 314159, one reused device.',fontsize=9,color=gray)
fig.text(.065,.023,'D   Conditional correctness ≥ 0.71 per tap. The fixed curve uses odd majority. The sequential curve uses integer boundaries 1 to 16.',fontsize=9,color=gray)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=175)
