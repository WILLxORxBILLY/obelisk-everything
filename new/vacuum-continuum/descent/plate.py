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
mpl.rcParams.update({'svg.hashsalt':'n3-descent','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,red,purple='#183c53','#00796f','#bc4623','#7656a4'
fig,(a,b,c)=plt.subplots(1,3,figsize=(14.8,5.6))
fig.subplots_adjust(left=.057,right=.982,top=.74,bottom=.22,wspace=.27)
fig.text(.024,.91,'When a charge reading remembers order',size=23,weight='bold')
fig.text(.024,.84,'J8  /  The state count can fall by a factor of sixteen while all 512 word actions remain distinct.  Timing decides whether the past survives.',size=11.5,color='#415f71')
for t,txt in zip((a,b,c),('A    Compression and left reuse','B    Hidden directed faults','C    Time mixing at four hits')):
    t.set_title(txt,loc='left',pad=11,size=12,weight='bold')
    t.grid(axis='y',color='#dae5e8')
x=np.arange(5)
a.set_yscale('log',base=2)
a.plot(x,[512]*5,'--',color=ink,label='Word actions')
a.plot(x,[r['states'] for r in data['models']],'o-',color=teal,label='States')
a.plot(x,[r['left'] for r in data['models']],'s-',color=red,label='Left grades')
a.set_yticks([16,32,64,128,256,512],labels=[16,32,64,128,256,512])
a.set_ylim(12,720);a.set_xticks(x);a.set_xlabel('Hidden grade dimensions')
a.legend(frameon=False,loc='lower left',fontsize=9)
x=np.arange(1,9)
y=1793-np.array(data['ranks'])
b.plot(x,y,'o-',color=purple)
b.set_yscale('symlog',linthresh=1)
b.set_ylim(-.15,4000)
b.set_yticks([0,1,10,100,1000],labels=['0','1','10','100','1,000'])
b.annotate('15 remain',(7,15),xytext=(4.2,4),arrowprops={'arrowstyle':'->','color':ink})
b.set_xticks(x);b.set_xlabel('Maximum half length')
for i,(g,k,v) in enumerate(data['distribution']):
    c.bar(i,v,width=.73,color=['#7c929f',red,purple,teal][g])
    c.text(i,v+3,str(v),ha='center',size=9)
c.set_xticks(np.arange(8),labels=[r[1] for r in data['distribution']])
c.set_ylim(0,193);c.set_xlabel('Distinct answer rows out of 109')
fig.text(.024,.044,'A    Only 16 grades can prepend at minimum size.',size=10)
fig.text(.36,.044,'B    Independent errors modulo bit relabeling.',size=10)
fig.text(.683,.044,'C    Counts of all 512 three-by-three mixers.',size=10)
fig.savefig(dest/'descent.svg',metadata={'Date':None})
p=dest/'descent.svg'
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=115)
