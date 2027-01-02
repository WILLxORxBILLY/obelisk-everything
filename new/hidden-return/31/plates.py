"""Generate five research plates from exact replay data. No geometry inferred."""
import json
import os
os.environ['SOURCE_DATE_EPOCH']='1798588800'
from pathlib import Path
from fractions import Fraction
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch,Circle
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np
from collections import Counter
D=json.load(open('../30/data/carrier.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR31','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      31',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   05',ha='right',size=11,color=sub)
    f.text(.044,.842,title,fontsize=29,family='DejaVu Serif')
    f.text(.045,.785,subtitle,color=sub,fontsize=14)
    return f
def end(i,foot):
    f.text(.045,.045,foot,color=ink,fontsize=12)
    f.add_artist(plt.Line2D([.045,.955],[.095,.095],color=gray,transform=f.transFigure))
    book.savefig(f)
    f.savefig(base/f'{i:02d}.svg',metadata={'Date':None})
    f.savefig(base/f'{i:02d}.png',dpi=144)
    plt.close(f)
def plane(at):return f.add_axes(at)
def label(ax,t):ax.set_title(t,pad=18,size=16)
from matplotlib.patches import Rectangle,FancyBboxPatch
import csv
def axes():return plane([.103,.212,.359,.46]),plane([.588,.212,.354,.46])
def style(a,x,y):
    a.set_xlabel(x,labelpad=7);a.set_ylabel(y,labelpad=7)
    a.grid(color=gray,lw=.75);a.set_axisbelow(True)
import solver as sv
from matplotlib.colors import LinearSegmentedColormap
z=json.load(open('data/lift.json'))
words=json.load(open('data/words.json'))
m,ids,meta,den=sv.allrows()
grid,Y=sv.certificate(m,ids,den)
Z=(Y.T@grid)/2**49
K=sv.unstack(Z)
cmap=LinearSegmentedColormap.from_list('entry',[red,white,green])
with PdfPages(base/'Atlas-31.pdf') as book:
    f=start(1,'How strong can both releases be?','The horizontal and vertical scales show contrasts. The requested pair lies in the small red corner.')
    a,b=axes()
    u=np.geomspace(1/3e7,1/15,800)
    t=223/225*(1-2240/171*u)/(14+9170000*u)
    req=1/15
    for i,ax in enumerate([a,b]):
        ax.set_facecolor('#f9eaca')
        ax.fill_betweenx(u,1e-10,t,color='#82cabb')
        ax.fill_betweenx(u,1/(100/9+385*2976/16220*u),req,color='#eea079')
        ax.scatter([req],[req],s=74,color=red,clip_on=False,zorder=10)
        style(ax,'First contrast','Second contrast')
        if i==0:
            ax.set(xscale='log',yscale='log',xlim=(u[0],req),ylim=(u[0],req))
            ax.scatter([1/3200],[1/3200],s=48,c=ink)
            ax.text(.029,.83,'Certified',transform=ax.transAxes,color=ink)
            ax.text(.66,.48,'Open',transform=ax.transAxes,color=ink)
            label(ax,'35-level construction')
        else:
            ax.set(xlim=(.058,req),ylim=(.045,req))
            ax.text(.60,.83,'Excluded',transform=ax.transAxes,c='#812a13')
            ax.text(.10,.27,'Open',transform=ax.transAxes,c=ink)
            label(ax,'Enlarged strong corner')
    end(1,'Gold remains open. The red region excludes these preparations and pre-release gates for all instruments. Other designs may work.')
    f=start(2,'What a fresh write forgets','Start at position 90. After turns 32, 16, 1 and 128 the visible position is 75 in both records.')
    x=90;k=K[sv.E.index(x)]
    for i in words[0]:
        x=sv.turn(i,x)
        u=sv.gates[i]/8
        k=u@k@u.T
    assert x==75
    q=K[sv.E.index(x)]
    matrices=[k,q,k-q]
    top=max(np.max(abs(m.real+m.imag))for m in matrices)
    for j,(mat,name)in enumerate(zip(matrices,['Arriving correction','Fresh write','Difference'])):
        ax=plane([.055+.308*j,.198,.27,.47])
        ax.imshow(mat.real+mat.imag,cmap=cmap,vmin=-top,vmax=top,interpolation='nearest')
        ax.set_xticks([0,17,34]);ax.set_yticks([0,17,34]);label(ax,name)
    end(2,f'Real plus imaginary entries in a common basis. Teal is positive. The difference has Frobenius norm about {np.linalg.norm(k-q):.3f} before scaling.')
    f=start(3,'The 15 starting comparisons','Each seed covers every permitted prelude up to its remaining budget. The three earliest seeds carry most of the rows.')
    a=plane([.083,.22,.855,.46])
    y=[r['count'] for r in meta]
    a.bar(range(15),y,color=[green if r['d']==2 else blue if r['d']==4 else red for r in meta],width=.72)
    for i,v in enumerate(y):a.text(i,v+3,v,ha='center',weight='bold',size=12)
    a.set_xticks(range(15),[r['seed'] for r in meta]);a.set_ylim(0,108)
    style(a,'Singular label of seed','Different operator rows')
    end(3,'Teal has four turns left, blue has two, rust has none. The 396 rows address 107 distinct singular labels.')
    f=start(4,'Why prefix 23 matters','Every physical prefix contributes at most 50 directions. The first 22 settings attain that bound.')
    a,b=axes()
    x=np.arange(1,24)
    a.bar(x,np.minimum(x*50,1105),color=[green]*22+[red])
    a.axhline(1105,ls='--',color=ink,lw=1.3)
    a.set_xticks([1,5,10,15,20,23])
    label(a,'Certified span');style(a,'Prefix settings','Dimension')
    m0=m[0,1225:].reshape(35,35)/den[0,1]
    b.imshow(m0,cmap=cmap,vmin=-.19,vmax=.19,interpolation='nearest')
    b.add_patch(Rectangle((10,12),2,2,fill=False,edgecolor=ink,linewidth=1.4))
    b.set_xticks([0,11,24,34]);b.set_yticks([0,13,24,34]);label(b,'Forced imaginary component')
    end(4,'The boxed entry at row 13 and column 11 is −2,976 / 16,220 before scaling. Indices start at zero.')
    f=start(5,'No common preparation amplitude','At contrast 1/15 twice, density positivity caps the hidden amplitude below what the product score requires.')
    a=plane([.12,.28,.795,.385])
    x=np.linspace(.69,.99,200);y=(1-x)/385
    a.fill_between(x,0,1000*y,color='#a9d7c7')
    bound=1000*2976/16220/225
    a.fill_between(x,bound,1.08,color='#ebaf89')
    a.axvspan(.69,100/135,color=gray);a.axvline(100/135,ls='--',color=ink)
    a.text(.754,.935,'Required by the pair',color='#792e13',weight='bold')
    a.text(.76,.155,'Allowed by rays',weight='bold')
    a.annotate('Gap',xy=(.842,.64),xytext=(.903,.47),arrowprops={'arrowstyle':'->','color':ink},color=ink)
    style(a,'Weight on the frame mixture','1,000 × amplitude')
    a.set_ylim(0,1.08);a.set_xlim(.69,.99)
    end(5,'Gray fails the first marginal. Every feasible point must lie in both colored regions to the right of the dashed line.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
print('Five plates rendered')
