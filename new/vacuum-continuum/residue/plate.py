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
(dest/'atlas.html').write_text(Path("atlas.in").read_text().replace("REPORT_DATA",raw.strip()).replace('JOINT_DATA',Path('joint.json').read_text().strip()))
mpl.rcParams.update({'svg.hashsalt':'n8-residue','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,rust,purple='#183c53','#00796f','#bc4623','#7656a4'
joint=json.loads(Path('joint.json').read_text())
fig,(a,b,c)=plt.subplots(1,3,figsize=(15,5.8),gridspec_kw={'width_ratios':[.82,1,1.15]})
fig.subplots_adjust(left=.05,right=.981,top=.72,bottom=.245,wspace=.32)
fig.text(.03,.891,'How much history can one comparison retain?',size=22,weight='bold')
fig.text(.032,.823,'J8 positive panel     /     4 unsigned products     /     18 updates     /     terminal clock indexed from the end',size=12,color=ink)
for ax,t in zip((a,b,c),['A    Which pins count?','B    Hit returns to 85','C    Two words, opposite parity']):
    ax.set_title(t,loc='left',pad=17,weight='bold',size=13)
x,y=zip(*data['ranks'])
a.bar(x,y,1.45,color=[ink,ink,ink,ink,rust])
a.set_ylim(0,110)
for i,j in data['ranks']:a.text(i,j+3,str(j),ha='center')
a.set_xticks(x);a.set_xlabel('Rank of exchange form');a.set_ylabel('Pin masks (of 256)')
b.plot([d['P'] for d in data['table']],[d['rank'] for d in data['table']],color=teal,marker='.',ms=4)
b.plot(52,51,'o',color=rust);b.set_xlim(0,55);b.set_ylim(-1,56)
b.set_xlabel('Clock period');b.set_ylabel('Independent answer differences')
b.annotate('52 phases, rank 51',(52,51),(10,48),arrowprops={'arrowstyle':'->','color':ink})
b.set_xticks([1,10,20,30,40,52]);b.set_yticks([0,10,20,30,40,51])
for ax in [a,b]:ax.grid(axis='y',color='#e0e9ea')
c.set_xlim(-1,53)
for k,o in enumerate(joint['test']):
    for i,(x,y) in enumerate(zip(o['a'],o['b'])):
        for j,v in enumerate((x,y,x^y)):
            c.add_patch(plt.Rectangle((i-.4,4*k+j-.4),.8,.8,fc=(ink if j<2 else rust) if v else '#e0e9ea',lw=0))
c.set_ylim(7.25,-1.15)
c.set_yticks([0,1,2,4,5,6],['52   A','B','XOR','53   A','B','XOR'])
c.set_xticks([0,10,20,30,35,40,52]);c.set_xlabel('Common suffix length modulo period')
c.text(10,3.14,'Only phase 35 separates the pair',color=rust)
for x,t in [(.035,'Only an unequal choice on every product\nrecovers all eight exchange directions.'),(.33,'All shorter periods admit a legal collision.\nThe 52-phase pulse schedule is sharp.'),(.652,'The same pair agrees at all 52 stops. Extending the\nperiod to 53 makes its sign difference observable.')]:
    fig.text(x,.055,t,size=10.7,color=ink)
p=dest/'residue.svg'
fig.savefig(p,metadata={'Date':None})
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=85)
