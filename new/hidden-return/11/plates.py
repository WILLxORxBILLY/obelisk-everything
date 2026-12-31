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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return11','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  11',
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
load=lambda k:json.loads(Path('data',k+'.json').read_text())
D=load('clock')
def relay():
    f=plate(1,'Five steps can force any odd order from five on','Six equally weighted rows give order eleven. The disagreement starts when C repeats and ends when B repeats.')
    a=f.add_axes([.073,.21,.54,.44]);a.axis('off')
    a.set(xlim=(-1,11),ylim=(-.6,6.6))
    a.text(-.8,6.32,'h',weight='bold')
    for i in range(11):a.text(i+.5,6.32,i,ha='center',family=mono,color=dim)
    for j,(_,x,c,b) in enumerate(D['rows']['6']['pure']['plans'][0][1]):
        h=2*j+1;y=5-j
        a.text(-.43,y+.38,h,ha='center',family=mono,weight='bold')
        for i in range(11):
            col=teal if c[i]!=b[i] else shade
            a.add_patch(plt.Rectangle((i+.04,y+.06),.92,.89,color=col))
            a.text(i+.5,y+.48,'+' if x[i]=='+' else '−',family=mono,ha='center',va='center',
                color='white' if col==teal else ink,fontsize=15)
        a.scatter(h%11+.5,y+.04,color=rust,zorder=4,s=43)
    f.text(.65,.647,'Each odd delay has a limit',size=14,weight='bold')
    for i,(k,v) in enumerate([('Start rate','1/11'),('Delay budget','1/66'),('Needed delays','6'),('Minimum order','11'),('Minimum seeds¹','≥ 36')]):
        f.text(.65,.564-i*.076,k,color=dim)
        f.text(.925,.564-i*.076,v,family=mono,ha='right',weight='bold',color=rust if i==3 else ink)
    f.text(.65,.179,'¹ Lower bound for any order.',size=10,color=dim)
    return footer(f,'Symbols give A. Teal marks B ≠ C. The orange dot marks the forced match with initial C. At length eleven the dot wraps to zero.')
def costs():
    f=plate(2,'Word length and the price of preparation','For every row count m, an interval has to reach at least the mth odd delay. The construction meets that bound.')
    x=list(range(3,13));z=[D['rows'][str(i)]['pure'] for i in x]
    for i,title in enumerate(('Exact minimum wait order','Distinct positive starting points')):
        a=field(f,.092+i*.451,title,.375)
        if i:
            a.plot(x,[v['seeds'] for v in z],color=teal,lw=2,marker='o',label='Necessary')
            a.plot(x,[2*j*v['order'] for j,v in zip(x,z)],color=plum,lw=2,marker='o',label='Constructed')
        else:
            a.axhline(12,color=plum,ls='--',label='Four-step cutoff')
            a.plot(x,[v['order'] for v in z],color=rust,marker='o',lw=2.4,label='Five steps')
        a.set(xticks=x,xlabel='Number of rows m',ylim=(0,None));a.legend(frameon=False,loc='upper left')
    return footer(f,'One permutation may have several orbits. Each displayed construction charges every signed row and phase to physical memory.')
def sector():
    f=plate(3,'A decision boundary with infinitely many corners','Both repeat rates equal r. One odd delay can serve q of the starts. The shaded region admits an explicit finite plan.')
    for i,(title,lim) in enumerate([('The full two-parameter slice',.342),('Near zero',.078)]):
        a=field(f,.106+i*.45,title,.363)
        x=np.array([0]+[1/(2*m-1) for m in range(1000,1,-1)])
        y=np.array([0]+[1/(m*(2*m-1)) for m in range(1000,1,-1)])
        a.fill_between(x,y,x/2,color='#a7dfd4',label='Feasible')
        a.plot(x,y,color=teal,lw=2)
        sl=slice(-4,None) if i==0 else slice(-12,-6)
        a.scatter(x[sl],y[sl],color=rust,zorder=3)
        for j,k in zip(x[sl],y[sl]):
            a.annotate(str(round(j/k)),(j,k),xytext=(6,-6),textcoords='offset points',size=10)
        a.set(xlim=(0,lim),ylim=(0,.178 if not i else .013),xlabel='Repeat rate r',ylabel='Delay budget q')
        a.text(.06,.85,'q ≤ r / 2' if not i else 'Labels give m',transform=a.transAxes,weight='bold',color=dim)
    return footer(f,'At each corner the order is exactly 2m − 1. Between adjacent corners mix the two endpoint laws. An alternating filler reaches the interior.')
