"""The forbidden region uses a joint constraint, no marginal histograms."""
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
from pathlib import Path
import math
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'packing','font.size':10})
r=[tuple(map(int,s.split())) for s in Path("flats.txt").read_text().splitlines()[2:]]
assert sum(k for i,j,k in r)==10523
navy='#142D43';red='#a4381e';teal='#007967';gray='#526A79'
fig=plt.figure(figsize=(11,6));a=fig.add_axes([.10,.17,.85,.63])
fig.text(.057,.916,'The parallel blocks a five-product code would need',weight='bold',fontsize=20,color=navy)
fig.text(.058,.862,'10,523 directions have at least six full blocks. None meet both remaining conditions.',color=gray,fontsize=12)
a.set(xlim=(5.3,27),ylim=(4.5,28),xticks=range(6,27,2),yticks=range(6,28,3))
a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0,pad=5)
a.set_axisbelow(True);a.grid(color='#dfe9ee')
a.add_patch(Rectangle((5.5,20.5),12,7.5,color='#ffe7d8'))
a.text(6.25,25,'Required    ≤ 17 full  and  ≥ 21 dense',color=red,weight='bold',fontsize=12)
a.text(6.25,22.4,'0 directions',color=red,fontsize=11)
for i,j,k in r:a.scatter(i,i+j,s=26+45*math.log10(k),c=teal,edgecolors='white',lw=.8)
a.annotate('19 dense at most\nunder the cap',(14,19),(9.3,17),color=navy,arrowprops=dict(arrowstyle='->',color=gray))
a.text(18.7,12,'15 directions exceed\nthe full-block cap',color=navy)
a.set_ylabel("Dense blocks  ·  7 or 8 active keys",labelpad=12,color=navy)
a.set_xlabel("Full blocks  ·  8 active keys",labelpad=8,color=navy)
fig.text(.058,.028,'Point area grows with log count. Each direction partitions 1,024 keys into 128 parallel blocks.',color=gray)
fig.savefig("packing.svg",metadata={'Date':None});fig.savefig("packing.png",dpi=168)
