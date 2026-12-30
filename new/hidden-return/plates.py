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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return1','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  01',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   05',ha='right',family=mono,color=dim,fontsize=11)
    f.text(.055,.838,title,fontsize=26,weight='bold')
    f.text(.056,.783,subtitle,fontsize=13,color=dim)
    return f

def footer(f,s):
    f.add_artist(plt.Line2D([.056,.944],[.099,.099],color=shade,transform=f.transFigure))
    f.text(.056,.046,s,fontsize=11,color=dim)
    return f

def graph():
    f=plate(1,'Two histories return to the same display',
            'A single site starts at 0. The private stop K chooses the same actor on all three turns.')
    ax=f.add_axes([.052,.139,.9,.596])
    ax.set(xlim=(-.6,4.28),ylim=(-.02,3.46))
    ax.axis("off")
    def box(x,y,s,c,hidden=False):
        ax.add_patch(FancyBboxPatch((x-.345,y-.17),.69,.34,boxstyle="round,pad=0.035,rounding_size=.08",
                   ec=c,lw=1.3,fc=c if hidden else paper,zorder=4))
        ax.text(x,y,s,color=paper if hidden else c,ha="center",va="center",weight='bold',zorder=5)
    def arrow(x,y,X,Y,c):
        ax.annotate('',(X-.405,Y),(x+.39,y),arrowprops=dict(arrowstyle='-|>',color=c,lw=1.8,
            mutation_scale=14,connectionstyle='arc3,rad=0'))
    for i,(x,label) in enumerate(zip([0,1.23,2.46,3.69],['Start','Write','Return','Reuse'])):
        ax.text(x,3.25,f'{i}   {label}',ha='center',weight='bold',fontsize=13)
    for j,(y,c,b,p) in enumerate([(2.7,teal,'b','2/3'),(1.99,rust,'a+b','1/3')]):
        box(0,y,'K = '+str(j)+'   ·   '+p,c,True)
        for x,X,label in [(0,1.23,b),(1.23,2.46,'b'),(2.46,3.69,b)]:
            arrow(x,y,X,y,c)
            box(X,y,label,c,True)
            ax.text((x+X)/2,y+.089,'T₀' if j==0 else 'Tₐ',color=c,ha='center',fontsize=10)
    ax.text(-.39,1.47,'Read B(b, target) only',fontsize=11,color=dim)
    ax.plot([.68,4.08],[1.5,1.5],color=shade,ls='--')
    for x in (1.23,2.46,3.69):
        ax.plot([x,x],[1.32,1.7],ls=':',color=dim)
    for y,c in [(1.05,teal),(.33,rust)]:
        arrow(0,.69,1.23,y,c)
        arrow(1.23,y,2.46,.69,c)
        arrow(2.46,.69,3.69,y,c)
        for x in [1.23,3.69]: box(x,y,'Y = '+str(int(c==rust)),c)
    for x in [0,2.46]: box(x,.69,'Y = 0',ink)
    ax.text(2.46,.17,'One visible value',ha='center',fontsize=11,color=dim)
    return footer(f,'Solid boxes show retained modes and target profiles. Outlines show observations.  T₀ fixes b.  Tₐ swaps b and a+b.')

