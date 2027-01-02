"""Deterministic print plate, Python 3.12, Matplotlib 3.10.8."""
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.lines import Line2D
import numpy as np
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
from matplotlib.patches import FancyBboxPatch, Circle
txt(.06,.935,'OBELISK    /    NON-ABELIAN FUSION                                         GLOBAL DESCENT     ·     02',10,sea,weight='bold')
txt(.06,.88,'What survives a change of partition?',25,family='serif')
txt(.06,.841,'Two exact regimes. Each comparison uses full local morphisms and a single represented output contract.',11,gray)
rule(.811)
txt(.06,.773,'A    /    FIBONACCI      ·      TOTAL τ',10,sea,weight='bold')
txt(.536,.773,'B    /    A PASSIVE REFERENCE',10,sea,weight='bold')
txt(.06,.726,'Two ways to join the same charges',15,family='serif')
def line(a,b,c,d,color=ink,lw=1.2):
    fig.add_artist(Line2D([a,c],[b,d],transform=fig.transFigure,color=color,lw=lw))
def label(x,y,t,c=ink,z=11):
    txt(x,y,t,z,c,ha='center',va='center')
for i,x in enumerate([.112,.342]):
    for j in range(2):
        line(x-.026,.661-.077*j,x+.086,.661-.077*j,gray,.7)
        line(x+.060*j,.538,x+.060*j,.70,gray,.7)
        for k in range(2):
            u,v=x+.060*j,.661-.077*k
            yes=j^k==i
            fig.add_artist(Circle((u,v),.021,transform=fig.transFigure,color=sea if yes else '#e3eceb',zorder=2.1))
            label(u,v,'τ' if yes else '1','white' if yes else ink,13)
    label(x+.03,.510,'Pattern '+('A' if not i else 'B'),gray,10)
label(.257,.625,'↔',red,23)
txt(.06,.457,'Both diagonals give the same four totals. Only these',10)
txt(.06,.433,'two blocks join. One forced τ anywhere prevents it.',10)
txt(.536,.726,'One extra τ changes the grid',15,family='serif')
for i,v in enumerate(['Active output','Passive τ count','Index']):
    txt([.536,.689,.889][i],.672,v,9,gray,weight='bold')
for j,row in enumerate([('Vacuum','0','6'),('τ','1','1'),('Both','2','1')]):
    y=.626-j*.052
    line(.536,y+.028,.947,y+.028,'#b8c9cc',.7)
    for i,v in enumerate(row):txt([.536,.725,.897][i],y,v,11,red if v=='6' else ink)
txt(.536,.457,'Three columns, whole cables, two τ above one τ.',10)
txt(.536,.433,'Two passive τ’s preserve the full active algebra.',10)
rule(.397)
txt(.06,.357,'C    /    PERFECT MODULAR CATEGORY      ·      FREE OUTPUTS',10,sea,weight='bold')
txt(.06,.311,'A pure slide with two surviving pairs',15,family='serif')
for j,s in enumerate('PQ'):
    y=.249-.09*j
    label(.07,y,s)
    for i in range(7):label(.119+i*.055,y,str(i+1))
    for h in range(3):
        u=.119+.055*(2*h+j)
        fig.add_artist(FancyBboxPatch((u-.018,y-.022),.091,.044,'round,pad=.003,rounding_size=.02',
                       transform=fig.transFigure,fill=False,edgecolor=gray if h==1 else sea,lw=1 if h==1 else 2))
        if not j and h!=1:line(u+.028,y-.025,u+.083,y-.065,red,2)
txt(.06,.094,'Mask 101   ·   8 crossings   ·   index 729² = 531,441',10)
ax=fig.add_axes([.597,.151,.338,.167])
l=np.arange(25)
ax.step(l,np.minimum(l//4,5),where='post',lw=2,color=sea)
ax.set_xticks(l[::4])
ax.set_yticks(range(6))
ax.set(xlim=(0,24),ylim=(-.15,5.33),ylabel='Maximum log₇₂₉ index',xlabel='Pure word budget   /   11 strands')
ax.grid(axis='y',color='#dae4e4',lw=.65)
ax.set_axisbelow(True)
rule(.063)
txt(.06,.026,'A   Theorem J      B   Theorems A, I, J with Ng, Hexagon 2612.12609v1 for vacuum      C   Theorems G, H, L. Word cost only.',9,gray)
fig.savefig('paths.pdf',metadata={'CreationDate':None,'ModDate':None})
fig.savefig('paths.svg',metadata={'Date':None})
from pathlib import Path
svg=Path('paths.svg')
svg.write_text(''.join(line.rstrip()+'\n' for line in svg.read_text().splitlines()))
