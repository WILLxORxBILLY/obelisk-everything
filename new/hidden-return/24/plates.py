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
D=json.load(open('data/exact.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR24','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      24',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   07',ha='right',size=11,color=sub)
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
R=float(D['R'][0]);alpha=float(D['alpha'][0])
def seq(w):
    v=[(1,0)]
    for s in w:
        x,y=v[-1]
        v.append(((x+y)/R,y/R)if s=='A'else(alpha*x/R,alpha*(x+y)/R))
    return np.array(v)
def style(ax,xt,yt):
    ax.set_xlabel(xt);ax.set_ylabel(yt);ax.grid(color=gray,lw=.65);ax.set_axisbelow(True)
def axes():
    return plane([.104,.22,.345,.46]),plane([.585,.22,.35,.46])
def triangle(ax):
    ax.fill([0,R,0],[0,0,R],fc='#dbe9e1',ec=green,lw=1.5,alpha=.8)
    ax.set(xlim=(-.06,1.56),ylim=(-.06,1.56),aspect='equal')
    style(ax,'First coordinate','Second coordinate')
def tape(steps):
    j=np.arange(steps+1);return ''.join('AB'[int(i)]for i in np.diff(np.floor(j*((3-5**.5)/2))))
def trace(ax,w,c,s):
    xs=seq(w);ax.plot(.5+xs[:,0]/8,color=c,lw=1.65,label=s)
with PdfPages(base/'Atlas-24.pdf',metadata={'Title':'Hidden return 24 | Two silent waits'})as book:
    f=start(1,'Two waits can preserve what every loop loses','One binary read after an ordered word. Each line starts from the same preparation. No intermediate read.')
    a,b=axes();triangle(a);label(a,'Reachable plane')
    v=seq(tape(90));a.plot(*v.T,color=green,zorder=2,alpha=.52)
    a.scatter(*v.T,s=27,c=np.arange(len(v)),cmap='viridis',zorder=4)
    a.scatter([1],[0],s=65,c=red,zorder=5)
    a.text(.98,.087,'reset',color=red)
    a.text(.73,1.34,'static simplex',color=green)
    label(b,'Read probability')
    trace(b,tape(156),green,'irrational cut')
    trace(b,'AB'*78,violet,'AB repeated')
    trace(b,'A'*156,red,'A repeated')
    style(b,'Number of waits','Probability of shift one')
    b.set(ylim=(.49,.64));b.legend(frameon=False,loc='upper right',fontsize=11)
    end(1,'The cut uses floor differences at slope (3 − √5)/2. The plot is finite. The proof uses the full extremal language.')
    f=start(2,'The same read can hide a different future','All six words use A twice and B twice. Within a column, subtract ½ and divide by its common positive scale.')
    ax=plane([.12,.22,.31,.46]);label(ax,'Integer response table')
    ws=['AABB','ABAB','ABBA','BAAB','BABA','BBAA']
    from switch import mat
    ns=[[mat(w+u)[0]for u in ('','A','AA','BA')]for w in ws]
    ax.imshow(ns,aspect='auto',cmap='BuGn',vmin=-2,vmax=17)
    for i,row in enumerate(ns):
        for j,n in enumerate(row):ax.text(j,i,n,ha='center',va='center',weight='bold',color='white'if n>=9 else ink)
    ax.set_xticks(range(4),['Now','+ A','+ AA','+ BA']);ax.set_yticks(range(6),ws)
    ax.add_patch(Rectangle((-.48,1.52),1.96,1.96,fill=False,ec=red,lw=3))
    b=plane([.58,.22,.35,.46]);label(b,'One more A')
    for i,c in [(2,green),(3,red)]:
        y=seq(ws[i]+'A')[:,0]/8+.5
        b.plot(y,'o-',ms=8,lw=2,color=c,label=ws[i]);b.scatter([4],[y[4]],s=120,fc=white,ec=ink,zorder=6)
    style(b,'Wait index','Probability of shift one');b.set_xticks(range(6));b.legend(frameon=False)
    end(2,'One extra bit splits every collision in the present column. At fixed length n, the complete future distinguishes all 2ⁿ words.')
    f=start(3,'A static simplex passes every test','Each preparation has three barycentric weights. Each future test gives three probabilities strictly between zero and one.')
    a,b=axes()
    for j,ax in enumerate([a,b]):
        triangle(ax)
        label(ax,['All words through depth 11','Transport of the vertices by A'][j])
        if j==0:
            vs=np.array([seq(bin(i)[3:].translate(str.maketrans('01','AB')))[-1]for i in range(1,4096)])
            ax.scatter(*vs.T,color=green,s=5,alpha=.38)
        else:
            ax.fill([0,1,1],[0,0,1],fc='#f6ba89',alpha=.5,ec=red,lw=2)
            ax.annotate('',xy=(1,1),xytext=(0,R),arrowprops=dict(arrowstyle='->',lw=2,color=red))
            ax.scatter([1],[1],s=58,c=red)
            ax.text(1.05,1,'(1, 1)',color=red);ax.text(.81,1.37,'sum > R',color=red)
    end(3,'This leak rules out the displayed construction. Excluding every finite quantum enlargement requires the norm argument.')
    f=start(4,'A periodic impostor at machine precision','The vertical axis counts lost decimal orders. Higher points have smaller positive loss per block, 1 − spectral radius.')
    a,b=axes()
    for i,(ax,rows,ttl) in enumerate([(a,D['blocks'],'Best block at each length'),(b,D['fibonacci'],'Certified Fibonacci blocks')]):
        label(ax,ttl)
        rows=[r for r in rows if 'loss' in r]
        x=[r['q']for r in rows];y=[-np.log10(float(r['loss'][0]))for r in rows]
        ax.plot(x,y,'o-',color=[green,violet][i],lw=2,ms=8)
        style(ax,'Letters in block','−log₁₀ (loss per block)')
        ax.set_xticks(x if i else x[1::2]);ax.set_ylim(0,39 if i else 15)
        if i:
            ax.axhline(16,color=red,ls='--');ax.text(3,17.1,'10⁻¹⁶ reference',color=red)
            ax.text(32,34.7,'9.08 × 10⁻³⁶',color=violet,ha='right')
    end(4,'Left uses 32,766 nonempty products. Right uses integer traces and 46-place parameter intervals. No zero loss is inferred.')
    f=start(5,'Why a square constrains the scale','Two copies of a 13-letter factor. Each length-13 window has five B’s, so sliding it replaces a bit by the same bit.')
    w=D['fibonacci'][3]['word']*2
    a=plane([.085,.495,.86,.14]);a.set(xlim=(0,26),ylim=(0,2));a.axis('off')
    for i,t in enumerate(w):
        a.add_patch(Rectangle((i,.2),.94,.88,color=green if t=='A'else violet))
        a.text(i+.46,.61,t,color='white',ha='center',va='center',weight='bold')
        if i<13:
            a.plot([i+.47,i+.47,i+13.47,i+13.47],[1.12,1.25+.05*i,1.25+.05*i,1.12],lw=1.1,color=sub,alpha=.5)
    a.axvline(12.97,color=red,lw=2)
    b=plane([.12,.207,.813,.22]);j=np.arange(27);h=np.cumsum([0]+[int(s=='B')for s in w])-5*j/13
    b.plot(j,h,'o-',color=green);b.axvline(13,color=red,ls='--')
    b.set_xticks(range(0,27,2));style(b,'Prefix length','Count − 5j/13')
    end(5,'The canonical rotation is shown. The extremal square can have a different cyclic phase. Its trace is unchanged.')
    f=start(6,'How deep can a finite device hide the gap?','The horizon includes every word through H waits. The lower bounds are necessary. They do not guarantee a fit.')
    a,b=axes();label(a,'Critical law · lower bounds')
    h=np.arange(1,101)
    a.plot(h,h,color=green,lw=2,label='classical states')
    a.step(h,np.ceil(np.sqrt(h)),color=violet,lw=2,label='Hilbert dimension')
    a.legend(frameon=False);style(a,'Horizon H','Dimension lower bound')
    label(b,'Damping · finite approximation')
    for l,c in [(1,green),(.99,violet),(.95,red)]:
        b.plot(h,l**h,color=c,lw=2,label=f'λ = {l:g}')
    b.legend(frameon=False);style(b,'Length','Fraction of critical signal')
    end(6,'Any fixed damping below one admits finite classical memory. At one, no finite quantum realization survives.')
    f=start(7,'What finite memory can approximate','Worst absolute error on a single final read. A finite device can fit any finite horizon exactly.')
    res=json.load(open('data/minimax.json'))
    a,b=axes()
    label(a,'Two limiting answers')
    e=float(res['scales'][-1]['error'][0])
    a.set(xlim=(0,1),ylim=(.474,.625));a.spines['bottom'].set_visible(False);a.set_xticks([]);a.set_ylabel('Probability of shift one')
    for j,(s,c) in enumerate([('Repeated block',violet),('Optimal midpoint',red),('Recurrent cut',green)]):
        y=.5+j*e
        a.plot([.04,.94],[y,y],lw=2.4,c=c,ls='--' if j==1 else '-')
        a.text(.05,y+.0057,s,color=c,weight='bold',fontsize=12)
        a.text(.94,y+.0057,f'{y:.6f}',ha='right',color=c)
    for j in range(2):
        y=.5+j*e
        a.annotate('',xy=(.15,y+e-.002),xytext=(.15,y+.018),arrowprops=dict(arrowstyle='<->',color=ink))
        a.text(.23,y+.028,'5.0718 percentage points',fontsize=12)
    label(b,'Convergence of the slope bounds')
    st=res['scales'][:-1]
    b.plot([v['n']for v in st],[-np.log10(float(v['uncertainty'][1]))for v in st],color=green,lw=2,marker='o',ms=8)
    style(b,'Letters retained on either side of the cut','−log₁₀ (signal interval width)')
    b.set_xticks([0,13,21,34,55,89])
    end(7,'Both classical and quantum infima equal C*/16. The analytic lower bound allows arbitrary hidden dimensions. Attainment is separate.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
