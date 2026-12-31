"""Diagrams use only verified contacts, projected onto drawing coordinates."""
from audit import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch,Circle,FancyArrowPatch
plt.rcParams.update({'svg.hashsalt':'reuse','font.family':'DejaVu Sans'})
ink,muted,key,hot,line,paper,green,fire='#122f3b','#49626e','#066860','#b3411a','#b8c9c9','#f5f6f1','#d5eee8','#fce6da'
def label(x,y,s,size=12,col=ink,bold=False,align='left',family='DejaVu Sans'):
    ax.text(x,y,s,fontsize=size,color=col,fontweight='bold' if bold else 'normal',ha=align,va='center',family=family)
def base(num,title,subtitle):
    global fig,ax
    fig=plt.figure(figsize=(14.4,8.6),facecolor=paper)
    ax=fig.add_axes([0,0,1,1],xlim=(0,1440),ylim=(860,0))
    ax.axis('off')
    label(60,50,'OBELISK    /    REUSE RIGIDITY                                        '+num,12,key,True,family='DejaVu Sans Mono')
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

from routing import modes
from matplotlib.patches import Rectangle
def plates(D):
    base('01    /    RIGIDITY','How an incorrect product passes every axis',
         'Six directions look reusable on their own. Pair them and nine failures connect two triples. The false product has code 7.')
    t=next(a for a in D['six']['trials'] if a['code']==7)
    label(72,235,'FAILED PAIR TESTS',13,hot,True)
    xy=[(135,330),(135,485),(535,330),(535,485),(535,640),(135,640)]
    for j,(a,b) in enumerate(combinations(range(6),2)):
        if t['fail']>>j&1:edge(xy[a],xy[b],hot,2.4)
    for i,p in enumerate(xy):node(p,'e'+str(i),key,green)
    label(735,235,'ALL 64 REUSE DIRECTIONS',13,key,True)
    for m in range(64):
        x=740+m%8*75;y=276+m//8*54
        bad=m in t['bad']
        ax.add_patch(Rectangle((x,y),68,46,color=fire if bad else green))
        label(x+34,y+23,str(m),13,hot if bad else key,True,'center')
    label(72,716,'Red edges fail. Green cells pass.',14,muted)
    save('obstruction','36 failures out of 64. This attains the universal 9/16 minimum after basis success. A uniform scalar residual detects 27/128.')
    base('02    /    COST','The price of testing the same law',
         'Number of additional whole-map reuse tests after checking every reference axis. Each call reports pass or fail.')
    for j,l in enumerate(['Rank','Basis survivors','True frames','Pair sums','Free selectors','Pair panels at minimum']):
        label([65,200,440,664,865,1090][j],246,l,13,muted,True)
    for i,c in enumerate(D['panels'][2:]):
        y=307+i*92
        edge((60,y-38),(1375,y-38),line,1)
        n=c['n'];f=D['directions'].get(str(n),{}).get('winner',[])
        for j,x in enumerate([n,c['forms'],c['frames'],c['minimum'],len(f),c['count']]):
            label([72,200,440,664,865,1090][j],y,f'{x:,}',20,[ink,ink,ink,hot,key,ink][j],True)
    save('cost','The counts are exact through rank nine. At ranks eight and nine some direction lists hit every two-triple example and still fail.')
    base('03    /    RETURN','Two correct phases can hide a false return',
         'Both installations act by reciprocal paired turns. The lower four lanes are mixed by the complementary-triple matrix.')
    for i,(name,title) in enumerate([('axes','Same profiles'),('mixed','Compensated split')]):
        x=100+i*686;co=[key,hot][i]
        label(x,228,title,17,co,True)
        F,G,W=modes(6)[name]
        for j,m in enumerate(W[:4]):
            for k in ones(m):
                edge((x+47,306+k*79),(x+437,306+j*79),co,2.1)
        for j in range(4):
            node((x+47,306+j*79),F[j],co,paper)
            node((x+437,306+j*79),G[j],co,paper)
        label(x,613,'Unit, diagonal and every repeat pass',14,ink)
        label(x,673,'Complement residual     '+('0' if not i else '12'),19,co,True)
    save('return','At selector 3 and input 1 the split gives 13 instead of 1. The two unchanged lanes are omitted. A profile match cannot certify a physical copy.')
    base('04    /    CHARGE','The physical charge cuts the cubic span',
         'Dimensions of binary linear spans. The final row uses only frames generating the same full positive bank.')
    for i,c in enumerate(D['charge']):
        x=80+i*690
        label(x,235,'RANK '+str(c['n']),14,key,True)
        for j,k in enumerate(['ambient','kernel','legalSpan']):
            y=289+j*108
            label(x,y,['Alternating unit defects','Charge kernel','Lawful frame span'][j],15,ink)
            width=475*c[k]/c['ambient']
            ax.add_patch(Rectangle((x,y+26),475,27,facecolor='#e1e7df'))
            ax.add_patch(Rectangle((x,y+26),width,27,facecolor=[muted,hot,key][j]))
            label(x+503,y+40,str(c[k]),19,ink,True)
        label(x,646,str(len(c['odd']))+' charge-one frames',16,ink,True)
        label(x,696,str(len(c['closed']))+' with the original closure',16,key,True)
    save('charge','Contraction is exact for charge on the frame orbit. It cannot certify an arbitrary cubic. The cube bank attains all 28 span dimensions.')
    base('05    /    POSITIVE LAUNCHES','A wire that disappears in the first two tests',
         'Rank eight. Add complementary returns and compare the sum with the identity. The extra wire runs from profile 1 to profile 4.')
    c=D['coupling'][1]
    for j,(x,inputs) in enumerate(zip(c['selectors'],c['inputs'])):
        y=352+127*j
        for t,(cx,name) in enumerate([(68,'SELECTOR'),(280,'ACTUAL LAUNCHES'),(666,'HIT AT 1'),(885,'HIT AT 4'),(1100,'EXTRA WIRE')]):
            if j==0:label(cx,251,name,13,muted,True)
        edge((60,y-60),(1375,y-60),line,1)
        label(71,y,str(x),21,ink,True)
        label(280,y,'   /   '.join(map(str,inputs)),22,ink,True)
        a=x&1;b=x>>2&1
        node((700,y),a,key,green);node((925,y),b,key,green)
        label(1100,y,'Detected' if a==b else 'Invisible',21,hot if a==b else muted,True)
    save('launches','Selectors 3 and 68 separate the frames. Their sum 71 closes the remaining route test. The three pairs use six positive launch profiles.')
if __name__=='__main__':
    D={p.stem:json.loads(p.read_text()) for p in sorted(Path('data').glob('*.json'))}
    plates(D)
    template=Path('template.html').read_text()
    assert template.count('@@DATA@@')==1
    Path('index.html').write_text(template.replace('@@DATA@@',json.dumps(D,separators=(',',':'))))
