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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return5','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  05',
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
def simple(ax):
    ax.set(xlim=(0,1),ylim=(0,1));ax.axis('off')
def box(ax,x,y,text,color='#d6eae5',w=.24):
    ax.add_patch(FancyBboxPatch((x-w/2,y-.066),w,.132,boxstyle='round,pad=.009',fc=color,ec='none',zorder=3))
    ax.text(x,y,text,size=12,weight='bold',ha='center',va='center',zorder=4)
def edge(ax,x,y,u,v,c):
    ax.annotate('',xy=(u,v),xytext=(x,y),arrowprops=dict(arrowstyle='-|>',color=c,lw=2.4,mutation_scale=14))
from fractions import Fraction
def number(s):return float(Fraction(s))
def program():
    f=plate(1,'What the guard asks and what the device must carry',
          'The public menu can advance time W, branch to checks Q, or compare two colors after a true undo.')
    ax=field(f,.057,'A permitted script',.414,.47,.196);simple(ax)
    for x,y,label in [(.15,.86,'Entry'),(.50,.86,'Time'),(.84,.86,'Check')]:
        box(ax,x,y,label)
    for x,c in [(.325,'W'),(.67,'Q')]:
        edge(ax,x-.055,.86,x+.05,.86,teal);ax.text(x,.90,c,ha='center',color=teal,fontsize=11)
    for x in [.15,.50,.84]:
        edge(ax,x,.77,.50,.60,dim)
    box(ax,.5,.53,'Read first color',w=.44)
    edge(ax,.5,.45,.5,.23,rust)
    ax.text(.54,.33,'Undo, optional step',color=rust,fontsize=11)
    box(ax,.5,.15,'Read second color','#e8e2f3',.47)
    ax.text(.5,-.035,'Time and check admit repeated advances.',ha='center',fontsize=11)
    ax=field(f,.575,'One compiled run · hidden elapsed event',.365,.45,.22)
    R=[r for r in rows('counter') if r['mode']=='halt']
    xs=range(len(R));y=[number(r['event']) for r in R]
    ax.plot(xs,y,'o-',lw=2,color=teal)
    ax.set(xlabel='Time position',xticks=list(xs),xticklabels=['Entry','Inc','Test','Test','Halt','Entry'],
           ylabel='Probability',yticks=[1/576,1/144,1/72,1/36],yticklabels=['1/576','1/144','1/72','1/36'],ylim=(0,.032))
    ax.text(4.5,.018,'Reset',color=rust,ha='right')
    return footer(f,'A color alone is uniform. Joint laws on many such pairs constrain a private event that the guard never asks to read directly.')
def split():
    f=plate(2,'The first four checks let a false zero through',
        'Counter 4 is encoded at x = 1/16 and y = 1/256. A proposal diverts z = 1/512 of the mass to the zero branch.')
    bad=[r for r in rows('tangent') if r['n']=='4' and r['leak']!='0']
    good=[r for r in rows('tangent') if r['n']=='4' and r['leak']=='0']
    ax=field(f,.085,'Moment test at each auxiliary step',.363,.44,.228)
    x=np.linspace(0,1,100)
    ax.plot(x,x**2,color=teal,lw=2);ax.plot([.5,1],[0,1],'--',color=plum)
    ax.plot(*[[number(r[c])/number(r['t']) for r in bad] for c in ['x','y']],'o-',color=rust)
    ax.set(xlabel='x / remaining mass',ylabel='y / remaining mass',xlim=(0,1.04),ylim=(-.03,1.05))
    ax.text(.07,.80,'Encoded parabola',color=teal)
    ax.text(.07,.65,'Checked tangent',color=plum)
    ax.text(.75,.23,'False split',color=rust)
    ax=field(f,.556,'Score at depth j',.38,.44,.228)
    for r,col,name in [(good,teal,'Honest'),(bad,rust,'False zero')]:
        ax.plot(range(5),[number(z['g']) for z in r],'-o',label=name,color=col)
    ax.axhline(0,color=ink,lw=1);ax.set(xlabel='Depth j',xticks=range(5),ylabel='y − 2x + remaining mass')
    ax.legend(frameon=False);ax.text(2,-.39,'−225 / 512',color=rust)
    return footer(f,'A negative score at depth four rejects this assignment. The argument applies at every depth and to every positive amount diverted.')
