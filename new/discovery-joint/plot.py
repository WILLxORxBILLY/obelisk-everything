"""Draw the actual signed collision, the delay certificate and the upgrade boundary."""
from pathlib import Path
import os,ast,json
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
import numpy as np
D=Path(os.environ['OUT'])
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'joint-minimax','font.size':10})
ink='#102C44';gray='#49637B';teal='#007766';blue='#275CAF';rust='#B84421';line='#D8E4E9';purple='#744485'
fig=plt.figure(figsize=(14,9.3))
def label(x,y,s,n=11,c=ink,w='normal'):fig.text(x,y,s,fontsize=n,color=c,weight=w)
label(.05,.925,'A single run requires 19 readings and 6 turns',23,ink,'bold')
label(.05,.875,'Exact identification    /    4,320 signed states    /    Eight original actors    /    One moving frame',13,gray)
label(.05,.796,'The last indistinguishable pair',15,ink,'bold')
label(.415,.798,'Two states in the new controller coincide through operation 24',11,gray)
q=Path('native/0/verify.log').read_text().splitlines()
i,j=map(int,q[2].split()[-2:])
p,last=q[3][7:].split(' last ')
r=ast.literal_eval(p)
a,b=map(int,last.split())
assert (len(r),r.count(3),r.count(1),a,b)==(24,6,15,0,2)
m=fig.add_axes([.104,.605,.847,.117])
for y,z in enumerate((a,b)):
    for k,v in enumerate(r+[z]):
        m.add_patch(Rectangle((k-.475,y-.46),.95,.92,color=(rust if k==24 else ['#275CAF','#E7F0F2',blue,teal][v]),lw=0))
        m.text(k,y,['−','·','+','T'][v],ha='center',va='center',color='white' if v!=1 else gray,fontsize=14,weight='bold')
m.set_ylim(1.5,-.5);m.set_xlim(-.5,24.5);m.set_xticks(range(25),range(1,26));m.xaxis.tick_top();m.set_yticks([0,1],[i,j])
label(.103,.555,'T    frame turn',11,teal,'bold');label(.264,.555,'·   absence',11,gray,'bold');label(.401,.555,'− / +   signed hit',11,blue,'bold')
label(.68,.555,'First difference at operation 25',11,rust,'bold')
label(.05,.458,'When a hit can first be forced',14,ink,'bold')
label(.05,.415,'Fewest invisible states among all words of each length',10,gray)
label(.545,.458,'Price of an optional ninth actor',14,ink,'bold')
label(.545,.415,'Grade 14, with each read and original turn priced at one',10,gray)
z=[int(l.split()[-1]) for l in Path('evidence/direct.log').read_text().splitlines()[:5]]
ax=fig.add_axes([.115,.156,.319,.218]);ax.bar(range(5),z,color=[blue]*4+[teal],width=.62)
for k,v in enumerate(z):ax.text(k,v+68,f'{v:,}',ha='center',color=ink,weight='bold')
ax.set_ylim(0,2250);ax.set_yticks([0,500,1000,1500,2000]);ax.set_ylabel('Signed states',color=gray);ax.set_xlabel('Turns completed',color=gray)
u=fig.add_axes([.607,.156,.336,.218])
x=np.linspace(1,3,101);u.plot(x,23+x,ls='--',color=rust,lw=1.8);u.axhline(25,ls=':',color=blue,lw=2)
u.plot(x,np.minimum(25,23+x),color=teal,lw=3.2)
u.scatter([1,2],[24,25],color=teal,s=48,zorder=4)
u.set_xticks([1,1.5,2,2.5,3]);u.set_xlim(.92,3.08);u.set_ylabel('Worst total cost',color=gray);u.set_xlabel('Price per use of grade 14',color=gray)
u.set_ylim(23.78,26.19);u.set_yticks([24,24.5,25,25.5,26])
u.text(1.04,25.18,'Original menu',color=blue,weight='bold')
u.text(2.2,25.82,'Use upgrade',color=rust,weight='bold')
u.text(2.14,24.64,'Optimal bill',color=teal,weight='bold')
for t in [m,ax,u]:
    t.spines[:].set_visible(False);t.tick_params(length=0,pad=6,colors=gray);t.set_axisbelow(True)
    if t!=m:t.grid(axis='y',color=line)
label(.05,.041,'After the first hit, two more turns are necessary. The proof applies to all adaptive policies. The shaded trace is one witness.',10,gray)
for ext in ['svg','png']:fig.savefig(D/f'plate.{ext}',dpi=146,metadata={'Date':None} if ext=='svg' else None)
