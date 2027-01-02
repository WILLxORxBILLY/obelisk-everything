from group import *
from nine import short
import json
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'svg.hashsalt':'nine','font.size':11,'font.family':'DejaVu Sans','text.color':'#173340',
    'axes.labelcolor':'#173340','xtick.color':'#173340','ytick.color':'#173340','svg.fonttype':'path'})
out=Path(sys.argv[1])
ink='#173340';green='#03756d';rust='#ad4825';pale='#e6eeed';blue='#345987'
fig=plt.figure(figsize=(13,8.4),facecolor='white')
def title(x,y,t):fig.text(x,y,t,weight='bold',fontsize=14)
fig.text(.055,.938,'Nine commands, 120 independent signs',fontsize=25,fontfamily='DejaVu Serif')
fig.text(.055,.897,'The grade-4 seed restores all sharp labels. One persistent flag protects the six level-one stabilizer checks.',fontsize=12)
title(.055,.827,'A    Which addresses acquire a minus sign?')
ax=fig.add_axes([.055,.637,.89,.17]);ax.set_xlim(-33,122);ax.set_ylim(-.65,3.6);ax.axis('off')
def depth(x):
    y,v=path(short,x,6)
    return 1+joint(x)*(1+joint(y)*(1+B(6,v)))
for j,s in enumerate(['Charged','First hit','Second hit','Probe hit']):
    n=sum(depth(x)>j for x in A)
    ax.text(-33,3-j,s,va='center')
    ax.text(-6,3-j,str(n),ha='right',va='center',weight='bold')
    for i,x in enumerate(A):
        ax.add_patch(Rectangle((i,3-j-.30),.76,.60,fc=(rust if j==3 else green) if depth(x)>j else pale,ec='none'))
fig.text(.243,.622,'One column per charged grade, ordered by integer mask. The two joint tests leave 3, 4, 5 and 16.',fontsize=10)
title(.055,.538,'B    Positive program length')
ax=fig.add_axes([.10,.183,.355,.30])
C=Counter(map(len,json.loads((out/'nine.json').read_text()).values()))
for n,t in sorted(C.items()):
    ax.bar(n,t,width=6,color=green if n>80 else rust)
    ax.text(n,t+.9,str(t),ha='center',fontsize=10)
ax.set_xticks(sorted(C));ax.set_xlabel('Issued commands per single-address sign');ax.set_ylabel('Number of addresses')
ax.set_ylim(0,39);ax.set_yticks(range(0,40,10));ax.spines[['right','top']].set_visible(False)
ax.grid(axis='y',color=pale);ax.set_axisbelow(True)
title(.54,.538,'C    Correction after a flag')
ax=fig.add_axes([.577,.167,.215,.332])
d={(i,j):v for i,j,v in json.loads((out/'flag.json').read_text())}
for i,j in product(range(8),repeat=2):
    v=d.get((i,j),-1)
    ax.add_patch(Rectangle((i-.47,j-.47),.94,.94,ec='none',fc={-1:'#f1f3f4',0:'#c6e4dc',1:rust,2:blue}[v]))
    if v>=0:ax.text(i,j,'·XZ'[v],ha='center',va='center',color='white' if v else ink,weight='bold')
ax.set_xlim(-.5,7.5);ax.set_ylim(7.5,-.5);ax.set_xticks(range(8));ax.set_yticks(range(8))
ax.set_xlabel('X error syndrome');ax.set_ylabel('Z error syndrome');ax.spines[:].set_visible(False)
for j,(t,c) in enumerate([('·   Standard repair',ink),('X   Add logical X',rust),('Z   Add logical Z',blue),('Blank   Unreachable','#566774')]):
    fig.text(.81,.447-.048*j,t,color=c,fontsize=10.5)
fig.text(.81,.177,'39 flagged pairs\n18 require a change',fontsize=10.5)
fig.text(.055,.052,'Exact enumeration   /   Chronological helper 2, 32, K, 64, 16   /   Six serial checks, one shared flag and a clean retry on alarm',color=green,fontsize=10)
fig.savefig(out/'nine.svg',metadata={'Date':None})
fig.savefig(out/'nine.png',dpi=190)
