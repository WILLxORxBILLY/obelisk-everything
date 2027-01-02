import json
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
r=json.load(open('final/results.json'))
ink='#122F46';teal='#007B70';red='#B94C1D';pale='#D9E3E9'
mpl.rcParams.update({'font.family':'DejaVu Sans','text.color':ink,'xtick.color':ink,'ytick.color':ink,'axes.labelcolor':ink,'font.size':11,'svg.hashsalt':'nonlinear'})
fig,ax=plt.subplots(1,2,figsize=(12.2,5.5),sharey=True)
fig.subplots_adjust(left=.075,bottom=.22,right=.97,wspace=.13,top=.74)
fig.text(.035,.9,'Nonlinear readout wins every paired comparison',weight='bold',size=21)
fig.text(.035,.835,'Each point is a median of 16 dependent streams. Five pinned CPUs per build, eight code layouts.',size=12)
for i,k in enumerate(['returns','mixed']):
 a=ax[i]
 a.set_title(('Returns','Mixed requests')[i],loc='left',weight='bold',pad=10)
 a.spines[:].set_visible(False)
 a.grid(axis='y',color=pale);a.set_axisbelow(True)
 a.axhline(16,color=red,linestyle='--',lw=1.3)
 for j,t in enumerate(r['trials']):
    m=t[k]['median']
    x=t['build']+1+(t['cpu']-2)*.16
    a.plot([x,x],[m['tree'],m['direct47']],lw=1,color='#9DAFBE')
    a.scatter(x,m['direct47'],marker='o',color=ink,s=16,zorder=4)
    a.scatter(x,m['tree'],marker='D',color=teal,s=22,zorder=5)
 a.set_xticks(range(1,9));a.set_xlabel('Build');a.set_ylim(13.5,max(t[k]['median']['direct47'] for t in r['trials'] for k in ('returns','mixed'))+.45)
 if i==0:a.set_ylabel('Nanoseconds per step')
fig.text(.08,.087,'●  Direct47',color=ink,weight='bold')
fig.text(.23,.087,'◆  Nonlinear tree',color=teal,weight='bold')
fig.text(.44,.087,'– –  16 ns target',color=red,weight='bold')
fig.text(.67,.087,'EPYC 9V45    /    GCC 14.2    /    n = 80 pairs',size=10)
fig.text(.08,.027,'Each stream executes 15,840 calls. Timings share one host. Two mixed-request pairs exceed the target for both programs.',size=10)
fig.savefig('pairs.png',dpi=165)
fig.savefig('pairs.svg',metadata={'Date':None})
