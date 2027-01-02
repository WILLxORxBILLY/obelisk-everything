"""Offline atlas and plate bound to checked data."""
import json,sys
from pathlib import Path
import numpy as np
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
dest=Path(sys.argv[1])
dest.mkdir(exist_ok=True,parents=True)
raw=Path('report.json').read_text()
data=json.loads(raw)
(dest/'atlas.html').write_text(Path('atlas.in').read_text().replace('REPORT_DATA',raw.strip()))
mpl.rcParams.update({'svg.hashsalt':'n3-audit','font.family':'DejaVu Sans','font.size':10,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,red,purple='#183c53','#00796f','#bc4623','#7656a4'
fig,(a,b,c)=plt.subplots(1,3,figsize=(14.4,5.3))
fig.subplots_adjust(left=.054,right=.982,top=.74,bottom=.22,wspace=.25)
fig.text(.025,.91,'Which distinctions survive?',size=22,weight='bold')
fig.text(.025,.84,'A deferred question fixes the record price.  Even batch tags still hide the cut.  A weighted occupation measurement separates the candidate states.',size=11,color='#415f71')
for t,txt in zip((a,b,c),('A    Record size in bits','B    Gap-normalized score deficit','C    Occupation variance')):
    t.set_title(txt,loc='left',pad=11,size=12,weight='bold')
    t.grid(axis='y',color='#dae5e8')
for k,col in [(3,teal),(2,red),(1,purple)]:
    a.plot(range(2,19,2),np.log2(data['prices'][0][k][2::2]),'o-',color=col,ms=4,label=f'{k} wire'+('s' if k>1 else ''))
a.set_xticks([2,6,10,14,18]);a.set_xlabel('Accepted hits')
a.legend(frameon=False,loc='upper left')
for n,col in zip([8,12,16],[red,purple,teal]):
    x,y=np.array(data['ratio'][str(n)]).T
    b.plot(x,y,'o-',lw=1,ms=3,color=col,label=f'n = {n}')
x=np.arange(.025,.35,.001)
j=np.arange(1,161,2)
w=np.exp(-np.pi**2*x[:,None]*j)
b.plot(x,2*np.sum(j*w/(1+w),axis=1),'--',color=ink,label='Limit')
b.set_ylim(0,2.1);b.set_xlim(.03,.35);b.set_xlabel('Half-depth  m / n²');b.legend(frameon=False)
X=np.array([r[:3] for r in data['cuts']])
for i,col,label in [(2,red,'Opposite cut'),(1,teal,'First cut')]:
    c.plot(X[:,0],X[:,i],'o-',color=col,label=label,ms=4)
c.set_xscale('log',base=2)
c.set_xticks([8,32,128,512,1024],labels=['8','32','128','512','1024'])
c.set_xlabel('Addresses  n');c.legend(frameon=False,loc='upper left')
fig.text(.023,.045,'A    Exact log₂ price at the alternating J8 root.',size=10)
fig.text(.36,.045,'B    Hit-only calibration and the limiting series.',size=10)
fig.text(.696,.045,'C    Same named detector, two open paths.',size=10)
fig.savefig(dest/'closure.svg',metadata={'Date':None})
p=dest/'closure.svg'
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=115)
