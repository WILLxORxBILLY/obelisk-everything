"""Diagrams use only verified contacts, projected onto drawing coordinates."""
from core import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Circle,FancyArrowPatch
plt.rcParams.update({'svg.hashsalt':'inverse','font.family':'DejaVu Sans'})
ink,muted,key,hot,line,paper,green,fire='#122f3b','#49626e','#066860','#b3411a','#b8c9c9','#f5f6f1','#d5eee8','#fce6da'
def label(x,y,s,size=12,col=ink,bold=False,align='left',family='DejaVu Sans'):
    ax.text(x,y,s,fontsize=size,color=col,fontweight='bold' if bold else 'normal',ha=align,va='center',family=family)
def base(num,title,subtitle):
    global fig,ax
    fig=plt.figure(figsize=(14.4,8.6),facecolor=paper)
    ax=fig.add_axes([0,0,1,1],xlim=(0,1440),ylim=(860,0))
    ax.axis('off')
    label(60,50,'OBELISK    /    DYNAMICS                                        '+num,12,key,True,family='DejaVu Sans Mono')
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
from fractions import Fraction as Q
import re
def box(x,y,w,h,col):
    ax.add_patch(FancyBboxPatch((x,y),w,h,boxstyle="round,pad=0.5,rounding_size=14",lw=0,facecolor=col,zorder=-1))
def mono(x,y,s,size=12,color=ink):
    label(x,y,s,size,color,True,family='DejaVu Sans Mono')
def load(n):return json.loads(Path('data/'+n+'.json').read_text())
six=load('six'); worlds=load('graph')['worlds']
base('01','Two installations, one calibration','The six-bin PairFold experiment retains ten differences per launch. An unknown preparation can conceal a displaced tap.')
for j,c in enumerate([2,3]):
    y=253+j*148
    box(60,y-48,1320,127,'white')
    mono(90,y,'012' if not j else '013',17,key)
    label(90,y+40,'Pure pair' if not j else 'Mixed input',14,muted)
    for i in range(5):
        x=350+130*i
        if i<4:edge((x,y),(x+130,y))
        node((x,y),i,hot if i==c else key if i<2 else line,fire if i==c else green if i<2 else paper)
        if i in [0,1,c]:mono(x-6,y+49,'ABC'[[0,1,c].index(i)],12,hot if i==c else key)
    mono(985,y-12,'TICK 5    /    A',12,muted)
    mono(985,y+29,['280 / 8192','295 / 8192'][j],21,hot)
label(71,545,'Agreed differences for the first launch, scaled by 256',18,ink,True)
for r,(t,i) in enumerate(six['P']):
    x=70+130*r
    box(x,590,115,112,green)
    mono(x+15,617,str(t)+' · '+'ABC'[i],12,key)
    label(x+58,668,str(Q(six['positive'][0][0][r])*256),17,ink,True,'center')
save('taps','The same ten positions agree on all ten launches after mixing. One additional reading can identify the taps up to reflection.')
base('02','A local law with two different graphs','Every site contributes its turn difference once. The resulting linear update agrees on all 256 states, at every tick.')
for j in range(2):
    x=60+672*j; w=worlds[2+j]
    box(x,210,645,506,'white')
    label(x+24,248,str(len(w['edges']))+' edges',20,ink,True)
    pos=[(x+197+221*(k&1)-78*((k>>1)&1),359+90*((k>>1)&1)+160*(k>>2)-32*(k&1)) for k in range(8)]
    for i,k in w['edges']:edge(pos[i],pos[k],key if (i,k) in cube else hot,2)
    for k,p in enumerate(pos):node(p,w['f'][k],key if k>3 else hot,green if k>3 else fire)
    mono(x+27,677,'Input 32    →    146    →    32',14)
save('graphs','Green sites retain their identities. Orange sites are redefined by the sum of the other three sites of their face.')
base('03','Which questions survive the inverse test?','The table counts alternatives within each specified experiment. Ratios across different experiments have no joint probability meaning.')
for k,(title,counts,labels) in enumerate([
    ('SIX BINS    /    TAP PLACEMENTS',[60,32,2],['Ordered triples','After ten launches','One extra scalar']),
    ('EIGHT SITES    /    PINNED CUBE',[7632,8,1],['Five known pins','Two launches, tick 1','Same launches, tick 2']),
    ('ALL PIN HISTORIES    /    LARGEST FIBRE',[7632,41,27],['Initial support','One tick','All future ticks'])]):
    y=218+169*k
    box(60,y,1320,148,'white');mono(87,y+34,title,13,key)
    for i,(n,s) in enumerate(zip(counts,labels)):
        x=89+i*423
        label(x,y+85,f'{n:,}',22,hot if i==2 else ink,True)
        label(x,y+124,s,13,muted)
        if i<2:edge((x+248,y+86),(x+371,y+86),line,2,arrow=True)
save('limits','The two surviving tap placements are reflections. The largest binary fibre still contains graphs with four different edge totals.')
waves=[list(map(float,re.findall(r'-?\d+\.\d+',line.split('[')[-1]))) for line in Path('data/ellis.txt').read_text().splitlines() if line.startswith('lean ')]
assert len(waves)==18 and waves[14]==[-0.011124,0.026298]
atlas=dict(graph=load('graph'),six=six,inverse=load('inverse'),placements=load('placements'),waves=waves)
Path('index.html').write_text(Path('template.html').read_text().replace('__ROTATE__',Path('rotate.js').read_text()).replace('__DATA__',json.dumps(atlas,separators=(',',':'))))
