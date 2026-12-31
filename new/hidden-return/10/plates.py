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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return10','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  10',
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
def orders():
    f=plate(1,'A noisy target first fits at order sixteen','At each length, choose the best possible weighted mixture. Every entry has the same absolute correlation.')
    d=load('limits')['orders']
    p=np.arange(8,17)
    r=[float(F(d[str(i)])) for i in p]
    a=field(f,.105,'Maximum magnitude at fixed length',.493)
    a.plot(p,r,lw=1.5,color=dim,zorder=1)
    a.scatter(p,r,s=115,color=[rust if i==16 else plum if i==10 else teal for i in p],zorder=3)
    a.axhline(r[-1],ls='--',color=rust,lw=1)
    a.set(xticks=p,xlabel='Common word length',ylabel='Correlation magnitude',ylim=(.272,.2786))
    a.ticklabel_format(axis='y',useOffset=False)
    for i,j in [(10,2),(16,8),(12,4),(9,1)]:
        a.annotate(d[str(i)],(i,r[j]),xytext=({9:8,10:-21,12:-15,16:-24}[i],{9:0,10:10,12:-22,16:10}[i]),textcoords='offset points',color=ink,fontsize=11,bbox=dict(fc=paper,ec='none',pad=1.3))
    f.text(.65,.66,'Two close values',weight='bold',size=14)
    for j in (2,8):
        y=.565 if j==2 else .412
        f.text(.65,y,'Order '+str(j+8)+'    '+d[str(j+8)],color=plum if j==2 else rust,weight='bold')
        f.text(.65,y-.069,f'{r[j]:.10f}',family=mono,size=20)
    f.text(.65,.21,'Difference   2 / 146415',size=14,weight='bold')
    return footer(f,'Sign pattern  − − + + − + − + + −   in order AC, AB, CB, BB′, AA′, CC′, AB′, CB′, BA′, BC′. The endpoint pair AC is constrained at every delay.')
def masks():
    f=plate(2,'Which step menus have a cutoff?','Three reusable probes. Both local comparisons may be requested. Teal marks a proved common period of twelve.')
    data=load('summary')['menus']
    for z in range(2):
        a=field(f,.085+.46*z,['Arbitrary endpoint correlation','Zero endpoint correlation'][z])
        for i in range(8):
            v=data[str(z)+'-'+str(i)]
            k=sum(bool(t) for t in v.values())
            a.bar(i,len(v),color=shade,zorder=2);a.bar(i,k,color=teal,zorder=3)
            a.text(i,len(v)+1,f'{k}/{len(v)}',ha='center',size=10,color=ink,weight='bold')
        a.set(xticks=range(8),xlabel='Requested one-step products',ylim=(0,40),ylabel='Number of subsets' if z==0 else '')
    return footer(f,'Gray marks cases outside these templates. Among all 35 four-step menus only two need the whole-orbit argument at arbitrary correlation.')
def clocks():
    f=plate(3,'A shared period can exceed each orbit','Wait order is a common return time. A single initial draw selects four dates, three dates or a constant word.')
    for i in range(13):
        x=.163+.061*i
        f.text(x,.676,str(i),ha='center',family=mono,size=12)
        for j,n in enumerate((4,3)):
            y=.548-.12*j
            f.add_artist(FancyBboxPatch((x-.023,y-.029),.046,.071,boxstyle='round,pad=.003',fc=(teal if j==0 else plum) if i%n==0 else shade,ec='none',transform=f.transFigure))
            f.text(x,y,str(i%n),size=14,ha='center',weight='bold',color='white' if i%n==0 else ink)
    for y,s in [(.676,'Waits'),(.548,'Q'),(.428,'R')]:f.text(.058,y,s,weight='bold')
    f.text(.058,.285,'Why not order eight?',size=15,weight='bold')
    f.text(.058,.216,'Every eight-date law has S ≤ 4. The noisy mixture reaches 389/96.',size=16,color=rust)
    return footer(f,'The three weights are 111/128, 1/8 and 1/128. At each starting point W acts within one component. Colored cells mark phase zero.')
