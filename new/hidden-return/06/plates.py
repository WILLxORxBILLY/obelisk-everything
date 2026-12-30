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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return6','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  06',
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
def get(name):
    return json.loads(Path('data',name+'.json').read_text())
def clock():
    grid=get('elapsed')
    f=plate(1,'One permutation serves every depth','Wait i times, read, undo, wait j more times, then read again. The second phase is (i + j) mod 4.')
    a=field(f,.09,'The elapsed counter at each start',.35,.409,.245)
    a.plot(range(4),[2**-i for i in range(4)],'o-',color=teal,lw=3,ms=10)
    a.plot(range(4),[4**-i for i in range(4)],'s--',color=plum,lw=2,ms=7)
    a.set(xticks=range(4),xticklabels=['0\ninc','1\ndec','2\nzero','3\nhalt'],yticks=np.arange(5)/4,ylim=(-.03,1.1),xlim=(-.22,3.16))
    a.text(.64,.85,'x = 2⁻ⁱ',color=teal,weight='bold')
    a.text(.13,.21,'y = x²',color=plum,weight='bold')
    a.set_xlabel('First date i and instruction',labelpad=8)
    b=field(f,.537,'Private x inside one unit of each row',.39,.409,.245)
    b.grid(False);b.set(xlim=(-.5,3.5),ylim=(3.5,-.5),xticks=range(4),yticks=range(4),xlabel='Physical phase of the second read',ylabel='First date i')
    for r,c in np.ndindex(4,4):
        x=grid[r][c]
        b.add_patch(FancyBboxPatch((c-.47,r-.46),.94,.92,boxstyle='round,pad=0',fc='#e8def1' if c==r else '#bbdfd7' if x=='1' else shade,ec='none'))
        b.text(c,r,x,size=16,weight='bold',va='center',ha='center')
    b.text(.5,-.26,'Violet cells start at depth zero. Move right with wrap.',transform=b.transAxes,ha='center',size=11,color=dim)
    return footer(f,'The grid shows private fractions. A unit has total probability 1/144. All first colors remain uniform.')
def masks():
    f=plate(2,'Two comparisons isolate a hidden row','Outside the row the signs are opposite. Inside it both are positive. The two mean products must vanish.')
    for i,(k,d) in enumerate([('both','Both checks pass'),('one','Omitting the second hides the bias')]):
        R=get('masks')[k]
        a=field(f,.092+.457*i,d,.36,.41,.248);a.grid(False)
        a.set(xlim=(-.5,7.5),ylim=(4.5,-.5),xticks=[1.5,5.5],xticklabels=['Outside','Inside'],yticks=range(5),yticklabels=['S⁺','S⁻','H','S⁺ H','S⁻ H'])
        for j,(_,_,s,v,y) in enumerate(R['atoms']):
            for l,z in enumerate([s,v,y,s*y,v*y]):
                c=teal if z>0 else rust
                a.add_patch(FancyBboxPatch((j-.455,l-.45),.91,.90,boxstyle='round,pad=0',fc=c,alpha=.18,ec='none'))
                a.text(j,l,'+' if z>0 else '−',ha='center',va='center',size=18,color=c,weight='bold')
        a.axvline(3.5,color=ink);a.axhline(2.5,color=ink)
        a.text(.5,-.185,'Means  ('+', '.join(map(str,R['corr']))+')     •     P(H = + | inside) = '+str(R['interior']),ha='center',transform=a.transAxes,weight='bold',color=rust if i else teal)
    return footer(f,'Each column is an atom of weight 1/8. No experiment releases all three signs. The two tests refer to one preparation.')
def boundary():
    f=plate(3,'Which delay changes the decision problem?','One silent advance and an actual probe undo. Blank entries leave the second read unspecified.')
    a=field(f,.06,'Same-bit probabilities at each delay',.87,.44,.22)
    simple(a);R=get('lags')
    a.text(.22,.975,'Delay',ha='right',color=dim)
    for j in range(9):a.text(.27+.067*j,.975,j,ha='center',color=dim)
    for i,(key,lab,answer) in enumerate([('period','Periodic positive tail','4 points'),('exception','First delay isolated','2 points'),('conflict','Inconsistent tail','Impossible')]):
        y=.80-i*.235
        a.text(.22,y,lab,va='center',ha='right',weight='bold')
        for j,x in enumerate(R[key]['require']):
            c='#f3d7c8' if i and j==1 else '#d6ebe6' if x!=None else paper
            box(a,.27+.067*j,y,'' if x==None else str(x),c,.042)
        a.text(.86,y,answer,va='center',ha='left',color=rust if i==2 else teal,weight='bold')
    a.text(0,.04,'First row uses mark mass 1/4. Other rows use 1/2. A finite period P forces agreement at delays 1 and 1 + P to coincide.',size=11,color=dim)
    return footer(f,'Periodic positive menus admit a finite test. Giving delay one its own menu already allows the halting reduction.')
def design():
    D=get('designs')
    f=plate(4,'The third table resolves the last direction','Rows are the six even designs and their complements. Read the three signs outside each of the marked edges.')
    a=field(f,.09,'Design membership by edge',.4,.44,.205)
    a.grid(False);a.set(xlim=(-.5,9.5),ylim=(11.5,-.5),xticks=range(10),xticklabels=[''.join(map(str,p)) for p in D['edges']],yticks=[2.5,8.5],yticklabels=['A','B'])
    for i,j in np.ndindex(12,10):
        a.add_patch(plt.Rectangle((j-.46,i-.44),.92,.88,color=teal if D['designs'][i][j]>0 else shade,ec='none'))
    a.axhline(5.5,color=ink)
    for i in D['detector']:a.get_xticklabels()[i].set_color(rust);a.get_xticklabels()[i].set_fontweight('bold')
    b=field(f,.575,'Rank of the product span',.34,.44,.205)
    b.set(xticks=range(4),ylim=(0,14),yticks=[0,3,6,9,12],xlabel='Maximum number of tables in a product')
    b.bar(range(4),D['ranks'],color=[shade,teal,teal,plum],width=.55,zorder=3)
    for j,v in enumerate(D['ranks']):b.text(j,v+.45,v,ha='center',weight='bold')
    return footer(f,'Nine-sign product mean for A is −16/375 and for B is +16/375. Independent forgotten turns give zero for both.')
def parity():
    f=plate(5,'A batch can conceal exactly one last sign','Read address zero in distinct passive tables. The two laws condition the whole batch on opposite products.')
    for i,n in enumerate((10,12)):
        R=get('parity')[str(n)]
        a=field(f,.091+.457*i,str(n)+' tables per batch',.36,.428,.22)
        a.set(xticks=range(1,n+1),yticks=[-1,0,1],ylim=(-1.2,1.25),xlabel='Tables used',ylabel='Mean product')
        for k,c,lin,m in ((1,teal,'-','o'),(-1,rust,'--','s')):
            a.plot(range(1,n+1),[number(z) for z in R['means'][str(k)][1:]],ls=lin,marker=m,lw=2.5,color=c,mfc=c if k==1 else paper)
        a.text(.37,.77,'All proper subbatches agree',transform=a.transAxes,ha='center',size=11)
        a.text(.37,.16,str(R['strings'])+' sign strings per law',transform=a.transAxes,ha='center',size=11,color=dim)
    return footer(f,'Teal gives even parity. Orange gives odd. At full length TV reaches one. Neither law extends exchangeably by one more table.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-06.pdf',metadata={'CreationDate':None,'Title':'One wait • Hidden return 06'}) as pdf:
        for i,fn in enumerate((clock,masks,boundary,design,parity),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
