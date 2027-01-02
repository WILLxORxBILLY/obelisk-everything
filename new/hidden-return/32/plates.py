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
 'svg.hashsalt':'HR32','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      32',weight='bold',size=11,color=green)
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
from build import F0,W,z,gate,joint,q0,L,E,per,read,cal
def plain(ax):
    ax.set_xticks([]);ax.set_yticks([])
    for s in ax.spines.values(): s.set_visible(False)
def label(ax,x,y,s,color=ink,size=14,weight='normal'):
    ax.text(x,y,s,transform=ax.transAxes,color=color,size=size,weight=weight,va='top')
with PdfPages(base/'Atlas-32.pdf')as book:
    info=read('data/balance.json')
    a=np.array(info['profile'])
    f=start(1,'The test for a fixed mixture','Only uniform weights can prepare a state invariant under all eight turns at the six-turn deadline.')
    ax=plane([.076,.20,.53,.47]);ax.set_title('Ranks on 135 inputs',pad=18)
    for k,c in [(3,violet),(4,green)]:
        for j,v in enumerate(a[:,k]):
            x=j+(k-3.5)*.4
            ax.bar(x,v,width=.36,color=c)
            ax.text(x,v+3,str(v),ha='center',color=c,size=11)
    ax.set_ylim(0,157);ax.set_xticks(range(7));ax.set_xlabel('Turn budget')
    ax=plane([.67,.19,.30,.50]);plain(ax)
    label(ax,0,.99,'Answer rows',violet,17,'bold');label(ax,0,.86,'Single and product signs\nfrom every allowed tape.')
    label(ax,0,.62,'Initial-turn differences',green,17,'bold')
    label(ax,0,.49,'Compare each tape with the\nsame tape after one turn.')
    label(ax,0,.25,'135 − 134 = 1',red,21,'bold')
    label(ax,0,.10,'Only the constant column remains.')
    end(1,'This limits invariant mixtures of writes. It does not require the uniform mixture to be invariant.')
    f=start(2,'A real cut fails. A complex cut survives balance.','An eleven-site relation blocks equal real magnitudes. Phases can satisfy both that relation and all 135 lengths.')
    ax=plane([.056,.15,.42,.54]);plain(ax)
    label(ax,0,.99,'The eleven coordinates',ink,18,'bold')
    label(ax,0,.85,'The value at 6 equals the sum of\nthe ten entries on the right.')
    ax.set_xlim(0,7);ax.set_ylim(0,6)
    for j,x in enumerate(info['odd']):
        u,v=(.45,2.55) if not j else (2+(j-1)%5,3.15-1.13*((j-1)//5))
        c=green if j==0 else violet;ax.scatter(u,v,s=980,color=c)
        ax.text(u,v,str(x),ha='center',va='center',color='white',weight='bold',size=12)
    ax.text(1.2,2.55,'=',ha='center',va='center',size=22)
    label(ax,0,.19,'Eleven signs have odd sum.\nNo real unit vector can pass.',red,15)
    ax=plane([.515,.155,.44,.51]);ax.set_aspect('equal')
    ax.add_patch(Circle((0,0),1,color=gray,fill=False,lw=1.5));ax.axhline(0,color=gray);ax.axvline(0,color=gray)
    ax.set_xlim(-1.5,1.5);ax.set_ylim(-1.29,1.29)
    for (x,y),k in Counter(zip(np.round(z.real*np.sqrt(135),5),np.round(z.imag*np.sqrt(135),5))).items():
        ax.scatter(x,y,color=green,s=9*k+32)
        ax.text(1.24*x,1.23*y,str(k),va='center',ha='center',color=green,weight='bold')
    plain(ax);ax.set_title('Phase multiplicities   /   √135 z',color=green)
    end(2,'The complex example passes a necessary test. The next plates ask what the changed device can actually deliver.')
    f=start(3,'One exact turn, then a measurable error','The displayed experiment starts at 66. Apply 32, then 8, with all residual phases +1. Ask twice at the selected cut.')
    V=W;ix=np.arange(135);T=q0[:,None]*q0[None,:]
    tables=np.array(cal['calibrated'])[:,0]
    for j in range(3):
        if j:
            cmd=[32,8][j-1];V=gate(V,cmd,1);ix=per[cmd][ix]
        k=E.index(66)
        q=np.array(D['first'])[:,1-D['comparison'][0][E[ix[k]]]]/225
        Y=T+np.tensordot(abs(F0@V[:,k])**2,tables-T,axes=1)
        err=Y-np.outer(q,q)
        ax=plane([.074+.315*j,.244,.248,.403])
        ax.imshow(err,vmin=-.023,vmax=.023,cmap='BrBG')
        ax.set_title('Cut %d    ·    position %d'%(j,E[ix[k]]),size=14,pad=14)
        ax.set_xticks(range(3),['R','A','D']);ax.set_yticks(range(3),['R','A','D'])
        for y,x in np.ndindex((3,3)):
            r=err[y,x];ax.text(x,y,'0' if abs(r)<1.e-9 else '%+.5f'%r,ha='center',va='center',size=11,color='white' if abs(r)>.012 else ink)
        ax.set_xlabel('TV  %.7f'%(abs(err).sum()/2),labelpad=12,color=green if j<2 else red)
    end(3,'Delivered minus required probability. Rows are first answers. Columns are second answers. R is return, A other agreement, D disagreement.')
    f=start(4,'One invisible direction cannot fit the detector','Subtract the fresh write at each endpoint. Track the rank as one further gate acts on the differences.')
    ax=plane([.085,.214,.54,.463]);v=read('data/escape.json')['progress']
    ax.bar(range(9),v,color=[green if i<=2288 else red for i in v]);ax.axhline(2288,color=ink,ls='--',lw=1.3)
    ax.set_xticks(range(9),['Base']+list(map(str,L)));ax.set_ylim(0,2650)
    for i,x in enumerate(v):ax.text(i,x-142,str(x),ha='center',color='white',weight='bold',size=10)
    ax.set_xlabel('Added conjugate family    /    all phases +1')
    ax=plane([.67,.19,.30,.50]);plain(ax)
    label(ax,0,.98,'2,288',ink,23,'bold');label(ax,0,.84,'Six-turn ceiling at width 49.')
    label(ax,0,.64,'2,399',red,23,'bold');label(ax,0,.50,'Exact rank after two turns.')
    label(ax,0,.30,'2,402',violet,23,'bold');label(ax,0,.16,'Augmented rank. The sign cannot\nbe fitted on 2,401 coordinates.')
    end(4,'Intermediate bars are certified lower bounds. Every other phase choice contains this entire displacement space.')
    f=start(5,'Generic histories fill the register too quickly','Exact polynomial witnesses cover widths 13 to 49. Specially designed encodings can escape this test.')
    ax=plane([.09,.207,.53,.46]);v=read('data/generic.json')
    x=np.arange(13,50);y=[len(v[str(i)]) for i in x]
    ax.step(x,y,where='mid',color=green,lw=2.3);ax.scatter(x,y,s=25,color=green)
    ax.set_yticks([2,4,6,8,10,12,14,16,18]);ax.set_xticks([13,19,25,31,37,43,49]);ax.set_xlabel('Persistent quantum dimension')
    ax.set_ylabel('Word blocks to saturation');ax.set_ylim(1,19)
    ax.axhline(8,color=violet,ls='--')
    ax=plane([.67,.19,.30,.5]);plain(ax)
    label(ax,0,.96,'One block',ink,17,'bold');label(ax,0,.83,'135 differences, one per input.')
    label(ax,0,.63,'Eight singleton words',violet,17,'bold');label(ax,0,.50,'Sufficient through width 32.')
    label(ax,0,.30,'Up to ten extra pairs',green,17,'bold');label(ax,0,.17,'A total of 18 blocks at width 49.')
    end(5,'A generic rank is a statement about a full-measure set of designs. The minimum with unrestricted private history remains open.')
for path in base.glob("0*.svg"):
    path.write_text('\n'.join(line.rstrip() for line in path.read_text().splitlines())+'\n')
