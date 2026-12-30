"""Deterministic vector, print, and web versions of the five plates."""
import csv
import json
from fractions import Fraction as F
from pathlib import Path
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np

out=Path("atlas")
paper="#fcfaf5"
ink="#182e43"
teal="#006d67"
rust="#b84625"
shade="#dae5e9"
dim="#496076"
plum="#684893"
mono="DejaVu Sans Mono"
mpl.rcParams.update({'figure.facecolor':paper,'axes.facecolor':paper,'text.color':ink,
    'axes.labelcolor':ink,'xtick.color':dim,'ytick.color':dim,'axes.edgecolor':shade,
    'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return3','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  03',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   05',ha='right',family=mono,color=dim,fontsize=11)
    f.text(.055,.838,title,fontsize=26,weight='bold')
    f.text(.056,.783,subtitle,fontsize=13,color=dim)
    return f

def footer(f,s):
    f.add_artist(plt.Line2D([.056,.944],[.099,.099],color=shade,transform=f.transFigure))
    f.text(.056,.046,s,fontsize=11,color=dim)
    return f

def field(f,x,title,width=.39,h=.43,y=.214):
    ax=f.add_axes([x,y,width,h])
    ax.set_title(title,loc='left',pad=18,size=14,color=ink,weight='bold')
    ax.grid(axis='y',lw=.8,color=shade)
    ax.tick_params(length=0,pad=6)
    return ax
from matplotlib.colors import LinearSegmentedColormap
from panels import forecast
def tick(f,x,y,title,sub,c):
    f.text(x,y,title,weight='bold',color=c,fontsize=15)
    f.text(x,y-.04,sub,fontsize=11,color=dim)
def graph():
    f=plate(1,'The command can arrive before the turn',
      'One matched visitor. A call advances the private state by one place. A held state keeps both its sign and phase.')
    ax=f.add_axes([.04,.18,.55,.53]); ax.axis('off')
    ax.set(xlim=(0,1),ylim=(-.15,4.5))
    for x in (0,1,2,3):
        a=3.5-x
        for dest,c,curve in [(x,dim,0),((x+1)%4,teal if x%2 else rust,.32 if x==3 else 0)]:
            ax.annotate('',xy=(.762,3.5-dest),xytext=(.24,a),
                arrowprops=dict(arrowstyle='-|>',connectionstyle=f'arc3,rad={curve}',color=c,lw=2,mutation_scale=15))
        for left in [.05,.77]:
            ax.add_patch(FancyBboxPatch((left,a-.27),.18,.54,boxstyle='round,pad=0.01',fc='#deeee7' if x<2 else '#ebe5f4',ec='none'))
            ax.text(left+.09,a,f'x{x}   {x//2} {x%2}',ha='center',va='center',family=mono,weight='bold')
    for left,s in [(.14,'Now  K J'),(.86,'Next  K J')]:ax.text(left,4.21,s,ha='center',weight='bold')
    for x,s,c in [(.08,'Hold',dim),(.36,'Call · same K',rust),(.73,'Call · flip K',teal)]:
        ax.text(x,-.125,s,color=c,weight='bold',ha='center')
    tick(f,.625,.683,'Read before acting','K is the sign bit. J is private phase.',ink)
    tick(f,.625,.55,'Call on disagreement','C = K ⊕ visitor.   Actual move = C · J.',rust)
    tick(f,.625,.417,'Retain one running bit','XOR each actual move into a clean receipt.',teal)
    tick(f,.625,.284,'Recover the initial sign','XOR the current K and the receipt.',plum)
    return footer(f,'Visitor 1 sends both x1 and x2 to x2. The call alone permutes the states. The visitor-controlled map merges them.')
def post():
    f=plate(2,'Later evidence changes the earlier estimate',
      'Delayed actuator   /   UV starts at 10   /   P(K = 1) starts at 3/4   /   J starts at 0   /   call probability 1/4.')
    d=forecast('delayed',F(1,4),2,0)
    ax=field(f,.085,'Probability that the sign bit is one',.36)
    for s,c,m,l in [('f',teal,'o','Forecast'),('s',plum,'s','Given final K = 1')]:
        ax.plot(range(7),[float(sum(z[2:])) for z in d[s]],marker=m,c=c,lw=2,label=l)
    ax.plot(range(7),[int(i>=2) for i in range(7)],'--',lw=1.7,c=rust,label='Force calls 1 and 2 from x0, then hold',drawstyle='steps-post')
    ax.set(xlabel='Completed attempts',ylim=(-.06,1.08))
    ax.legend(loc='lower right',fontsize=9,framealpha=.95)
    ax=field(f,.55,'Posterior on the full actuator',.38)
    ax.grid(False)
    Z=np.array(d['s'],float).T
    ax.imshow(Z,cmap=LinearSegmentedColormap.from_list('grad',[paper,plum]),vmin=0,vmax=.8,aspect='auto')
    ax.set(yticks=range(4),yticklabels=['x0','x1','x2','x3'],xlabel='Completed attempts')
    for (i,j),v in np.ndenumerate(Z):
        ax.text(j,i,f'{v:.2f}',ha='center',va='center',fontsize=10,color='white' if v>.43 else ink)
    return footer(f,'The intervention fixes the start and the controls. Smoothing holds the law fixed and uses the terminal reading. Numbers rounded for display.')
def curves():
    f=plate(3,'When a moving gate misses forever',
      'Left   /   calibrated sign channel, q = 1/4.      Right   /   unknown phase, twelve states at the first exceptional rate.')
    ax=field(f,.085,'Worst transmitted fraction of TV',.365)
    R=[r for r in rows('bounds') if r['q']=='1/4'][:6]
    for k,c,m,l in [('actual',teal,'s','Actual parity'),('success',plum,'o','Any match or any success'),('erased',rust,'^','No receipt')]:
        ax.plot(range(7),[1]+[float(F(r[k])) for r in R],c=c,marker=m,lw=2,label=l)
    ax.set(xlabel='Completed attempts',ylim=(-.07,1.08))
    ax.legend(loc='center right',frameon=False,fontsize=10)
    ax=field(f,.56,'Hidden mode after radial rescaling',.37)
    # Exact sign of the scaled coefficient from a+b sqrt(3).
    def sgn(pair):
        a,b=map(int,pair.split())
        if not b:return int(np.sign(a))
        return int(np.sign(b if b*a>=0 or 3*b*b>a*a else a))
    v=[sgn(r['three_f']) for r in rows('resonance')[:13]]
    ax.plot(range(13),v,c=rust,lw=2,marker='o',label='Relative response')
    ax.scatter(range(1,13,3),[0]*4,c=teal,s=100,zorder=5,label='V read by moving U')
    ax.set(xticks=range(13),yticks=[-1,0,1],ylim=(-1.22,1.8),xlabel='Completed attempts')
    ax.legend(ncol=2,fontsize=9,loc='upper left',frameon=False)
    return footer(f,'At q = 2√3 − 3 divide the signed response by (2 − √3)ᵗ. All V samples vanish. Adding the V instrument reads the initial value directly.')
def loss():
    f=plate(4,'Recovery and execution have different costs',
      'Left   /   read K before choosing a pulse or hold.      Right   /   require every physical state after every visitor prefix.')
    ax=field(f,.085,'Exact observer bits with a clock',.36)
    mem=list(csv.DictReader(Path('../02/data/memory.csv').open()))
    for k,c,m,l in [('3/4',plum,'o','ρ = 3/4'),('1',teal,'s','ρ = 1'),('0',rust,'^','ρ = 0')]:
        pairs=[(int(r['t']),int(r['bits'])) for r in mem if r['menu']=='switch' and r['rho']==k and int(r['t'])<=12]
        ax.plot(*zip(*pairs),color=c,marker=m,lw=2,label=l)
    ax.set(xlabel='Completed dispatches',xticks=range(0,13,2),ylim=(-.5,15))
    ax.legend(loc='upper left',fontsize=10,ncol=3,frameon=False)
    ax=field(f,.55,'Log₂ of minimum closed device size',.38)
    for k,c,m,l in [('ideal',rust,'o','Ideal pivot'),('delayed',teal,'s','Delayed'),('once',plum,'^','One flip'),('idle',dim,'d','Idle')]:
        v=[int(r['closed']) for r in rows('capacity') if r['mode']==k][:13]
        ax.plot(range(13),np.log2(v),color=c,marker=m,lw=2,label=l)
    ax.set(xlabel='Required prefix horizon',xticks=range(0,13,2),ylim=(0,15))
    ax.legend(fontsize=10,ncol=2,frameon=False)
    return footer(f,'At six dispatches the noisy pulse observer needs 300 records. Closed execution of the delayed actuator needs 68 states. Different contracts.')
def cells():
    f=plate(5,'A direction can vanish from the answer',
      'Three hidden coordinates for the four-by-two table. Terminal panels and a consecutive word ask different questions.')
    ax=field(f,.083,'Eigenvalues on the margin kernel',.385)
    R=next(r for r in rows('ranks') if r['rho']=='3/4')
    entries=np.array([[1,1,0],[(19+np.sqrt(297))/32,1,(19-np.sqrt(297))/32],list(map(lambda x:float(F(x)),R['word_gram'].split()))])
    for i,c in enumerate((teal,plum,rust)):
        ax.bar(np.arange(3)+.225*(i-1),entries[:,i],width=.21,color=c,zorder=3,label='λ'+str(i+1))
    ax.set(xticks=range(3),xticklabels=['Two panels','Add keep','Pulse word'],ylim=(0,1.5))
    ax.legend(loc='upper right',ncol=3,frameon=False)
    ax=field(f,.56,'Returned sign in the folded chart',.36)
    x=np.linspace(0,np.pi/2,101)
    ax.plot(np.sin(x),np.cos(x),c=dim,lw=1.5)
    h=1/3;s=np.sqrt(8/9)
    ax.plot([0,s,s],[h,h,0],lw=1.5,c=plum,ls='--')
    ax.scatter(s,h,c=rust,s=105,zorder=4)
    ax.text(.27,h+.045,'d = 1/3',color=plum)
    ax.text(.56,.12,'U = 8/9',color=plum)
    ax.text(.02,.76,'Constant record',fontsize=11)
    ax.set(xlim=(-.05,1.05),ylim=(-.05,1.05),xlabel='√U',ylabel='d')
    ax.set_aspect('equal',adjustable='box')
    return footer(f,'Left uses unweighted output probabilities and ρ = 3/4 for the pulse. Right uses the supplied 2:1 law. Its one hidden eigenvalue is 8/9.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-03.pdf',metadata={'CreationDate':None,'Title':'What can a record do? • Hidden return 03'}) as pdf:
        for i,fn in enumerate((graph,post,curves,loss,cells),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
