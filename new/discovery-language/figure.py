from pathlib import Path
import json, numpy as np, matplotlib.pyplot as plt
def read(f):return json.loads(Path(f+'.json').read_text())
data=read('bill');s=data['summary'];q=read('futures/quotient')
sets=read('audit/checked')['sets']
N='#183247';G='#007979';O='#bf571c';D='#50677b'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':N,'axes.labelcolor':N,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,'axes.spines.bottom':False,
'xtick.color':D,'ytick.color':D,'svg.fonttype':'none','svg.hashsalt':'Discovery'})
fig,axes=plt.subplots(2,2,figsize=(14,10),facecolor='#f5f8fa')
fig.subplots_adjust(left=.092,right=.953,bottom=.116,top=.805,wspace=.29,hspace=.59)
fig.text(.05,.944,'OBELISK     /     DISCOVERY LANGUAGE                                       BLUEPRINT 25     •     231 LIVE KEYS',color=G,weight='bold')
fig.text(.05,.883,'What must a discovery process remember?',weight='bold',size=24)
fig.text(.05,.848,'The answer changes with the future questions we require it to preserve.',size=13)
def title(a,h):
    a.set_title(h,loc='left',pad=11,weight='bold',fontsize=12)
    a.grid(axis='y',color='#e6ecf0');a.set_axisbelow(True);a.tick_params(length=0,pad=6)
a,b,c,d=axes.flat
title(a,'01    Full adder   /   Two optimal resource counts')
x=np.linspace(0,2,100)
for (i,j),color in zip(read('boundary/boundary')['hits'],[O,G]):
    a.plot(x,i*x+j,lw=2.5,label=f'{i} other, {j} change',color=color)
a.scatter([1],[4],s=60,color=N,zorder=5)
a.axvline(1,color=N,ls=':',lw=1)
a.legend(frameon=False,loc='upper left')
a.set_xlabel('Price of other relative to change');a.set_ylabel('Total price in change units')
title(b,'02    Same proposed actions   /   Different state counts')
Y=[q['countedSuccessors'],q['pricedOnSameActions'],q['semanticSuccessors']]
b.bar(['Both counts','Free XOR','Recovery only'],Y,width=.58,color=[N,G,O]);b.set_ylim(0,120)
for i,v in enumerate(Y):b.text(i,v+3,str(v),ha='center',weight='bold',size=13)
b.set_ylabel('Distinct successor records')
title(c,'03    Controller   /   Proper support sequences')
for i,(name,col,label) in enumerate([('old',D,'Previous condition'),('count',G,'Exact path rule')]):
    vals=[j[name] for j in sets]
    for x,v in enumerate(vals):
        pos=x+.24*(i-.5)
        c.plot([pos,pos],[.9,v],color=col,lw=3)
        c.scatter([pos],[v],s=70,color=col,label=label if x==0 else None)
        c.text(pos,v*1.65,f'{v:,}',ha='center',weight='bold')
c.set_yscale('log');c.set_xlim(-.49,1.49);c.set_ylim(.8,28000)
c.set_xticks([0,1],['First answer','Second answer']);c.legend(frameon=False,loc='upper left')
c.set_ylabel('Sequences  ·  log scale')
title(d,'04    Concrete circuit   /   Measured deployment cost')
old,new=s['ns'];calls=s['calls']['deployment']
if calls:
    x=np.linspace(0,1.7*calls/1e6,100)
    d.plot(x,x*old/1000,color=D,lw=2.4,label='Ready 16-product pair')
    d.plot(x,s['charges']['deployment']+x*new/1000,color=G,lw=2.4,label='Discovery + 4 products')
    d.axvline(calls/1e6,color=O,lw=1.2,ls='--')
    d.scatter([calls/1e6],[calls*old/1e9],color=O,zorder=5)
    d.text(calls/1e6+6,.045,f'{calls/1e6:,.0f} M calls',color=O,weight='bold')
    d.legend(loc='upper left',frameon=False);d.set_xlim(left=0);d.set_ylim(bottom=0)
d.set_xlabel('Live pair evaluations  ·  millions');d.set_ylabel('Elapsed time (s)')
fig.text(.05,.03,'All 128 presentations give the same support sets. Timing uses one externally selected representative, with dependencies prepared. See bill.json for samples.',size=10,color=D)
fig.savefig('language.png',dpi=175);fig.savefig('language.svg',metadata={'Date':None})
