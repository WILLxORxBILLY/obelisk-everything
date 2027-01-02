"""The joint distribution, first-hit feedback trace and matched CPU samples."""
import os,csv,json
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
import numpy as np
D=Path(os.environ['OUT'])
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'feedback-clock','font.size':10})
ink='#102C44';gray='#49637B';teal='#007766';blue='#275CAF';rust='#B84421';line='#D8E4E9'
fig=plt.figure(figsize=(13,9))
def text(x,y,s,n=11,c=ink,w='normal'):fig.text(x,y,s,fontsize=n,color=c,weight=w)
text(.05,.925,'Feedback halves both worst-case budgets',23,ink,'bold')
text(.05,.878,'4,320 signed states    /    One moving frame    /    Fixed plan  38 reads  ·  12 turns    /    Feedback  19 reads  ·  6 turns',12,gray)
text(.05,.798,'States by acquisition cost',14,ink,'bold')
text(.70,.798,'Turns per state',14,ink,'bold')
A=np.zeros((5,16),dtype=int)
for r,t,g,c,k in json.load(open('native/costs.json')):A[t-2,r-4]+=k
assert A.sum()==4320
ax=fig.add_axes([.094,.537,.542,.216])
b=fig.add_axes([.74,.537,.211,.216])
ax.imshow(A,aspect='auto',cmap=mpl.colors.LinearSegmentedColormap.from_list('hit',['#eff5f7','#7bcebf',teal,'#0c4154']))
for i,j in zip(*np.nonzero(A)):ax.text(j,i,str(A[i,j]),ha='center',va='center',color='white' if A[i,j]>180 else ink,fontsize=9)
ax.set_xticks(range(16),range(4,20));ax.set_yticks(range(5),range(2,7));ax.set_xlabel('Scalar readings',color=gray);ax.set_ylabel('Frame turns',color=gray)
b.barh(range(5),A.sum(axis=1)/43.2,color=teal,height=.65)
for i,z in enumerate(A.sum(axis=1)):b.text(z/43.2+1,i,f'{z:,}',va='center',color=ink)
b.set_xlim(0,66);b.set_ylim(4.5,-.5);b.set_yticks(range(5),range(2,7));b.set_xticks([0,25,50],['0','25%','50%']);b.set_xlabel('Share of bank',color=gray)
text(.05,.405,'Why the last sign matters',14,ink,'bold')
text(.05,.36,'States 1728 and 1753 share the first 18 answers.',11,gray)
text(.05,.323,'The controller takes all six turns on this path.',11,gray)
txt=Path('evidence/check.log').read_text().split('native collision 1728 1753 ')[1].splitlines()[0]
r,s=json.loads('['+txt.replace('] [','],[')+']')
assert r[:18]==s[:18] and r[-1]!=s[-1]
m=fig.add_axes([.103,.173,.422,.095])
for i,p in enumerate([r,s]):
    for j,v in enumerate(p):
        m.add_patch(Rectangle((j-.48,i-.46),.96,.92,color=('#edf3f6' if v==1 else rust if j==18 else blue),lw=0))
        m.text(j,i,['−','·','+'][v],va='center',ha='center',fontsize=14,color=gray if v==1 else 'white')
m.set_ylim(1.5,-.5);m.set_xlim(-.5,18.5);m.set_xticks([0,4,9,14,18],[1,5,10,15,19]);m.set_yticks([0,1],[1728,1753])
text(.05,.085,'·   absent      + / −   signed hit      Orange   first difference',10,gray)
text(.594,.405,'CPU time to form the record',14,ink,'bold')
c=fig.add_axes([.666,.181,.282,.158])
samples=list(csv.DictReader(open('evidence/samples.csv')))
for i,key in enumerate(['feedback_ns','fixed_ns']):
    z=[float(rec[key]) for rec in samples]
    c.scatter(z,np.arange(21)*.022+i-.22,color=teal if not i else blue,s=16,alpha=.82,edgecolor='none')
    c.plot([np.median(z)]*2,[i-.29,i+.29],color=ink,lw=1.6)
    c.text(35,i,f'{np.median(z):.1f} ns',va='center',color=ink)
c.set_xlim(26,60);c.set_ylim(1.45,-.45);c.set_yticks([0,1],['Feedback','Fixed']);c.set_xticks([30,40,50,60]);c.grid(axis='x',color=line);c.set_axisbelow(True)
text(.594,.085,'21 paired runs   /   Bar marks median   /   No device latency',10,gray)
for q in [ax,b,c,m]:q.spines[:].set_visible(False);q.tick_params(length=0,pad=5,colors=gray)
for ext in ['svg','png']:fig.savefig(D/f'plate.{ext}',dpi=146,metadata={'Date':None} if ext=='svg' else None)