def timeplot():
    f=plate(2,'Conditioning revises a belief. A gate changes the bit.',
        'Plus law   ·   weights (5, 1, 3, 3) / 12 for (A,K) = 00, 01, 10, 11. The ordinary replay reveals K at step 5.')
    r=[x for x in rows('time') if x['law']=='plus']
    labs=['Filter  ·  K = 1','Smooth  ·  K = 1','Public filter  ·  A = 1','Public smooth  ·  A = 1',
        'Replay  ·  Y = 1','Gate by A  ·  Y = 1','Hold  ·  Y = 1']
    keys=list(r[0])[2:]
    ax=f.add_axes([.254,.272,.687,.422])
    ax.set(xlim=(0,7),ylim=(7.36,0))
    ax.axis('off')
    for t,x in enumerate(r):
        ax.text(t+.5,-.32,f'{t}  '+['start','A','undo','K','undo','act','undo'][t],ha='center',color=dim,fontsize=11)
        for i,key in enumerate(keys):
            y=i+.18*(i>=2)+.18*(i>=4)
            v=float(F(x[key]))
            bg=teal if i<2 else plum if i<4 else rust
            ax.add_patch(plt.Rectangle((t+.018,y+.03),.963,.94,fc=bg,alpha=.055+.945*v))
            ax.text(t+.5,y+.52,x[key],va='center',ha='center',family=mono,weight='bold',
                    color='white' if v>=.65 else ink)
            if t==0: ax.text(-.14,y+.52,labs[i],ha='right',va='center',color=bg,weight='bold',fontsize=11)
    f.text(.056,.197,'Teal sees A = 1 at step 1. Purple only sees the public replay. Both smooth using replay = 1.',fontsize=12)
    f.text(.056,.144,'Orange compares unconditioned populations. Internal writes at steps 1 and 3 need not be public.',fontsize=12)
    return footer(f,'Each cell is a probability from 0 (pale) to 1 (dark). A and K denote the preselected pair. No future outcome enters the gate.')

def axes(f,x,title):
    ax=f.add_axes([x,.262,.357,.39])
    ax.set_title(title,loc='left',fontweight='bold',pad=23,fontsize=15)
    ax.grid(axis='y',color=shade)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=9,labelsize=11)
    return ax

def bounds():
    f=plate(3,'What a cycle can hide',
        'Left, two fixed margins. Right, a ring of n pasts with one stop per edge. The paired examples have full support.')
    ax=axes(f,.102,'Same variance, opposite response')
    points=rows('sweep')
    def col(k): return [float(F(r[k])) for r in points]
    ax.plot(col('z'),col('V'),color=plum,lw=2.6,label='Explained variance  V')
    ax.plot(col('z'),col('gap'),color=rust,lw=2.6,label='Feedback gap  z − 1/6')
    ax.axhline(0,color=dim,lw=.8)
    for i in [24,72]:
        ax.plot([col('z')[i]]*2,[col('gap')[i],col('V')[i]],ls=':',color=dim)
        for k,c in [('V',plum),('gap',rust)]: ax.scatter(col('z')[i],col(k)[i],s=60,color=c,zorder=3)
    ax.set_xticks(np.arange(5)/12,['0','1/12','1/6','1/4','1/3'])
    ax.set_yticks([-1/6,0,1/9,1/3,4/9],['−1/6','0','1/9','1/3','4/9'])
    ax.set_xlabel('Gated probability  z = P(A = K = 1)',labelpad=12)
    ax.legend(frameon=False,loc='upper center',fontsize=10)
    ax=axes(f,.583,'Exact recovery, unequal sensitivity')
    for name,c,marker in [('one vertex',rust,'o'),('alternating',teal,'s')]:
        r=[x for x in rows('rings') if x['policy']==name]
        ax.plot([int(x['n']) for x in r],[float(F(x['amplification'])) for x in r],
            marker=marker,lw=2,ms=5,color=c,label=name.capitalize())
    ax.set_xticks([3,5,7,9,11,13,15])
    ax.set_yticks([1,2,4,6,8],['1×','2×','4×','6×','8×'])
    ax.set_xlabel('Ring length  n  (edges)',labelpad=12)
    ax.legend(frameon=False,loc='upper left',fontsize=11)
    return footer(f,'p = 1/2, q = 1/3.   V = 16(z − 1/6)².      Ring amplification = n / separated edges, measured in joint versus bin TV.')

