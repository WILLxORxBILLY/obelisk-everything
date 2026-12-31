"""Deterministic vector, print, and web versions of the six plates."""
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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return19','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  19',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   06',ha='right',family=mono,color=dim,fontsize=11)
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
V=load('live');C=load('continuation');W=load('orders');T=load('time')
rec=C['records'][:-1]
def stripes(a,seq,n=10):
    M=np.array([[(v>>i)&1 for v in seq] for i in range(n)])
    a.grid(False)
    a.imshow(np.where(M,np.array([1]*6+[2]*(n-6))[:,None],0),cmap=mpl.colors.ListedColormap([shade,teal,plum]),interpolation='nearest',aspect='auto')
    a.set(yticks=range(n),xticks=range(len(seq)),xlabel='Forward stage, then inverse')
    a.axvline(len(seq)//2,color=rust,lw=2)
    for j,v in enumerate(seq):a.text(j,-.78,str(v),fontsize=9,ha='center',family=mono)
def first():
    f=plate(1,'Two paths from 1 to 96','The transport axes are held fixed. Columns show ten live bits. The orange line is the turn-around point.')
    for i,k in enumerate(('G','A')):
        z=next(q for q in V['calls'] if q['mode']==k and q['x']==1)
        s=z['launch'];ax=field(f,[.074,.53][i],['Five turns   ·   10110','Seven turns   ·   0010000'][i],.41,h=.40,y=.21)
        stripes(ax,s+s[-2::-1]);ax.set_ylabel('Bit')
    return footer(f,'Teal marks low coordinates, purple the auxiliary pairs. At input 64 the outputs become 520 and 68. Both inverse words restore 64.')
def second():
    f=plate(2,'Which comparisons actually fired?','U frame, unit argument and X = 1. Both corrected profiles equal 1. The sign bit is the difference of the middle columns.')
    for i,k in enumerate(('G','S')):
        q=next(z for z in V['calls'] if z['mode']==k and z['u']==1 and z['x']==1)
        ax=field(f,[.09,.55][i],['Full lift   ·   raw 62','Serial projection   ·   raw 63'][i],.365)
        ax.grid(False);m=[l['flags'] for l in q['lanes']]
        ax.imshow(m,cmap=mpl.colors.ListedColormap([shade,teal]),aspect='auto')
        for j,row in enumerate(m):
            for h,v in enumerate(row):ax.text(h,j,str(v),color='white' if v else ink,va='center',ha='center',weight='bold')
        ax.set(xticks=range(3),xticklabels=['First','Middle','Last'],yticks=range(6),yticklabels=V['frames'][1],ylabel='Resident')
    return footer(f,'Every role contributes one visit under the authorized roster, including rows with a zero last change. A flag cannot establish that a silent turn ran.')
def third():
    f=plate(3,'All 17 low-coordinate readers leak on A²','Largest absolute imbalance over the cells of each release on A². The full live decoder keeps every excess zero.')
    ax=field(f,.083,'Largest absolute excess, in phases',.47)
    v=[max(abs(z) for z in r['clock'][2]['gap']) for r in rec]
    ax.bar(range(1,18),v,color=[teal if r['taps']==2 else plum if r['taps']==3 else rust for r in rec],zorder=3)
    ax.set(xticks=range(1,18),xlabel='Nonconstant record in the source ordering',ylim=(0,24))
    ax=field(f,.627,'Least private taps',.299)
    for i,c in enumerate([teal,plum,rust]):
        v=sum(r['taps']==i+2 for r in rec)
        ax.bar(i,v,color=c,zorder=3)
        ax.text(i,v+.24,str(v),ha='center',weight='bold')
    ax.set(xticks=range(3),xticklabels=['Two','Three','Four'],xlabel='Auxiliary bits read linearly',ylim=(0,9))
    return footer(f,'Only the auxiliary tap count is optimized here. The six low coordinates are privately available. Publishing the taps is a different disclosure.')
def fourth():
    f=plate(4,'The price of enforcing the last event','Six roles with all ordered event streams possible. Compare reversible external and internal deadlines on the same input.')
    ax=field(f,.095,'Reversible addresses',.356)
    for name,c,label in [('cutoff',teal,'Self-stop'),('monitor',plum,'Promised')]:
        y=[p[name] for p in T['prices'] if p['K']==1]
        ax.plot(range(6),y,'o-',lw=2.6,color=c,label=label)
    ax.set(xticks=range(6),xlabel='Extra events h',ylim=(0,640))
    ax.legend(frameon=False)
    ax=field(f,.55,'Self-stop layers at h = 3')
    v=next(p['live'] for p in T['prices'] if p['H']==3)
    ax.bar(range(10),v,color=[teal]*6+[rust]*4,zorder=3)
    for i,a in enumerate(v):ax.text(i,a+2,str(a),ha='center',family=mono)
    ax.set(xticks=range(10),ylim=(0,76),xlabel='Number of issued events')
    return footer(f,'The layer sum is 448. The machine needs events or a trusted end. An internal count alone cannot detect an indefinite stall.')
def fifth():
    f=plate(5,'A return path is not an order record','Each curve counts only prefixes extendible to a shortest complete transport. The full actor order is hidden.')
    ax=field(f,.10,'Distinct actor prefixes',.365)
    ax.set_yscale('log')
    for i,z in enumerate(W):ax.plot(range(z['k']+1),z['prefixes'],'o-',color=[teal,plum][i],lw=2.5,label=['Five','Seven'][i])
    ax.set(xticks=range(8),xlabel='Number of turns issued')
    ax.legend(frameon=False)
    ax=field(f,.555,'Terminal collisions at input 1',.375)
    for j,z in enumerate(W):
        v=sorted(z['hits'].values(),reverse=True)
        ax.plot(range(1,len(v)+1),v,color=[teal,plum][j],lw=2.5)
    ax.set(yscale='log',xlabel='Hit strings, sorted by decreasing count',ylabel='Actor orders')
    return footer(f,'Up to 35,000 shortest seven-turn schedules share one hit string. Replaying an arbitrary compatible order does not authenticate it.')
def sixth():
    f=plate(6,'Static and continuing recovery','Worst private capacity with the public label retained. Each dot represents one of the seventeen balanced records.')
    ax=field(f,.093,'Phase alternatives per label',.42)
    for fieldname,c,label in [('phase',teal,'At entry'),('undo',rust,'Continuing')]:
        y=[r['phase'] if fieldname=='phase' else r['private'][0] for r in rec]
        ax.plot(range(1,18),y,'o',color=c,label=label)
    ax.legend(frameon=False,loc='upper center',ncol=2)
    ax.set(ylim=(100,880),xticks=range(1,18),xlabel='Record')
    ax=field(f,.606,'Record 10   ·   actual slides',.329)
    ax.grid(False)
    X=V['X'];c=rec[9]['colors']
    corr=np.zeros((3,3),int)
    for x,y in zip(X,X[1:]+X[:1]):corr[c[x],c[y]]+=1-2*((x&51).bit_count()%2)
    m=max(abs(corr.flatten()));ax.imshow(corr,vmin=-m,vmax=m,cmap=mpl.colors.LinearSegmentedColormap.from_list('s',[rust,paper,teal]),aspect='auto')
    for i,j in np.ndindex(3,3):ax.text(j,i,str(corr[i,j]),ha='center',va='center',color='white' if abs(corr[i,j])>m*.56 else ink,weight='bold')
    ax.set(yticks=range(3),xticks=range(3),xlabel='Next public label',ylabel='First public label')
    return footer(f,'Cells show original signed excess over a one-phase slide. Reading two labels already leaks. Recalibration on the same input preserves fairness.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-19.pdf',metadata={'CreationDate':None,'Title':'Which history returned? • Hidden return 19'}) as pdf:
        for i,fn in enumerate((first,second,third,fourth,fifth,sixth),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
