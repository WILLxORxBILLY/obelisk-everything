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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return15','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  15',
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
def load(n):return json.loads(Path('data',n+'.json').read_text())
def arr(x):return np.vectorize(lambda v:float(F(v)))(x)
def phase():
    f=plate(1,'Two predictor modes, different minimum clocks','Both targets are strictly noisy and have zero slack. Every shorter clock has an exact separating price.')
    d=load('phase')
    for j,(key,title) in enumerate([('small','Fixed input   /   first success at 4'),('hard','New input   /   first success at 12')]):
        ax=field(f,.072+.47*j,title,.39)
        a=d[key];p=a['period'];x=np.arange(1,p)
        g=arr([v['margin'] for v in a['lower']])
        ax.bar(x,g,width=.6,color=rust,zorder=3)
        ax.scatter(p,0,c=teal,s=88,zorder=4)
        ax.set(ylim=(-.025,.44),xlim=(.3,12.7),xticks=range(1,13),xlabel='Candidate period',ylabel='Separation in moment units' if j==0 else None)
        ax.text(p,.035,'yes',c=teal,ha='center',weight='bold')
    return footer(f,'Each bar uses a rational dual divided by its slope norm. A price certifies rejection on the equality face. The green dot has a cyclic plan.')
def fold():
    f=plate(2,'A visible tie can hide surviving differences','Four bins, I versus II. Each tick moves at most one coordinate. Profiles coincide at every even tick.')
    d=load('walk')['paths']['412']
    ax=field(f,.062,'The first nine dates',.401)
    x=range(9)
    for y,c,label in [(arr(d['tv'])[:9],plum,'Hidden table distance'),(8*abs(arr(d['gap'])[:9]).max(axis=1),teal,'Peak gap × 8')]:
        ax.plot(x,y,lw=2.3,marker='o',color=c,label=label)
    ax.legend(frameon=False);ax.set(xticks=x,xlabel='Tick',ylim=(-.05,1.09))
    for j in range(2):
        ax=field(f,.52+j*.222,['Tick 1','Tick 2'][j],.192,.36,.272)
        C=np.full((4,4),np.nan)
        C[np.triu_indices(4)]=(arr(d['mass'][j+1])@[1,-1])
        ax.imshow(C,cmap='PuOr',vmin=-.25,vmax=.25)
        ax.grid(False);ax.set(xticks=range(4),yticks=range(4),xlabel='Upper bin')
        for i,k in zip(*np.triu_indices(4)):ax.text(k,i,int(16*C[i,k]),ha='center',va='center',color='white' if abs(C[i,k])>.13 else ink)
    return footer(f,'Matrices show 16 × (I − II). At tick 2 every vertical sum is zero, but moving half the probability mass is still necessary to match tables.')
def alias():
    f=plate(3,'The missing columns at tick four','Six bins. A single endpoint has rank three at tick four. Four consecutive profiles recover all ten coordinates.')
    d=load('walk')
    ax=field(f,.066,'One reading date   /   coefficients × 256',.448,.38,.235)
    v=arr(d['rows'][4])*256
    ax.imshow(v,cmap='BuGn',aspect='auto');ax.grid(False)
    ax.set(xticks=range(10),xticklabels='01 02 03 04 12 13 14 23 24 34'.split(),yticks=range(5),xlabel='Square',ylabel='Cut')
    for (i,j),u in np.ndenumerate(v):
        ax.text(j,i,int(u) if u else '·',ha='center',va='center',color='white' if u>=15 else ink)
    ax=field(f,.583,'Visible dimensions',.352)
    ax.plot(range(9),d['rank'][:9],color=rust,lw=2,marker='o',label='Only this tick')
    ax.plot(range(9),[0,4,7,9]+[10]*5,color=teal,lw=2,marker='o',label='Through this tick')
    ax.set(xticks=range(9),yticks=range(0,11,2),xlabel='Tick',ylim=(-.4,10.6))
    ax.legend(loc='center right',frameon=False)
    return footer(f,'Columns 04 and 13 are proportional. The lost combination changes the next even reading at cut 0 while preserving the future rim contrast.')
def design():
    f=plate(4,'Move the sensors to limit noise','Worst reconstruction error in square coordinates per unit of maximum absolute cumulative error, six bins.')
    d=load('margin')
    sets=[[(t,i) for t in range(1,5) for i in range((5+t%2)//2)],d['fixed'],sum((v['taps'] for v in d['parts']),[]),[(t,i) for t in range(1,5) for i in range(5)]]
    for j,taps in enumerate(sets):
        ax=field(f,.06+j*.229,['Published','Fixed sites','Moving sites','Full record'][j],.19,.31,.286)
        ax.grid(False)
        ax.set(xlim=(-.5,4.5),ylim=(4.5,.5),xticks=range(5),yticks=range(1,5),ylabel='Tick' if not j else None)
        for t in range(1,5):
            for i in range(5):
                ax.scatter(i,t,marker='s',s=680,color=([rust,plum,teal,teal][j] if (t,i) in taps or [t,i] in taps else shade))
        ax.set_xlabel('Cut')
        f.text(.155+j*.229,.153,['384','584 / 5','248 / 3','248 / 3'][j],weight='bold',size=16,ha='center')
    return footer(f,'Ten moving taps match the optimal gain of twenty readings. The last-corner coordinate gives an unavoidable lower bound for every design.')
def forecast():
    f=plate(5,'A longer forecast needs a larger reversible state','Six bins. The visible history stops gaining rank at tick four. Invertibility from the start still costs dimensions.')
    h=np.arange(4,16);v=14+np.maximum(0,h-3)+np.maximum(0,h-5)
    ax=field(f,.065,'Autonomous linear state',.412)
    ax.plot(h,v,marker='o',lw=2,color=rust,label='Invertible through H')
    for u,c,l in [(14,plum,'Ordinary'),(12,teal,'From tick one')]:ax.axhline(u,lw=2,color=c,label=l)
    ax.set(xticks=h,xlabel='Horizon H',ylim=(9,39));ax.legend(frameon=False,fontsize=11)
    ax=field(f,.549,'First delay line at H = 8',.388)
    ax.axis('off')
    for i,(x,w,c,text) in enumerate([(0,2,plum,'Insert'),(2,5,teal,'Five delay slots'),(7,2,rust,'Travel')]):
        ax.add_patch(FancyBboxPatch((x+.09,2),w-.18,1.15,boxstyle='round,pad=.02,rounding_size=.1',color=c))
        ax.text(x+w/2,2.56,text,ha='center',va='center',color='white',weight='bold',size=11)
    ax.plot([0,9],[1.5]*2,c=dim)
    for i in range(10):ax.text(i,1,str(i),ha='center',color=ink);ax.plot([i,i],[1.41,1.59],color=ink)
    ax.text(9,.2,'First possible change at tick 9',color=rust,ha='right')
    ax.text(0,4.05,'A second line delays three ticks, then travels four.',color=dim,size=11)
    ax.set(xlim=(-.2,9.2),ylim=(-.45,4.7))
    return footer(f,'Signed forecasts can run backward on their own coordinates. Restoring the sampled pair needs additional evidence about the move.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-15.pdf',metadata={'CreationDate':None,'Title':'What survives the last tick? • Hidden return 15'}) as pdf:
        for i,fn in enumerate((phase,fold,alias,design,forecast),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
