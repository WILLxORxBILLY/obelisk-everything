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
D=json.load(open('data/routes.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR22','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      22',weight='bold',size=11,color=green)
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
from relay import prepare,book as mounts,word,trace,names
from pricing import cube
F,s=prepare(mounts['E-63-94'])
def card(x,y,w,h):
    a=plane([x,y,w,h]);a.set_xlim(0,1);a.set_ylim(0,1);a.axis('off');return a
def matrix(a,rows,colors=None,index=-1,size=14):
    n=len(rows);m=len(rows[0])
    for j,row in enumerate(rows):
        for i,t in enumerate(row):
            col=ink if not j else green if j==index else (colors.get((j,i)) if colors else None)
            x=i/m;y=1-(j+1)/n
            a.add_patch(Rectangle((x+.002,y+.005),1/m-.004,1/n-.01,color=col or '#e3edea'))
            a.text(x+.5/m,y+.5/n,t,ha='center',va='center',size=size,color='white'if col else ink,weight='bold'if not j else 'normal')
def ledger(a,w):
    rows=[['Act','IN']+[names[i]for i in w]]
    h=trace(F,s,w)
    colors={}
    for j in range(3):
        rows.append(['XYZ'[j]]+[('−' if v[j][1] else '+')+str(v[j][0])for v in h])
        for k,i in enumerate(w):
            if (0 if i<8 else i-7)==j:colors[j+1,k+2]=[red,green,violet][j]
    matrix(a,rows,colors)
with PdfPages(base/'Atlas-22.pdf',metadata={'Title':'Hidden return 22 | Terminal evidence'}) as book:
    f=start(1,'The target becomes the witness source','63 / 94    ·    Positive stock E    ·    Each edge is a possible change of X. A tap multiplies Y or Z by the current X.')
    ax=plane([.03,.13,.468,.606]);ax.set_facecolor(ink);ax.imshow(plt.imread(base/'assembly.png'));ax.set_xticks([]);ax.set_yticks([])
    for x,y,z in [(155,1000,'92   /   63'),(1490,825,'61   /   94'),(319,153,'71'),(1240,367,'7')]:
        ax.text(x,y,z,c='white',ha='center',va='center',size=15,weight='bold')
    f.text(.535,.692,'Which vertices can write first?',size=17,weight='bold')
    matrix(card(.535,.431,.42,.203),[['Vertex','7','92','71','61'],['Y · 97',0,1,0,1],['Z · 64',1,0,1,0]],{(1,2):green,(1,4):green,(2,1):violet,(2,3):violet})
    f.text(.535,.365,'At the terminal cut',size=15,weight='bold')
    for i,(t,c) in enumerate([('Y     97 ⊕ 122 = 27 = 92 ⊕ 71',green),('Z     64 ⊕ 58   = 122 = 71 ⊕ 61',violet),('Required order      92  →  71  →  61',red)]):
        f.text(.535,.303-.066*i,t,color=c,size=17)
    end(1,'Amber edges form the base circuit. Grey rods add the optional diagonals. The regular tetrahedron encodes incidence only.')
    f=start(2,'The same two service outputs, opposite routes','Read left to right. Amber marks changed target values. Teal and violet mark acquisition directly from that target.')
    for i in (0,1):
        y=.495-.332*i
        f.text(.045,y+.218,('94 first     /     V, −Q, P, U'if i else '63 first     /     U, −P, Q, V'),size=16,weight='bold')
        ledger(card(.045,y,.91,.19),word(i))
    end(2,'E installation, all eight root signs positive. Cut 3 gives +71 and cut 8 gives −7 in both orders. Only the endpoint is read.')
    f=start(3,'How many terminal comparisons buy a verdict?','Accept 63 first, accept 94 first or refuse. The seven readable roles are X, Y, Z, U, V, P, Q. Only grades enter.')
    R=json.load(open('data/reader.json'))
    f.text(.045,.69,'A six-question decision on the square',size=17,weight='bold')
    ax=card(.035,.169,.48,.461)
    ax.text(.5,.92,'ZP',ha='center',size=16,color='white',bbox=dict(fc=ink,ec=ink,pad=6))
    r=R['square8']
    for i,x in enumerate([.235,.765]):
        c=[red,green][i];ax.plot([.5,x,x],[.88,.77,.7],c=c,lw=2)
        ax.text(x,.805,'Answer '+str(i),ha='center',color=c,weight='bold')
        for j,(k,values) in enumerate(r['branches'][i].items()):
            if k!='ZP':
                ax.text(x,.61-j*.098,k+'    =    '+str(values[i]),ha='center',size=15)
        ax.text(x,.008,['63 first','94 first'][i],ha='center',weight='bold',size=16,color=c)
    f.text(.545,.69,'Worst-case read count',size=17,weight='bold')
    ax=plane([.573,.235,.37,.394])
    for i,(k,c) in enumerate([('adaptive',green),('fixed',blue)]):
        vals=[R[n][k]for n in ['square8','diagonals8','square14']]
        ax.bar(np.arange(3)+i*.35,vals,width=.325,color=c,label=k.title())
        for j,v in enumerate(vals):ax.text(j+i*.35,v-.82,v,color='white',ha='center',weight='bold')
    ax.set_xticks(np.arange(3)+.175,['4 edges\n≤ 8','6 edges\n≤ 8','Either\nno cap'])
    ax.set_ylim(0,11.7);ax.legend(frameon=False,ncol=2,loc='upper left');ax.set_yticks([0,3,6,9])
    end(3,'Refuse on any mismatch. For unbounded work these comparisons classify endpoint grades alone. No history verdict follows.')
    f=start(4,'The collision survives address counts','Twelve hits in each run. Ignore Y and Z in the actor row to see the first and last two changes of X.')
    paths=json.load(open('data/bypass.json'))['outer']['same']
    for i,w in enumerate(paths):
        y=.495-.332*i
        f.text(.045,y+.218,['First service via 63     /     U, −P','First service via 94     /     V, −Q'][i],size=16,weight='bold')
        ledger(card(.045,y,.91,.19),w)
    end(4,'The entire terminal bank agrees. Each run uses U, V, −P and Q once, P and −Q twice and two taps on each witness.')
    f=start(5,'How far can an unobserved detour go?','Canonical E mount. Distances use positive writes. Counts on the right specify the full signed goal of plate 02, top.')
    ax=plane([.093,.212,.418,.437]);label(ax,'3,200 reachable signed states')
    for j,(k,c) in enumerate([('normal',green),('complete',blue)]):
        ax.bar(np.arange(15)+.38*j,D[k]['distance'],width=.36,color=c,label=['Square','Complete'][j])
    ax.set_xticks(range(0,15,2));ax.set_xlabel('Minimum writes from entry');ax.set_ylabel('States');ax.legend(frameon=False,loc='upper left')
    f.text(.572,.693,'Histories by exact length',size=16,weight='bold')
    vals=[['Hits','Square','V first','Full','V first']]
    for i in range(8,13):
        vals.append([i]+[f"{D[k]['layers'][i][j]:,}"for k in ['normal','complete'] for j in [3,5]])
    matrix(card(.57,.27,.39,.35),vals,{(3,2):red,(3,4):red,(2,3):blue})
    f.text(.571,.186,'At nine the full graph admits C first.\nAt ten either graph admits V first.',size=13,color=sub)
    end(5,'V first is a subset of the adjacent total. Counts are cardinalities of issued hit words, without weights or a sampling law.')
    f=start(6,'Every independent order test costs two taps','Insert each new number on the left or right. A five-site family gives 16 candidate orders before the witnesses act.')
    ax=card(.045,.137,.405,.55)
    for t in range(16):
        path=cube(5,t*2)
        permitted=all(path.index(j)<path.index(j+1)for j in (0,1,3))
        for i,j in enumerate(path):
            c=[ink,blue,green,red,violet][j]
            ax.add_patch(Rectangle((.17+i*.124,.94-t*.061),.117,.053,fc=c,alpha=1 if permitted else .15))
            ax.text(.228+i*.124,.963-t*.061,str(j+1),ha='center',va='center',color='white' if permitted else ink,size=11)
        ax.text(.0,.953-t*.061,format(t,'04b')[::-1],size=10,color=sub,family='monospace')
        if permitted:ax.text(.82,.951-t*.061,'survives',color=green,weight='bold',size=11)
    f.text(.045,.709,'Remove only the 3 → 4 comparison',size=16,weight='bold')
    ax=plane([.554,.215,.386,.452]);label(ax,'Sharp price on the complete graph')
    arr=np.loadtxt('data/prices.csv',delimiter=',',skiprows=1).T
    ax.bar(arr[0],arr[3],color=blue,label='Target writes')
    ax.bar(arr[0],arr[2],bottom=arr[3],color=green,label='Witness taps')
    for z,u in zip(arr[0],arr[4]):ax.text(z,u+.5,int(u),ha='center')
    ax.set_xticks(arr[0]);ax.set_xlabel('Required interior vertices');ax.set_ylim(0,29);ax.set_ylabel('Effective writes');ax.legend(frameon=False)
    end(6,'At most n − 2 independent parity equations leave at least two orders. Adjacent ordered pairs attain the 3n − 1 bound.')
for p in sorted(base.glob('0?.svg')):
    p.write_text('\n'.join(line.rstrip()for line in p.read_text().splitlines())+'\n')
