import json,numpy as np,matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
from pathlib import Path
from matplotlib.patches import Patch
p=Path('controller')
a=json.loads((p/'trials.json').read_text());t=np.array(json.loads((p/'timing.json').read_text())['ns'])/1e6
s=np.array(json.loads((p/'canonical.json').read_text())['signature'])
m=json.loads(Path('program/normalization.json').read_text())['map']
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':'#192f42','axes.labelcolor':'#192f42','axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,'axes.spines.bottom':False,'xtick.color':'#415465','ytick.color':'#415465','svg.fonttype':'none','svg.hashsalt':'ctrl'})
col=['#ae405a','#de8b37','#007e81'];navy='#344d69'
f=plt.figure(figsize=(14,8.1),facecolor='#f7f9fa')
f.text(.055,.938,'02   /   CONTROLLER      •      SAME 128 PRESENTATIONS',fontsize=11,weight='bold',color=col[2])
f.text(.055,.866,'One intrinsic ordering recovers the pair in every trial',size=23,weight='bold')
for j,key in enumerate(['raw','paid']):
 b=f.add_axes([.055+j*.485,.615,.41,.135])
 vals=np.array([[0,1,4].index(z[key]) for z in a]).reshape(4,32)
 b.imshow(vals,cmap=ListedColormap(col),vmin=0,vmax=2,aspect='auto')
 b.set_xticks(np.arange(33)-.5,minor=True);b.set_yticks(np.arange(5)-.5,minor=True);b.grid(which='minor',color='#f7f9fa',lw=1.8)
 b.set_xticks([]);b.set_yticks([]);b.tick_params(which='both',length=0)
 b.set_title(['Given order   /   94 of 128','Canonical order   /   128 of 128'][j],loc='left',pad=10,weight='bold')
f.legend(handles=[Patch(color=c,label=l) for c,l in zip(col,['Stalled immediately','One flag','Both flags'])],ncol=3,loc='center left',bbox_to_anchor=(.047,.567),frameon=False)
f.text(.54,.56,'One square per seed, from 0 to 127 in row order.',fontsize=10)
b=f.add_axes([.077,.165,.365,.295])
for x in set(s[:,0]):
 y=s[s[:,0]==x,1]
 if len(y)>1:b.plot([x,x],[min(y),max(y)],color='#d68c46',lw=3)
for i,(x,y) in enumerate(s):
 b.scatter(x,y,s=79,color=col[2] if sum(s[:,0]==x)>1 else navy,zorder=3)
 b.annotate('r'+str(m['axes'][i]),(x,y),xytext=(7,0),textcoords='offset points',va='center')
b.grid(alpha=.17);b.set_xlim(32,123);b.set_ylim(5.8,17)
b.set_xlabel('Minority count across 231 live cases');b.set_ylabel('Overlap with support-23 answer')
b.set_title('Column fingerprints split three pairs',weight='bold',loc='left',pad=11)
b=f.add_axes([.565,.165,.377,.295])
x=t[:,0];y=t[:,1]+t[:,2]
hi=max(x.max(),y.max())*1.08
b.plot([0,hi],[0,hi],color='#8595a5',ls='--',lw=1)
for i,row in enumerate(a):b.scatter(x[i],y[i],s=27,color=col[[0,1,4].index(row['raw'])],alpha=.65,edgecolors='none')
b.set(xlim=(0,hi),ylim=(0,hi),xlabel='Given order (ms)',ylabel='Normalization + synthesis (ms)')
b.grid(alpha=.17);b.set_title('Paired discovery cost by baseline outcome',weight='bold',loc='left',pad=11)
f.text(.055,.045,'All results use native repairs. Failed trials count toward discovery cost. Point timings exclude process launch, checking, compilation and execution.',size=10)
for ext in ['svg','png']:f.savefig(p/('trials.'+ext),dpi=160,metadata={'Date':None} if ext=='svg' else {})
