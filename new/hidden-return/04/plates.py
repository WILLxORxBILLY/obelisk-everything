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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return4','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  04',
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
def phase():
    f=plate(1,'Three predictions, four reversible states',
        'The live mark distinguishes two sources. After a single legal advance the reported phase and mark agree.')
    for i,(left,title) in enumerate([(.06,'Prediction merges the sinks'),(.55,'A permutation must keep them apart')]):
        ax=field(f,left,title,.39,.50,.18);simple(ax)
        for j,c in [(0,teal),(1,plum)]:
            y=.68-.40*j
            z=y if i else .48
            box(ax,.15,y,'Live '+str(j))
            edge(ax,.29,y,.70,z,c if i else rust)
            if i or j==0:box(ax,.84,z,'Sink '+str(j) if i else 'Sink','#e6e0f0')
            if i:edge(ax,.71,z-.045,.30,y-.045,dim)
        ax.text(.5,.90,'One common letter',ha='center',size=12,color=dim)
        ax.text(.5,.028,'Inverse determines origin' if i else 'Inverse has two possible origins',color=teal if i else rust,ha='center',weight='bold')
    return footer(f,'Sink labels on the right are internal. If trying again must instead refuse and hold with phase still visible, no finite permutation works.')
def ring():
    f=plate(2,'The missing joint answer',
        'Read one sign, undo the read physically, then probe its neighbor. All three pair experiments start from one law.')
    ax=field(f,.065,'A deterministic triple must agree somewhere',.396,.49,.168);simple(ax)
    nodes=[(.5,.87),(.18,.26),(.82,.26)]
    for i,((x,y),(u,v)) in enumerate(zip(nodes,nodes[1:]+nodes[:1])):
        ax.plot([x,u],[y,v],lw=4,c=rust if i==2 else teal)
    for (x,y),s in zip(nodes,['A = 0','B = 1','C = 0']):box(ax,x,y,s)
    ax.text(.5,.045,'Red · equal pair     /     Teal · opposite pair',ha='center',color=dim)
    ax=field(f,.59,'Equal-pair probability on each edge',.33)
    xx=np.linspace(0,.5,301)
    ax.axvspan(0,.25,color='#f9e6dc')
    ax.axvspan(.25,1/3,color='#eae3f3')
    ax.axvspan(1/3,.5,color='#d6eae5')
    ax.plot(xx,3*xx,c=teal,lw=2.3)
    ax.axhline(1,c=rust,ls='--')
    ax.scatter([.25,1/3],[.75,1],zorder=3,color=[plum,ink],s=67)
    ax.text(.02,1.45,'Gram fails',color=rust,fontsize=11)
    ax.text(.28,.43,'Gram passes',color=plum,ha='center',fontsize=11)
    ax.text(.28,.30,'Joint law fails',color=plum,ha='center',fontsize=11)
    ax.set(xlim=(0,.5),ylim=(0,1.65),xticks=[0,.25,1/3,.5],xticklabels=['0','1/4','1/3','1/2'],ylabel='Expected number of equal pairs')
    return footer(f,'The exact threshold is 1/3. At equality, the six nonconstant triples each have mass 1/6. The required sign Gram already passes at 1/4.')
def clock():
    f=plate(3,'Seven dates of independence, then an echo',
        'A uniform three-bit register advances by (x, y, z) → (y, z, x ⊕ y). Only two selected signs are released.')
    words=json.loads(Path('data/clocks.json').read_text())['3']['words']
    Z=np.array([list(map(int,v)) for v in words])
    ax=field(f,.091,'Bit at each possible read date',.37,.455,.195);ax.grid(False)
    ax.imshow(Z,aspect='auto',cmap=mpl.colors.ListedColormap(['#dceae8',teal]))
    for (i,j),z in np.ndenumerate(Z):
        ax.text(j,i,str(z),color='white' if z else dim,ha='center',va='center',fontsize=11)
    ax.set(xticks=range(8),yticks=range(8),yticklabels=[format(i,'03b') for i in range(8)],xlabel='Date',ylabel='Initial register')
    ax=field(f,.56,'Agreement with date zero',.37)
    a=np.mean(Z==Z[:,0,None],axis=0)
    ax.plot(range(8),a,c=teal,marker='o',lw=2.5)
    ax.scatter([7],[1],s=95,c=rust,zorder=4)
    ax.set(xlim=(-.2,7.2),ylim=(0,1.1),xlabel='Silent steps',yticks=[0,.25,.5,.75,1])
    ax.text(3.4,.55,'Fair independent pair',color=teal,ha='center')
    ax.text(4.1,.96,'Forced repeat →',color=rust)
    return footer(f,'The constant and the first seven sign columns are orthogonal. Eight states are necessary. One more wait returns the first bit on every seed.')
