import json,math
import matplotlib.pyplot as plt
from matplotlib.patches import Circle,FancyBboxPatch
from schedule import cost,adaptive
from fractions import Fraction as F
p={6:F(1,2),8:F(1,4),14:F(1,4)}
q=adaptive(p)
old=cost(p,p,p)
navy='#102d49';jade='#04786e';coral='#c24a2b';fog='#b3c3d4'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':navy,'axes.labelcolor':navy,
                     'xtick.color':navy,'ytick.color':navy})
fig=plt.figure(figsize=(11,5.9))
fig.text(.045,.92,'Three signs in one parity measurement',fontsize=20,weight='bold')
fig.text(.045,.86,'Two pair exclusions and one triple exclusion leave 63 allowed sign strings out of 128.',fontsize=12)
ax=fig.add_axes([.04,.2,.38,.57])
ax.set_aspect('equal');ax.set_xlim(-1.8,1.8);ax.set_ylim(-1.5,1.8);ax.axis('off')
def at(i,r):
    u=math.pi/2+i*2*math.pi/3
    return (r*math.cos(u),r*math.sin(u))
for i in range(3):
    x,y=at(i,.78);a,b=at(i+1,.78)
    for t in [-.032,.032]:
        dx,dy=t*(b-y),t*(x-a)
        ax.plot([x+dx,a+dx],[y+dy,b+dy],color=coral,lw=2.7,zorder=1)
    s,d=at(i,1.49)
    ax.plot([x,s],[y,d],color=fog,lw=6,zorder=1)
    for u,v,name,color in [(x,y,['a','c','e'][i],coral),(s,d,['a′','c′','e′'][i],jade)]:
        ax.add_patch(Circle((u,v),.20,color=color,zorder=3))
        ax.text(u,v,name,ha='center',va='center',fontsize=13,color='white',weight='bold',zorder=4)
ax.text(0,-.03,'⊕',ha='center',va='center',fontsize=19)
ax.text(0,-1.32,'Six reads give a ⊕ c ⊕ e',fontsize=12,weight='bold',ha='center')
fig.text(.045,.155,'Each circle holds four Majorana endpoints.',fontsize=10)
fig.text(.045,.11,'Each orange line uses one endpoint at each end.',fontsize=10)
fig.text(.045,.065,'The three green ports remain available.',fontsize=10,color=jade)
ax=fig.add_axes([.50,.276,.465,.454])
xs=sorted(set(q)|set(old))
ax.bar([x-.37 for x in xs],[100*old[x] for x in xs],width=.72,color=fog,label='Three pairs')
ax.bar([x+.37 for x in xs],[100*q[x] for x in xs],width=.72,color=jade,label='Triangle decoder')
ax.set_xticks(xs);ax.set_ylim(0,41);ax.set_yticks(range(0,41,10));ax.set_xlabel('Raw contacts');ax.set_ylabel('Probability (%)')
ax.legend(loc='upper right',frameon=False,fontsize=10)
ax.spines[['top','right','left']].set_visible(False)
ax.grid(axis='y',color='#e3e9ef',lw=.8);ax.set_axisbelow(True)
ax.set_title('Exact cost distribution',weight='bold',fontsize=13,loc='left',pad=10)
fig.text(.50,.127,'Worst case     42  →  38',fontsize=14,weight='bold',color=jade)
fig.text(.50,.073,'Mean              25.5  →  24.625',fontsize=13)
fig.savefig('triangle.png',dpi=155)
