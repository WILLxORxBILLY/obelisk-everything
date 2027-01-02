"""Render the bound comparison, all-miss trace and joint stationary law."""
from pathlib import Path
from fractions import Fraction as Q
import json,os
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
import numpy as np
from matplotlib.colors import LogNorm,LinearSegmentedColormap
out=Path(os.environ['OUT'])
def price(f):return float(Q(Path(f).read_text().split()[0]))
lo=price('../discovery-budget/evidence/floor5')
hi=price('../discovery-budget/evidence/cost6')
mid=price('evidence/quick.out')
g=price('evidence/final.cost')
joint=json.load(open('evidence/study.json'))['joint']
matrix=np.zeros((7,16))
for b,t,p in joint:matrix[t-2,b-4]=float(Q(p))*1e6
assert abs(matrix.sum()-1e6)<1e-6
ink='#0c2f45';teal='#006e69';red='#ac441c';blue='#215e95';slate='#496575';pale='#e0e9ec'
mpl.rcParams.update({'svg.fonttype':'none','svg.hashsalt':'exact-joint','font.family':'DejaVu Sans','text.color':ink,'font.size':10})
fig=plt.figure(figsize=(14.5,9.5),facecolor='white')
def say(x,y,s,size=11,col=ink,bold=False):
 fig.text(x,y,s,fontsize=size,color=col,weight='bold' if bold else 'normal')
def panel(box):
 a=fig.add_axes(box);a.spines[:].set_visible(False);a.tick_params(length=0,pad=6,colors=slate);return a
say(.049,.932,'The exact cost of movement under a shared budget',24,ink,True)
say(.05,.89,'4,320 equiprobable signed states    /    10 moving readers    /    8 original actors    /    24 operations per warm object',12.8,slate)
say(.05,.818,'A    Closing the interval',15,ink,True)
say(.54,.818,'B    Why delaying a reading helps',15,ink,True)
a=panel([.053,.583,.428,.202]);a.set(xlim=(2.866,2.904),ylim=(0,3.5),yticks=[])
a.set_xticks([2.87,2.88,2.89,2.90]);a.grid(axis='x',color=pale);a.set_axisbelow(True)
for y,x,z,t,c in [(2.73,lo,hi,'Previous bounds',slate),(1.61,mid,hi,'Forced prefix',blue),(.49,g,g,'Exact optimum',teal)]:
 a.plot([x,z],[y,y],lw=3,color=c,marker='o',ms=6)
 a.text(2.8665,y+.245,t,fontsize=11,weight='bold',color=c)
 a.text(x,y-.36,f'{x:.7f}',ha='left' if x==lo else 'center',color=c)
 if z!=x:a.text(z,y-.36,f'{z:.7f}',ha='right',color=c)
a.set_xlabel('Mean turns per identification',labelpad=8,color=slate)
r=json.load(open('native/decisions.json'))
b=panel([.55,.583,.397,.202])
for f in (759,2062):
 z=[v for v in r if v['root']==f]
 seq=[v['remaining'] for v in z]+[z[-1]['after']]
 assert seq==[270,120,72,60]
b.plot(range(4),seq,color=teal,marker='o',ms=7,lw=2.7)
b.plot([2,3],[72,24],color=red,marker='o',ms=6,lw=2,ls='--')
for i,v in enumerate(seq):b.text(i,v+16,str(v),ha='center',color=teal,weight='bold')
b.text(3.12,54,'Optimal',color=teal,weight='bold')
b.text(3.12,16,'Infeasible',color=red,weight='bold')
b.text(2.72,10,'24',color=red)
b.text(1.25,251,'Types 759 and 2062',weight='bold')
b.text(1.25,218,'All answers absent',color=slate)
b.set(xlim=(-.14,3.86),ylim=(0,313),xticks=range(4),yticks=[0,100,200])
b.set_ylabel('Surviving supports',color=slate);b.grid(axis='y',color=pale);b.set_axisbelow(True)
b.set_xlabel('Turns already taken',color=slate,labelpad=8)
say(.05,.465,'C    Joint expenditure in the optimal controller',15,ink,True)
say(.05,.431,'Each cell gives the expected count per million warm objects in the stationary law. Color uses a logarithmic scale.',11.5,slate)
a=panel([.09,.137,.824,.252])
norm=LogNorm(1,1e5,clip=True)
cmap=LinearSegmentedColormap.from_list('cost',['#e2f4ee','#94d9ca','#28978d','#00596a','#102e4b'])
a.set(xlim=(3.5,19.5),ylim=(8.5,1.5),yticks=range(2,9),xticks=range(4,20))
for i,j in np.ndindex(matrix.shape):
 v=matrix[i,j];bad=i+j+6>24
 a.add_patch(Rectangle((j+3.5,i+1.5),1,1,fc=cmap(norm(v)) if v else '#f6e6df' if bad else '#f0f4f6',ec='white',lw=1.6))
 if v:a.text(j+4,i+2,f'{v:,.0f}' if v>=10 else f'{v:.1f}',ha='center',va='center',fontsize=8.4,color='white' if norm(v)>.49 else ink)
a.set_ylabel('Turns',labelpad=10,color=slate);a.set_xlabel('Readings',color=slate,labelpad=6)
cb=fig.colorbar(mpl.cm.ScalarMappable(norm,cmap),cax=fig.add_axes([.93,.14,.009,.244]))
cb.outline.set_visible(False);cb.ax.tick_params(length=0,labelsize=8)
say(.05,.041,'Gray cells have zero mass. Peach cells exceed the cap. Counts are rounded. The single cold trial is excluded.',10.5,slate)
for ext in ['png','svg']:fig.savefig(out/('plate.'+ext),dpi=160,metadata={'Date':None} if ext=='svg' else {})
