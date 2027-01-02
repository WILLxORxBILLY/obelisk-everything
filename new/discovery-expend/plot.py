"""The two relaxations, the four tails, and the common exact law."""
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
import json,os
import numpy as np
from pathlib import Path
D=Path(os.environ['OUT'])
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'expenditure','font.size':10})
ink='#102C44';gray='#49637B';teal='#007766';blue='#275CAF';rust='#B84421';line='#D8E4E9';purple='#744485'
fig=plt.figure(figsize=(13.6,9.4))
def label(x,y,s,n=11,c=ink,w='normal'):fig.text(x,y,s,fontsize=n,color=c,weight=w)
label(.055,.925,'The adaptive expenditure frontier',24,ink,'bold')
label(.055,.873,'4,320 fixed signed states   /   Uniform prior   /   Exact feedback   /   No reset or deadline',13,gray)
label(.055,.79,'How the lower bound closes',15,ink,'bold')
label(.54,.79,'States still paying for each turn',15,ink,'bold')
label(.055,.75,'Free readings and free identity after the cutoff',10,gray)
label(.54,.75,'The first four turn counts are common to all plans',10,gray)
R=np.array(json.load(open('evidence/runs.json')))
A=np.array([[sum(q[:,1]>=j) for j in range(1,9)] for q in R])
assert np.all(A[:,:4]==[4320,4320,2080,1152])
x,h,u,*_=np.loadtxt('evidence/horizon.log',dtype=int).T
a=fig.add_axes([.098,.468,.34,.22])
a.axhline(A[0].sum()/4320,color=teal,lw=1.4,ls='--')
a.plot(x,u/4320,color=blue,marker='o',ms=6,lw=2)
a.set_xticks(x);a.set_xlabel('Cutoff in turns',color=gray)
a.set_ylim(.85,3.23);a.set_yticks([1,1.5,2,2.5,3])
a.set_ylabel('Mean charged turns',color=gray)
a.text(1,3.025,'398/135',color=teal,weight='bold')
a.text(6.2,2.52,'Exact at 7',color=teal,weight='bold')
a.grid(axis='y',color=line)
b=fig.add_axes([.575,.478,.345,.217])
b.imshow(A[:,4:],aspect='auto',cmap=mpl.colors.LinearSegmentedColormap.from_list('tail',['#eff5f7','#80cfc0',teal,'#0c4154']))
for i in range(4):
    for j in range(4):
        v=A[i,j+4];b.text(j,i,f'{v}',ha='center',va='center',weight='bold',color='white' if v>=400 else ink,fontsize=12)
b.set_xticks(range(4),['Turn 5','Turn 6','Turn 7','Turn 8']);b.set_yticks(range(4),list('ABCD'))
label(.055,.342,'Reading counts at the minimum mean',15,ink,'bold')
label(.681,.342,'Total movement across the bank',13,ink,'bold')
c=fig.add_axes([.098,.107,.515,.19])
z=np.bincount(R[0,:,0],minlength=20)[4:]
assert all((np.bincount(q[:,0],minlength=20)[4:]==z).all() for q in R)
c.bar(range(4,20),z,color=teal,width=.82)
for j,v in enumerate(z):c.text(j+4,v+12,str(v),ha='center',color=ink,fontsize=8.5)
c.set_xticks(range(4,20));c.set_ylim(0,565);c.set_yticks([0,200,400]);c.set_xlim(3.35,19.65)
c.set_ylabel('States',color=gray);c.set_xlabel('Scalar readings',color=gray)
c.grid(axis='y',color=line)
label(.684,.271,'Plan       Total turns       Mean turns',10,gray)
for j,row in enumerate(A):
    y=.227-.042*j
    for xx,txt in zip([.692,.769,.89],[chr(65+j),f'{sum(row):,}',f'{sum(row)/4320:.4f}']):
        label(xx,y,txt,11,teal if j<2 else ink,'bold' if j<2 else 'normal')
for q in [a,b,c]:q.spines[:].set_visible(False);q.tick_params(length=0,pad=5,colors=gray);q.set_axisbelow(True)
for ext in ['svg','png']:fig.savefig(D/f'plate.{ext}',dpi=146,metadata={'Date':None} if ext=='svg' else None)
