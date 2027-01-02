"""Deterministic print plate, Python 3.12, Matplotlib 3.10.8."""
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.lines import Line2D
from math import sqrt
import numpy as np
import replay as w
ink,sea,red,gray='#142F3D','#006D6A','#B34322','#486570'
mpl.rcParams.update({'font.size':10,'text.color':ink,'axes.labelcolor':ink,'xtick.color':gray,
 'ytick.color':gray,'axes.edgecolor':gray,'pdf.fonttype':42,'svg.hashsalt':'obelisk',
 'axes.spines.right':False,'axes.spines.top':False,'axes.linewidth':.7})
fig=plt.figure(figsize=(11,9.1))
def txt(x,y,s,size=10,color=ink,**kw):
    fig.text(x,y,s,fontsize=size,color=color,**kw)
def rule(y,width=0.7):
    fig.add_artist(Line2D([.06,.95],[y,y],transform=fig.transFigure,color=ink,lw=width))
rule(.969,2.8)
txt(.06,.935,'OBELISK    /    FIBONACCI                                        SIX ACTIVE STRANDS    ·    FIXED TOTAL VACUUM',10,sea,weight='bold')
txt(.06,.879,'One missing edge and one shared effect',25,family='serif')
txt(.06,.845,'A braid determines the five column amplitudes. A joint measurement must realize all five effects on the same input.',10.5)
def head(x,y,s): txt(x,y,s,12,weight='bold')
head(.06,.79,'A    Row and column fusion trees')
head(.56,.79,'B    Matched shuffle   σ₄ σ₂ σ₃')
def tree(y,groups,caption):
    ax=fig.add_axes([.055,y,.427,.115])
    ax.axis('off')
    xy={j:(j,1) for j in range(6)}
    for j in range(6):
        ax.text(j,1.16,'τ',ha='center',fontsize=12)
    for k,(children,x,h,name) in enumerate(groups):
        xy[6+k]=(x,h)
        for ch in children:
            u,v=xy[ch]
            ax.plot([u,x],[v,h],color=sea if k<4 else ink,lw=1.7)
        ax.scatter(x,h,s=15,c=ink,zorder=4)
        ax.text(x+.14,h-.12,name,fontsize=10,color=ink,bbox=dict(facecolor='white',edgecolor='none',pad=0.6))
    ax.set(xlim=(-.35,5.35),ylim=(-.69,1.49))
    ax.text(0,-.57,caption,color=gray,fontsize=9)
tree(.654,[((0,1),.5,.6,'i'),((4,5),4.5,.6,'j'),((6,2),1.25,.18,'t'),((3,7),3.75,.18,'t'),((8,9),2.5,-.22,'1')],'Two triples    /    t = 1 gives e,  t = τ gives the code')
tree(.517,[((0,1),.5,.53,'x'),((2,3),2.5,.53,'y'),((4,5),4.5,.53,'z'),((6,7,8),2.5,-.18,'1')],'Three pairs    /    x, y, z fuse to vacuum')
ax=fig.add_axes([.611,.564,.334,.195])
phi=(1+sqrt(5))/2
labels=['000','011','110','101','111']
vals=w.labels(w.mat((4,2,3))[0])
for j,i in enumerate((0,1,3,2,4)):
    a,b=w.real(vals[i]); x=a+b*phi
    col=red if i==4 else sea
    ax.barh(4-j,x,color=col,height=.55)
    ax.text(x+.008,4-j,f'{a} {("+" if b>0 else "−")} {abs(b)}φ',va='center',color=col,fontsize=10)
ax.set(yticks=range(5),yticklabels=['111','110','101','011','000'],xlabel='Squared weight',xlim=(0,.45))
ax.set_xticks(np.arange(0,.41,.1));ax.tick_params(axis='y',length=0)
rule(.495)
head(.06,.454,'C    Completion of three charge readouts')
head(.56,.454,'D    A sharp visibility threshold')
txt(.06,.412,'T is the shared effect on 111.  Write S = X + Y + Z.',10.5)
for j,(slot,s) in enumerate(zip(['000','011','101','110','111'],
 ['I − (S − T) / 2','(S − 2X − T) / 2','(S − 2Y − T) / 2','(S − 2Z − T) / 2','T'])):
    txt(.06,.37-.034*j,slot,11,red if j==4 else sea,family='monospace',weight='bold')
    txt(.125,.37-.034*j,s,11)
txt(.06,.185,'All five operators must be positive simultaneously.',10,weight='bold')
txt(.06,.10,'P and Q test adjacent vacuum channels. Their lines have\noverlap 1/φ. Mix X = (I + Q)/2, Y = (I + P)/2, Z = (P + Q)/2\nwith a fair bit at visibility r.',9.6,gray,linespacing=1.44)
ax=fig.add_axes([.615,.176,.323,.235])
c=1/phi
r=np.linspace(0,1,501)
r0=4/(1+3*c+sqrt((1+3*c)**2+8*(c-1)))
d=(1-r*r)/4-np.maximum(0,r*c-(1-r)/2)*(1-r*c)/2
ax.axhline(0,color=gray,lw=.75)
ax.axvline(r0,color=red,ls='--',lw=1)
ax.fill_between(r,0,d,where=d>=0,color=sea,alpha=.09)
ax.fill_between(r,0,d,where=d<=0,color=red,alpha=.1)
ax.plot(r,d,color=ink,lw=2)
ax.scatter(r0,0,color=red,s=30,zorder=4)
ax.text(.04,.07,'Feasible',color=sea,weight='bold')
ax.text(r0-.02,.205,'r* ≈ 0.782742',color=red,ha='right')
ax.set(xlim=(0,1),ylim=(-.135,.28),xlabel='Visibility  r',ylabel='Upper difference determinant')
txt(.56,.093,'Above the root every pair still passes. A negative determinant\nexcludes a common preparation in the vacuum sector.',9.6,gray,linespacing=1.4)
rule(.069)
txt(.06,.034,'A–B   Exact F and R calculation, rightmost generator first.      C–D   Binary labels 0 = vacuum, 1 = τ. See Theorem D.',9,gray)
fig.savefig('plate.pdf',metadata={'CreationDate':None,'ModDate':None})
fig.savefig('plate.svg',metadata={'Date':None})
from pathlib import Path
svg=Path('plate.svg')
svg.write_text(''.join(line.rstrip()+'\n' for line in svg.read_text().splitlines()))
