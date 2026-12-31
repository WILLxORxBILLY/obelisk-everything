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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return12','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  12',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   07',ha='right',family=mono,color=dim,fontsize=11)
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
load=lambda k:json.loads(Path('data',k+'.json').read_text())
D=load('density')
def ribbon(ax,w):
    n=len(w[0]);ax.set(xlim=(-.5,n-.5),ylim=(-.6,3.5),yticks=[0,1,2,3],yticklabels=['AB','B','C','A'],xticks=range(n))
    ax.grid(False)
    for i in range(n):
        x,y,b=[s[i] for s in w]
        for j,v in enumerate(['+' if x==b else '-',b,y,x]):
            ax.add_patch(plt.Rectangle((i-.471,j-.47),.942,.94,color=teal if v=='+' else shade))
            ax.text(i,j,'+' if v=='+' else '−',color='white' if v=='+' else ink,ha='center',va='center',fontsize=15)
        if y=='-':ax.plot([i-.42,i+.42],[-.55,-.55],color=rust,lw=4)
    ax.set_xlabel('Wait phase',labelpad=7)
def clocks():
    f=plate(1,'Why an even denominator doubles the clock','Two explicit words in the reciprocal family. Orange marks edges where the product AB keeps its sign.')
    for j,x in enumerate([.086,.557]):
        t=D[j];a=field(f,x,'Rate '+t['rate']+'    /    period '+str(t['minimum']),h=.402,y=.244)
        ribbon(a,t['plans'][2][1:])
    return footer(f,'Row with starting spin + and threshold 2. The full law mixes all thresholds, both spins, uniform phase and a common fair sign.')
def gaps():
    f=plate(2,'Feasible points are isolated on the curve','At the parabolic boundary, the product of the two centered window means must be nonnegative for every m.')
    a=field(f,.09,'From 1/6 to 1/5    /    m = 5')
    x=np.linspace(.16,.207,271);y=(5*x-1)*(6*x-1)
    a.axhline(0,color=ink,lw=1);a.plot(x,y,color=plum,lw=2);a.fill_between(x,y,0,where=y<=0,color=rust,alpha=.15)
    for u in [1/6,2/11,1/5]:a.scatter([u],[(5*u-1)*(6*u-1)],s=65,color=rust if u==2/11 else teal,zorder=4)
    a.set_xticks([1/6,2/11,1/5],['1/6','2/11','1/5']);a.set_xlabel('Defect rate t')
    a.text(.1818,-.005,'−1/121',ha='center',color=rust)
    a=field(f,.56,'Exact minimum order    /    t = 1/p')
    p=np.arange(5,21)
    for k,c,l in [(0,rust,'even  ·  2p'),(1,teal,'odd  ·  p')]:
        q=p[p%2==k];a.plot(q,q*(2-k),'o-',color=c,label=l)
    a.set_xlabel('Denominator p');a.set_xticks(range(5,21,2));a.legend(frameon=False)
    return footer(f,'At 2/11 no order works. At both green endpoints the construction matches every offset. Curves use the formulas of Appendix B.')
def counts():
    f=plate(3,'Charge the phase and the preparation separately','Each coincidence of a repeat and a defect has probability 1/p². A single seed cannot weigh more than that.')
    a=field(f,.095,'Seeds and carrier points');p=np.arange(5,21)
    a.plot(p,p**2,'o-',color=teal,label='Seed lower bound')
    a.plot(p,np.where(p%2==0,8,4)*p*p,'o',color=plum,label='Points constructed')
    a.legend(frameon=False);a.set_xlabel('Denominator p')
    a=field(f,.56,'Dilution with 90% zero-cost rows')
    v=load('filler')['x'];x=np.arange(10);u=np.array([float(F(r)) for r in D[1]['x']]);r=np.array([float(F(z)) for z in v])
    a.bar(x-.18,u,.36,color=teal,label='1/6');a.bar(x+.18,.1*u+.9*r,.36,color=rust,label='Diluted')
    a.set_ylim(-1,1);a.set_xticks(x,list('kbcdaefgji'));a.legend(frameon=False,ncol=2);a.set_xlabel('Requested sign correlation')
    return footer(f,'Dilution retains the order lower bound p and puts every pair cell above or at 9/80. No sharp diluted period is claimed.')
