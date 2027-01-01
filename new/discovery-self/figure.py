"""Render the transport witness and two separately priced interfaces."""
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
from pathlib import Path
from transport import swap
import json
mpl.rcParams.update({'svg.hashsalt':'transport','svg.fonttype':'path','font.family':'DejaVu Sans'})
def read(n):return json.loads(Path(n+'.json').read_text())
cases=dict(read('generated/transport')['cases'])[5]
w=next(w for w,b in cases if b)
ink='#122A42';muted='#405974';teal='#007769';red='#C34D19';blue='#335EB5';faint='#C3D2DC'
fig=plt.figure(figsize=(15,8.5),facecolor='#F8FAFC')
def label(x,y,t,size=11,col=ink,bold=False,**kw):
    fig.text(x,y,t,color=col,fontsize=size,weight='bold' if bold else 'normal',**kw)
def line(x,y,w,h,color=faint):
    fig.add_artist(Rectangle((x,y),w,h,transform=fig.transFigure,color=color,lw=0,zorder=-1))
label(.044,.933,'OBELISK     /     TRANSPORT OF TWO OCCUPIED POINTS',11,teal,True)
label(.044,.871,'One closed walk exchanges the two points',26,ink,True)
label(.044,.823,'The occupied pair returns to A and C. Following each point separately reveals the terminal sign.',14,muted)
label(.955,.934,'01    /    RANK 4',10,muted,True,ha='right')
p=(0,2)
for n,k in enumerate([-1]+w):
    left=.04+n*.092
    if k not in (-1,4):p=swap(k,4,p)
    if k==4:line(left+.002,.555,.086,.226,'#DFEBF3')
    a=fig.add_axes([left,.601,.09,.147])
    a.set(xlim=(-1.56,1.56),ylim=(-1.56,1.56),aspect='equal')
    a.axis('off')
    for j,(x,y) in enumerate([(-.86,.86),(.86,.86),(-.86,-.86),(.86,-.86),(0,0)]):
        a.plot([0,x],[0,y],color=faint,lw=2,zorder=0)
        a.scatter(x,y,s=248 if j in p else 103,c=[(teal,red)[p.index(j)] if j in p else '#DEE6EB'],
                   edgecolors='white',linewidths=1.3,zorder=2)
        if j<4:a.text(x*1.48,y*1.48,'ABCD'[j],ha='center',va='center',color=muted,fontsize=9)
    label(left+.045,.567,('Start' if n==0 else f'{n}   '+('ABCD'[k] if k<4 else 'E · hold')),10,ink,True,ha='center')
assert p==(2,0)
odd=sum(b for _,b in cases)
label(.044,.508,f'Across {len(cases)} shortest returns from A,C',12,ink,True)
label(.315,.508,f'{len(cases)-odd} preserve point order',12,teal,True)
label(.497,.508,f'{odd} exchange it',12,red,True)
label(.955,.508,'Each square represents one return',9,muted,ha='right')
for i,(_,b) in enumerate(cases):line(.045+i*.02076,.47,.0188,.022,red if b else teal)
line(.045,.431,.91,.0017)
label(.044,.375,'A   /   Product gates per orientation update',14,ink,True)
label(.044,.333,'Uniform circuit with four leaf bits and a move code',10,muted)
for n,(title,key) in enumerate([('Active moves','move'),('With E hold','pause')]):
    v=read('update/'+key)
    y=.235-n*.108
    label(.044,y+.019,title,11,ink,True)
    for t,l,c in [(0,v['minimum'],teal),(1,len(v['plain']['products']),muted)]:
        line(.158,y+.037*t,.112*l,.029,c)
        label(.162+.112*l,y+.005+.037*t,str(l),10,c,True)
    label(.414,y+.019,f"{len(v['one'])} / 512",10,ink,True)
label(.044,.077,'Standard order',10,muted,True)
label(.167,.077,'Best encoding',10,teal,True)
label(.414,.077,'One-gate cases',9,muted)
line(.522,.072,.0008,.325)
label(.55,.375,'B   /   Reversible display at rank two',14,ink,True)
label(.55,.333,'Minimum states for a literal bit vs. a reusable two-sample display',10,muted)
a=fig.add_axes([.596,.118,.315,.18],facecolor='none')
_,T,y,z=zip(*[r for r in read('finite/sizes') if r[0]==4])
a.set_yscale('log',base=2)
a.set(xlim=(1,12.3),ylim=(.7,9500),xticks=[1,3,6,9,12])
a.set_yticks([1,8,64,512,4096],['1','8','64','512','4096'])
a.tick_params(length=0,labelcolor=muted,pad=6,labelsize=9)
a.grid(axis='y',color=faint,lw=.65)
for s in a.spines.values():s.set_visible(False)
a.plot(T,z,'--',color=teal,lw=2)
a.plot(T,y,'o-',color=blue,ms=4,lw=2)
a.text(12.35,y[-1],'5,632',va='center',color=blue,weight='bold')
a.text(12.35,8,'8',va='center',color=teal,weight='bold')
label(.59,.051,'Literal bit',10,blue,True)
label(.682,.051,'Two samples',10,teal,True)
label(.94,.051,'Horizon (steps)',10,muted,ha='right')
fig.savefig('self.png',dpi=160)
fig.savefig('self.svg',metadata={'Date':None})
