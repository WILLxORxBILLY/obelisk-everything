from pathlib import Path
import json,os,base64
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
d=json.loads(Path('closure.json').read_text())
d['pulses']=[[int(x) for x in a.split()[1:4]]+[int(a.split()[4],16)] for a in Path('simulated.log').read_text().splitlines() if a.startswith('@')]
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('BOARD64',base64.b64encode(Path('board.png').read_bytes()).decode()).replace('DATA7',json.dumps(d,separators=(',',':'))))
ink,green,orange,grey='#123335','#097561','#b44623','#4e6465'
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False,
 'text.color':ink,'axes.labelcolor':grey,'xtick.color':grey,'ytick.color':grey,'axes.edgecolor':'#b6c3c0','pdf.fonttype':42})
fig,axes=plt.subplots(2,2,figsize=(12,9))
fig.subplots_adjust(left=.096,right=.95,bottom=.144,top=.795,hspace=.71,wspace=.33)
fig.text(.065,.942,'OBELISK     /     MULTISCALE GEOMETRY AND LEARNING                                       VII     •     REV B',weight='bold',color=green)
fig.text(.065,.88,'The cost of remembering what happens next',size=22,weight='bold')
for ax,t in zip(axes.flat,['A    Seven records at equal distance','B    Loss from retaining only k prefix taps','C    Compiled AVR at cold start','D    Accepted current can hide undervoltage']):
    ax.set_title(t,loc='left',pad=14,weight='bold',color=ink,fontsize=12)
    ax.grid(axis='y',color='#e3ebe9',lw=.8,zorder=0)
ax=axes[0,0]
for j,w in enumerate(d['legal']):
    for i in range(7):
        b=(w>>i)&1
        ax.add_patch(plt.Rectangle((i-.46,5.55-j),.92,.89,color=green if b else '#dfebe8',zorder=3))
        ax.text(i,6-j,str(b),ha='center',va='center',color='white' if b else ink,weight='bold',size=10)
ax.set(xticks=range(7),xticklabels=['K'+str(i+1) for i in range(7)],xlabel='Physical position',yticks=range(6,-1,-1),yticklabels=['F00','F11','F10','F01','Empty','P1','P0'],xlim=(-.5,6.5),ylim=(-.5,6.5))
ax=axes[0,1]
ax.plot(range(8),d['min_max_fiber'],'o-',lw=2,color=green)
ax.set(xlabel='Retained taps',ylabel='Largest healthy fiber · best choice',xticks=range(8),yticks=range(1,8),ylim=(.65,7.5))
ax.axvline(7,color=orange,ls='--')
ax.text(3,4.1,'Three taps recover the label.\nAll seven detect adjacent flips.',size=10,color=orange)
ax=axes[1,0]
res=json.loads(Path('exercise.json').read_text())
vals=[res[k] for k in ['healthy','corrected','rejected']]
ax.barh([2,1,0],vals,color=[ink,green,orange],height=.55,zorder=3)
ax.set(yticks=[2,1,0],yticklabels=['Accept','Repair','Stop'],xlabel='Number of initial words · 128 total',xlim=(0,82))
for j,val in enumerate(vals):ax.text(val+2,2-j,str(val),va='center',weight='bold')
ax=axes[1,1]
rows=json.loads(Path('load.json').read_text())
for k,label,color in [(False,'0.55–0.90 Ω path',green),(True,'5 Ω fault',orange)]:
    a=[r for r in rows if (r['external_R']>1)==k and r['gear']]
    ax.scatter([r['min_code'] for r in a],[r['coil_floor'] for r in a],s=37,color=color,label=label,zorder=3)
ax.axhline(5,ls='--',color=grey)
ax.set(xlabel='Minimum modeled ADC count · allowed 26–43',ylabel='Central 10 ms minimum (V)',ylim=(4.8,5.16))
ax.legend(frameon=False,ncol=2,fontsize=9,loc='lower left')
fig.text(.065,.042,'A–B   Exact binary model       C   simavr with a contact model       D   ngspice, Gear integration, coincident points overlap\nCurrent limits are screening criteria. Scope and post-release contact measurements remain necessary. No bench results are shown.',color=grey,linespacing=1.6)
fig.savefig('plate.pdf')
fig.savefig('plate.png',dpi=160)
