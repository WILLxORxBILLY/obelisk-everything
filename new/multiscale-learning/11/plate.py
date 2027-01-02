"""Print and interactive atlas generated from matrix readback."""
from pathlib import Path
import os,json,base64
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
get=lambda n:json.loads(Path(n+'.json').read_text())
import csv
navy,teal,red,ochre,gray,paper='#173546','#007c70','#be482e','#af6b0c','#546675','#faf9f4'
plt.rcParams.update({'text.color':navy,'axes.labelcolor':gray,'xtick.color':gray,'ytick.color':gray,'font.size':10,'font.family':'DejaVu Sans','axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#cad2d6','pdf.fonttype':42})
fig,axes=plt.subplots(2,2,figsize=(13,9),facecolor=paper)
fig.subplots_adjust(left=.088,right=.957,top=.786,bottom=.132,hspace=.72,wspace=.34)
def title(a,t):
    a.set_facecolor(paper)
    a.set_title(t,loc='left',pad=13,fontweight='bold',fontsize=12.8)
    a.grid(axis='y',color='#e2e5e4');a.set_axisbelow(True)
from audit import track,ref
with open('recovered.csv') as f:pins=[list(map(int,r)) for r in list(csv.reader(f))[1:]]
machine=get('machine');sw=get('sweep');cur=np.array(get('curves'))
with open('pair-readback.csv') as f:local=[[list(map(int,v.split())),list(map(int,c.split())),int(t)] for _,v,c,t in list(csv.reader(f))[1:]]
data=dict(local=local,encode=machine['encode'],decode=machine['decode'],pins=pins,swing=(90*cur[::36,3]/cur[-1,3]).round(4).tolist())
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
fig.text(.065,.94,'OBELISK     /     MULTISCALE GEOMETRY AND LEARNING                                          XI    •    PHYSICAL CONTACTS',size=11,color=teal,weight='bold')
fig.text(.065,.88,'One contact geometry for every grade triple',size=25,family='DejaVu Serif')
a,b,c,d=axes.flat
title(a,'01    Borrowing    /    Return of an unknown bit')
q,h=track([65,2,1],pins)
for i,label,color,y in [(16,'Borrowed C₀',ochre,2),(8,'Target B₀',teal,1),(10,'Target B₂',navy,0)]:
    s=(np.cumsum([int(i==16)]+[i in hs for hs in h[:18]])%2)
    a.step(range(19),s*.60+y,where='post',color=color,lw=2.5)
    a.scatter(range(19),s*.60+y,s=12,color=color)
for v in [8,17]:a.axvspan(v,v+1,alpha=.10,color=red)
a.set(xlim=(-.3,18.3),xticks=[0,1,4,8,9,10,13,17,18],yticks=[.3,1.3,2.3],yticklabels=['B₂','B₀','C₀'],ylim=(-.2,2.9),xlabel='Completed strokes   /   seed (65, 2, 1)')
title(b,'02    Crank clearance and engagement')
b.axvspan(-45,45,color=teal,alpha=.10)
b.plot(cur[:,0],np.maximum(cur[:,1]-.8,0),lw=2.6,c=teal,label='Both stops open')
b.plot(cur[:,0],cur[:,0]*0,lw=2,c=navy,label='Any stop closed')
b.axhline(5.5,ls='--',color=red,label='Full overlap')
b.set(xlim=(-180,180),xticks=range(-180,181,90),ylim=(-.4,10.6),ylabel='Crank lift (mm)',xlabel='Crank angle (degrees)')
b.legend(ncol=2,loc='upper center',frameon=False,fontsize=9)
title(c,'03    What the internal record loses')
vals=np.array(get('audit')['internal_fibers'])
c.bar(np.arange(8),vals/1e6,color=[red]+[teal]*7,width=.68)
c.axhline(2**21/1e6,ls='--',color=navy)
c.set(ylim=(2.04,2.19),xticks=range(8),xticklabels=[f'{i:03b}' for i in range(8)],xlabel='Internal comparisons AB, AC, BC',ylabel='Compatible starts (millions)')
c.text(.55,2.161,'Silent fiber exceeds 21 bits',color=red,fontsize=10)
c.text(7.43,2.104,'2²¹',ha='right',color=navy)
title(d,'04    Borrowing    /    Grade and mark return')
hist=list(sw.values())[-1]
x=np.arange(4);groups=[1,2,8,16];bottom=0
for mult,label,color in [(1,'Same lap',teal),(2,'Marks take twice as long',ochre)]:
    y=np.array([sum(n for a1,b1,n,_ in hist if a1==p and b1==a1*mult) for p in groups])/1e6
    d.bar(x,y,bottom=bottom,width=.58,label=label,color=color)
    bottom=bottom+y
d.legend(loc='upper left',fontsize=9,frameon=False)
d.set(xticks=x,xticklabels=groups,ylim=(0,9),xlabel='Grade period (laps)',ylabel='Starting triples (millions)')
fig.text(.065,.043,'A, C, D    Exact discrete contact model.      B    Nominal geometry from DXF.      Enumeration covers 16,777,216 triples. No bench data.',color=gray,size=10)
fig.savefig('Plate.pdf')
fig.savefig('Plate.png',dpi=180)
