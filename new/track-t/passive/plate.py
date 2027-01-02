"""Passive proof figures. No numerical rank decision."""
from pathlib import Path
import json
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Patch
import numpy as np
D=Path(__file__).resolve().parent
data=json.loads((D/'stairs.json').read_text())
ink='#142d42';teal='#00786f';red='#be5027';steel='#4868a6';gray='#53697b'
plt.rcParams.update({'font.size':10,'text.color':ink,'axes.spines.top':False,
 'axes.spines.right':False,'axes.edgecolor':'#9dafbc','xtick.color':gray,'ytick.color':gray,
 'axes.labelcolor':gray,'axes.titleweight':'bold','axes.axisbelow':True,'legend.frameon':False,
 'pdf.fonttype':42,'lines.linewidth':2})
fig,((a,b),(c,d))=plt.subplots(2,2,figsize=(12,8.9))
fig.subplots_adjust(left=.082,right=.962,top=.805,bottom=.126,wspace=.28,hspace=.65)
fig.text(.055,.95,'TRACK T    /    PASSIVE ODD RINGS     •     g = 0',weight='bold',color=teal)
fig.text(.055,.887,'Every state is visible. How soon?',weight='bold',fontsize=25)
for axis,label in zip((a,b,c,d),('A   Incompatible boundary supports','B   The last line at nine rings',
                                 'C   Proven maximal growth on odd sizes','D   Where the residue calculation loses rows')):
    axis.set_title(label,loc='left',pad=14)
    axis.grid(axis='y',alpha=.24)
x=np.arange(15)
support=x[x%3==1]
mates=support^1
a.grid(False)
for y,row,color in [(2,support,steel),(1,mates,red),(0,x[x%3!=1],teal)]:
    a.scatter(x,x*0+y,c='#dce5e7',s=82,marker='s')
    a.scatter(row,row*0+y,c=color,s=82,marker='s')
for i in support:a.plot([i,i^1],[2,1],c=gray,lw=1,zorder=-1)
a.set(yticks=[0,1,2],yticklabels=['Required','Mates','Allowed'],ylim=(-.5,2.5),xticks=x,xlabel='Radial index    /    n = 15, d = 3')
a.spines['left'].set_visible(False)
x=np.arange(12);y=np.minimum(9+8*x,90)
b.step(x,y,where='post',c=teal)
b.scatter(x,y,s=20,color=teal)
b.scatter([10,11],[89,90],s=32,color=red,zorder=3)
b.annotate('89 → 90',xy=(10,89),xytext=(6.3,91),arrowprops=dict(arrowstyle='-',color=gray))
b.set(ylabel='Cumulative rank',xlabel='Derivative order',xticks=x,ylim=(0,100))
odd=data[::2]
x=[r['n'] for r in odd]
c.plot(x,x,c='#bdd1d5',lw=1.4)
for z,l,r in [(True,'Prime',teal),(False,'Composite',steel)]:
    u=[t for t in odd if (t['prefix']==t['n'])==z]
    c.scatter([i['n'] for i in u],[i['prefix'] for i in u],s=16,color=r,label=l)
c.legend(loc='upper left')
c.set(xlabel='Odd grid size n',ylabel='Last order guaranteed by prefix proof')
d.bar(x,[i['d'] for i in odd],width=1.6,color=steel)
d.set(xlabel='Odd grid size n',ylabel='Binary rank deficit at order n')
fig.text(.052,.045,'A   Unit case, maximal possible support shown.    B   Exact rational certificate.    C   A lower bound on the prefix.    D   Binary losses need not persist over the rationals.',fontsize=9,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('passive.'+ext),dpi=185)
(D/'atlas.html').write_text((D/'template.html').read_text().replace('/*DATA*/',json.dumps(data)))
