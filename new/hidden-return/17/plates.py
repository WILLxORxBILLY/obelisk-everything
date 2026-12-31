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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return17','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  17',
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
def load(n):return json.loads(Path('data',n+'.json').read_text())
def arr(x):return np.vectorize(lambda v:float(F(v)))(x)
def first():
    f=plate(1,'A joint collision defeats every single read','Four disjoint positive languages. At some legal entrance they all occupy the same receiver point.')
    a=field(f,.058,'Any finite prelude',.36)
    a.grid(False)
    a.axis('off')
    a.set(xlim=(0,1),ylim=(0,1))
    for i in range(4):
        y=.87-.239*i
        a.text(.01,y,'(a'+'b'*i+'c)⁺',family=mono,va='center',size=16)
        a.annotate('',xy=(.83,.49),xytext=(.42,y),arrowprops=dict(arrowstyle='->',lw=2,color=teal))
    a.scatter([.89],[.49],s=2500,color=ink)
    a.text(.89,.49,'0',color='white',va='center',ha='center',size=18)
    a.text(0,-.11,'Positive powers can return to blank.',color=dim)
    a=field(f,.501,'Three available bits and the target',.43)
    a.grid(False)
    d=np.array([[1,0,0,1],[0,1,0,0],[0,0,1,0],[1,1,1,0]])
    for i,j in np.ndindex(d.shape):
        c=shade if d[i,j]==0 else rust if j==3 else teal
        a.add_patch(plt.Rectangle((j-.47,i-.47),.94,.94,color=c))
        a.text(j,i,d[i,j],color='white' if d[i,j] else ink,va='center',ha='center',size=18)
    a.set(xticks=range(4),xticklabels=['Bit 1','Bit 2','Bit 3','Verdict'],yticks=range(4),yticklabels=['Row '+str(i) for i in range(4)],xlim=(-.5,3.5),ylim=(3.5,-.5))
    return footer(f,'Each affine read has even parity down the rows. The verdict has odd parity. Two calls suffice and every proper subset needs at most one.')

def second():
    f=plate(2,'A vanished tag can be bought back','Eight actual table rows at the critical cut. Columns W and V are separate masked calls. Z fuses them.')
    d=load('cohort')
    a=field(f,.127,'One exterior across calls',.34)
    a.grid(False)
    for j,k in enumerate(['x','y','z']):
        for i,w in enumerate(d):
            a.add_patch(plt.Rectangle((j-.49,i-.46),.98,.92,color=shade if not w[k] else (teal if j<2 else rust)))
            a.text(j,i,w[k],ha='center',va='center',color='white' if w[k] else ink)
    a.set(xticks=range(3),xticklabels=['W','V','Z = tag'],yticks=range(8),yticklabels=[('U' if x['frame'] else 'E')+str(x['mask']) for x in d],xlim=(-.5,2.5),ylim=(7.5,-.5))
    a=field(f,.569,'Conditional loss of signs',.36)
    for i,(v,k,c) in enumerate([([1,1,0,1,1],'Tag',teal),([1,0,1,0,1],'W',rust)]):
        a.plot(range(5),v,'o-',lw=3,color=c,label=k,ms=9-i*4)
    a.legend(loc='center',frameon=True,ncol=2)
    a.set(ylim=(-.12,1.13),xticks=range(5),xticklabels=['Entry','W','W⊕V','Undo V','Blank'],yticks=[0,1],yticklabels=['0','1'])
    a.tick_params(axis='x',labelsize=10)
    return footer(f,'Uniform cohort. A five-point receiver can pay to reread V, decode W and unwind. Without a return port, it needs seven points.')

