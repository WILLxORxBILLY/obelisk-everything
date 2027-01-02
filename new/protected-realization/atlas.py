"""Generate a standalone interactive page and deterministic print plates."""
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from bank import *
import json,sys
out=Path(sys.argv[1])
costs=json.loads((out/'cost.json').read_text())
orbit=json.loads((out/'orbit.json').read_text())['operations']
records=[]
for a in A:
    x,z=xz(a)
    b=next(b for b in A if B(b,a) and eta(a^b,b))
    records.append([a,x,z,phase(a),costs[str(a)],len(orbit[str(a)]),b])
root=Path(__file__).parent
(out/'atlas.html').write_text((root/'atlas.in').read_text().replace('__BANK__',json.dumps(records)))
plt.rcParams.update({'svg.hashsalt':'charted','font.size':10,'font.family':'DejaVu Sans','axes.spines.top':False,
    'axes.spines.right':False,'axes.edgecolor':'#bac7ce','axes.titleweight':'bold','axes.titlepad':16,
    'text.color':'#122f45','axes.labelcolor':'#122f45','xtick.color':'#385267','ytick.color':'#385267'})
teal,ink,gold='#00796f','#163c56','#ae4924'
def plate(name,title,sub):
    fig,ax=plt.subplots(1,2,figsize=(12.5,5.7))
    fig.subplots_adjust(top=.72,bottom=.20,left=.082,right=.96,wspace=.32)
    fig.text(.04,.92,title,fontsize=19,weight='bold')
    fig.text(.04,.855,sub,fontsize=11)
    fig.text(.04,.055,'OBELISK     /     PROTECTED QUANTUM CODES AND REALIZATION                                      '+name,fontsize=9,color=teal,weight='bold')
    for a in ax:a.set_axisbelow(True);a.grid(axis='y',color='#dfebeb')
    return fig,*ax
def save(fig,s):
    fig.savefig(out/(s+'.svg'),metadata={'Date':None})
    vector=out/(s+'.svg')
    vector.write_text('\n'.join(line.rstrip() for line in vector.read_text().splitlines())+'\n')
    fig.savefig(out/(s+'.png'),dpi=155)
    plt.close(fig)
fig,l,r=plate('01     /     SUPPORT','How many sites must a rotation touch?',
    'One independent code block per data wire. Both support bounds are attained. Recovery is priced separately.')
x=np.arange(1,7)
for y,c,lab in [(7**x,ink,'Column product'),(3**x,teal,'General support')]:
    l.semilogy(x,y,'o-',lw=2,color=c,label=lab)
l.set(title='A    Sites per active data wire',xlabel='Concatenation level',ylabel='Minimum support   ·   log scale',xticks=x)
l.legend(frameon=False)
arr=np.array([((x|z).bit_count(),cost) for a,x,z,s,cost,o,b in records])
for i in range(1,5):
    y=sorted(arr[arr[:,0]==i,1])
    r.scatter(i+np.linspace(-.18,.18,len(y)),y,color=teal if i<4 else gold,s=20)
    r.text(i,max(y)+30,f'{len(y)} actors',ha='center',fontsize=9)
r.set(title='B    Full ordinary command',xlabel='Active data wires',ylabel='Logical gates incl. both charts',xticks=range(1,5),ylim=(0,670),xlim=(.5,4.5))
save(fig,'support')
fig,l,r=plate('02     /     RESOURCES','The cost of preserving an operation',
    'The left panel prices an affine interface. The right panel prices an indexed check list on the historical 15-site code.')
for a,y,labels,title,ylabel in [(l,[37,37,51],['Controller','Regular\nreference','Covariance\norbit'],'A    Independent affine services','Stored bits'),(r,[5,28,18],['Ordinary\nW = 7','Returned\nW = 7','Returned\nW ≤ 15'],'B    Maximum site incidence','Minimum degree')]:
    a.bar(range(3),y,width=.57,color=[teal,ink,gold])
    for j,v in enumerate(y):a.text(j,v+max(y)*.035,str(v),ha='center',weight='bold',size=12)
    a.set(xticks=range(3),xticklabels=labels,title=title,ylabel=ylabel,ylim=(0,max(y)*1.23))
save(fig,'resources')