def noise():
    f=plate(4,'Every cell stays above zero as orders diverge','Mix one tenth of the odd plan with constant and alternating rows. No requested correlation exceeds one third in magnitude.')
    a=field(f,.087,'Full target at m = 6',.473)
    y=[float(F(x)) for x in D['rows']['6']['floor']]
    a.bar(range(10),y,color=[teal if x>0 else plum for x in y],zorder=2)
    for u in [1/3,-1/3]:a.axhline(u,color=rust,ls='--',lw=1.4)
    a.set(xticks=range(10),xticklabels=['AC','AB','CB','BB′','AA′','CC′','AB′','CB′','BA′','BC′'],ylim=(-.41,.41),
          yticks=[-1/3,0,1/3],yticklabels=['−⅓','0','⅓'])
    a=field(f,.63,'Order bounds by row count',.297)
    x=list(range(3,13));o=[D['rows'][str(i)]['stats']['order'] for i in x]
    for y,col,label in [(o,teal,'Necessary'),([2*j for j in o],plum,'Constructed')]:
        a.plot(x,y,color=col,marker='o',label=label)
    a.set(xticks=x,ylim=(0,50),xlabel='Number of rows m');a.legend(frameon=False)
    return footer(f,'The two-answer cells are (1 ± correlation) / 4. The minimum is 1/6 for every m. The rare event in the proof uses three signs.')
def boxes():
    f=plate(5,'All nineteen menus admit a bounded range test','Every requested magnitude through 1/4 is decidable at period twelve. Eighteen menus have a wider certified interval.')
    c=load('coverage')
    for x,inds in ((.065,[5]),(.533,[6,7])):
        r=sorted([k for k in c['masks'] if len(k) in inds])
        for i,(label,offset) in enumerate(zip(['Steps','Radius','Growing orders'],[0,.121,.236])):
            f.text(x+offset,.685,label,weight='bold',size=13,color=dim)
        for i,k in enumerate(r):
            y=.632-i*.044
            f.text(x,y,k,family=mono)
            f.text(x+.121,y,c['masks'][k]['radius'],family=mono,color=teal)
            yes=k in D['sweep']
            f.text(x+.236,y,'Proved' if yes else 'Open',color=rust if yes else dim)
    return footer(f,'Digits 3 to 9 denote BB′, AA′, CC′, AB′, CB′, BA′ and BC′. The growth column concerns arbitrary inputs outside the bounded ranges.')
def face():
    f=plate(6,'At zero budget a twelve-date test is sharp','The C repetition rate equals the absolute AC tail. Each orbit must have alternating C or constant A.')
    d=load('face')
    for j,(q,a,c,b) in enumerate(d['rows']):
        x=.065+.46*j
        f.text(x,.663,('Constant A' if j else 'Alternating C')+'    /    '+q,weight='bold',size=15)
        ax=f.add_axes([x,.31,.398,.29]);ax.axis('off')
        ax.set(xlim=(-1,13),ylim=(-.2,3.85))
        for t in range(13):
            ax.text(t+.5,3.22,t,ha='center',size=10,color=dim)
            for i,w in enumerate([a,c,b]):
                if not t:ax.text(-.5,2.34-i,'ACB'[i],weight='bold',ha='center')
                pos=w[t%len(w)]=='+'
                ax.add_patch(plt.Rectangle((t+.025,2-i),.95,.93,color=teal if pos else shade))
                ax.text(t+.5,2.31-i,'+' if pos else '−',ha='center',color='white' if pos else ink)
            if t%len(a)==0:ax.plot([t+.05,t+.95],[-.14,-.14],color=rust,lw=3)
        f.text(x,.22,'Period '+str(len(a))+'   ·   AC = '+('−1/3' if j else '0')+' at every lag',color=dim)
    return footer(f,'Orange marks the initial phase. Both rows return together at twelve. The two weights give AC = −1/36 and a C repeat rate of 1/36.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-11.pdf',metadata={'CreationDate':None,'Title':'Odd clocks • Hidden return 11'}) as pdf:
        for i,fn in enumerate((relay,costs,sector,noise,boxes,face),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
