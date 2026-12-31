"""Diagrams use only verified contacts, projected onto drawing coordinates."""
from action import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Circle,FancyArrowPatch
plt.rcParams.update({'svg.hashsalt':'action','font.family':'DejaVu Sans'})
ink,muted,key,hot,line,paper,green,fire='#122f3b','#49626e','#066860','#b3411a','#b8c9c9','#f5f6f1','#d5eee8','#fce6da'
def label(x,y,s,size=12,col=ink,bold=False,align='left',family='DejaVu Sans'):
    ax.text(x,y,s,fontsize=size,color=col,fontweight='bold' if bold else 'normal',ha=align,va='center',family=family)
def base(num,title,subtitle):
    global fig,ax
    fig=plt.figure(figsize=(14.4,8.6),facecolor=paper)
    ax=fig.add_axes([0,0,1,1],xlim=(0,1440),ylim=(860,0))
    ax.axis('off')
    label(60,50,'OBELISK    /    ELEMENTARY ACTION                                        '+num,12,key,True,family='DejaVu Sans Mono')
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
frames,costs,service=[Path('data/'+k+'.json').read_text().strip() for k in ['frames','costs','service']]
d=json.loads(frames)
def head(x,y,text,col=key):
    label(x,y,text,13,col,True)
def plots():
    base('01    /    RETURN','The same update hides two different graphs',
         'Send 32 through a local turn, a common turn by 16, then the same local turn. Sum all changes and read at 64.')
    for t,f in enumerate(d['eight']['frames']):
        x=85+690*t;clr=[key,hot][t]
        head(x,219,['E     /     12 contacts','U     /     20 contacts'][t],clr)
        pts=[(x+55+312*(i&1)+130*(i>>1&1),550-78*(i>>1&1)-166*(i>>2)) for i in range(8)]
        for i,j in f['edges']:
            active=t and i in (2,3) and j in (4,5,6)
            edge(pts[i],pts[j],hot if active else clr if (j<4 or i>=4) else line,4 if active else 2.1)
        for i,v in enumerate(f['sites']):
            node(pts[i],v,clr,(fire if t and i in (2,3) else green if 4<=i<=6 else paper))
        head(x,625,'JOINT SUM      '+('11 ⊕ 7 = 12' if t else '0'),clr)
        label(x,680,'Echo   '+str(f['echo'])+'        /        Fixed bit   '+str(polar(table(big),64,f['echo'])),21,ink,True)
    save('return','Drawing coordinates only. The ordinary aggregate agrees on all 256 inputs. Reuse before summation supplies the extra operation.')
    base('02    /    APERTURE','A fixed, unseen subset takes two comparisons',
         'Four unknown slots, labeled here only to enumerate the trials. Every row uses the same aperture on both calls.')
    for k in (1,2,3):
        x=62+(k-1)*455
        head(x,225,'SIZE  '+str(k)+'      /      16·32     '+('16·64' if k==2 else '64·128'))
        label(x,273,'Active slots',13,muted)
        label(x+218,273,'E',14,key,True)
        label(x+327,273,'U',14,hot,True)
        for j,m in enumerate([a for a in d['masks'] if a['k']==k]):
            y=325+57*j
            for i in range(4):
                ax.add_patch(Circle((x+13+36*i,y),11,facecolor=ink if m['m']>>i&1 else paper,edgecolor=ink,linewidth=1.3))
            label(x+210,y,'00',18,key,True)
            label(x+322,y,m['word'],18,hot,True)
    save('panels','Aperture size is promised. Changing the subset between calls can fake 00. Without the size promise three comparisons are necessary.')
    base('03    /    CAPACITY','Programming slots and sending common inputs',
         'Exact worst-case number of complete operator readings after the aggregate is known. Unrestricted orthogonal alternatives.')
    T=json.loads(costs)[:24]
    for v in range(0,12,2):
        y=674-33*v
        edge((99,y),(945,y),line,1)
        label(75,y,str(v),12,muted,False,'center')
    for col,mode in [(hot,'blind'),(key,'free')]:
        ax.step([100+36*i for i in range(24)],[674-33*z[mode] for z in T],where='post',color=col,lw=3.3,marker='o',ms=5)
    for i in [1,4,8,12,16,20,24]:label(100+36*(i-1),710,str(i),13,muted,False,'center')
    head(70,237,'FULL READINGS')
    head(994,318,'COMMON INPUT',hot)
    label(994,367,'Pair reference axes.',16)
    label(994,412,'At 24 sites, 11 slices.',16)
    head(994,527,'PROGRAMMED SLOTS')
    label(994,575,'Three sites per code.',16)
    label(994,620,'At 24 sites, 3 masks.',16)
    save('capacity','Horizontal axis counts unpinned sites. No queries through three. Both bounds allow adaptive strategies. Neither buys the hardware.')
    base('04    /    CAPTURE','Which changes count as a paid contact?',
         'Rival profile 7 and a distinct equal-valued copy. The last column undoes the pulse before capture. Entries are individual bits.')
    for j,title in enumerate(('Genuine','Copy','Skip','Early undo')):
        label(640+j*200,249,title,15,ink,True,'center')
    for i,(name,word) in enumerate([('Offered difference','1100'),('Actual fixed change','1000'),
                        ('Joint sum at 64','1100'),('Co-transported reader','0000'),('After full restoration','0000')]):
        y=330+i*79
        label(70,y,name,17,ink if i!=1 else key,i==1)
        for j,b in enumerate(word):
            node((640+j*200,y),b,key if i==1 else hot if b=='1' else line,green if b=='1' and i==1 else fire if b=='1' else paper)
    save('capture','A computed sum can survive substitution. A fixed monitor must be bound to the intended recipient and sample while the change is live.')
if __name__=='__main__':
    plots()
    html=Path('template.html').read_text()
    for key,s in [('FRAMES',frames),('COSTS',costs),('SERVICE',service),('ROTATE',Path('rotate.js').read_text())]:
        assert html.count('@@'+key+'@@')==1
        html=html.replace('@@'+key+'@@',s)
    Path('index.html').write_text(html)