def posterior():
    f=plate(4,'A policy acts before a later observation',
        'Uniform UVK. Pulse when the released K is one. Then rotate UV and apply a fresh sign error with probability 1/8.')
    P=json.loads(Path('data/paths.json').read_text())['pulse/feedback/1/8']
    def mat(key):return np.array([[float(F(x)) for x in row] for row in P[key]])
    ax=field(f,.082,'Probability of K = 1',.36)
    for key,c,l in [('f',teal,'Forecast'),('s',plum,'Given K₆ = 1')]:
        ax.plot(range(7),mat(key)[:,1::2].sum(axis=1),c=c,marker='o',lw=2.4,label=l)
    ax.set(ylim=(0,1.07),xlabel='Completed actions');ax.legend(frameon=False,loc='upper left',fontsize=10)
    ax=field(f,.56,'Smoothed state probabilities',.37);ax.grid(False)
    Z=mat('s').T
    ax.imshow(Z,aspect='auto',cmap=LinearSegmentedColormap.from_list('violet',[paper,plum]),vmin=0,vmax=.7)
    for (i,j),v in np.ndenumerate(Z):
        ax.text(j,i,f'{v:.2f}',ha='center',va='center',color='white' if v>.4 else ink,fontsize=10)
    ax.set(xticks=range(7),yticks=range(8),yticklabels=[format(i,'03b') for i in range(8)],xlabel='Completed actions',ylabel='UVK')
    return footer(f,'The controller uses current K. The analyst conditions only on final K. Backward conditioning changes the estimate of the earlier state.')
def loss():
    f=plate(5,'The same hidden source, two memory prices',
        'Twelve-phase actuator at q = 2√3 − 3. The requested joint sign and gate are emitted once at the selected stop.')
    ax=field(f,.09,'Contrast after radial rescaling',.35)
    signs=[1,0,-1,-1,0,1]*2+[1]
    ax.plot(range(13),signs,c=rust,marker='o',label='Hidden direction')
    ax.plot(range(13),[0]*13,c=teal,marker='.',label='U gate')
    ax.scatter(range(0,13,3),signs[::3],c=plum,marker='s',s=69,label='V openings',zorder=5)
    ax.set(ylim=(-1.3,1.85),xticks=range(13),xlabel='Attempt')
    ax.legend(loc='upper center',ncol=3,fontsize=9,frameon=False,handlelength=1,columnspacing=1)
    ax=field(f,.58,'Folded signed chart · retained actor',.32)
    x=np.linspace(0,np.pi/2,121)
    ax.plot(np.sin(x),np.cos(x),color=dim)
    ax.set_aspect('equal',adjustable='box')
    for t in [1,2,3,4,5]:
        y=3.**(-t);ax.scatter(np.sqrt(1-y*y),y,s=40,c=plum)
    ax.plot([0,np.sqrt(8/9)],[1,1/3],c=teal,lw=1.6,marker='o')
    ax.text(.02,.58,'Held · two positions',fontsize=10,color=teal)
    ax.text(.05,.125,'Fresh · d = (1/3)ᵗ',fontsize=10,color=plum)
    ax.set(xlim=(-.04,1.05),ylim=(-.035,1.05),xlabel='√U',ylabel='d')
    return footer(f,'Left · divide signed response by (2 − √3)ᵗ. Right · mark under the supplied 2 to 1 return law. The segment connects discrete measurements.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-04.pdf',metadata={'CreationDate':None,'Title':'When can a controller undo? • Hidden return 04'}) as pdf:
        for i,fn in enumerate((phase,ring,clock,posterior,loss),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
