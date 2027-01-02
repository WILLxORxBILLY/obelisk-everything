"""Joint cost distribution from the exact rational invariant law."""
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.colors import LogNorm, LinearSegmentedColormap
from matplotlib.patches import Rectangle
from fractions import Fraction as Q
import numpy as np,json,os
from pathlib import Path
D=Path(os.environ['OUT'])
def read(p):return json.loads(Path(p).read_text())
z=read('evidence/study.json')
floor=float(Q(Path('evidence/floor5').read_text().split()[0]))
old=float(Q(read('../discovery-average/evidence/balances.json')['gain']))
fixed=float(Q(read('fixed/verified6.json')['gain']))
now=float(Q(read('evidence/verified6.json')['gain']))
P=np.zeros((5,16))
for b,t,p in z['joint']:P[t-2,b-4]=float(Q(p))*100
assert abs(P.sum()-100)<1e-9
ink='#10334a';gray='#47647a';rust='#b4461b';teal='#007362';blue='#2c65a2';line='#dbe6eb'
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'jointbudget','svg.fonttype':'none','font.size':10})
fig=plt.figure(figsize=(14,9.3))
def text(x,y,s,n=11,c=ink,w='normal'):fig.text(x,y,s,color=c,weight=w,fontsize=n)
def panel(p):
 a=fig.add_axes(p);a.spines[:].set_visible(False);a.tick_params(length=0,pad=5,colors=gray);a.set_axisbelow(True);return a
text(.055,.932,'A sixth turn fits inside 24 operations',24,ink,'bold')
text(.055,.888,'Steady-state expenditure   /   4,320 uniform signed states   /   8 original actors   /   Every handoff charged',12.7,gray)
text(.055,.809,'A    Mean movement per identification',14,ink,'bold')
a=panel([.063,.625,.57,.124]);a.set_xlim(2.84,3.06);a.set_ylim(-.3,1.4)
a.set_xticks([2.85,2.90,2.95,3,3.05]);a.set_yticks([]);a.grid(axis='x',color=line)
a.axhline(.55,color=line,lw=2)
a.plot([floor,now],[.55,.55],color='#b2dbd2',lw=13,solid_capstyle='butt')
for val,col,yy,lab in [(floor,gray,1.1,'Lower bound'),(now,teal,-.07,'New policy'),(fixed,blue,-.07,'Old exits retained'),(old,rust,1.1,'Five-turn limit')]:
 a.scatter([val],[.55],color=col,s=78,edgecolor='white',zorder=5)
 a.text(val,yy,lab+'\n'+format(val,'.6f'),ha='center',va='center',color=col,weight='bold',fontsize=9.5)
text(.67,.785,'4.32% fewer turns',18,teal,'bold')
text(.67,.733,'11.5 mean reads remain optimal.',11)
text(.67,.695,'The remaining gap to the lower bound',11)
text(.67,.661,f'is {now-floor:.6f} turns per object.',11)
text(.055,.522,'B    Joint probability by reads and turns',14,ink,'bold')
text(.055,.485,'Cell labels show percent of warm trials. Color is logarithmic. Blank cells have zero mass.',10.6,gray)
a=panel([.092,.207,.765,.228])
cm=LinearSegmentedColormap.from_list('cells',['#e1f3f2','#8fcac5','#338985','#144561'])
cm.set_bad('#f0f4f6')
im=a.imshow(np.ma.masked_equal(P,0),cmap=cm,norm=LogNorm(vmin=.001,vmax=10),aspect='auto',extent=[3.5,19.5,6.5,1.5])
a.set_xticks(range(4,20));a.set_yticks(range(2,7));a.set_xlabel('Paid readings',color=gray,labelpad=8);a.set_ylabel('Paid turns',color=gray,labelpad=8)
for t,b in np.ndindex(P.shape):
 v=P[t,b]
 if v>0:a.text(b+4,t+2,'<0.001' if v<.001 else f'{v:.3f}' if v<.1 else f'{v:.2f}',color='white' if v>.48 else ink,fontsize=8.7,ha='center',va='center')
a.add_patch(Rectangle((18.5,5.5),1,1,hatch='///',edgecolor=rust,facecolor='#fff1e9'))
a.add_patch(Rectangle((11.52,5.52),6.96,.95,edgecolor=rust,facecolor='none',lw=2))
for j,x in enumerate(P.sum(axis=1)):
 a.text(19.8,j+2,f'{x:.3f}%',va='center',fontsize=10.5,weight='bold',color=rust if j==4 else gray)
text(.872,.45,'Row total',10,gray)
text(.055,.102,'Six turns occur only with 12–18 reads.',12,rust,'bold')
text(.055,.059,'The hatched corner would require 25 operations. At 19 reads the controller always finishes within five turns.',11,gray)
for ext in ['png','svg']:fig.savefig(D/('plate.'+ext),dpi=168,metadata={'Date':None} if ext=='svg' else {})
