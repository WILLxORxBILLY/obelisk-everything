"""Two exact certificates for the six-turn result. Inputs are fully tabulated."""
from fractions import Fraction as Q
from pathlib import Path
import os,json
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'svg.hashsalt':'six-v1'})
D=Path(os.environ['OUT'])
def read(n):return json.loads(Path('evidence',n+'.json').read_text())
m=read('menus');z=read('decomposition')
a,b=[float(10**6*Q(z[k]['gap'])) for k in ('boundary','deadline')]
assert Q(z['boundary']['gap'])+Q(z['deadline']['gap'])==Q(read('penalty')['incremental']['gap'])
ink='#132F46';grey='#425F73';blue='#2155A1';teal='#007970';red='#AB3C22';line='#DCE4EC'
f=plt.figure(figsize=(14,7.1),facecolor='white')
def txt(x,y,s,size=11,col=ink,bold=False):
    f.text(x,y,s,color=col,fontsize=size,weight='bold' if bold else 'normal')
txt(.055,.918,'What it costs to stop at six turns',23,ink,True)
txt(.055,.858,'4,320 equally likely signed inputs    /    24 operations per warm trial    /    All handoff movements included',12,grey)
txt(.055,.762,'A    The cost of losing five starting types',14,ink,True)
txt(.555,.762,'B    Why one starting type fails',14,ink,True)
txt(.055,.71,'Extra turns per million trials above the seven-turn minimum',10.6,grey)
txt(.555,.71,'Which fourth actions still allow a legal finish at frame 9310?',10.6,grey)
ax=f.add_axes([.104,.241,.379,.415])
ax.set(xlim=(-.6,2.6),ylim=(0,1550),yticks=[0,300,600,900,1200,1500],xticks=[0,1,2],xticklabels=['Restrict exits\nto 84 types','Cap turns\nat six','Total\npenalty'])
ax.spines[:].set_visible(False);ax.tick_params(length=0,pad=8,colors=grey);ax.grid(axis='y',color=line);ax.set_axisbelow(True)
for j,h,v,color in [(0,a,0,blue),(1,b,a,teal),(2,a+b,0,ink)]:
    ax.bar(j,h,bottom=v,width=.70,color=color)
    ax.text(j,v+h+42,f'{h:,.3f}',ha='center',color=color,weight='bold',fontsize=12)
    if j!=2:ax.text(j,v+h/2,f'{100*h/(a+b):.2f}%',color='white',ha='center',va='center',weight='bold')
for i,h in [(0,a),(1,a+b)]:ax.plot([i+.35,i+.65],[h,h],ls='--',color=grey,lw=1)
bx=f.add_axes([.661,.241,.286,.415])
bx.set(xlim=(-.5,7.5),ylim=(6.5,-.5),xticks=range(8),xticklabels=[str(1<<j) for j in range(8)],yticks=range(7),yticklabels=[' + '.join(map(str,g)) for g,p in m])
bx.spines[:].set_visible(False);bx.tick_params(length=0,pad=8,colors=grey)
for i,(g,p) in enumerate(m):
    for j,k in enumerate(p):
        fill='#FFEBE6' if i==6 else ('#EDF2F6' if not k else blue if i<3 else teal)
        bx.add_patch(Rectangle((j-.47,i-.46),.94,.92,facecolor=fill))
        if k:bx.text(j,i,'✓',color='white',ha='center',va='center',weight='bold',fontsize=15)
bx.text(3.5,6,'No common action',color=red,ha='center',va='center',weight='bold')
bx.get_yticklabels()[-1].set_color(red)
bx.set_xlabel('Original actor mask',color=grey,labelpad=9)
txt(.055,.075,'71.27% of the cost remains with seven turns available.',11,blue,True)
txt(.555,.075,'Pair 0 + 12 requires actor 128. Pair 12 + 52 requires actor 2.',10.5,teal,True)
txt(.055,.027,'Exact stationary means, rounded for display. Rows in B are sets of support indices. They share the same visible grades at the third movement.',10,grey)
for ext in ['png','svg']:f.savefig(D/('plate.'+ext),dpi=170,metadata={'Date':None} if ext=='svg' else {})
