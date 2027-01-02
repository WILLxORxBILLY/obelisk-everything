from pathlib import Path
import json,os
from fractions import Fraction as Q
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.colors import LinearSegmentedColormap
D=Path(os.environ['OUT'])
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'svg.hashsalt':'eight-actors','svg.fonttype':'none'})
m=json.loads(Path('evidence/mean.json').read_text())
live=[list(map(int,r.split())) for r in Path('evidence/live.log').read_text().splitlines()]
C=np.array(m['counts'][1:]);pi=np.array([float(Q(p)) for p in m['pi']])
navy='#122F43';gray='#476277';teal='#00736A';orange='#B34421';line='#D8E5EC'
fig=plt.figure(figsize=(14,9),facecolor='white')
def text(x,y,s,n=11,c=navy,w='normal'):fig.text(x,y,s,fontsize=n,color=c,weight=w)
def axes(pos):
    a=fig.add_axes(pos)
    a.spines[:].set_visible(False)
    a.tick_params(length=0,pad=6,colors=gray)
    a.set_axisbelow(True)
    return a
text(.055,.935,'One extra turn on the first object',25,navy,'bold')
text(.055,.89,'Exact sequential identification   /   4,320 signed states   /   8 fixed actors   /   10 moving readers   /   No reset',13,gray)
text(.055,.82,'A    Worst cost for N objects',14,navy,'bold')
text(.055,.77,'19N reads   +   5N + 1 turns   =   24N + 1',16,teal,'bold')
text(.055,.73,'Savings against N free cold starts, in operations',11,gray)
ax=axes([.075,.552,.342,.145])
x=np.arange(1,11)
ax.bar(x,x-1,color=teal,width=.68);ax.set_xticks(x);ax.set_yticks([0,3,6,9]);ax.grid(axis='y',color=line);ax.set_ylim(0,10)
ax.set_xlabel('Objects identified in sequence',color=gray,labelpad=7)
text(.055,.43,'B    Which frames can keep going?',14,navy,'bold')
text(.055,.392,'12,096 charts tested   ·   4,104 pass first exposure',11,gray)
ax=axes([.133,.145,.29,.213])
v=[live[0][1]]+[r[2] for r in live]
ax.barh(range(6),v,color=[gray]*4+[teal]*2,height=.73)
ax.set_yticks(range(6),['Exposure']+['Round '+str(i) for i in range(1,6)])
ax.set_xticks([]);ax.set_xlim(0,5100);ax.invert_yaxis()
for i,n in enumerate(v):ax.text(n+70,i,f'{n:,}',va='center',color=navy,weight='bold')
text(.055,.095,'The last two rows coincide. All survivors also pass',10,gray)
text(.055,.069,'with 19 paid reads and five paid turns per object.',10,gray)
text(.49,.82,'C    Where the next identification starts',14,navy,'bold')
text(.49,.782,'696 warm frames grouped into 15 templates. Each row sums to 270 supports.',10.7,gray)
ax=axes([.535,.245,.333,.484])
cm=LinearSegmentedColormap.from_list('teals',['#f0f6f8','#73BDB2','#00776F','#122F43'])
ax.imshow(C,cmap=cm,aspect='auto',vmin=0,vmax=C.max())
for i,j in np.ndindex(C.shape):
    v=C[i,j]
    if v:ax.text(j,i,str(v),fontsize=8,ha='center',va='center',color='white' if v>C.max()*.52 else navy)
ax.set_xticks(range(15),range(1,16));ax.set_yticks(range(15),range(1,16))
ax.set_xlabel('Next template',color=gray,labelpad=9);ax.set_ylabel('Current template',color=gray,labelpad=8)
ax=axes([.883,.245,.068,.484])
ax.barh(range(15),pi,color=orange,height=.47);ax.set_ylim(14.5,-.5);ax.set_yticks([]);ax.set_xticks([])
for i,p in enumerate(pi):ax.text(p+.006,i,f'{100*p:.1f}%',fontsize=8,va='center',color=navy)
ax.set_xlim(0,pi.max()*1.65);ax.set_title('Long-run share',color=orange,fontsize=10,pad=7)
text(.49,.13,'Uniform independent inputs',11,orange,'bold')
text(.49,.094,f"11.5 reads and {float(Q(m['mean_turns'])):.4f} turns per object in the long run, including",10.6,navy)
text(.49,.066,f"{float(Q(m['mean_parking'])):.4f} turns after the fourth hit. The worst-case guarantee requires no prior.",10.6,navy)
for ext in ['png','svg']:fig.savefig(D/('plate.'+ext),dpi=165,metadata={'Date':None} if ext=='svg' else {})
