"""Print-size vector plates. Re-run with Python and matplotlib."""
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from matplotlib.ticker import FixedLocator, ScalarFormatter
from verify import F,gap,min_bits
matplotlib.rcParams.update({'font.family':'DejaVu Sans','font.size':12,'text.color':'#152e38',
    'axes.labelcolor':'#152e38','xtick.color':'#52656a','ytick.color':'#52656a',
    'svg.hashsalt':'apex-intrinsic','svg.fonttype':'path'})
root=Path(__file__).resolve().parent/'plates'
root.mkdir(exist_ok=True)
ink,muted,grid,paper='#152e38','#52656a','#ced8d4','#fafaf6'
a,b,c='#006f69','#ac501c','#6840a1'
def base(n,title,subtitle):
    f=plt.figure(figsize=(14,8),facecolor=paper)
    f.text(.055,.93,'OBELISK    /    INTRINSIC COLLAPSE                                           PLATE  '+n,
           family='DejaVu Sans Mono',weight=600,color=muted,fontsize=11)
    f.text(.055,.84,title,family='DejaVu Serif',fontsize=25)
    f.text(.055,.785,subtitle,fontsize=13)
    return f
def save(f,name):
    f.add_artist(Line2D([.055,.948],[.123,.123],color=grid))
    f.savefig(root/(name+'.svg'),metadata={'Date':None})
    svg=root/(name+'.svg')
    svg.write_text('\n'.join(s.rstrip() for s in svg.read_text().splitlines())+'\n')
    f.savefig(root/(name+'.png'),dpi=155)
    plt.close(f)
def cost(D,K):
    return min_bits(gap(F(1,2**D),F(1,2**K)))
f=base('01','Changing the parameter versus changing the path',
       'Minimum fractional bits for one calibrated radial reading. Each error interval includes its endpoints.')
x=list(range(9))
v=[cost(i+2,i+2) for i in x]
r=[cost(2*2**i,2*2**i) for i in x]
flat=[cost(i+2,2*2**i) for i in x]
for j in range(2):
    ax=f.add_axes([.08+j*.46,.26,.385,.4],facecolor=paper)
    ax.set_title(['A    Equal parameter labels','B    Equal geometric depths'][j],loc='left',fontsize=15,pad=15)
    ax.set_yscale('log',base=2)
    ax.set_ylim(1.8,2600)
    ax.set_xlim(-.1,8.75)
    ax.yaxis.set_major_locator(FixedLocator([2,8,32,128,512,2048]))
    ax.yaxis.set_major_formatter(ScalarFormatter())
    ax.set_xticks(x)
    ax.grid(axis='y',color=grid,lw=.9)
    ax.tick_params(length=0,pad=6)
    for side in ax.spines.values(): side.set_visible(False)
    for vv,col,fmt,name,ms,lw in [(v,a,'o-','Finite order',6,2.7),(r if not j else v,b,'s--','Retimed',8,1.9),(flat,c,'^:','Flat in depth',5,2)]:
        ax.plot(x,vv,fmt,c=col,markersize=ms,markerfacecolor='none' if col==b else col,lw=lw,label=name)
        if not (j and col==b):
            ax.text(8.15,vv[-1],str(vv[-1]),va='center',fontsize=11,color=col,weight='bold')
    ax.set_xlabel([r'Level $h$     ·     $|t| = 2^{-h/2}$',r'Level $h$     ·     $d = 2^{-2-h}$'][j],labelpad=8)
    if not j: ax.set_ylabel('Bits  ·  log scale',labelpad=5)
    else: ax.legend(frameon=False,ncol=3,fontsize=10,loc='upper left',handlelength=2,columnspacing=1.2,borderpad=0)
f.text(.055,.066,'Circles and hollow squares coincide at every fixed depth. The triangular marks show a genuinely smaller radial gap.',fontsize=12)
save(f,'precision')
f=base('02','A lost junction costs one additional state here',
       'Same four directions, same two native membership tests. The counted population has one row for each pair of replies.')
ax=f.add_axes([.05,.17,.90,.54]); ax.axis('off'); ax.set_xlim(0,100);ax.set_ylim(-.5,40)
def tag(x,y,s,**kw): ax.text(x,y,s,va='center',ha=kw.pop('ha','center'),**kw)
def segment(x,y,X,Y,color=grid,lw=1.5): ax.plot([x,X],[y,Y],color=color,lw=lw,zorder=0)
for x0,title in [(6,'Shape'),(22,'Arms'),(35,'u v'),(53,'u ⊕ v'),(72,'Repaired'),(92,'Shared q?')]:
    tag(x0,38,title,fontsize=12,color=muted,weight=600)
for j,y in enumerate([32,23,14,5]):
    col=a if j==3 else b
    data=[('ps   sr','00'),('ps   sq','01'),('qs   sr','10'),('pq   qr','11')][j]
    pts=[(3.5,y-1.3),(6,y+2),(8.5,y-1.3),(6,y-2)]
    for k,l in [(0,1),(1,2),((1,3) if j==3 else (0,2))]: segment(*pts[k],*pts[l],col,2)
    for xy in pts[:4 if j==3 else 3]:ax.plot(*xy,'o',color=col,ms=6)
    tag(22,y,data[0],family='DejaVu Sans Mono',fontsize=13)
    tag(35,y,data[1],family='DejaVu Sans Mono',fontsize=13)
    segment(38,y,50,27 if j in [0,3] else 10,col,1.8)
def box(x,y,s,color):
    tag(x,y,s,color=color,weight=600,bbox={'boxstyle':'round,pad=.45','facecolor':paper,'edgecolor':color,'linewidth':1.3})
box(53,27,'00, 11',ink);box(53,10,'01, 10',b)
for i,(y,s,col) in enumerate([(32,'00',b),(22,'11',a),(10,'01, 10',b)]):
    segment(56,27 if i<2 else 10,69,y,col,1.9)
    segment(75,y,88,y,col,1.9)
    box(72,y,s,col); tag(92,y,'Yes' if i==1 else 'No',color=col,weight=600)
tag(53,1,'2 cells',color=muted);tag(72,1,'3 cells',color=muted)
f.text(.055,.067,'Only the agreement cell splits. Defect rank 1    ·    unresolved variance ½    ·    total extra swept area π across three tests.',fontsize=12)
save(f,'junction')