def sector():
    f=plate(4,'Eighty-two inequalities decide a full region','The colored half-plane shows where the decision applies. A point inside still has to pass every inequality.')
    a=field(f,.084,'Range    /    q and α')
    x=np.linspace(0,.14,91)
    a.fill_between(x,-.025,2.5*x,color=teal,alpha=.11);a.plot(x,2.5*x,color=teal,lw=2)
    for v in load('examples')['cases'][2:]:
        u=float(F(v['q']));y=float(F(v['alpha']))
        a.scatter([u],[y],color=teal);a.text(u+.004,y-.004,str(v['id']),color=teal)
    a.scatter([1/13],[3/13],color=rust);a.text(.027,.235,'Lag five fails',color=rust)
    a.text(.073,.066,'5q ≥ 2α',color=teal,fontsize=16);a.set_xlabel('q');a.set_ylabel('α')
    a=field(f,.56,'26 representative plans by word length')
    sizes=[len(w[0][1]) for w in load('poly')['plans']];v=sorted(set(sizes))
    a.bar(list(map(str,v)),[sizes.count(t) for t in v],color=plum,width=.64);a.set_xlabel('Dates')
    return footer(f,'The 90 expanded vertices are exactly the intersection. Every row length divides 24. The orange target passes all 82 original tests.')
def common():
    f=plate(5,'Twelve is too small for a common period','Three separate inputs in one sector. The top two force divisibility. The third has a strict separating cost at twelve.')
    a=field(f,.135,'Return dates for the three explicit constructions',width=.78)
    a.grid(False)
    for j,p in enumerate([8,4,3]):
        for i in range(25):
            a.add_patch(plt.Rectangle((i-.45,j-.31),.9,.62,color=teal if i%p==0 else shade))
    a.set(xlim=(-.6,24.6),ylim=(-.55,2.8),yticks=[0,1,2],yticklabels=['Plan 22','Plan 0','Plan 19'],xticks=range(0,25,2))
    a.set_xlabel('Number of waits');a.axvline(12,color=rust,ls='--',lw=2);a.axvline(24,color=plum,ls='--',lw=2)
    return footer(f,'At period 12 the minimum certificate value is 0, while plan 22 requires −12/19. Two integer dynamic programs verify the bound.')
def masks():
    f=plate(6,'Fifteen menus force growing clocks','Each cell counts a step mask from the remaining nineteen. Local entries and a single cross tail are included.')
    cov=json.loads(Path('../11/data/coverage.json').read_text())['masks']
    groups=[[],[],[]]
    for k,r in cov.items():
        groups[0 if r['template'] in ('34678',) else 2 if k in ('36789','46789','56789','456789') else 1].append(k)
    for j,(v,s,col) in enumerate(zip(groups,['New  ·  reciprocal','Earlier  ·  odd lengths','Uniform bound open'],[teal,plum,dim])):
        y=.603-.18*j
        f.text(.055,y,s,fontsize=14,color=col,weight='bold')
        for i,k in enumerate(v):
            x=.34+.102*(i%6);z=y-.081*(i//6)
            f.text(x,z,k.center(7),family=mono,color='white',fontsize=13,bbox=dict(facecolor=col,pad=6,edgecolor='none'))
    return footer(f,'These are results about uniform order. All nineteen still lack a decision here for arbitrary rational inputs.')
def extent():
    f=plate(7,'The complete repeat interval','On the equality boundary, each reciprocal rate permits a sharp interval of A repeat probabilities.')
    a=field(f,.09,'All permitted rates at each denominator')
    for p in range(5,19):
        h=(p-1)//2
        v=F(1)-F(3,p)+F(2-2*h*(p-h-1),p*p)
        ends=[1/p,1/p+float(v)/2]
        a.plot([p,p],ends,lw=5,color=shade)
        a.scatter([p,p],ends,c=[teal,plum],s=34,zorder=2)
    a.set_xticks(range(5,19,2));a.set_xlabel('Denominator p')
    a=field(f,.556,'Three exact laws at p = 6')
    for j,w in enumerate(load('boundary')[3:6]):
        a.bar(j-.17,(1+float(F(w['x'][4])))/2,.34,color=teal,label='A repeats' if j==0 else None)
        a.bar(j+.17,(1+float(F(w['x'][3])))/2,.34,color=rust,label='B repeats' if j==0 else None)
    a.set_xticks(range(3),['Minimum','One third','Maximum']);a.set_ylim(0,1)
    a.legend(frameon=False,ncol=2);a.set_xlabel('Position in the interval')
    return footer(f,'Left, green and purple give the minimum and maximum. Right, the change in A repeat probability is exactly offset by B.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-12.pdf',metadata={'CreationDate':None,'Title':'Reciprocal rates • Hidden return 12'}) as pdf:
        for i,fn in enumerate((clocks,gaps,counts,sector,common,masks,extent),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
