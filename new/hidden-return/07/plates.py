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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return7','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  07',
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
def echo():
    f=plate(1,'Every finite test can pass','The fixed rule forces a hidden product at every delay. A finite permutation has to return to its start.')
    a=field(f,.087,'Mean of X at zero times B at delay j',.39)
    z=get('echo')['5']
    for v,c,m in [('ideal',teal,'o-'),('c',rust,'s--')]:
        a.plot(list(map(number,z[v])),m,c=c,lw=2.3,label='Forced at zero error' if v=='ideal' else 'Five phases')
    a.set(xticks=range(11),xlabel='Delay after undo',ylim=(-.44,.5))
    a.legend(loc='upper center',ncol=2,fontsize=10,frameon=False)
    a=field(f,.561,'Denominator of the reduced fraction',.37)
    vals=[F(u['c']).denominator.bit_length()-1 for u in get('series')[:11]]
    a.bar(range(11),vals,color=[rust]+[teal]*10,width=.66)
    a.set(xticks=range(11),xlabel='Delay after undo',yticks=range(0,16,3),ylabel='Power of two')
    return footer(f,'The hidden product is inferred. Closing the five phases requires disagreement 3791/40960 in each prescribed copy.')
def matrix():
    f=plate(2,'Which edge fails at the return?','The same seven answers supply local and delayed tests. Each actual run releases at most two of them.')
    for i in range(2):
        a=field(f,.092+.46*i,['Local products × 768','A five-date word before rotation'][i],.37,.44,.208)
        names=get('guard')['names']
        z=get('seams')['5']['rows'] if i else [[int(768*F(v)) for v in row] for row in get('guard')['local']]
        lim=1 if i else 768
        a.grid(False)
        a.imshow(z,cmap=LinearSegmentedColormap.from_list('c',[rust,paper,teal]),vmin=-lim,vmax=lim,aspect='auto')
        a.set(xticks=range(len(z[0])),xticklabels=names if not i else range(5),yticks=range(7),yticklabels=names)
        for y,row in enumerate(z):
            for x,v in enumerate(row):
                a.text(x,y,str(v) if i==0 else ('+' if v>0 else '−'),ha='center',va='center',c=paper if abs(v)==lim else ink)
        if i:
            for x,y in ((0,1),(4,2)):
                a.add_patch(plt.Rectangle((x-.46,y-.44),.92,.88,fc='none',ec='#ffcf59',lw=2.6))
    return footer(f,'At the gold cells B₄ and A₀ disagree. The wrap keeps C₄ equal to B₀. The probability of this word before rotation is 16808298199/13194139533312.')
def costs():
    f=plate(3,'The boundary is at zero','All local and all-delay tests stay exact on this line. Only the two one-step copy probabilities vary.')
    a=field(f,.104,'Disagreement after closing n dates',.36)
    vals=[number(z['delta']) for z in get('series')[1:26]]
    n=np.arange(1,len(vals)+1)
    a.plot(n,vals,'o-',lw=2,c=teal,ms=4)
    a.plot(n,1/n,'--',lw=1.8,c=dim)
    a.set(xlabel='Number of dates',ylabel='Mismatch probability',ylim=(0,.41),xlim=(0,26))
    a.text(10,.175,'1/n upper bound',color=dim)
    a.text(8,.31,'Mix a long cycle with the\none-date witness to reach\nevery intermediate value.',color=teal)
    a=field(f,.56,'Finite support must grow',.37)
    H=np.arange(1,161);lower=np.ceil(H/np.log2(2*H+1))
    a.step(H,lower,color=plum,where='post',lw=2.8)
    a.set(xlabel='Number H of distinct delays',ylabel='Lower bound on positive seeds',ylim=(0,22))
    a.text(8,17,'When 8 H² δ < 2⁻⁽ᴴ⁺⁵⁾',color=plum)
    return footer(f,'The lower bound counts distinct sums of hidden products. The left plot shows one explicit family of preparations, without optimization.')
def menu():
    f=plate(4,'Probe count and clock size are separate','Two fair signs, one public vertex and a constant tail give a finite test. A growing guard can cost memory even for one sign.')
    a=field(f,.107,'Two signs with a shared correlation',.345)
    t=get('two');a.grid(False)
    for x,y,k,ok in t:
        if F(y)!=F(3,4):continue
        a.scatter(number(x),number(k),marker='o' if ok else 'x',s=65,c=teal if ok else rust)
    a.set(xlabel='Chance that X stays fixed',ylabel='All-delay correlation',xticks=np.arange(0,1.1,.25))
    a=field(f,.57,'One sign with period m',.36)
    t=get('clocks')
    for key,col,lab in [('profiles',plum,'Constructed points'),('rank',teal,'Necessary rank')]:
        a.plot([u['m'] for u in t],[u[key] for u in t],'o-',lw=2.4,c=col,label=lab)
    a.legend(frameon=False,loc='upper left')
    a.set(xticks=[2,4,8,16,32],xlabel='Public period',ylabel='Count')
    return footer(f,'Y stays fixed with probability 3/4. Teal dots pass every lag. Each cross has an exact dual certificate already at two dates.')
def ports():
    f=plate(5,'What has to survive a legal return?','Each row starts from a distinct code. The present command selects an inverse. Every endpoint shows the same stage.')
    for i,b in enumerate([4,2,1]):
        a=field(f,.06+i*.31,['Four names','Two names','One name'][i],.26,.48,.19);simple(a)
        record=next(p for p in get('ports') if p['n']==4 and p['commands']==b)
        for j,d in enumerate(record['endpoint']):
            y=.88-.22*j;v=.88-.22*(b*d+(b-1)/2)
            box(a,.12,y,'U'+str(j));edge(a,.25,y,.74,v,[teal,plum,rust,dim][j%b])
            a.text(.32,y+.02,'g'+str(j%b),fontsize=10,color=ink,bbox=dict(fc=paper,ec='none',pad=.5))
            if j%b==0:box(a,.87,v,'E'+str(d),'#f7dece')
        a.text(.5,.018,str(record['points'])+' physical points',weight='bold',ha='center',color=teal)
    return footer(f,'Read each arrow in reverse for actual undo. Merging endpoints within one command class would identify distinct restored codes.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-07.pdf',metadata={'CreationDate':None,'Title':'Recurrence • Hidden return 07'}) as pdf:
        for i,fn in enumerate((echo,matrix,costs,menu,ports),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
