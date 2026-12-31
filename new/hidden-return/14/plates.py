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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return14','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  14',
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
def rowpanel(f,x,words,names,title,colors=None,width=.40):
    ax=field(f,x,title,width)
    ax.set_axis_off()
    N=len(words);M=len(words[0]);ax.set(xlim=(-1.55,M),ylim=(-.5,N+.65))
    for i,w in enumerate(words):
        y=N-1-i
        ax.text(-.12,y+.43,names[i],ha='right',va='center',color=dim)
        for j,b in enumerate(w):
            if not i:ax.text(j+.5,N+.28,j,ha='center',fontsize=11)
            col=colors.get(b,'#d7ebe5') if colors else ('#ede5f5' if b=='-' else '#d7ebe5')
            ax.add_patch(FancyBboxPatch((j+.06,y+.05),.88,.75,boxstyle='round,pad=0.015,rounding_size=.055',edgecolor='none',fc=col))
            ax.text(j+.5,y+.43,b,ha='center',va='center',family=mono,fontsize=13)
def mode():
    f=plate(1,'A shared equation fixes the clock','Two eight-state supports branch on both signs. Only the first admits a saturated realization.')
    q=load('demo')
    for i,(name,title) in enumerate([('good','A + A₊₃ = C₊₃ − C'),('bad','A − A₊₁ + A₊₂ = −C₊₃')]):
        w=q['modes14/'+name]['w'];n=len(w[0])
        x=.062+.469*i
        rowpanel(f,x,w,'ACB',title)
        y=[sum(1 if a==w[1][(j+h)%n] else -1 for j,a in enumerate(w[0])) for h in range(n)]
        f.text(x+.04,.19,'AC sums by lag      '+'   '.join(map(str,y)),family=mono,fontsize=12,color=[teal,rust][i])
    return footer(f,'Left     Every lag averages to zero.     /     Right     The cycle passes both lags of size one. At lag two the required −1/5 becomes 3/5.')
def drift():
    f=plate(2,'A square root survives the window','Every dot comes from two explicitly weighted periodic laws. Their mixture lies at zero orbit slack.')
    ax=field(f,.08,'Gap between CB and CB′',.38)
    d=load('decay')
    h=np.array([u['h'] for u in d]);q=np.array([float(F(u['drift'])) for u in d])
    ax.loglog(h,1/h,color=plum,label='1 / H')
    ax.loglog(h,h**(-.5),color=teal,label='1 / √H',lw=4)
    ax.scatter(h,q,s=9,color=ink,zorder=4)
    ax.set(xlabel='Saturated radius H in waits')
    ax.legend(loc='lower left',frameon=False)
    ax=field(f,.56,'AC by signed offset   /   H = 4',.375)
    u=load('windows')[3];v=np.array([float(F(x)) for x in u['lags']])
    r=np.arange(-6,7)
    ax.axhline(float(F(u['k'])),color=teal,lw=2)
    ax.scatter(r,v,c=[teal if abs(x)<=4 else rust for x in r],s=72)
    ax.set(xlabel='Offset from A to C',xticks=r[::2],ylim=(min(v)-.015,max(v)+.015))
    return footer(f,'The teal target holds through the window. The next offset fails. The distances are changes in signed product means, with no law on delays.')
def face():
    f=plate(3,'Eleven recipes suffice at equality','Convex projections of the same recipe table. A feasible point must use one set of weights for all coordinates.')
    q=np.array([[float(F(v)) for v in x] for x,p in load('face')['plans']])
    for i,(cols,name,xlab,ylab) in enumerate([([0,3],'Tail and persistence','k   /   AC','d   /   BB′'),([6,8],'Two directed steps','f   /   AB′','j   /   BA′')]):
        ax=field(f,.09+.465*i,name,.36)
        u=q[:,cols]
        ids=[6,4,0,3] if i==0 else [0,1,4]
        p=u[ids];ax.fill(*p.T,color='#cfe7df')
        ax.scatter(*u[:7].T,color=teal,s=95,zorder=4,label='Constant C')
        ax.scatter(*u[7:].T,color=plum,s=40,zorder=5,label='Paired words')
        ax.set(xlabel=xlab,ylabel=ylab)
        ax.margins(.09)
        if i:ax.legend(loc="lower right",frameon=False,fontsize=10)
    return footer(f,'A single direction on C suffices for each recipe. A mixture can need both the constant and alternating directions. The shared clock has order 12.')
def back():
    f=plate(4,'A restored point can hide two errors','Each wait toggles the left private bit. A left error skips the inverse toggle. The public pair swaps on both commands.')
    rowpanel(f,.053,[['XY','YX','XY','YX','XY'],['00','10','00','10','00'],['00','10','10','00','00'],['·','·','L','·','L']],['Public','Genuine','Faulty','Receipt'],'Same start and finish',{'L':'#f3c9b4','10':'#e4dbee'})
    ax=field(f,.548,'Terminal tests   /   four pairs',.39)
    v=[u for u in load('receipts')['cuts'] if u['m']==2]
    for col,k,name in [(rust,'perm','Joint, reversible'),(plum,'joint','Joint'),(teal,'binary','Point equality')]:
        ax.plot(range(5),[u[k] for u in v],'-o',color=col,label=name,lw=2.5)
    ax.set(xticks=range(5),ylim=(0,10),xlabel='Completed pairs',ylabel='States required at the cut')
    ax.legend(frameon=False,loc='upper left',fontsize=11)
    return footer(f,'Left     First two pairs, with a fixed start.     /     Right     Joint means every site flag plus an indicator that all four inverses were genuine.')
def loss():
    f=plate(5,'Order is visible in the cross terms','Prediction loss given site counts. Within each multiset all script orders have equal probability.')
    for i,d in enumerate(load('receipts')['loss'][:2]):
        ax=field(f,.073+.44*i,('Clean, left, right' if not i else 'Clean, left, left')+'    /    rank '+str(d['rank']),.39,.47,.19)
        x=np.array([[float(F(a)) for a in row] for row in d['K']])
        cmap=mpl.colors.LinearSegmentedColormap.from_list('cor',[rust,paper,teal])
        a=ax.imshow(x,cmap=cmap,vmin=-1,vmax=1)
        ax.grid(False)
        ax.set(xticks=range(9),yticks=range(9),xticklabels=list('0LR'*3),yticklabels=list('0LR'*3))
        for h in [2.5,5.5]:
            ax.axvline(h,lw=1,color=dim);ax.axhline(h,lw=1,color=dim)
    f.colorbar(a,cax=f.add_axes([.90,.19,.012,.47]),ticks=[-1,-.5,0,.5,1])
    return footer(f,'Time runs in three blocks. Within each, 0, L and R are signed indicators of a clean undo, a left error and a right error. White denotes zero.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-14.pdf',metadata={'CreationDate':None,'Title':'When does a return count? • Hidden return 14'}) as pdf:
        for i,fn in enumerate((mode,drift,face,back,loss),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
