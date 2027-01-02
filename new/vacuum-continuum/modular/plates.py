"""Offline data binding and two-dimensional vector figure. Uses only the recorded measurements."""
import csv,json,sys
from pathlib import Path
import numpy as np
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
out=Path(sys.argv[1])
out.mkdir(exist_ok=True,parents=True)
def rows(file):
    with open(file) as f:
        return [[float(x) for x in row] for row in list(csv.reader(f))[1:]]
z=rows('nodes.csv')
s=rows('seam.csv')
t=[r for r in s if r[0]==r[1]==r[2]]
html=Path('atlas.in').read_text().replace('NODE_DATA',json.dumps(z)).replace('SEAM_DATA',json.dumps(t))
(out/'atlas.html').write_text(html)
mpl.rcParams.update({'svg.hashsalt':'interval-113','font.family':'DejaVu Sans','font.size':10,
                     'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
                     'axes.edgecolor':'#bcc6ca','ytick.major.size':0,'axes.axisbelow':True,
                     'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
fig,ax=plt.subplots(1,2,figsize=(12.5,5.4))
fig.subplots_adjust(left=.065,right=.975,wspace=.24,bottom=.20,top=.77)
fig.text(.025,.92,'What the count generator captures',size=21,weight='bold')
fig.text(.025,.86,'A spectral correction improves the interval state.  The adaptive response includes a term from the changing logarithms.',size=11,color='#415f71')
ink,teal,red,purple='#18394e','#00796f','#c44c29','#7456a5'
a,b=ax
for panel,title in zip(ax,['A    Central log odds  /  π','B    Current response  /  v6 prediction']):
    panel.set_title(title,loc='left',size=13,weight='bold',pad=11)
    panel.grid(axis='y',color='#e3eaec')
x=np.array(z).T
for j,(color,label,mark) in enumerate(zip([ink,teal,red,purple],['Linear','Cubic','Quintic','Septic'],'os^D')):
    a.loglog(x[0],x[2+j],mark+'-',color=color,ms=4,lw=1.6,label=label)
a.set_xticks([8,32,128,512,2048],labels=['8','32','128','512','2048'])
a.set_yticks([1e-2,1e-7,1e-12,1e-17,1e-22,1e-27])
a.set_xlabel('Interval size  n')
a.legend(frameon=False,loc='lower left',fontsize=9)
x=np.array(t).T
for row,color,label,mark in [(6,red,'Count','D'),(3,ink,'Fixed logs','o'),(5,teal,'Adaptive','s'),(4,purple,'Log motion','^')]:
    b.plot(x[0],x[row],mark+'-',color=color,ms=4,lw=1.6,label=label)
b.set_ylim(-.86,1.95)
b.set_xticks([1,2,4,6,8,10,12,14,16])
b.set_xlabel('Sites per block  ℓ')
b.legend(frameon=False,loc='center right',ncol=2,fontsize=9)
fig.text(.025,.036,'A    Maximum absolute residual over actual modes |t| ≤ 2.',size=10)
fig.text(.54,.036,'B    Equal blocks. Adaptive = fixed logs + log motion.',size=10)
fig.savefig(out/'interval.svg',metadata={'Date':None})
p=out/'interval.svg'
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=120)
