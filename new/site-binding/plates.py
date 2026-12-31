"""Diagrams use only verified contacts, projected onto drawing coordinates."""
from core import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Circle,FancyArrowPatch
plt.rcParams.update({'svg.hashsalt':'binding','font.family':'DejaVu Sans'})
ink,muted,key,hot,line,paper,green,fire='#122f3b','#49626e','#066860','#b3411a','#b8c9c9','#f5f6f1','#d5eee8','#fce6da'
def label(x,y,s,size=12,col=ink,bold=False,align='left',family='DejaVu Sans'):
    ax.text(x,y,s,fontsize=size,color=col,fontweight='bold' if bold else 'normal',ha=align,va='center',family=family)
def base(num,title,subtitle):
    global fig,ax
    fig=plt.figure(figsize=(14.4,8.6),facecolor=paper)
    ax=fig.add_axes([0,0,1,1],xlim=(0,1440),ylim=(860,0))
    ax.axis('off')
    label(60,50,'OBELISK    /    SITE BINDING                                        '+num,12,key,True,family='DejaVu Sans Mono')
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
from bank import signature,bp,sites,encode
def box(x,y,w,h,col):
    ax.add_patch(FancyBboxPatch((x,y),w,h,boxstyle="round,pad=0.5,rounding_size=14",lw=0,facecolor=col,zorder=-1))
def mono(x,y,s,size=12,color=ink):
    label(x,y,s,size,color,True,family='DejaVu Sans Mono')
trials=json.loads(Path('data/trials.json').read_text())
fib=json.loads(Path('data/fibre.json').read_text())
live=[r for r in trials if r['mode']=='live']
assert [r['h'] for r in live[:7]]==panels['unique']
for r in live:
    for name,F in [('cube',cubeF),('twin',twin)]:
        assert r['hits'][name]==[polar(A,x,D[r['h']]) for x in F[5:]]
    r['y']=signature(r['actor'])
base('01','Which wire changed?','Mask 8 calls pin 4. Both frames pass exactly the same five-pin tests for one-hop dependence.')
for i,(name,F) in enumerate([('Cube',cubeF),('Rival',twin)]):
    x=60+675*i
    box(x,205,645,516,'#ffffff')
    label(x+28,244,name,19,ink,True)
    mono(x+427,244,f'{len(graph(F))} contacts',13)
    p=[(x+200+206*(j&1)-97*((j>>1)&1),397+58*((j>>1)&1)+168*(j>>2)-46*(j&1)) for j in (5,1,0,2,6,3,7,4)]
    for a,c in graph(F):
        edge(p[a],p[c],hot if (a,c)==(3,5) else key if c<5 else line,4 if c<5 or (a,c)==(3,5) else 2)
    for j,n in enumerate(F):
        col=hot if j==3 or j==5 and not i else key if j<5 else muted
        node(p[j],n,col,fire if col==hot else green if j<5 else paper)
    mono(x+448,361,'FIXED Δ',12,muted)
    mono(x+448,410,'000' if i else '100',25,hot)
    mono(x+448,489,'AFTER UNDO',12,muted)
    mono(x+448,537,'000',25,ink)
    mono(x+28,668,'E   '+''.join(str(r['terminal'][i]) for r in live[:7]),16,key)
    mono(x+304,668,'columns   '+str(outside(F)),13,muted)
save('pair','Offer the same three wires in both worlds and the response is identical. Selecting the actual exterior changes the result.')
base('02','One terminal answer, three histories','A mask 3 challenge selects tag 2. A live pulse and its inverse restore the tag. A copy or an idle wire can echo the same value.')
for j,n in enumerate(['Inside the 63-tag bank','Actual Δ','Copy Δ','Returned tag','10-bit record']):
    mono([80,497,660,840,1110][j],234,n,12,muted)
for j,r in enumerate([trials[1],trials[-1],trials[-2]]):
    y=309+101*j
    box(60,y-41,1320,82,'#ffffff')
    label(85,y,['Intended wire','Equal copy','Bypass'][j],17,ink,True)
    for x,b1 in [(548,int(j==0)),(700,r['shadow'])]:
        node((x,y),b1,key if b1 else line,green if b1 else paper)
    mono(876,y,str(r['actor']),17,key)
    mono(1110,y,f"{r['syndrome']:010b}",17,hot if j==0 else muted)
label(70,616,'Exterior challenge on three lanes',17,ink,True)
label(70,666,'All three change. Skip the first and two still change. Both return E = 0. A trusted parity capture separates them.',14,muted)
mono(70,715,'111     E = 0     parity = 1                         011     E = 0     parity = 0',14,hot)
save('histories','The measured difference concerns a specific wire during an effective operation. The terminal profile alone has no such guarantee.')
base('03','Reconstructing the hidden contacts','Every graph below returns the same complete five-pin incidence table. Even retained anonymous counts cannot separate them.')
for j,(h,m,f,total) in enumerate(fib['example']):
    x=60+333*j
    box(x,227,313,335,'#ffffff')
    mono(x+22,263,f'{total} contacts',14,key)
    pt=[(x+156,336),(x+74,487),(x+239,487)]
    for k,(a,c) in enumerate(combinations(range(3),2)):
        edge(pt[a],pt[c],hot if h>>k&1 else line,3,'-' if h>>k&1 else ':')
    for z,txt in zip(pt,['U','V','W']):node(z,txt,key,green)
mono(68,620,'U = 00110         V = 01010         W = 10000          columns shown with pin 0 at right',14)
label(68,685,'The radical hits U and W. Measure UV and UW. The remaining edge VW follows from nonsingularity.',15,muted)
save('graph','Solid orange marks a present exterior contact. Two binary tests are necessary because there are four distinct edge totals.')
obj=dict(trials=live,events=[trials[1],trials[-1],trials[-2]],
         graphs=[dict(f=F,edges=graph(F)) for F in (cubeF,twin)],
         example=[dict(f=f,edges=edges(m),h=h) for h,m,f,n in fib['example']],
         codes=[dict(i=i,a=bp.axis(i),y=signature(bp.axis(i)),c=encode(i,signature(bp.axis(i)))) for i in sites])
Path('index.html').write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(obj,separators=(',',':'))))
