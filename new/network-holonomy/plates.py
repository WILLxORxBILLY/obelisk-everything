"""Print-size vector and raster plates generated from the named examples."""
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from pathlib import Path
from itertools import combinations
from math import ceil,log2
from verify import contacts,walk,signature
plt.rcParams.update({'svg.hashsalt':'obelisk-holonomy','font.family':'DejaVu Sans','font.size':12})
ink,muted,grid,paper='#132f39','#445e66','#c2d2cf','#f9f9f4'
sea,warm,pale='#006c64','#a9441e','#e2f2ec'
def label(x,y,s,size=12,col=ink,font='DejaVu Sans',weight='normal',align='left'):
    fig.text(x,y,s,fontsize=size,color=col,family=font,weight=weight,ha=align,va='center')
def base(n,title,copy):
    global fig
    fig=plt.figure(figsize=(14,8.2),facecolor=paper)
    label(.05,.946,'OBELISK    /    NETWORK PRESERVATION                                       PLATE  '+n,11,sea,'DejaVu Sans Mono','bold')
    label(.05,.862,title,26,ink,'DejaVu Serif')
    label(.05,.794,copy,13,muted)
def save(n):
    fig.add_artist(Line2D([.05,.95],[.133,.133],color=grid))
    root=Path('plates')
    root.mkdir(exist_ok=True)
    s=root/(n+'.svg')
    fig.savefig(s,metadata={'Date':None})
    s.write_text('\n'.join(a.rstrip() for a in s.read_text().splitlines())+'\n')
    fig.savefig(root/(n+'.png'),dpi=160)
    plt.close(fig)

base('01','The same contacts can carry different returns',
     'Each node is a two-ended question. An edge matches the shared name to itself and the remaining ends together.')
for j,(title,P,subtitle) in enumerate([
    ('Three spokes',['qa','qb','qc','ab','ac','bc'],'q → q → q → q'),
    ('Complementary pairs',['bc','ac','ab','qc','qb','qa'],'b → a → a → c'),
    ('Selected book',['pq','qr','qs','pr','qt'],'Only one page can be pr')]):
    x=.05+j*.313
    label(x,.704,title,16,ink,'DejaVu Serif')
    ax=fig.add_axes([x,.34,.268,.333],frameon=False)
    ax.set_xlim(-.16,1.16);ax.set_ylim(-.12,1.13);ax.axis('off')
    if j<2:
        xy=[(.5,.97),(.05,.22),(.95,.22),(.16,.62),(.84,.62),(.5,.05)]
        edges=contacts(P);focus=(0,1,2)
    else:
        xy=[(.04,.5),(.96,.5),(.5,.94),(.5,.5),(.5,.06)]
        edges=tuple(e for e in contacts(P) if min(e)<2)
        focus=(0,1,3)
    b=walk(P,focus)
    col=warm if b else sea
    for i,k in edges:
        active=i in focus and k in focus
        if j==2 and (i,k)==(0,1):
            ax.plot([.04,.04,.96,.96],[.5,-.09,-.09,.5],lw=2.3,color=col)
        else:ax.plot(*zip(xy[i],xy[k]),lw=2.6 if active else 1.35,color=col if active else '#afc4c0',zorder=1+active)
    for i,(a,c) in enumerate(xy):
        ax.text(a,c,P[i],family='monospace',weight='bold',ha='center',va='center',color=ink,
                bbox={'boxstyle':'round,pad=.4','lw':1.6,'fc':('#ffeddf' if b else pale) if i in focus else paper,'ec':col if i in focus else muted})
    label(x,.284,subtitle,13,ink,'DejaVu Sans Mono' if j<2 else 'DejaVu Sans')
    label(x,.228,['Identity   /   bit 0','Exchange   /   bit 1','Exchange on page 2'][j],13,col,weight='bold')
    label(x,.177,'7 cycles   ·   2 patterns' if j<2 else '3 cycles   ·   4 patterns',12,muted)
label(.05,.084,'Left and center include every intersection. At right the other page-to-page contacts are unselected.',13)
save('networks')

base('02','Losing a cycle can cost zero information',
     'Deleting the shared contact leaves pairwise differences. A page with both contacts intact is still on those walks.')
for row,(n,desc) in enumerate([(2,'Two pages'),(3,'Three pages')]):
    y=.664-row*.242
    label(.05,y,desc,16,ink,'DejaVu Serif')
    P=['pq','qr']+[('q',str(i)) for i in range(1,n+1)]
    cases=[P]+[P[:i]+['pr']+P[i+1:] for i in range(2,n+2)]
    E=tuple((j,i) for i in range(2,n+2) for j in (0,1))
    groups={}
    for i,A in enumerate(cases):groups.setdefault(signature(A,E),[]).append(i)
    extra=ceil(log2(max(map(len,groups.values()))))
    label(.05,y-.06,f'{n} → {n-1} cycles',12,muted)
    label(.05,y-.115,f'{len(groups)} visible groups',12,muted)
    label(.254,y,'Case',11,muted,weight='bold')
    label(.254,y-.06,'Page bits',11,muted)
    label(.254,y-.115,'Visible',11,muted)
    for i,A in enumerate(cases):
        x=.38+.084*i
        label(x,y,'All stars' if i==0 else f'Page {i}',11,ink,weight='bold',align='center')
        label(x,y-.06,''.join(str(int(k==i)) for k in range(1,n+1)),13,ink,'DejaVu Sans Mono',align='center')
        s=signature(A,E)
        color=warm if len(groups[s])>1 else sea
        fig.text(x,y-.115,''.join(map(str,s)),ha='center',va='center',fontsize=13,color=color,weight='bold',family='monospace',
                 bbox={'boxstyle':'round,pad=.35','fc':'#ffeddf' if color==warm else pale,'ec':'none'})
    label(.712,y,'One bit needed' if extra else 'No extra bit',16,warm if extra else sea,'DejaVu Serif')
    label(.712,y-.06,'10 and 01 are complements.' if extra else 'A complement would require',12)
    label(.712,y-.115,'Both return the same parity.' if extra else 'at least two triangle pages.',12)
label(.05,.205,'The original promise matters. Distinct pages touch both central questions, so only one may use their two outer ends.',12)
label(.05,.084,'The visible digits compare page 1 with each later page. The original all-star case is allowed.',13)
save('capacity')
print('Matplotlib',matplotlib.__version__,'two PNG and SVG pairs')