def third():
    f=plate(3,'Borrowing saves space inside the receiver','Eight compulsory replies and chronological undo. One payload basis state. Each slot holds one binary answer.')
    rows=[x for x in load('service') if x['k']==8]
    for j,(k,title,c) in enumerate([('points','Internal minimum',teal),('cells','Internal × exposed return classes',rust)]):
        a=field(f,.092+j*.464,title,.38)
        vals=[r[k] for r in rows]
        a.grid(False)
        a.bar(range(8),vals,width=.68,color=c)
        for i,z in enumerate(vals):a.text(i,z*1.1,str(z),ha='center',va='bottom',fontsize=11)
        a.set(yscale='log',ylim=(10 if j==0 else 250,1000 if j==0 else 4000),xticks=range(8),xlabel='Rereads available')
        ticks=[10,50,200,800] if j==0 else [300,600,1200,2400]
        a.set(yticks=ticks,yticklabels=ticks)
        a.minorticks_off()
        a.grid(axis='y',alpha=.35)
    return footer(f,'Log scales. The original source has 256 possible words throughout. If it must stay intact, charge that fixed factor instead.')

def fourth():
    f=plate(4,'A coherent receipt can direct a later question','Recover 00, 01 or 10 with one later W or V. The equal prior defines the reference test before that call.')
    a=field(f,.099,'Sharp exact score by apparatus',.342)
    v=[5/9,(3+2*np.sqrt(2))/9,2/3]
    a.bar(range(3),v,color=[dim,plum,teal],width=.59)
    for i,z in enumerate(v):a.text(i,z+.012,'%.4f'%z,ha='center',weight='bold')
    a.set(xticks=range(3),xticklabels=['Fixed log','Dim 2','Dim 3'],ylim=(0,.77),ylabel='Squared overlap')
    a=field(f,.551,'Unrestricted receipt at worst error ε',.388)
    x=np.linspace(0,.4,2001)
    y=np.minimum(x,1/3)
    a.plot(x,(np.sqrt(2*(1-y))+np.sqrt(y))**2/3,color=teal,lw=3)
    a.axvline(1/3,color=rust,ls=':')
    a.scatter([0,1/3],[2/3,1],s=62,c=rust,zorder=3)
    a.text(.328,.73,'1/3',ha='right',color=rust)
    a.set(xlabel='ε per launch',ylim=(.6,1.04),xlim=(-.01,.4))
    return footer(f,'The fixed log is a deterministic partition. A coherent write and future classical access are explicit additional capabilities.')

def fifth():
    f=plate(5,'Five readings leave two dangerous fibres','Basis reuse leaves 52 algebraic candidates. The pinned five-bit panel assigns a distinct code to every valid frame.')
    d=load('reuse')
    a=field(f,.076,'Occupancy by five-bit code',.439)
    v=[len(d['codes'][format(i,'05b')]) for i in range(32)]
    a.bar(range(32),[1]*32,color=teal,width=.8)
    a.bar(range(32),np.array(v)-1,color=rust,bottom=1,width=.8)
    a.set(xticks=[0,3,10,20,31],xticklabels=['00000','00011','01010','10100','11111'],ylim=(0,12),yticks=[0,1,4,8,11],xlabel='Raw response')
    a.tick_params(axis='x',labelsize=10)
    a.text(16,8,'20 false candidates',ha='center',color=rust)
    a.text(16,2,'32 valid frames',ha='center',color=teal)
    a=field(f,.589,'Sharp scalar call counts',.345)
    for i,(z,n) in enumerate([(5,'Valid promise'),(6,'Frame or reject'),(6,'Adaptive identity'),(7,'Fixed identity'),(9,'Keep first five, identify')]):
        a.barh(i,z,color=[dim,teal,teal,plum,rust][i])
        a.text(.19,i,n,va='center',color='white',size=11)
        a.text(z+.17,i,str(z),va='center')
    a.set(yticks=[],ylim=(4.6,-.6),xlim=(0,10),xlabel='Worst calls')
    return footer(f,'Scalar answers require a fixed calibrated product. Detecting a false table cannot establish the physical identity of the responding source.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-17.pdf',metadata={'CreationDate':None,'Title':'What brings a bit back? • Hidden return 17'}) as pdf:
        for i,fn in enumerate((first,second,third,fourth,fifth),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
