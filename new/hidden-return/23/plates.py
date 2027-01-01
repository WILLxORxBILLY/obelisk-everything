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
D=json.load(open('data/stock.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR23','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      23',weight='bold',size=11,color=green)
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
from stock import masks,frame,step
v=json.load(open('data/shift.json'))
figcolors=[green,blue,violet,red]
def style(ax,xt,yt):
    ax.set_xlabel(xt);ax.set_ylabel(yt);ax.grid(axis='y',color=gray,lw=.7);ax.set_axisbelow(True)
def path(w):
    states=[(0,10,5)];old=[(0,y,z)for y in masks(4,2)for z in masks(4,2)if frame((0,y,z))==frame(states[0])]
    edges=D['square']['edges']
    front=[len(old)]
    for a in w:
        states.append(step(states[-1],a,edges))
        old=[step(u,a,edges)for u in old if frame(step(u,a,edges))==frame(states[-1])]
        front.append(len(old))
    return states,front
with PdfPages(base/'Atlas-23.pdf',metadata={'Title':'Hidden return 23 | The causal frame'})as book:
    f=start(1,'A tap changes the next legal menu','63 / 94 relay   ·   Stock E or U   ·   The target and its two permission bits are released after each request.')
    w=[0,4,1,4,5,2,5,3]
    states,front=path(w)
    ax=plane([.095,.198,.48,.49]);label(ax,'All four potential sites for each child')
    for j,(i,y,z) in enumerate(states):
        for l,r in enumerate([y,z]):
            for u in range(4):
                p=4*l+u;c=[green,violet][l]
                ax.add_patch(Rectangle((j-.43,p-.425),.86,.85,fc=c if r>>u&1 else '#e2ebe9',ec=red if u==i else 'none',lw=2.2))
                ax.text(j,p,str(r>>u&1),color='white'if r>>u&1 else sub,ha='center',va='center',size=12)
    ax.set(xticks=range(9),xticklabels=['in','U','Y','P','Y','Z','Q','Z','V'],yticks=range(8),yticklabels=[l+'  '+str(i)for l in 'YZ'for i in (7,92,71,61)],xlim=(-.55,8.55),ylim=(7.55,-.55))
    ax.set_xlabel('Actor into X, or child receiving X');ax.axhline(3.5,c=ink,lw=1)
    ax=plane([.665,.21,.285,.455]);label(ax,'Possible current points')
    for vals,c,t in [(front,green,'Filtering'),([1]*9,violet,'Smoothing'),(path([5]*8)[1],red,'Only tap Z')]:
        ax.plot(range(9),vals,'o-',label=t,color=c,lw=2)
    ax.set(xticks=range(9),yticks=[1,4,9,16,24],ylim=(0,26))
    style(ax,'Effective writes','Distinct points');ax.legend(frameon=False,loc='center right')
    end(1,'Amber outlines are actually visible. At the middle site both children can be tapped. Smoothing uses the complete survey.')
    f=start(2,'More observer states than physical grades','Start anywhere compatible with the frame. No prior law. Each point has two latent masks and a public target.')
    ax=plane([.092,.215,.395,.456]);label(ax,'Distinct attainable sets')
    for j,(k,t)in enumerate([('square','Square'),('complete','Complete')]):
        Z=D[k]['observer']['counts'];z=np.arange(len(Z))
        ax.bar(z+j*.36,[b for a,b in Z],width=.335,color=[green,blue][j],label=t)
    ax.set_xticks(z+.18,[a for a,b in Z]);style(ax,'Number of points in a set','Sets');ax.legend(frameon=False)
    ax=plane([.586,.215,.355,.456]);label(ax,'Worst-case unsurveyed ambiguity')
    for h in range(1,5):
        y=[]
        for d in range(1,9):
            m=masks(8,h);y.append(max(Counter(i&((1<<d)-1)for i in m).values()))
        ax.plot(range(1,9),y,'o-',color=figcolors[h-1],label='h = '+str(h))
    ax.set_xticks(range(1,9));style(ax,'Different sites visited out of eight','Possible masks');ax.legend(frameon=False)
    end(2,'Left · 932 sets on the square, 992 with diagonals. Right · one child, h initial hot sites. Count visits to distinct sites, not ticks.')
    f=start(3,'The price of a reversible repair','Every predictive point can be an input. A reset sends it to the same point. Sealed receipts can leave but cannot return as inputs.')
    ax=plane([.093,.21,.423,.473]);label(ax,'Internal states on the square')
    for j,k in enumerate(['1','8','100','400']):
        M=np.array(list(map(float,D['square']['capacity']['counts'][k])))
        ax.plot(np.log10(M),lw=2.7,c=figcolors[j],label=k+' symbols')
    style(ax,'Horizon in commands','log₁₀ minimum states');ax.legend(frameon=False);ax.set_xlim(0,32)
    ax=plane([.605,.21,.34,.473]);label(ax,'How soon reset information spreads')
    for i,k in enumerate(D):
        v0=D[k]['capacity']['shells']
        ax.bar(np.arange(len(v0))+i*.4,v0,width=.38,color=figcolors[i],label=k.title())
    style(ax,'Shortest ordinary distance from ready','Points');ax.legend(frameon=False,loc='upper left')
    end(3,'Adding the two diagonals raises cost at six commands from 229,426 to 349,126 states with one sealed symbol.')
    f=start(4,'Fixed and fresh shifts agree for one move','Balanced rational reconstruction on 52 sites. A move advances one or two sites clockwise. Repair reopens the move menu.')
    a=plane([.045,.132,.38,.595]);a.axis('off');a.set_aspect('equal')
    r=np.array([[float(Fraction(v))for v in p[1:]]for p in v['rim']])
    for j,pt in enumerate(r):
        for k in [1,2]:
            line=np.array([pt,r[(j+k)%52]])
            a.plot(*line.T,c=gray,lw=2)
    a.scatter(*r.T,s=31,c=blue)
    a.scatter(*r[:5].T,s=80,c=[red,green,green,violet,violet])
    a.text(0,.12,'52 sites',size=22,ha='center',family='DejaVu Serif')
    a.text(0,-.09,'104 directed edges',ha='center',color=sub)
    a.text(0,-.27,'Start at the amber point',ha='center',color=sub,size=11)
    ax=plane([.515,.21,.42,.46]);label(ax,'Two moves given a first report of one')
    for j,(t,d)in enumerate([('Retained shift',[.75,0,.25]),('Fresh shift',[.375,.5,.125])]):
        bars=ax.bar(np.arange(3)+j*.345,d,.32,label=t,color=[green,violet][j]);ax.bar_label(bars,padding=5)
    ax.set_xticks(np.arange(3)+.172,[2,3,4]);ax.set_ylim(0,1)
    style(ax,'Net displacement','Conditional probability');ax.legend(frameon=False)
    end(4,'A supplied diagnostic is correct with probability 3/4. Under fresh draws, learning total three changes P(second = one) from 1/2 to 1/4.')
    f=start(5,'A noisy qubit beyond finite stochastic memory','Matched silent waits and one move after each reopening. The nonsharp effect has eigenvalues 1/4 and 3/4.')
    a=plane([.044,.127,.36,.59]);a.axis('off');a.set_aspect('equal')
    a.add_patch(Circle((0,0),1,fc='#eef4ef',ec=green));a.axhline(0,c=gray);a.axvline(0,c=gray)
    z=np.power(.6+.8j,np.arange(81));a.scatter(z.real,z.imag,c=np.arange(81),cmap='viridis',s=34)
    for n in (0,1,2):
        a.plot([0,z[n].real],[0,z[n].imag],c=red,lw=1.7)
        a.text(1.12*z[n].real,1.12*z[n].imag,str(n),ha='center',va='center',color=red,weight='bold')
    a.set(xlim=(-1.2,1.2),ylim=(-1.2,1.2))
    ax=plane([.48,.204,.457,.477]);label(ax,'First shift probability')
    ax.plot([float(Fraction(t))for t in v['p'][:41]],'o-',ms=4,lw=2,c=green,label='Nonsharp read')
    ax.axhline(.5,c=violet,label='Fresh draw',ls='--');ax.set(ylim=(0,1),xlim=(0,40))
    style(ax,'Silent waits j','P(shift = one)');ax.legend(frameon=False,ncol=2,loc='upper right')
    end(5,'Phase (3 + 4i) / 5 to power j. Points 0, 1 and 2 are marked. The phase never repeats. Both models start with a fair first answer.')
    f=start(6,'Exact direction can hide infinite linear rank','A raw double cross returns the middle direction with scale g s². Each plotted site is taken from the rational reconstruction.')
    ax=plane([.101,.22,.375,.447]);label(ax,'Gain by two successive gaps')
    for j in range(4):
        data=v['gains'][j::4]
        ax.scatter(range(52),[float(Fraction(t[3]))for t in data],s=18,c=figcolors[j],label=' + '.join(str(t)for t in data[0][1:3]),marker=['o','^','x','s'][j])
    ax.axhline(np.sqrt(63)/8,c=ink,ls='--',lw=1)
    ax.set(ylim=(0,1.05),xlim=(-1,52));style(ax,'Middle site','g');ax.legend(frameon=False,ncol=2,loc='center')
    ax=plane([.594,.22,.346,.447]);label(ax,'Raw scale at site zero')
    for j in [0,1,3]:
        gg=float(Fraction(v['gains'][j][3]))
        ax.plot(np.arange(9),(2**np.arange(9)-1)*np.log10(gg),'o-',c=figcolors[j],label='g = %.4f'%gg)
    style(ax,'Consecutive returns','log₁₀ scale');ax.legend(frameon=False,loc='lower left')
    end(6,'Dashed line · continuous cap √63 / 8. A direction-only read is constant. A nonsharp read sensitive to raw scale separates all dates.')
for p in sorted(base.glob('0?.svg')):
    p.write_text('\n'.join(line.rstrip()for line in p.read_text().splitlines())+'\n')
