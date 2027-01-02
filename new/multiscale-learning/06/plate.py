import json,os,base64
from pathlib import Path
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('BOARD64',base64.b64encode(Path('board.png').read_bytes()).decode()))
ink,green,orange,grey='#123335','#097561','#b44623','#4e6465'
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,
 'text.color':ink,'axes.labelcolor':grey,'xtick.color':grey,'ytick.color':grey,'axes.edgecolor':'#b6c3c0','pdf.fonttype':42})
fig,axes=plt.subplots(2,2,figsize=(12,8.7))
fig.subplots_adjust(left=.09,right=.95,bottom=.144,top=.795,hspace=.71,wspace=.33)
fig.text(.065,.942,'OBELISK     /     MULTISCALE GEOMETRY AND LEARNING                                       VI     •     REV A',weight='bold',color=green)
fig.text(.065,.88,'Relay memory and its electrical limits',size=23,weight='bold')
for ax,t in zip(axes.flat,['A    Four rounds test both directions','B    Loss from retaining only k prefix taps','C    Steady voltage shortfall at 53 mA','D    Simulated finite reservoir sensitivity']):
    ax.set_title(t,loc='left',pad=14,weight='bold',color=ink,fontsize=12)
    ax.grid(axis='y',color='#e3ebe9',lw=.8,zorder=0)
ax=axes[0,0]
from qualify import program,tour
for j,s in enumerate(map(program,tour)):
    for i,b in enumerate(s):
        col=green if int(b) else '#dfebe8'
        ax.add_patch(plt.Rectangle((j-.46,1.57-i),.92,.86,color=col,zorder=3))
        ax.text(j,2-i,b,ha='center',va='center',color='white' if int(b) else ink,weight='bold',size=13)
ax.set(xticks=range(4),xticklabels=['000','110','001','000'],xlabel='X Y T   •   correct winding order',yticks=[2,1,0],yticklabels=['N','D','R'],xlim=(-.5,3.5),ylim=(-.5,2.5))
ax=axes[0,1]
k=np.arange(13)
ax.plot(k,12-k,'o-',lw=2,color=green)
ax.set(xlabel='Retained taps in a 12-cell chain',ylabel='log₂ words per record',xticks=k[::2],yticks=k[::2])
ax.text(4,9,'Each additional tap halves ambiguity',color=green,fontsize=9)
ax=axes[1,0]
x=np.linspace(0,6,500)
for v,col in [(5.05,orange),(5.16,green),(5.2,ink)]:
    ax.plot(x,1000*np.maximum(0,5-v+.053*x),label=f'{v:.2f} V feed',color=col,lw=2.3)
ax.axvline(3,color=grey,ls=':',lw=1)
ax.set(xlabel='Measured loop excluding winding (Ω)',ylabel='Worst deficit to 5 V (mV)',xlim=(0,6),ylim=(-8,282))
ax.legend(frameon=False)
ax=axes[1,1]
runs=json.load(open('pulse.json'))
for j,c in enumerate([2.2,37.6,56.4]):
    a=sorted(r['plateau_min_V'] for r in runs if r['mF']==c)
    ax.scatter(j+np.linspace(-.19,.19,len(a)),a,c=orange if j==0 else green,s=33,zorder=4)
ax.axhline(5,ls='--',color=grey)
ax.set(xticks=range(3),xticklabels=['2.2','37.6','56.4'],xlabel='Reservoir (mF)   •   12 cases per group',ylabel='Minimum winding voltage (V)',ylim=(4.61,5.14))
fig.text(.065,.045,'A–B   Exact comparison model       C   Conditional DC bound       D   ngspice with assumed inductance and coupling\nNo physical measurements. The prototype uses a regulated supply. The finite reservoir is a separate stress test.',color=grey,linespacing=1.6)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=160)