def flags():
    f=plate(3,'Every start must meet a flag',
           'At p = 1/n each seed weighs at most 1/(6n). Each physical cycle needs at least one flag per initial point.')
    S=json.loads(Path('data/schedules.json').read_text())['6']
    ax=field(f,.082,'n = 6 · one cycle per row and relabelling',.375,.444,.228)
    for t,r in np.ndindex(7,6):
        c='#fbce80' if S['f'][t][r] else '#b6ded5' if S['x'][t][r] else '#ebedef'
        ax.add_patch(FancyBboxPatch((t-.46,r-.46),.92,.92,boxstyle='round,pad=0.005',fc=c,ec='none'))
        ax.text(t,r,str(S['x'][t][r]),ha='center',va='center',size=13)
    ax.grid(False);ax.set(xlim=(-.5,6.5),ylim=(5.5,-.5),xticks=range(7),yticks=range(6),xlabel='W steps',ylabel='Flag phase r')
    ax=field(f,.56,'Two sharp costs',.38,.44,.228)
    R=rows('rare')[:11];x=[int(r['n']) for r in R]
    for col,k,label in [(plum,'states','Physical states'),(teal,'seeds','Initial seeds')]:
        ax.plot(x,[int(r[k]) for r in R],'o-',label=label,color=col,lw=2)
    ax.legend(frameon=False);ax.set(xlabel='Reciprocal flag probability n',ylabel='Count',xticks=range(2,13,2))
    return footer(f,'Numbers are the private marks. Gold cells carry the flag. The last column repeats the first. Six label orders multiply each count.')
def support():
    f=plate(4,'Every proper subset has a law',
        'Five fair signs request common correlation −1/4. Pair readings share one preparation and are separated by a physical undo.')
    ax=field(f,.092,'Smallest eigenvalue of the requested Gram',.36,.44,.232)
    ax.plot([1,2,3,4,5],[1,.75,.5,.25,0],'o-',color=teal,lw=2)
    ax.scatter([5],[0],color=rust,zorder=5);ax.text(4.9,.5,'PSD passes',color=teal,ha='right')
    ax.set(xlabel='Size of subset',xticks=range(1,6),ylim=(-.065,1.1))
    ax=field(f,.555,'Possible sums at full width',.38,.44,.232)
    x=np.arange(-5,6,2);ax.bar(x,x*x,color=[dim,dim,teal,teal,dim,dim])
    ax.set(xticks=x,xlabel='Sum of five signs',ylabel='Square of sum',ylim=(-.6,26))
    ax.scatter([0],[0],s=65,c=rust,zorder=5)
    ax.annotate('Requested mean square',xy=(0,0),xytext=(0,16),ha='center',color=rust,arrowprops=dict(arrowstyle='->',color=rust))
    return footer(f,'The mean square must be at least one. Uniform mass on the twenty words with sum ±1 attains the sharp pair TV error 1/40.')
def actor():
    f=plate(5,'The same marginals, different answers after keeping',
        'Two independent targets start with probability 1/4 of one. Each is toggled by a fair actor. Rows show the first output.')
    for i,R in enumerate(rows('actor')):
        ax=field(f,.103+.46*i,['One retained actor','Independent actors'][i],.334,.42,.24)
        ax.grid(False);ax.set(ylim=(1.5,-.5),xlim=(-.5,1.5),xticks=[0,1],yticks=[0,1],xlabel='Second mark',ylabel='First mark')
        for j,k in np.ndindex(2,2):
            s=R[str(j)+str(k)]
            ax.add_patch(FancyBboxPatch((k-.49,j-.48),.98,.96,boxstyle='round,pad=0.002',fc=teal,alpha=number(s)*2.3,ec='none'))
            ax.text(k,j,s,ha='center',va='center',size=20,weight='bold')
        ax.text(.5,1.028,'After a first one, second one with probability '+R['given'],transform=ax.transAxes,ha='center',size=10)
        ax.set_title(ax.get_title(loc='left'),loc='left',size=14,weight='bold',pad=31)
    return footer(f,'Both columns have marginal 1/2. With a retained actor, the conditional shift is 1/8 and the XOR of the marks survives.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-05.pdf',metadata={'CreationDate':None,'Title':'How many seeds must survive? • Hidden return 05'}) as pdf:
        for i,fn in enumerate((program,split,flags,support,actor),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