def windows():
    f=plate(4,'A longer look exposes the failed tail','Each trial has its own input. At radius h, the signed endpoint product mean must equal 1/(2h + 1).')
    for j,h in enumerate((2,4)):
        d=load('turn')[h-1]
        a=field(f,.092+.46*j,'Radius '+str(h)+'   /   k = '+d['delta'],.39)
        l=np.arange(-h-3,h+4)
        v=[float(F(d['lag'][int(i)])) for i in l]
        a.axhline(0,color=ink,lw=1.2);a.axhline(float(F(d['delta'])),color=teal,ls='--')
        a.bar(l,v,color=[rust if abs(i)>h else teal for i in l],zorder=2)
        a.set(xticks=l,xlabel='Signed lag in waits',ylim=(-.24,.24),ylabel='Mean product' if j==0 else '')
        a.tick_params(axis='x',labelsize=10)
    return footer(f,'Orange denotes a mismatch. A stationary law can fit every displayed teal bar, but the four steps BB′, AA′, AB′ and BA′ forbid a nonzero tail.')
def rays():
    f=plate(5,'One symmetry class remains open','On a sign ray, scale all ten products together. The labels at left give the exact maximum unless marked open.')
    d=load('limits')['stats']
    a=f.add_axes([.126,.215,.44,.46])
    keys=sorted(set(d)-{'gap'},key=F)+['gap']
    a.barh(range(8),[d[k] for k in keys],color=[teal]*7+[rust])
    a.set(yticks=range(8),yticklabels=keys[:-1]+['Open'],xlim=(0,490),xlabel='Labeled sign patterns')
    a.invert_yaxis();a.tick_params(length=0)
    for i,k in enumerate(keys):a.text(d[k]+8,i,str(d[k]),va='center')
    f.text(.62,.612,'16 patterns still unresolved',weight='bold',size=14)
    for j,(label,value,c) in enumerate([('Feasible through','63/227',teal),('Impossible above','7/25',rust)]):
        y=.504-.175*j
        f.text(.62,y,label,color=dim);f.text(.62,y-.075,value,size=23,weight='bold',color=c)
    return footer(f,'The largest cube with independent absolute limits has radius 1/5. All ten entries can then be realized with four dates.')
def fifth():
    f=plate(6,'One more step can force eighteen waits','Retain the same two local products and the same AC tail. Omit just the named comparison in each control.')
    d=load('deletions')
    a=field(f,.092,'Wait order of a certified plan',.53)
    y=[18]+[d[str(j)]['order'] for j in [3,4,6,8,9]]
    a.bar(range(6),y,color=[rust]+[teal]*5,zorder=2,width=.62)
    a.set(xticks=range(6),xticklabels=['All five','−BB′','−AA′','−AB′','−BA′','−BC′'],yticks=[0,4,8,12,16,20],ylim=(0,20))
    for i,z in enumerate(y):a.text(i,z+.55,z,ha='center',weight='bold')
    a.axhline(12,ls='--',color=plum,lw=1.5)
    f.text(.67,.647,'Five requested steps',weight='bold',size=14)
    for i,(label,v) in enumerate(zip(['BB′','AA′','AB′','BA′','BC′'],[290,-480,-308,425,-575])):
        f.text(.67,.562-.071*i,label,family=mono,color=teal,size=14)
        f.text(.91,.562-.071*i,str(v)+' / 993',ha='right',family=mono,size=14)
    return footer(f,'AC = −110/993 at every lag. The other local products are AB = 15/993 and CB = 128/993. The dashed line marks the four-step cutoff.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-10.pdf',metadata={'CreationDate':None,'Title':'Noisy steps • Hidden return 10'}) as pdf:
        for i,fn in enumerate((orders,masks,clocks,windows,rays,fifth),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
