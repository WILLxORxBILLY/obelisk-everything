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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return9','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  09',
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
def get(k):return json.loads(Path('data',k+'.json').read_text())
def boundary():
    f=plate(1,'One exceptional pair is enough','One wait, a common preparation and compulsory restoration. The positive tail is constant from delay two.')
    for j,(label,low,high) in enumerate([('Any number of step tests',2,496),('One exceptional step',3,540)]):
        a=field(f,.059+.46*j,label,.418,.48,.174);simple(a)
        a.text(.02,.88,'Number of binary probe names',color=dim)
        for x,v,c in zip([.14,.485,.83],['1 – '+str(low),str(low+1)+' – '+str(high-1),str(high)+' +'],['#c9e4dc','#eee6d5','#f6d1c1']):
            box(a,x,.70,v,c,.277)
        for x,v,c in zip([.14,.485,.83],['Decidable','Open*','RE-hard'],[teal,dim,rust]):
            a.text(x,.52,v,color=c,weight='bold',ha='center',size=13)
        a.text(.02,.30,['Six copies suffice at this upper bound.','One directed cross copy suffices.'][j],size=13)
        a.text(.02,.16,['Zero exceptional pairs always reduce','A single self comparison always reduces'][j],color=dim)
        a.text(.02,.07,['to a single date.','to two dates.'][j],color=dim)
    return footer(f,'* The precise onset within the interval is unknown. The boxes mark classes, with no length scale. Larger menus allow unused names.')
def merge():
    f=plate(2,'A zero mean transfers a copy','The selector stays fixed. Each row has weight one quarter. Both panels pass the single routed comparison.')
    for j,k in enumerate(['ok','removed']):
        a=field(f,.06+.46*j,['Both transfer tests present','Remove the first transfer'][j],.418,.47,.18);simple(a)
        d=get('demo')['mux/'+k];c=d['cells']
        for h,label in enumerate(['z','a₀','b₁','U₀','V₁','a₀ z b₁']):a.text(.08+.161*h,.94,label,ha='center',color=dim)
        for i,x in enumerate(c):
            y=c[i^1]
            for h,v in enumerate([x[0],x[1],y[2],x[5],y[6],x[1]*y[7]]):
                box(a,.08+.161*h,.805-i*.17,'+' if v==1 else '−','#f1bfa6' if h==2 and x[1]!=v else '#c8e4dd' if v==1 else '#e4dff0',.125)
        a.text(.02,.075,'Last mean = '+str(d['stats'][1][3])+'     ·     Copy error = '+str(d['stats'][1][1]),size=14,weight='bold',color=rust if j else teal)
    return footer(f,'On the upper half a₀ = b₁ already. The remaining mismatches all contribute with the same sign. The orange cells show the escaping seeds.')
def cut():
    f=plate(3,'Closing the seam without a new seed','Require A now to equal B next and B now to negate A next. The two equally weighted plans are complements.')
    w=get('cut')['columns']
    for j in range(2):
        a=field(f,.06+j*.46,'Seed '+str(j+1),.417,.45,.19);simple(a)
        for i in range(5):
            v=.19+.176*i
            a.text(v,.90,str(i),ha='center',color=dim)
            for r in (0,1):
                y=.68-.25*r
                if i==0:a.text(.02,y,'AB'[r],va='center',weight='bold')
                box(a,v,y,'+' if w[i%4][r][j]>0 else '−','#f6d7cb' if i==2 else '#c8e4dd' if i==4 else '#e2e9ee',.128)
        a.text(.02,.17,'Date two reverses both signs.',color=rust,size=13)
        a.text(.02,.04,'Date four restores the original pair.',color=teal,size=13)
    return footer(f,'With two fair seeds there are two possible positive-sign subsets. Two source names give four cut signatures, attained here.')
def recorder():
    d=get('demo')['rays/5']
    f=plate(4,'Every finite window can be misleading','At exponent j compare aʲ b with b aʲ. The decoder gets the length. Distinct scripts start at j = 1.')
    a=field(f,.097,'Five points  /  endpoint of each word',.37,.418,.24)
    for i,c in enumerate([teal,plum]):a.plot(np.arange(7)+.047*(2*i-1),[v[i] for v in d],color=c,marker='o',lw=2.2,label=['Late b','Early b'][i])
    a.set(xlabel='Exponent j',ylabel='End point',xticks=range(7),yticks=range(5),ylim=(-.3,5.3))
    a.legend(ncol=2,loc='upper center',frameon=False,fontsize=10)
    a.axvspan(5.79,6.21,color=rust,alpha=.12)
    b=field(f,.565,'Latest possible first collision',.37,.418,.24)
    vals=[z['first'] for z in get('rays')['width'][:12]]
    b.bar(range(1,13),vals,color=[rust if j==4 else teal for j in range(12)],zorder=3)
    b.set(xticks=range(1,13),xlabel='Cap in points',ylabel='Exponent j')
    b.text(5,7.5,'6',ha='center',weight='bold',color=rust)
    return footer(f,'A common multiple of two cycle lengths causes a collision. With five points the best split is 3 + 2. Equality at zero is the same word.')
def spelling():
    f=plate(5,'One effect, many ordered histories','At rank four, 225 singleton-domain maps survive at length eight. The largest fibre alone needs 21 bits.')
    for j,n in enumerate([2,4]):
        v=get('demo')['spell/'+str(n)]
        a=field(f,.094+.46*j,'Rank '+str(n)+'  /  '+str(v['q'])+' live choices',.367,.415,.237)
        for y,c,label in [([i*(n-1) for i in range(1,11)],plum,'Fixed start'),(v['bits'],teal,'Given map')]:
            a.plot(range(1,11),y,color=c,marker='o',lw=2,label=label)
        a.legend(frameon=False,fontsize=10,loc='upper left')
        a.set(xticks=range(1,11),xlabel='Calls',ylabel='Bits at fixed length')
        a.annotate(f"{v['width'][7]:,} words",xy=(8,v['bits'][7]),xytext=(4.9,1.5*(j+1)),color=rust,arrowprops=dict(arrowstyle='->',color=rust))
    return footer(f,'Teal counts the largest fibre of a complete partial effect over nonempty words of each length. Violet counts all live spellings from one start.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-09.pdf',metadata={'CreationDate':None,'Title':'Probe budgets • Hidden return 09'}) as pdf:
        for i,fn in enumerate((boundary,merge,cut,recorder,spelling),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
