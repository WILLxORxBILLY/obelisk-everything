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
D=json.load(open('data/deadline.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR29','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      29',weight='bold',size=11,color=green)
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
import csv
def axes():return plane([.103,.212,.359,.46]),plane([.588,.212,.354,.46])
def style(a,x,y):
    a.set_xlabel(x,labelpad=7);a.set_ylabel(y,labelpad=7)
    a.grid(color=gray,lw=.75);a.set_axisbelow(True)
import sys
sys.path.insert(0,'../28')
from rigidity import B
from source import turn,act
U=json.load(open('data/cells.json'))
M=json.load(open('data/controller.json'))
inkmap=mpl.colors.ListedColormap([red,'#f0e8e2','#e6efeb',green])
def seq(x,w):
    s=[x]
    for j in w:x=turn(j,x);s.append(x)
    return s
with PdfPages(base/'Atlas-29.pdf') as book:
    w=D['pair']['first']['word']
    reads=np.array([[B[1][z]for z in seq(x,w)] for law in D['late']for x in law])
    g=reads[:,2]^reads[:,6]
    assert list(g)==[0]*8+[1]*8
    f=start(1,'The last two hidden directions','A fixed detector reads a moving difference. Every five-turn experiment has identical laws on A and B.')
    a=plane([.093,.18,.392,.506]);b=plane([.575,.213,.361,.47])
    z=np.c_[reads,g]
    a.imshow(np.where(np.arange(16)[:,None]<8,2+z,1-z),aspect='auto',cmap=inkmap)
    a.set_xticks(range(8),['in']+list(map(str,w))+['XOR'])
    a.set_yticks(range(16),[str(x)for law in D['late'] for x in law],size=10)
    for i,x in enumerate(z):
        for j,y in enumerate(x):a.text(j,i,y,color='white' if y else ink,ha='center',va='center',size=10)
    for j in [2,6]:a.add_patch(Rectangle((j-.5,-.5),1,16,fill=False,lw=2.4,color='#e3aa43'))
    label(a,'A and B  /  taps at cuts 2 and 6')
    for l,c,r in [('tape',violet,.19),('pair',green,-.19)]:
        x=np.arange(7)+r;y=np.array(D[l]['table'])[:,-1]
        b.bar(x,y,width=.35,color=c,label='Full tape' if l=='tape'else'Two taps')
        for j in [5,6]:b.text(x[j],y[j]+4,y[j],ha='center',size=11,color=c)
    b.set_ylim(0,155);b.legend(frameon=False,loc='upper left');style(b,'Maximum shared turns','Rank including mass');label(b,'Observable rank on 135 positions')
    end(1,'Brass frames mark the two readings. Their XOR is constant within each group. One sample from the ideal pair suffices.')
    f=start(2,'One subspace, three descriptions','The same 135 singular positions support the moving geometry, the latent distribution and the first release.')
    a=plane([.106,.21,.35,.46]);b=plane([.555,.23,.39,.424])
    Y,Z=U['trade'];points=Y+Z
    a.imshow([[B[i][j]for j in points] for i in points],cmap=mpl.colors.ListedColormap(['#e5efeb',green]))
    for ax in [a.xaxis,a.yaxis]:
        ax.set_ticks(range(16));ax.set_ticklabels(points,size=8,rotation=90 if ax==a.xaxis else 0)
    label(a,'Pairing across the minimal supports')
    cell=[['Space','Dim','Charged','Fields','Charts'],['Mass',1,72,0,8960],['Visible',84,192,1440,800],['Blind',50,0,0,896]]
    b.axis('off')
    for i,row in enumerate(cell):
        for j,v in enumerate(row):
            b.add_patch(Rectangle((.2*j,.76-i*.213),.193,.20,fc=[ink,'#dbe7ed','#cbe7de','#f2d8c8'][i]))
            b.text(.096+.20*j,.86-i*.213,v,va='center',ha='center',color='white' if not i else ink,size=13)
    label(b,'Eigenvalues of the three Gram matrices')
    end(2,'The two signs of a blind law each need eight positions. Every opposite pair hits. No pair on one side does.')
    f=start(3,'The price of the second release','Before any first question, the least memory depends on who supplies the stage and enforces refusal.')
    a,b=axes()
    for ax,rr,c,title in [(a,[120,255,256,376],green,'Quantum dimensions'),(b,[256,256,256,513],blue,'Classical points')]:
        ax.barh(range(4),rr,color=[c,c,red,c],height=.57)
        ax.set_yticks(range(4),['One','Staged','Shared','Stop']);ax.set_xlim(0,560);ax.invert_yaxis()
        for j,v in enumerate(rr):ax.text(v+8,j,v,va='center')
        label(ax,title);ax.grid(axis='x',color=gray);ax.set_axisbelow(True)
    end(3,'Enforcing refusal on the third request needs an exhausted state. It is separate from the two live quota spaces.')
    f=start(4,'Two fields travel together','Dark edges are hits within the five-sets. Each grade label uses the original binary basis.')
    for j,num in enumerate([0,4]):
        a=plane([.056+.477*j,.16,.414,.5]);a.axis('off')
        xs=[seq(x,U['witness'][2])[num]for x in U['witness'][0]]
        for h,c in enumerate([green,red]):
            yy=[x for x in xs if int(x==xs[0] or B[x][xs[0]])==h]
            p=np.exp(2j*np.pi*np.arange(5)/5+1.57j)+h*2.45
            for i,m in enumerate(p):
                for n in p[:i]:a.plot([m.real,n.real],[m.imag,n.imag],c=c,lw=1.6)
                a.add_patch(Circle((m.real,m.imag),.211,fc=c if B[1][yy[i]]else white,ec=c,lw=2,zorder=5))
                a.text(m.real,m.imag,yy[i],color='white' if B[1][yy[i]]else c,va='center',ha='center',zorder=6,weight='bold')
        a.set_aspect('equal');a.set_xlim(-1.3,3.8);a.set_ylim(-1.3,1.33)
        label(a,('Before' if not j else 'After 128, 8, 1, 2')+'   /   '+str(sum(B[1][x]for x in xs))+' hits')
    end(4,'Filled positions answer one against the fixed actor 1. The drawing preserves incidence. Lengths carry no metric meaning.')
    f=start(5,'Rollback restores the endpoints','A complete adaptive example starts at (2, 2). The bus reveals only the initial difference and the changes under P.')
    import csv
    _,bits,_,_,word=next(r for r in csv.reader(open('data/paths.csv'))if r[0]=='2')
    w=[int(i)if i!='P' else i for i in word.split()]
    y=[(2,2)]
    for k in w+w[::-1]:y.append(act(y[-1],k))
    a=plane([.1,.22,.838,.45])
    g=[[int(bool(k&(1<<j))) for j in range(8)]for u,v in y for k in [u,v,u^v]]
    a.imshow(np.array(g).reshape(-1,24).T,aspect='auto',cmap=mpl.colors.ListedColormap(['#e4edee',ink]))
    for j in [7.5,15.5]:a.axhline(j,color=white,lw=4)
    a.axvline(len(w),color='#ec9b37',lw=2)
    a.set_yticks([3.5,11.5,19.5],['Left','Right','XOR']);a.set_xticks(range(len(y)),['in']+list(map(str,w+w[::-1])),rotation=90,size=10)
    label(a,'Outbound record   '+bits+'     /     actor identifiers under each cut')
    end(5,'Low bit at top of each bank. The tap record can persist after the full reversal. The cost here excludes the record keeper.')
    f=start(6,'The same signal under four contracts','The six-turn word is fixed. Only the preparation and output kernel change. Priors are equal.')
    a=plane([.178,.244,.721,.418])
    v=np.array([1,1/5,1/225,1/1125])
    for i,x in enumerate(v):
        a.plot([.0005,x],[i,i],color=gray,lw=2);a.scatter([x],[i],s=150,color=[green,green,red,red][i])
        a.text(x*1.18,i,['1','1/5','1/225','1/1125'][i],va='center')
    a.set_xscale('log');a.set_xlim(.0005,2.5);a.set_ylim(3.5,-.5)
    a.set_yticks(range(4),['Position · ideal','Chart · ideal','Position · noisy','Chart · noisy'])
    a.grid(axis='x',color=gray);a.set_axisbelow(True);a.set_xlabel('Best total variation distance with two taps  /  logarithmic axis')
    label(a,'A fresh position on every tap would move all four values to zero')
    end(6,'All four original experiments have the same sharp separation deadline. A rank statement alone cannot predict the effect size.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
print('Six mathematical plates rendered')
