"""Diagrams use only verified contacts, projected onto drawing coordinates."""
from core import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Circle,FancyArrowPatch
plt.rcParams.update({'svg.hashsalt':'five-port','font.family':'DejaVu Sans'})
ink,muted,key,hot,line,paper,green,fire='#122f3b','#49626e','#066860','#b3411a','#b8c9c9','#f5f6f1','#d5eee8','#fce6da'
def label(x,y,s,size=12,col=ink,bold=False,align='left',family='DejaVu Sans'):
    ax.text(x,y,s,fontsize=size,color=col,fontweight='bold' if bold else 'normal',ha=align,va='center',family=family)
def base(num,title,subtitle):
    global fig,ax
    fig=plt.figure(figsize=(14.4,8.6),facecolor=paper)
    ax=fig.add_axes([0,0,1,1],xlim=(0,1440),ylim=(860,0))
    ax.axis('off')
    label(60,50,'OBELISK    /    OPERATIONAL GEOMETRY                                        '+num,12,key,True,family='DejaVu Sans Mono')
    label(60,106,title,28,family='DejaVu Serif')
    label(60,158,subtitle,14,muted)
def save(name,note):
    ax.plot([60,1380],[761,761],color=line)
    label(60,801,note,13,muted)
    dest=Path('plates',name+'.svg')
    dest.parent.mkdir(exist_ok=True)
    fig.savefig(dest,metadata={'Date':None})
    dest.write_text('\n'.join(x.rstrip() for x in dest.read_text().splitlines())+'\n')
    fig.savefig(dest.with_suffix('.png'),dpi=140)
    plt.close(fig)
def edge(a,b,co=line,width=2.5,dash='-',arrow=False):
    ax.add_patch(FancyArrowPatch(a,b,arrowstyle='-|>' if arrow else '-',mutation_scale=20,linewidth=width,color=co,linestyle=dash,zorder=.4))
def node(p,text,clr,fill):
    ax.add_patch(Circle(p,25,facecolor=fill,edgecolor=clr,linewidth=2))
    label(*p,str(text),13,ink,True,'center')
base('01','One shared path, two geometries','Replacing site 8 with profile 41 preserves the generated bank and every path-supported locality verdict.')
for index,F in enumerate([cubeF,twin]):
    x=60+690*index
    title='Cube   ·   12 links' if not index else 'Rival   ·   10 links'
    label(x,225,title,20,family='DejaVu Serif')
    points=[(x+u,266+v) for u,v in [(435,239),(302,159),(62,159),(62,0),(195,80),(302,0),(435,80),(195,239)]]
    for a,b in graph(F):edge(points[a],points[b],key if b<5 else line,3.8 if b<5 else 2.5)
    for i,p in enumerate(points):node(p,F[i],key if i<5 else hot if i==5 else muted,green if i<5 else fire if i==5 else 'white')
    label(x+505,323,'External',12,muted,True)
    label(x+505,347,'columns',12,muted,True)
    for i,c in enumerate(outside(F)):
        label(x+505,390+33*i,format(c,'05b')[::-1],15,hot if not i else ink,True,family='DejaVu Sans Mono')
    label(x,583,'Exactly one response',13,muted,True)
    for j,h in enumerate(panels['unique']):
        u=x+37+84*j
        n=volume(outside(F),h);n0=volume(outside(cubeF),h)
        label(u,626,'#'+str(j+1),11,muted,align='center')
        node((u,677),int(n==1),key if (n==1)==(n0==1) else hot,green if (n==1)==(n0==1) else fire)
save('comparison','Teal marks the authenticated path. Both radical turns are one-hop. Call 3 distinguishes this particular pair.')
base('02','What a local update can depend on','Gate 1 senses the sum of sites 2 and 1 and reader r. It writes at 32. All diagrams use the same input order.')
for k,F in enumerate([cubeF,twin]):
    x=70+k*682
    src,dst,bad=test_dependencies(F,*mixed[0])
    label(x,220,'Cube   /   forbidden input' if k==0 else 'Rival   /   permitted inputs',18,family='DejaVu Serif')
    for i,v in enumerate(F):
        h=x+30+76*i
        color=hot if i in src else muted
        if i in src:
            violation=(i,0) in bad
            edge((h,307),(x+288,431),hot if violation else key,2.3,'--' if violation else '-',True)
        node((h,282),v,color,fire if i in src else 'white')
    node((x+288,456),32,key,green)
    label(x+288,513,'Site 8 can affect 32 across a missing link.' if not k else 'Only 32 and its two external neighbors respond.',12,hot if not k else key,True,'center')
for i,(title,detail) in enumerate([('Elementary input','One actual site changes.'),('Sensor','The pairing gates the write.'),('Dependency','Which output changed?'),('One-hop verdict','A nonneighbor defeats it.')]):
    x=60+i*338
    ax.add_patch(FancyBboxPatch((x,591),304,115,boxstyle='round,pad=0.5,rounding_size=12',facecolor='white',edgecolor=line))
    label(x+16,626,title,14,key,True)
    label(x+16,670,detail,11,ink)
    if i<3:edge((x+305,650),(x+337,650),key,1.8,arrow=True)
save('dependencies','This is input dependence of the update. It does not certify the routing, speed or physical wiring of its implementation.')
Path('index.html').write_text(Path('template.html').read_text().replace('/*DATA*/null',Path('data/lab.json').read_text().strip()))
print('Matplotlib',matplotlib.__version__,'two SVG and PNG pairs plus offline lab')
