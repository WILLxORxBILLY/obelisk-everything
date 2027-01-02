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
(dest/'atlas.html').write_text(Path("atlas.in").read_text().replace("REPORT_DATA",raw.strip()).replace('ORDER_DATA',Path('orders.json').read_text().strip()).replace('CENSUS_DATA',Path('census.json').read_text().strip()))
mpl.rcParams.update({'svg.hashsalt':'n9-duplex','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,rust,purple='#183c53','#00796f','#bc4623','#7656a4'
orders=json.loads(Path('orders.json').read_text())
fig,(a,b,c)=plt.subplots(1,3,figsize=(15,5.9),gridspec_kw={'width_ratios':[1,1,1]})
fig.subplots_adjust(left=.059,right=.987,top=.72,bottom=.25,wspace=.28)
fig.text(.032,.887,'A charge reading from eight turns',size=23,weight='bold')
fig.text(.033,.822,'Original J8 bank     /     all 40,320 orders     /     136 possible bypasses     /     109 four-hit returns',size=12,color=ink)
for ax,t in zip([a,b,c],['A    Direct reading','B    Delayed neutrality','C    Repeated-edge tests']):
    ax.set_title(t,loc='left',pad=17,weight='bold',size=13)
    ax.grid(axis='y',color='#e0e9ea')
x,y=zip(*orders['periods'])
a.bar(range(6),y,.73,color=[teal]+[ink]*5)
a.set_xticks(range(6),x);a.set_xlabel('Order of the combined map');a.set_ylabel('Port permutations')
a.set_ylim(0,25000)
for j,k in enumerate(y):a.text(j,k+430,f'{k:,}',ha='center',size=9.3)
z=[sum(not m&((1<<i)-1) for m in data['synd']) for i in range(7)]
b.set_yscale('log',base=2);b.plot(range(7),z,'o-',color=ink)
b.scatter(6,1,color=teal,zorder=3,s=55)
b.set_xticks(range(7));b.set_yticks([1,4,16,64,256],[1,4,16,64,256])
b.set_ylim(.7,260);b.set_ylabel('Surviving candidates');b.set_xlabel('Number of tests in the listed order')
for j,k in enumerate(z):b.text(j,1.25*k,str(k),ha='center',size=10)
for u,label,color in [(31,'Edges 1–5',teal),(30,'Edges 2–5',rust)]:
    pts=[len({tuple(z&((2<<i)-1) for j,z in enumerate(w) if u>>j&1) for w in data['answers']}) for i in range(4)]
    c.plot(range(4),pts,'o-',color=color,label=label)
    c.text(3.09,pts[-1]-1.5,str(pts[-1]),color=color)
c.set_xlim(-.1,3.5);c.set_ylim(-4,116)
c.set_xticks(range(4));c.set_xlabel('Maximum additional hits');c.set_ylabel('Distinguishable classes');c.legend(loc='upper left',frameon=False)
for x,t in [(.038,'Exactly the 7,296 order-three sweeps recover\ncharge by a direct comparison on every grade.'),(.359,'One candidate survives six tests. Each test\nis a produced grade against the neutral input.'),(.682,'The fifth edge closes the remaining gap.\nNo four-edge menu separates all returns.')]:
    fig.text(x,.058,t,size=10.6,color=ink)
p=dest/'duplex.svg'
fig.savefig(p,metadata={'Date':None})
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=85)
