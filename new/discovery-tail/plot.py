"""Exact two-source accounting, certified gap quantiles and all first 20 probabilities."""
import os,json
from pathlib import Path
from fractions import Fraction as Q
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import FancyArrowPatch,FancyBboxPatch
from matplotlib.ticker import FuncFormatter
import numpy as np
d=Path('evidence');out=Path(os.environ['OUT'])
law=json.loads((d/'law.json').read_text())
renew=json.loads((d/'renewal.json').read_text())
pi=json.loads(Path('../discovery-exact/evidence/study.json').read_text())['pi']
bins=json.loads((d/'kernel.json').read_text())
paths=sorted([(int(i),j,k,Q(pi[i])*k/270) for i,t in bins.items() for n,j,k in t if n==8],reverse=True)
rate=Q(renew['rate'])
assert sum(x[-1] for x in paths)==rate
q={int(k):int(x[0]) for k,x in renew['quantiles'].items()}
counts=[float(Q(z[0])*10**6) for z in law.values()]
ink='#112f47';gray='#48647b';teal='#007464';blue='#335ba1';amber='#af461d';faint='#d6e4e8'
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'forced-turns','svg.fonttype':'none','font.size':10,'text.color':ink})
fig=plt.figure(figsize=(14.4,9),facecolor='white')
def txt(x,y,s,size=11,color=ink,b=False,ha='left'):
    fig.text(x,y,s,fontsize=size,color=color,fontweight='bold' if b else 'normal',ha=ha)
def ax(left,bottom,width,height):
    a=fig.add_axes((left,bottom,width,height));a.spines[:].set_visible(False)
    a.tick_params(length=0,labelcolor=gray,pad=6);a.set_axisbelow(True);return a
txt(.05,.926,'The eighth turn has a fixed frequency',25,ink,True)
txt(.05,.875,'Among all controllers attaining the minimum mean, only two of 88 recurrent entry types produce an eighth turn.',13,gray)
txt(.95,.938,f'{float(rate)*1e6:.6f}',23,teal,True,'right')
txt(.95,.91,'events per million trials',10,gray,False,'right')
txt(.05,.793,'A   Forced distribution',15,ink,True)
txt(.05,.755,'Warm trials per million   /   log scale',11,gray)
a=ax(.09,.49,.34,.233);x=np.arange(2,9)
a.bar(x,counts,width=.67,color=[blue]*6+[teal])
a.set_yscale('log');a.minorticks_off();a.set_ylim(1,4e6);a.set_yticks([1,100,10000,1000000],labels=['1','100','10k','1M'])
a.grid(axis='y',color=faint);a.set_xticks(x);a.set_xlabel('Turns per trial',color=gray,labelpad=6)
for t,v in zip(x,counts):
    s=f'{v/1000:.1f}k' if v>1000 else f'{v:.0f}' if v>100 else f'{v:.3f}'
    a.text(t,v*1.4,s,ha='center',fontsize=9,color=teal if t==8 else ink,fontweight='bold')
txt(.492,.793,'B   Where the events come from',15,ink,True)
txt(.492,.755,'Stationary entry mass × conditional rate = contribution per million',11,gray)
for col,name in zip([.494,.575,.683,.79,.921],['Entry','Mass','Eighth turn','Contribution','Exit']):
    txt(col,.696,name,10,gray,True)
for k,(f,j,n,w) in enumerate(paths):
    y=.638-.072*k;color=[teal,blue][k]
    txt(.494,y,str(f),13,color,True);txt(.575,y,f'{float(Q(pi[str(f)]))*100:.5f}%',11)
    txt(.683,y,f'{n} / 270',11);txt(.79,y,f'{float(w)*1e6:.4f}',13,color,True)
    txt(.921,y,str(j),12,color,True)
    fig.add_artist(FancyArrowPatch((.86,y+.006),(.913,y+.006),transform=fig.transFigure,arrowstyle='-|>',mutation_scale=12,color=color,lw=1.7))
p=float(paths[0][-1]/rate)
for start,end,c in [(0,p,teal),(p,1,blue)]:
    fig.add_artist(plt.Rectangle((.495+start*.45,.494),.45*(end-start),.035,transform=fig.transFigure,fc=c))
    txt(.495+(start+end)*.225,.505,f'{100*(end-start):.2f}%',10,'white',True,'center')
txt(.495,.451,'Shares of all eight-turn trials',10,gray)
txt(.05,.367,'C   First return after an eighth turn',15,ink,True)
txt(.05,.328,'Probability per million gaps at each exact lag',11,gray)
a=ax(.08,.113,.385,.18)
lags=np.arange(1,21);pr=[float(Q(v)*10**6) for v in renew['short']]
a.bar(lags,pr,color=teal,width=.76);a.set_ylim(0,9.5);a.set_yticks([0,2,4,6,8])
a.axhline(float(rate)*1e6,ls='--',lw=1,color=amber)
a.text(20.4,8.2,'Stationary rate',ha='right',color=amber,fontsize=9)
a.text(1.4,1,'0   0',color=amber,fontsize=9,ha='center')
a.set_xlim(.2,20.8);a.set_xticks([1,2,3,5,10,15,20]);a.grid(axis='y',color=faint)
a.set_xlabel('Trial lag',color=gray,labelpad=6)
txt(.534,.367,'D   Waiting-time thresholds',15,ink,True)
txt(.534,.328,'Trials to the next event, conditioned on an event now',11,gray)
a=ax(.591,.113,.36,.18)
for y,k in enumerate([99,95,90,50,10]):
    a.plot([0,q[k]],[y,y],lw=5,color=faint)
    a.scatter(q[k],y,color=blue if k!=50 else teal,s=45,zorder=3)
    a.text(q[k]+15000,y,f'{q[k]:,}',va='center',fontsize=10)
a.set_yticks(range(5),labels=['99%','95%','90%','50%','10%'])
a.set_ylim(-.55,4.55);a.set_xlim(0,753000);a.set_xticks([0,200000,400000,600000],labels=['0','200k','400k','600k']);a.grid(axis='x',color=faint)
a.set_xlabel('Gap quantile in trials',color=gray,labelpad=6)
txt(.05,.019,'Independent uniform signed inputs   /   24 operations per warm trial   /   First trial excluded   /   Exact rational frequencies, labels rounded',10,gray)
for fmt in ['png','svg']:fig.savefig(out/('plate.'+fmt),dpi=160,metadata={'Date':None} if fmt=='svg' else {})