def chart():
    f=plate(4,'Where the answer sits in the cell',
        'Plus law   ·   X = (−1)ᴷ. The open-loop record changes from empty to A to (A,K). The gated branch changes X itself.')
    ax=axes(f,.096,'Fixed meridian   /   h = 1 − d')
    bx=axes(f,.578,'Folded meridian   /   s² = r² − d²')
    g=[v for v in rows('geometry') if v['law']=='plus']
    for a in [ax,bx]:
        a.set_aspect('equal',adjustable='box')
        a.set(xlim=(-.04,1.04),ylim=(-.04,1.04))
        xs=np.linspace(0,1,201)
        if a==ax:
            a.fill_between(xs,1-xs,1,color='#e0eeea')
            a.plot([0,1,1],[1,0,1],color=teal,lw=1.7)
            a.text(.25,.45,'r = d',rotation=-45,color=teal)
        else:
            a.fill_between(xs,0,np.sqrt(1-xs**2),color='#e0eeea')
            a.plot(xs,np.sqrt(1-xs**2),color=teal,lw=1.7)
            a.text(.61,.88,'r = 1',color=teal,rotation=-45)
        a.set_xlabel('radius  r' if a==ax else 'transverse radius  s',labelpad=9)
        a.set_ylabel('height  h' if a==ax else 'depth  d')
        xy=[(np.sqrt(float(F(t['r2' if a==ax else 's2']))),float(F(t['h' if a==ax else 'd']))) for t in g]
        for i,j,c in [(0,1,teal),(1,2,teal),(1,3,rust)]:
            a.plot(*zip(xy[i],xy[j]),color=c,ls='--' if j==3 else '-',lw=2)
        offsets=[(4,13),(-36,15),(6,13),(-47,-18)]
        for (x,y),label,offset in zip(xy,['∅','A','A,K','gate'],offsets):
            c=rust if label=='gate' else ink
            a.scatter(x,y,s=55,c=c,zorder=5)
            a.annotate(label,(x,y),xytext=offset,textcoords='offset points',weight='bold',color=c,fontsize=11)
    f.text(.056,.145,'For record A,   d = 1/3,   U = 7/9,   V = 1/9,   r² = 8/9.     Gating by A gives   d = 1/2,   U = 1/2,   r² = 3/4.',fontsize=12)
    return footer(f,'Teal joins successive record choices. Orange uses Y = AK. Segments guide the eye. No incident azimuth or crossing is inferred.')

def ordering():
    f=plate(5,'The order of the stops changes the best site',
        'An eight-edge ring, two pasts per stop. The gate separates every edge. Only the assignment of prefix lengths changes.')
    record=next(r for r in rows("ordering") if r["n"]=="8" and r["m"]=="4")
    for j,(word,color,title) in enumerate([("+-+-+-+-",rust,"Alternating signs"),("++++----",teal,"Grouped signs")]):
        a=axes(f,.1+.48*j,title)
        v=np.abs(np.cumsum([1 if c=='+' else -1 for c in word]))[:-1]
        a.bar(np.arange(7),v,color=color,width=.6)
        a.set_ylim(0,4.8)
        a.set_yticks(range(5))
        a.set_xticks(range(7))
        a.set_ylabel('Site discrepancy / |x|')
        a.set_xlabel('Site index   ·   stop order  '+word.replace('-','−'),labelpad=10)
        key='best_one' if j else 'worst_one'
        a.text(.04,.91,'Best single site    '+record[key]+'×',transform=a.transAxes,color=color,weight='bold')
    f.text(.056,.145,'Each edge transfers x from one endpoint to the other. The joint total variation is 8|x|. The bin factor stays at 1.',fontsize=12)
    return footer(f,'Heights are absolute prefix sums. Divide 8 by the highest bar to obtain the single-site factor. A zero bar gives no information.')

if __name__=='__main__':
    with PdfPages(out/'Atlas-01.pdf',metadata={'CreationDate':None,'Title':'Hidden history | Obelisk 01'}) as pdf:
        for i,fn in enumerate([graph,timeplot,bounds,chart,ordering],1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            svg_file=out/f'{i:02}.svg'
            svg_file.write_text('\n'.join(line.rstrip() for line in svg_file.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
    html=Path('atlas.template.html')
    if html.exists():
        raw=html.read_text().replace('@@data@@',json.dumps(rows('sweep')))
        for i in range(1,6):
            svg=(out/f'{i:02}.svg').read_text()
            raw=raw.replace(f'@@{i}@@',svg[svg.index('<svg'):].replace('id="',f'id="s{i}').replace('href="#',f'href="#s{i}').replace('url(#',f'url(#s{i}'))
        (out/'index.html').write_text(raw)
