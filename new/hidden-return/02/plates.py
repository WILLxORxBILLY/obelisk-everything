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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return2','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  02',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   05',ha='right',family=mono,color=dim,fontsize=11)
    f.text(.055,.838,title,fontsize=26,weight='bold')
    f.text(.056,.783,subtitle,fontsize=13,color=dim)
    return f

def footer(f,s):
    f.add_artist(plt.Line2D([.056,.944],[.099,.099],color=shade,transform=f.transFigure))
    f.text(.056,.046,s,fontsize=11,color=dim)
    return f

from process import run,geometry,move,bit
import math
from matplotlib.colors import LinearSegmentedColormap
T=range(7)
p=F(3,4)
law,fore,back,sm,P,B=run(F(1),p,0)
act=run(F(1),p,1)[0]
def field(f,x,title,width=.39,h=.43,y=.214):
    ax=f.add_axes([x,y,width,h])
    ax.set_title(title,loc='left',pad=18,size=14,color=ink,weight='bold')
    ax.grid(axis='y',lw=.8,color=shade)
    ax.tick_params(length=0,pad=6)
    return ax
def graph():
    f=plate(1,'A fresh comparison returns a command',
     'One held active sign. Read UV and K privately. Display V·K, rotate the pair and serve a fresh arrival.')
    ax=f.add_axes([.034,.14,.93,.59]);ax.set(xlim=(0,1),ylim=(0,1));ax.axis('off')
    y=lambda x:.85-.104*x
    for x,l in [(0.077,'Before'),(.405,'After')]:
        ax.text(x,.953,l,ha='center',weight='bold')
        for j in range(8):
            ax.text(x,y(j),f'{j//2:02b} · {j%2}',ha='center',va='center',family=mono,fontsize=14,
                    color='white' if j%4==3 else ink,bbox=dict(boxstyle='round,pad=.33',fc=teal if j%4==3 else shade,ec='none'))
    for a in range(8):
        for b in range(8):
            if P[0][a][b]:
                stable=a%2==b%2
                ax.annotate('',(.359,y(b)),(.124,y(a)),arrowprops=dict(arrowstyle='->',lw=2.3 if stable else 1.2,
                    color=teal if stable else rust,alpha=.76,linestyle='-' if stable else '--'))
    for y0,t,c in [(.91,'1    Read the held sign K',ink),(.761,'2    Receive match M and visiting sign B',ink),
        (.612,'3    Send the move bit M · (K ⊕ B)',rust),(.463,'4    Flip K exactly on that bit',rust),(.314,'5    Use the result on the next dispatch',teal)]:
        ax.text(.535,y0,t,fontsize=14,va='center',color=c,weight='bold')
    ax.text(.536,.15,'Receipt retained    →    XOR undoes this move.\nReceipt erased      →    a match refreshes K.',fontsize=13,color=dim,linespacing=1.65,va='center')
    return footer(f,'Teal badges display one. With ρ = 3/4, solid edges keep the sign (7/8) and dashed edges change it (1/8).')
def post():
    f=plate(2,'The second reading revises the first',
        'Initial K = U ⊕ V. Retain U₀ = 1 and later K₆ = 1. The two readings occur on the same realization.')
    for x,D,title,c in [(.08,fore,'Forecast from U₀',teal),(.557,sm,'Posterior using both readings',plum)]:
        ax=field(f,x,title)
        ax.grid(False);ax.imshow(np.array(D,float).T,vmin=0,vmax=.6,aspect='auto',cmap=LinearSegmentedColormap.from_list('a',[paper,c]))
        for i in T:
            for j,v in enumerate(D[i]):
                if v:ax.text(i,j,f'{float(v):.2f}',color='white' if v>.31 else ink,ha='center',va='center',size=10)
        ax.set(xticks=list(T),yticks=range(8),yticklabels=[f'{j//2:02b} · {j%2}' for j in range(8)],xlabel='Dispatch tick')
    return footer(f,'Rows give UV · K. Shading runs from 0 to 0.6. Labels round to two decimals. The two-reading event has probability 1/4.')
