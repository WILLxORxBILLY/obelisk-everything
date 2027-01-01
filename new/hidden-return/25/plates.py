"""Generate six research plates from exact replay data. No geometry inferred."""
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
D=json.load(open('data/results.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR25','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      25',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   06',ha='right',size=11,color=sub)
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
from matplotlib.patches import Polygon,Ellipse
values={k:float(b[0])for k,b in D['values'].items()}
u,b,C,E,m=[values[k]for k in ('u','b','C','error','mid')]
cu=values['classical'];qu=values['qubit']
def axes():
    return plane([.105,.206,.354,.46]),plane([.585,.206,.355,.46])
def style(ax,x,y):
    ax.set_xlabel(x,labelpad=6);ax.set_ylabel(y,labelpad=8)
    ax.grid(color=gray,lw=.7);ax.set_axisbelow(True)
def traj(w,s,t):
    v=[(1,0)]
    for ch in w:
        x,y=v[-1];v.append(((x+y)*s,y*s) if ch=='A'else(x*t,(x+y)*t))
    return np.array(v)
def qmax(s):
    x=1/s-s
    return 2*x/(1+np.sqrt(1+4*x*x))
def node(ax,x,y,t,r,col):
    ax.add_patch(FancyBboxPatch((x-.93,y-.54),1.86,1.08,boxstyle='round,pad=.04,rounding_size=.16',ec=col,fc=col))
    ax.text(x,y+.16,t,size=14,weight='bold',ha='center',color='white')
    ax.text(x,y-.24,r,size=11.5,ha='center',color='white')
def edge(ax,p,q,c,rad=0):
    ax.add_patch(FancyArrowPatch(p,q,arrowstyle='-|>',lw=2,mutation_scale=17,color=c,connectionstyle=f'arc3,rad={rad}'))
with PdfPages(base/'Atlas-25.pdf',metadata={'Title':'Hidden return 25 | One bit at the optimum'}) as book:
    f=start(1,'One bit attains the limiting error','The gate opens fresh. Either wait spends the bit. Only repair after a move restores the first forecast.')
    l,r=axes();l.axis('off');l.set(xlim=(0,8),ylim=(0,6));label(l,'Private states and public gate')
    node(l,1.45,4.55,'Fresh','Open  ·  0.625',green)
    node(l,6.43,4.55,'Spent','Open  ·  0.550718',blue)
    node(l,4,.98,'Closed','Site advanced',ink)
    edge(l,(2.47,4.55),(5.4,4.55),ink)
    l.text(3.95,4.82,'A or B',ha='center')
    edge(l,(6.12,5.16),(6.74,5.16),blue,-2.2)
    l.text(5.27,5.8,'A or B',color=blue,size=11)
    edge(l,(1.72,3.94),(3.55,1.57),green)
    edge(l,(6.13,3.94),(4.4,1.57),blue)
    l.text(3.99,2.8,'Move',ha='center',weight='bold')
    l.text(4,2.38,'+1 or +2',ha='center')
    edge(l,(3,.95),(.64,3.91),red,.45)
    l.text(.13,1.06,'Repair',color=red)
    label(r,'Possible errors at each forecast')
    for j,(name,left,right,col)in enumerate([('Empty',.625,.625,green),('First wait',.5+b/8,.5+u/8,blue),('Any nonempty',.5,.5+C/8,violet)]):
        yy=2-j
        r.plot([left,right],[yy,yy],lw=5,c=col,solid_capstyle='round')
        r.scatter([left,right],[yy,yy],s=70,facecolors='white' if j==2 else col,edgecolors=col,lw=2,zorder=4)
        r.text(.493,yy+.19,name,color=col,weight='bold',size=12)
        r.scatter([.625 if not j else m],[yy],s=92,marker='D',color=red,zorder=5)
    r.axvspan(.5,.5+C/8,fc='#e4ede8',zorder=-2);r.set_yticks([]);r.set(xlim=(.49,.64),ylim=(-.44,2.53))
    r.axvline(m,c=red,lw=1,ls='--');style(r,'Probability of shift one','')
    end(1,'Diamonds mark the device. The bottom interval has open endpoints. The supremum of the absolute error is 5.071774… percentage points.')
    f=start(2,'Why the upper envelope is strict','Select the first maximizing word in each fixed-count class. Its two rational slopes cannot both lie below the limiting pair.')
    l,r=axes();label(l,'Endpoint test · 119 selected words')
    cases=list(csv.DictReader(open('data/cuts.csv')))
    x,y=np.array([(int(z['21'])/int(z['11']),int(z['12'])/int(z['11']))for z in cases]).T
    l.fill([0,1,0],[0,0,1],fc='#f8e8de')
    l.plot([0,1],[1,0],ls='--',c=red)
    l.scatter(x,y,s=28,color=green,alpha=.6)
    r0=float(D['parameters']['r'][0]);l.scatter([r0],[1-r0],marker='*',s=180,c=ink,zorder=4)
    l.scatter([.4],[.4],c=red,s=75,marker='x',lw=2);l.text(.43,.34,'BBAA',color=red)
    l.set(xlim=(0,1.1),ylim=(0,1.1),aspect='equal')
    style(l,'Lower left / gain','Upper right / gain')
    label(r,'Approach to C from below')
    ns=np.arange(1,15);gap=[C-max(float(z['signal_hi'])for z in cases if int(z['length'])==i) for i in ns]
    r.semilogy(ns,gap,'o-',lw=2,color=green);r.set_xticks([1,3,5,8,10,13,14]);style(r,'Length','C − largest signal   ·   log scale')
    end(2,'Left panel clips slopes outside [0, 1.1]. The star marks (r, ℓ). BBAA ties BABA but fails the inequality. Right uses all 32,766 words.')
    f=start(3,'How much order can two states retain?','Optimal classical devices that distinguish AB and BA reset on A. The signed contrast admits an exact interval.')
    l,r=axes();label(l,'Changing the low state')
    d=np.linspace(0,C,200)
    l.plot(d,100*(1-b)*d/8,c=green,lw=3)
    l.axhline(values['target']*100,c=red,ls='--');l.axvline(values['match'],c=red,ls='--')
    l.scatter([values['match']],[values['target']*100],s=70,c=red)
    l.text(.02,4.35,'Target   4.7164 pp',color=red)
    style(l,'Depth d in signed coordinates','BA − AB   ·   percentage points')
    label(r,'Matching a contrast')
    con=values['match']
    for i,w in enumerate(['AB','BA']):
        p=.5+traj(w,u,b)[-1,0]/8
        q=m-con*(1-b)/8 if i==0 else m
        for j,(z,k,c0) in enumerate([(p,'Target',ink),(q,'Simulator',green)]):
            r.bar(i-.18+.36*j,100*z-48,width=.32,bottom=48,color=c0,label=k if i==0 else None)
            r.text(i-.18+.36*j,100*z+.4,f'{100*z:.2f}',ha='center',size=12,color=c0)
    r.set(ylim=(48,64));r.set_xticks([0,1],['AB','BA']);r.legend(loc='upper left',frameon=False)
    style(r,'Wait order','Probability of shift one   ·   %')
    end(3,'The same difference can coexist with different levels. At d = C, the largest achievable two-state classical contrast is 4.750009… pp.')
    f=start(4,'Where a qubit and three states separate','The axes are simulator coefficients. The target lives at the top right of the admissible rectangle. Both boundary curves include equality.')
    l,r=axes()
    x=np.linspace(.001,u,500);z=np.minimum(b,qmax(x));y=np.minimum(b,1-x)
    label(l,'Two independent gains · detail')
    l.fill_between(x,0,y,color='#cce7dd');l.fill_between(x,y,z,color='#e2dafa');l.fill_between(x,z,b,color='#f2d9c7')
    l.plot(x,1-x,c=green,lw=2);l.plot(x,qmax(x),c=violet,lw=2)
    l.plot([0,u],[0,b],c=ink,ls='--');l.scatter([u*.9],[b*.9],c=violet,ec=ink,s=75,zorder=4)
    l.text(.43,.40,'Both fit',color=green,weight='bold')
    l.text(.54,.505,'Qubit',color=violet,weight='bold')
    l.set(xlim=(.42,u),ylim=(.29,b));style(l,'s   ·   upper shear','t   ·   lower shear')
    label(r,'Common retention λ')
    xs=np.linspace(.75,1,300);ss,tt=u*xs,b*xs
    r.plot(xs,1-ss-tt,c=green,lw=2.5,label='Three states')
    r.plot(xs,(1-ss**2)*(1-tt**2)-ss*tt,c=violet,lw=2.5,label='Qubit')
    r.axhline(0,c=ink,lw=1);r.axvspan(cu,qu,color='#e2dafa',zorder=-4,alpha=.65)
    for t,col in [(cu,green),(qu,violet)]:r.scatter([t],[0],color=col,s=50,zorder=6)
    r.set_xticks([.75,cu,.9,qu],['.75','.80559','.90','.98791'])
    r.legend(frameon=False);style(r,'Retention per wait','Feasibility slack   ·   zero or higher fits')
    end(4,'At λ = 0.90 the qubit fits and three classical states cannot. Slacks are 1 − s − t and (1 − s²)(1 − t²) − st. They have different scales.')
    f=start(5,'The same prediction in two geometries','The same attenuated word ABBAA runs on three classical states and one qubit. Here s = t = ½.')
    l,r=axes();v=traj('ABBAA',.5,.5)
    label(l,'Classical probability simplex')
    label(r,'Qubit Bloch disk · XZ section')
    l.fill([0,1,0],[0,0,1],ec=green,fc='#dcefe7')
    l.set(xlim=(-.06,1.1),ylim=(-.06,1.1),aspect='equal')
    r.add_patch(Circle((0,0),1,ec=violet,fc='#eee9fc'))
    r.set(xlim=(-1.1,1.1),ylim=(-1.1,1.1),aspect='equal')
    for ax in [l,r]:
        ax.plot(*v.T,'-o',c=blue,zorder=4,lw=2)
        for i,(x0,y0)in enumerate(v):
            offsets=[(-5,10),(-4,10),(-15,3),(9,8),(-17,-1),(2,-16)]
            ax.annotate(str(i),(x0,y0),xytext=offsets[i],textcoords='offset points',size=11,weight='bold')
    style(l,'First state mass','Second state mass');style(r,'Bloch X','Bloch Z')
    end(5,'The third probability is 1 − x − y. The qubit has Y = 0 here. Both representations use the first coordinate for the same binary effect.')
    f=start(6,'Smoothing changes a belief. Repair changes the device.','Two-state order example at maximum contrast. Waits AB precede a move. Condition on shift one and compare both sides of repair.')
    l,r=axes();label(l,'Probability of the high private state')
    z0=1-C/2;h=C/(C+z0);high=.625;low=m-C/8
    pred=[1,h,h*b];p=pred[-1]*high+(1-pred[-1])*low
    post=[1,h*(b*high+(1-b)*low)/p,h*b*high/p]
    l.plot(range(3),pred,'o-',c=blue,lw=2.5,label='Forward')
    l.plot(range(3),post,'s--',c=red,lw=2,label='Given +1')
    l.set_xticks(range(3),['Entrance','A','AB']);l.set_ylim(.1,1.07);l.legend(frameon=False)
    style(l,'Cut before the read','High-state probability')
    label(r,'Issued and potential answers')
    vals=[high,m,p,high];r.bar(range(4),[100*j-40 for j in vals],bottom=40,color=[green,blue,ink,green],width=.58)
    for i,vv in enumerate(vals):r.text(i,100*vv+.65,f'{100*vv:.2f}',ha='center')
    r.set_xticks(range(4),['Ready','A','AB','Repair']);r.set_ylim(40,68)
    style(r,'Open cut','Probability of shift one   ·   %')
    end(6,'Only AB was read. Earlier points on the right are alternatives. The actual move closes the gate. The intervention reopens with a fresh state.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
