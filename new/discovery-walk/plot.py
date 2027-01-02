"""Replay chart with signed grades at every slot. No interpolated measurements."""
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
import os,json
from pathlib import Path
D=Path(os.environ['OUT'])
P=json.load(open('deployment/plans.json'))
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'move-signed','font.size':10})
ink='#102C44';gray='#49637B';teal='#007766';blue='#275CAF';rust='#B84421';line='#D8E4E9'
fig=plt.figure(figsize=(13,9))
def text(x,y,s,n=11,c=ink,w='normal'):fig.text(x,y,s,fontsize=n,color=c,weight=w)
text(.052,.928,'Moving ten readers together',23,ink,'bold')
text(.052,.88,'Exact identification of 4,320 signed states    /    Fixed observations    /    Eight native actors',12,gray)
text(.052,.8,'Minimum readings at each turn budget',14,ink,'bold')
text(.587,.8,'Turns needed for 38 readings',14,ink,'bold')
a=fig.add_axes([.089,.55,.417,.19])
b=fig.add_axes([.71,.55,.248,.19])
for ax in [a,b]:
    ax.spines[:].set_visible(False);ax.tick_params(length=0,pad=5,colors=gray);ax.set_axisbelow(True)
a.grid(axis='y',color=line)
colors=[teal,blue,rust]
for k,(key,col) in enumerate(zip(['open','chart','signed'],colors)):
    points=[p for p in P if p['contract']==key]
    X=[p['turns'] for p in points];Y=[p['reads'] for p in points]
    a.step(X+[19],Y+[Y[-1]],where='post',lw=2.5-k*.3,color=col,linestyle=['-','--',':'][k])
    a.scatter(X,Y,color=col,s=44,zorder=5)
a.set_yticks([38,39,40,42,44,46,48]);a.set_ylim(37.5,49);a.set_xlim(8.7,18.4);a.set_xticks(range(9,19))
a.set_xlabel('Turn budget',color=gray)
a.set_ylabel('Readings',color=gray)
for x,y,s,col in [(9.25,40.65,'Open',teal),(12.15,41.3,'Chart return',blue),(12.1,46.5,'Signed return',rust)]:
    a.text(x,y,s,color=col,weight='bold',fontsize=9)
b.barh([3,2,1,0],[55,12,15,18],height=.56,color=[gray,*colors])
for j,x in enumerate([55,12,15,18]):b.text(x+1,3-j,str(x),va='center',color=ink,weight='bold')
b.set_xlim(0,63);b.set_yticks([3,2,1,0],['Separate starts','Open','Chart return','Signed return'])
b.set_xticks([0,10,20,30,40,50,60]);b.set_xlabel('Turns',color=gray)
text(.052,.416,'One optimal open walk',14,ink,'bold')
text(.315,.416,'38 selected cells   /   12 turns   /   Numbers are grades with reference signs',11,gray)
m=fig.add_axes([.115,.115,.841,.253])
p=P[1];assert p['turns']==12 and p['reads']==38
m.set_xlim(-.5,12.5);m.set_ylim(9.5,-.5)
m.spines[:].set_visible(False)
for i,z in enumerate(p['stops']):
    for j,(v,s) in enumerate(z['frame']):
        take=j in z['read']
        m.add_patch(Rectangle((i-.493,j-.48),.986,.96,color=teal if take else '#EFF4F7',linewidth=0))
        m.text(i,j,('−' if s else '+')+str(v),ha='center',va='center',fontsize=9,color='white' if take else '#667C90',weight='bold' if take else 'normal')
m.set_yticks(range(10),[f'Slot {j}' for j in range(10)])
m.set_xticks(range(13),['Start']+['a'+str(i) for i in p['word']]);m.xaxis.tick_top();m.tick_params(length=0,pad=6,colors=ink)
text(.052,.047,'Read only the green cells. Each column after Start applies actor aⱼ of grade 2ʲ to all ten slots.',11,gray)
for ext in ['svg','png']:fig.savefig(D/f'plate.{ext}',dpi=146,metadata={'Date':None} if ext=='svg' else None)