def curves():
    f=plate(3,'Waiting can substitute for a gate',
        'Two stops, four pasts. Each installed binary setting is queried on fresh runs at lags 0, 1 and 2.')
    ax=field(f,.08,'Worst initial TV / largest output TV')
    rho=np.linspace(.4,1,241);r=1/rho
    for v,color,label,style in [(np.maximum(r*r,(1+r+r*r)/2),rust,'1','-'),(np.maximum(r,1+r/2),plum,'2','-'),
            (np.minimum(1.5,r*r),teal,'3–4','-'),(np.minimum(1.5,r),ink,'5–6','--'),(rho*0+1,dim,'7',':')]:
        ax.plot(rho,v,style,color=color,lw=2.7,label=label)
    ax.set(xlabel='Retention ρ',xlim=(.4,1),ylim=(.8,6.5))
    ax.legend(title='Settings',frameon=False,ncol=2,fontsize=10)
    ax=field(f,.555,'Observed TV between opposite signs')
    for j,(c,t) in enumerate(zip([plum,teal,rust],'UVZ')):
        ax.plot(list(T),[float(2*abs(sum(2*a[2*i+1]*bit(j,i) for i in range(4))-F(1,2))) for a in law],
                marker=['o','s','^'][j],ms=8,lw=1.7,label=t,color=c)
    ax.set(xticks=list(T),xlabel='Dispatch tick at ρ = 3/4',ylim=(-.04,1.06));ax.legend(frameon=False,ncol=3)
    return footer(f,'The left panel optimizes over all compatible tables. The right panel fixes c = ±1. At zero retention delay cannot help.')
def loss():
    f=plate(4,'Service reduces the initial contrast',
            'Compare the passive and pulsed deployments at c = 1, ρ = 3/4. The right panel uses a fresh, fair visit on a match.')
    ax=field(f,.079,'Visible probability P(VK = 1)')
    for c,L,t in [(teal,law,'Hold'),(rust,act,'Pulse')]:
        ax.plot(list(T),[float(a[3]+a[7]) for a in L],'o-',lw=2.3,color=c,label=t)
    ax.set(xticks=list(T),xlabel='Dispatch tick',ylim=(0,.51));ax.legend(frameon=False,ncol=2,loc='lower right')
    ax=field(f,.557,'Table TV and conditional entropy in bits')
    def h(q):return 0 if q==1 else -q*math.log2(q)-(1-q)*math.log2(1-q)
    for y,c,t in [([p**i for i in T],teal,'TV'),([h(float((1+p**i)/2)) for i in T],plum,'H(K | A)'),
               ([(1-p**i)/2 for i in T],rust,'Undo error')]:
        ax.plot(list(T),list(map(float,y)),'o-',lw=2.3,color=c,label=t)
    ax.set(xticks=list(T),xlabel='Dispatch tick',ylim=(-.04,1.07));ax.legend(frameon=False,loc='center right',bbox_to_anchor=(1,.61),fontsize=10)
    return footer(f,'Undo error compares the initial sign with a replay that undoes known pulses but lacks service receipts. TV compares ±c.')
def cells():
    f=plate(5,'A measured trajectory on two charts',
            'Signed display (−1) raised to V·K, conditioned on UV. The meridian is fixed by convention. Tick 1 is highlighted.')
    for x,fold,title in [(.092,False,'Cell    /    r ≥ d'),(.568,True,'Fold    /    s² + d² ≤ 1')]:
        ax=field(f,x,title,.33,.45,.21);ax.set_aspect('equal')
        z=np.linspace(0,1,201)
        ax.fill_betweenx(z,0 if fold else 1-z,np.sqrt(1-z*z) if fold else 1,color='#dcece5')
        ax.plot(np.sqrt(1-z*z) if fold else 1-z,z,color=dim)
        if not fold:ax.plot(1+z*0,z,color=dim)
        for L,c,t,m in [(law,teal,'Hold','o'),(act,rust,'Pulse','x')]:
            data=[geometry(a,1) for a in L]
            pts=[(math.sqrt(float(u if fold else r)),float(d if fold else 1-d)) for d,u,v,r in data]
            ax.plot(*zip(*pts),marker=m,color=c,lw=1.5,ms=8,label=t);ax.scatter(*pts[1],s=185,facecolors='none',edgecolors=c)
        ax.set(xlim=(-.05,1.05),ylim=(-.05,1.05),xlabel='s' if fold else 'r',ylabel='d' if fold else 'h')
        ax.legend(loc='upper right' if fold else 'lower left',frameon=False,fontsize=10)
    return footer(f,'Each marker uses a conditional law at ρ = 3/4. Coincident points overlap. Neither the guides nor the chart supply a motion law.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-02.pdf',metadata={'CreationDate':None,'Title':'Memory in motion • Hidden return 02'}) as pdf:
        for i,fn in enumerate((graph,post,curves,loss,cells),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
