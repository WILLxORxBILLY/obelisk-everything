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
 'svg.hashsalt':'HR33','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      33',weight='bold',size=11,color=green)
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
from chart import E,L,B,per
def get(n):return json.load(open(f'data/{n}.json'))
with PdfPages(base/'Atlas-33.pdf')as book:
    f=start(1,'A private change the detector misses','Position 6 moves to 38 under command 32. The diagonal of the difference vanishes exactly.')
    K=np.array(get('reader')['K'])
    M=40*K[np.ix_(per[32],per[32])]+5*K
    assert not M.diagonal().any()
    for j,(Z,label)in enumerate([(40*K,'Initial correction'),(M-5*K,'Carried to 38'),(M,'Carried − fresh')]):
        ax=plane([.048+.319*j,.236,.265,.465])
        im=ax.imshow(Z,vmin=-4320,vmax=4320,cmap='BrBG',interpolation='nearest')
        ax.set_title(label,pad=9)
        ax.set_xticks([0,67,134]);ax.set_yticks([0,67,134])
    f.colorbar(im,cax=plane([.30,.173,.40,.018]),orientation='horizontal',ticks=[-4320,-2160,0,2160,4320])
    end(1,'Model B   /   Rows and columns in grade order. Divide by 69,120 × 10⁶ for the density correction. All frame expectations agree.')
    f=start(2,'One path can return as the span grows','The rank counts all before-release histories, taken against fresh writes at their endpoints.')
    a=plane([.092,.214,.49,.455]);r=np.array(get('growth'))
    t=np.arange(1,7)
    for k,c,label in [(0,violet,'Distinct translates'),(1,red,'A · constant'),(2,green,'B · position')]:
        a.plot(t,r[:,k],marker='o',lw=[1,6,2][k],ms=[6,10,5][k],ls='--'if k==0 else '-',color=c,label=label)
    a.set_yscale('log',base=2);a.set_yticks([2,8,32,128,512],['2','8','32','128','512'])
    a.set_xlabel('Maximum word length');a.set_ylabel('Count   /   log scale')
    a.grid(axis='y',color=gray);a.legend(ncol=3,loc='lower center',bbox_to_anchor=(.5,1.01),fontsize=11,frameon=False)
    for i,v in enumerate([['Turns','Orbit','A','B']]+[[j+1,*z]for j,z in enumerate(r)]):
        for j,u in enumerate(v):
            f.text(.67+j*.085,.667-i*.072,str(u),ha='center',size=15,color=[ink,violet,red,green][j],weight='bold'if i==0 else 'normal')
    end(2,'Both constructions carry 50 levels. The 506 independent directions at six turns are dimensions of an operator space.')
    f=start(3,'The last site that might escape','Removing three destinations can isolate a center. Both of its moving neighbors still see recovered sites.')
    a=plane([.04,.16,.49,.54]);a.set_xlim(-.25,3.4);a.set_ylim(-2.65,2.65);a.axis('off')
    for i,x in enumerate([38,70]):
        y=1.3-2.6*i
        a.plot([.18,1.31],[0,y],color=red,lw=2)
        a.text(.55,y*.43+.12*(1-2*i),str(6^x),color=red)
        for j,v in enumerate([x^u for u in L if B(x,u) and x^u!=6]):
            h=y+(j-1.5)*.58
            a.plot([1.31,2.8],[y,h],color=gray,lw=2)
            a.text(2.85,h,str(v),va='center',color=green,weight='bold')
        for u,k,m in [(.18,0,6),(1.31,y,x)]:
            a.scatter([u],[k],s=1650,color=red,zorder=3)
            a.text(u,k,str(m),color='white',va='center',ha='center',zorder=4,weight='bold')
    f.text(.56,.663,'All 16 triples   /   center first',weight='bold')
    for i,z in enumerate(get('geometry')['traps']):
        f.text(.56+.217*(i//8),.598-.055*(i%8),'   '.join(f'{v:3}'for v in z),family='monospace',color=red if not i else ink)
    end(3,'Numbers on the two rust links denote commands. All node labels are grades. A one-dimensional error cannot persist at the center.')
    f=start(4,'A surviving row still fails the activity test','400 local sign assignments for a proposed moving blind error line. Color denotes kernel dimension.')
    Z=get('local')
    a=plane([.056,.235,.57,.45]);a.axis('off')
    for i,z in enumerate(Z):
        a.scatter(i%25,15-i//25,c=[gray,green,red,violet][z[3]],s=165,marker='s')
    for i,(k,c) in enumerate([(0,sub),(1,green),(3,violet)]):
        f.text(.70,.637-.145*i,str(sum(v[3]==k for v in Z)),size=26,color=c)
        f.text(.70,.59-.145*i,'patterns of nullity '+str(k),color=c)
    f.text(.073,.191,'Enumeration order   /   left to right, then top to bottom',color=sub)
    end(4,'All surviving rows give zero on every proposed active letter. Selected identities on the blind image are hypotheses.')
    f=start(5,'Two releases and one fixed detector','At position 6 the sign is positive. Command 32 leaves the sign unchanged. Command 1 followed by 2 can change it.')
    for j,x in enumerate([6,6^32]):
        a=plane([.075+.46*j,.205,.365,.455])
        # Compare a same-cut read with the path 32,1,2 from 6.
        y=x
        if j:
            for u in [1,2]:y^=u*B(u,y)
        law=lambda z:np.array(D['first'])[:,1-B(1,z)]
        A=np.outer(law(6),law(y))
        a.imshow(A,cmap='GnBu',vmin=0,vmax=15000)
        for (k,l),v in np.ndenumerate(A):a.text(l,k,str(v),ha='center',va='center',color='white' if v>9700 else ink,size=16)
        a.set_xticks(range(3),['Return','Other','Differ']);a.set_yticks(range(3),['Return','Other','Differ'])
        a.set_title('Cuts at 6 and '+str(y),pad=10)
    end(5,'First answer in rows. Divide each count by 50,625. A fresh replacement gives the same table despite the private difference.')
for path in base.glob("0*.svg"):
    path.write_text('\n'.join(line.rstrip() for line in path.read_text().splitlines())+'\n')
