"""Two exact diagrams and a self-contained laboratory with the verified policies."""
from pathlib import Path
from model import *
import json, matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.lines import Line2D
plt.rcParams.update({'svg.hashsalt':'elli-geom','font.family':'DejaVu Sans','font.size':12})
ink,muted,grid,paper='#112f3b','#466272','#afc3c6','#f7f7f1'
sea,warm,pale='#006e66','#a9421a','#dbefe8'
load=lambda f:json.loads(Path('evidence/'+f+'.json').read_text())
F=load('frames')['shared']
P=set.intersection(*map(set,F))
xy=[[(58+133*(i&1)+52*((i>>2)&1),137-102*((i>>1)&1)+46*((i>>2)&1)) for i in range(8)],
    [(28+79*(i//2),62+102*(i%2)) for i in range(8)],
    [(22+43*i,132) for i in range(7)]+[(108,51)]]
def label(x,y,s,size=12,col=ink,font='DejaVu Sans',weight='normal',align='left'):
    fig.text(x,y,s,fontsize=size,color=col,family=font,weight=weight,ha=align,va='center')
def base(n,title,copy):
    global fig
    fig=plt.figure(figsize=(14,8),facecolor=paper)
    label(.05,.944,'OBELISK   /   GEOMETRY IDENTIFIABILITY                               FIGURE  '+n,11,sea,'DejaVu Sans Mono','bold')
    label(.05,.857,title,26,ink,'DejaVu Serif')
    label(.05,.792,copy,13,muted)
def save(n):
    fig.add_artist(Line2D([.05,.95],[.128,.128],color=grid))
    path=Path('plates',n+'.svg')
    path.parent.mkdir(exist_ok=True)
    fig.savefig(path,metadata={'Date':None})
    path.write_text('\n'.join(s.rstrip() for s in path.read_text().splitlines())+'\n')
    fig.savefig(path.with_suffix('.png'),dpi=160)
    plt.close(fig)
base('01','Five common sites leave three different geometries',
     'Each node is an actual profile in the same 120-element closure. Teal marks the authenticated four-link path.')
for j,(E,G,title) in enumerate(zip(examples,F,names)):
    x=.05+.312*j
    label(x,.691,title,18,ink,'DejaVu Serif')
    ax=fig.add_axes([x,.322,.282,.337],frameon=False)
    ax.set_xlim(0,300);ax.set_ylim(216,0);ax.axis('off')
    for i,k in E:
        sel=G[i] in P and G[k] in P
        ax.plot(*zip(xy[j][i],xy[j][k]),color=sea if sel else grid,lw=3 if sel else 2,zorder=1+sel)
    for a,(u,v) in zip(G,xy[j]):
        ax.scatter([u],[v],s=650,facecolor=pale if a in P else paper,edgecolor=sea if a in P else muted,lw=1.5,zorder=4)
        ax.text(u,v,str(a),ha='center',va='center',fontsize=11,color=ink,weight='bold',zorder=5)
    label(x,.269,f'{len(E)} links   ·   diameter {[3,4,6][j]}',13,muted)
    label(x,.208,f'Distance from 32 to 64   =   {[2,2,4][j]}',13,sea,weight='bold')
label(.05,.077,'The endpoints of the path are identical. A shortest route may use sites outside the recorded path.',13)
save('frames')

base('02','The cost depends on which names a test can use',
     'The shape is promised to be one of three. Opaque tokens can be queried again, but their comparison profiles are hidden.')
ax=fig.add_axes([.205,.235,.36,.43],facecolor=paper)
ax.set_xlim(0,24);ax.set_ylim(-.7,3.7)
ax.set_yticks([3,2,1,0],['Fixed contacts','Adaptive contacts','Fixed distances','Adaptive distances'])
ax.tick_params(axis='both',length=0,labelcolor=ink,pad=8)
for sp in ax.spines.values():sp.set_visible(False)
for n in [0,6,12,18,24]:ax.axvline(n,lw=1,color='#d5e0de')
ax.set_xticks([0,6,12,18,24])
for i,(v,c) in enumerate([(21,muted),(15,sea),(18,muted),(9,sea)]):
    ax.barh([3-i],[v],height=.51,color=c)
    ax.text(v+.5,3-i,str(v),va='center',color=c,weight='bold',fontsize=14)
label(.205,.701,'Worst-case number of pair queries',14,ink,weight='bold')
label(.625,.7,'With physical endpoint names',14,ink,weight='bold')
for y,v,title,s in [(.58,4,'Positive links','Certify all eight places in the full fibre.'),
                    (.42,2,'Positive links after locality','Select one of eight candidate cube frames.'),
                    (.26,0,'Added lengths needed','If the complete site roster and law are given.')]:
    label(.627,y,str(v),34,warm,'DejaVu Serif')
    label(.673,y+.017,title,13,ink,weight='bold')
    label(.673,y-.031,s,11,muted)
label(.05,.077,'At left the detector knows the possible shapes. At right the certificate provider knows the frame.',13)
save('prices')
if Path('evidence/contact.json').exists() and Path('template.html').exists():
    data=dict(path=load('path'),edges=examples,frames=F,points=xy,pairs=pairs,complete=load('frames')['complete'],
              distance=load('distance'),contact=load('contact'),panels=load('panels'))
    Path('index.html').write_text(Path('template.html').read_text().replace('/*BANK*/null',json.dumps(data,separators=(',',':'))))
print('Matplotlib',matplotlib.__version__,'plates built')
