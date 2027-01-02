"""Deterministically render the offline atlas and publication plate."""
from pathlib import Path
import json,sys
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
dest=Path(sys.argv[1])
dest.mkdir(exist_ok=True,parents=True)
raw=Path("report.json").read_text()
data=json.loads(raw)
(dest/'atlas.html').write_text(Path("atlas.in").read_text().replace("REPORT_DATA",raw.strip()))
mpl.rcParams.update({'svg.hashsalt':'n7-local','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,rust,purple='#183c53','#00796f','#bc4623','#7656a4'
fig,(a,b,c)=plt.subplots(1,3,figsize=(15,5.8),gridspec_kw={'width_ratios':[.85,1.12,1.12]})
fig.subplots_adjust(left=.055,right=.98,top=.72,bottom=.24,wspace=.30)
fig.text(.03,.9,'What survives the next comparison?',fontsize=24,weight='bold')
fig.text(.031,.836,'A positive frame on eight sites     /     18 accepted hits returning to 85     /     exact binary records',fontsize=12,color=ink)
for ax,t in zip((a,b,c),['A    One change of frame','B    How long can we wait?','C    A single missing answer']):
    ax.set_title(t,loc='left',pad=16,weight='bold',size=13)
a.set_xlim(-.45,4.45);a.set_ylim(-.5,2.5)
a.set_xticks(range(5));a.set_yticks([0,1,2],['Sign bit','Site 2','Site 1'])
a.set_xlabel('Applications of S₂ to letter 1')
for i in range(5):
    for j,v in enumerate(([0,0,1,1,0][i],i%2,1)):
        a.scatter([i],[j],marker='s',s=930,color=(rust if not j else ink) if v else '#e0e9ea')
        a.text(i,j,str(v),color='white' if v else ink,ha='center',va='center')
for d,col in zip([1,2,3,5,8],[ink,purple,teal,rust,'#647981']):
    bits=[row[-1][2] for row in data['table'][d-1]]
    b.plot(range(d),bits,'o-',color=col,label=str(d),ms=6,zorder=8-d*.5)
b.grid(axis='y',color='#e0e9ea')
b.set_xticks(range(8));b.set_ylim(6,40);b.set_ylabel('Fixed bits for the return fibre')
b.set_xlabel('Allowed extra hits');b.legend(loc='lower right',title='Lag',frameon=False,ncol=2)
w=data['witnesses'][22]
delta=np.array(w['a'])^np.array(w['b'])
pix=np.array([[x>>i&1 for x in delta] for i in range(8)])
gap=np.reshape(np.array(w['u'])^np.array(w['v']),(17,3)).T
for arr,top,offset,col in [(pix,0,0,ink),(gap,10,1,rust)]:
    for (i,j),v in np.ndenumerate(arr):
        c.add_patch(plt.Rectangle((offset+j-.43,top+i-.41),.86,.82,color=col if v else '#e0e9ea',lw=0))
c.set_xlim(-1,19);c.set_ylim(13,-1)
c.set_yticks([0,3,7,10,11,12],['Site 1','4','8','Probe 1','2','3'])
c.set_xticks(np.arange(0,19,3));c.set_xlabel('Cut above   /   pass below')
c.text(8,9,'Pass 8, probe 2',ha='center',color=rust,fontsize=10)
for x,t in [(.035,'The grade returns after two steps.\nThe sign returns after four.'),(.348,'Unlimited passes of I + Lᵈ. Each series ends\nat the exact 38-bit threshold.'),(.685,'Dark cells mark unequal occupations. Only one\nof the 51 scalar readings differs.')]:
    fig.text(x,.055,t,size=10.7,color=ink)
p=dest/'local.svg'
fig.savefig(p,metadata={'Date':None})
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=90)
