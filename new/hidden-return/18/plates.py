"""Deterministic vector, print, and web versions of the six plates."""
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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return18','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  18',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   06',ha='right',family=mono,color=dim,fontsize=11)
    f.text(.055,.838,title,fontsize=26,weight='bold')
    f.text(.056,.783,subtitle,fontsize=13,color=dim)
    return f

def footer(f,s):
    f.add_artist(plt.Line2D([.056,.944],[.099,.099],color=shade,transform=f.transFigure))
    f.text(.056,.046,s,fontsize=11,color=dim)
    return f

def field(f,x,title,width=.39,h=.43,y=.214):
    ax=f.add_axes([x,y,width,h])
    ax.set_title(title,loc='left',pad=18,size=14,color=ink,weight='bold')
    ax.grid(axis='y',lw=.8,color=shade)
    ax.tick_params(length=0,pad=6)
    return ax
def load(n):return json.loads(Path('data',n+'.json').read_text())
def arr(x):return np.vectorize(lambda v:float(F(v)))(x)
P=load('frontier')['programs']
sheets=load('combined')
def heat(a,M,x,y,lo,hi):
    a.grid(False)
    a.imshow(M,vmin=lo,vmax=hi,cmap=mpl.colors.LinearSegmentedColormap.from_list('x',[teal,'#eff1ed']),aspect='auto')
    a.set(xticks=range(len(x)),xticklabels=x,yticks=range(len(y)),yticklabels=y)
    for i,row in enumerate(M):
        for j,z in enumerate(row):
            a.text(j,i,str(z),va='center',ha='center',family=mono,color=ink if z>(hi+lo)/2 else 'white',weight='bold')
def first():
    f=plate(1,'Which writes can pass?','Each target tests an incidence and one tag coordinate on its own change. Every original must pass.')
    x=range(1,9)
    a=field(f,.079,'Incoming role  ↓     Original position  →',.355)
    M=load('bank')['matrix']
    heat(a,M,x,x,0,1)
    a.images[0].set_cmap(mpl.colors.ListedColormap(['#edf1ec',teal]))
    for t in a.texts:t.set_color('white' if t.get_text()=='1' else dim)
    a=field(f,.54,'Maximum verified roles')
    for d,c in [(6,plum),(4,teal),(2,rust)]:
        z=[v for k,q,v in load('bank')['capacity'] if k==d]
        a.plot(range(5),z,'o-',color=c,lw=2.4,label=f'd = {d}')
        a.text(4.15,z[-1],str(z[-1]),va='center',color=c)
    a.scatter([1],[10],s=175,edgecolor=teal,facecolor='none')
    a.set(xlabel='Tag tests per target  ·  0 uses occupancy',xticks=range(5),xlim=(-.1,4.6),ylim=(0,63))
    a.legend(frameon=False,loc='upper left')
    return footer(f,'Strict edges go to smaller roles. With one possible visit per pulse, coverage forces a permutation and cycles force the identity.')
def second():
    f=plate(2,'What does a seventh term buy?','All three programs deliver at most six ordinary bits. The shared source can combine two terms in one scan.')
    a=field(f,.083,'Rejected rows per chronological leaf',.35)
    x=np.arange(3)
    labels=['Separate','Six terms','Seven terms']
    z=[sorted([len(w) for l,w in p['terminals'].items() if len(w)>1 and not l.endswith('!')],reverse=True) for p in P]
    for i,v in enumerate(z):
        for j,k in enumerate(v):
            a.bar(i,k,.63,bottom=sum(v[:j]),color=[teal,plum][j],edgecolor=paper,zorder=3)
            a.text(i,sum(v[:j])+k/2,str(k),ha='center',va='center',color='white',weight='bold',zorder=4)
    a.set(xticks=x,xticklabels=labels,yticks=[0,5,10,15,20],ylim=(0,21))
    a=field(f,.535,'Matched overlap  ×  2704')
    v=[p['score'] for p in P]
    a.bar(x,v,.64,color=[dim,rust,teal],zorder=3)
    for i,k in enumerate(v):a.text(i,k+10,str(k),ha='center',weight='bold')
    a.set(xticks=x,xticklabels=labels,ylim=(0,500))
    return footer(f,'Uniform input, exact ordinary verdict and chronological record. Each of the 32 legitimate frames adds one to the numerator.')
def third():
    f=plate(3,'The price of a reversible stop','Read each cell as the least durable alphabet with 97 receiver points per payload. Failure age is public.')
    a=field(f,.078,'Total cap  ↓     Fresh scan cap  →',.354)
    M=np.array([x['size'] for x in sheets]).reshape(5,5)
    heat(a,M,range(5),range(6,11),39,65)
    a=field(f,.54,'What remains after export?')
    for h,c in [(6,rust),(7,dim),(8,plum),(9,teal)]:
        a.plot(range(5),M[h-6],'o-',lw=2,color=c,label=f'H = {h}')
    a.axhline(39,color=teal,lw=1,ls=':')
    a.legend(frameon=False,loc='upper right')
    a.set(xticks=range(5),yticks=[39,43,47,50,56,60,65],xlabel='Guaranteed reverse scans',ylim=(37,67))
    return footer(f,'The floor is 32 frame names, one algebraic rejection and six refusal ages. A refusal at the fifth scan can need four rereads.')
def fourth():
    f=plate(4,'When the receiver saving survives','One guaranteed reset scan, one payload value. Common apparatus factors are held fixed within each row.')
    a=field(f,.237,'Product of installed address capacities',.675,h=.48,y=.193)
    a.grid(False)
    labels=['Shared latch','Dedicated bit','Serial, no side','Serial, one side']
    for i,(u,v) in enumerate([(2,2),(2,4),(4,10),(4,8)]):
        for j,z in enumerate([u*100*50,v*97*50]):
            y=i+(j-.5)*.34
            a.barh(y,z,.29,color=[dim,teal if i==0 else rust][j])
            a.text(z+510,y,f'{z:,}',va='center',family=mono,size=11)
    a.set(yticks=range(4),yticklabels=labels,xlim=(0,58000),ylim=(3.52,-.5),xticks=[0,10000,20000,30000,40000,50000])
    return footer(f,'Top bar in each pair is separate. Bottom is joined. Serial prices exclude any incremental side store and use a universal term socket.')
def fifth():
    f=plate(5,'The identical receipt','All eight positions can pass at each attempt. The identity of the source across attempts needs its own premise.')
    a=field(f,.093,'Source at each call',.342)
    x=np.arange(1,7)
    a.plot(x,[1023]*6,'o-',lw=3,ms=9,color=teal,label='Legitimate 1023')
    a.plot(x,[0]*5+[1023],'o--',lw=2,ms=6,color=rust,label='Switched')
    a.legend(frameon=False,loc='center left')
    a.set(xticks=x,yticks=[0,1023],ylim=(-120,1143),xlabel='Forward scan')
    a=field(f,.52,'Both runs give  0 0 0 0 0 1',.40)
    words=P[2]['path']
    counts=[sum(w.startswith('000001'[:t]) for w in words.values()) for t in range(7)]
    a.plot(range(7),counts,'o-',color=plum,lw=2.5)
    for t,z in enumerate(counts):a.text(t,z+3,str(z),ha='center',weight='bold')
    a.set(xticks=range(7),ylim=(-2,61),xlabel='Prefix length',ylabel='Compatible fixed banks')
    return footer(f,'The final singleton identifies a valid fixed explanation. Later reads of the present table still cannot certify the actual first bank.')
def sixth():
    f=plate(6,'What remains invisible?','Left, distinct route choices behind one unchanged array. Right, an inaccessible witness of the first local term.')
    a=field(f,.097,'Largest routing fiber',.335)
    rows=load('routes')
    seq=rows['rows']['656']['peak']
    a.plot(range(9),np.log2(seq),'o-',color=teal,lw=2)
    a.plot(range(9),np.arange(9)*np.log2(10),ls='--',color=dim)
    a.annotate('1,088,640 histories',xy=(8,np.log2(seq[-1])),xytext=(5.75,5.5),ha='center',color=teal,
               arrowprops=dict(arrowstyle='->',color=teal))
    a.text(3.8,24,'All offers',color=dim)
    a.set(xlabel='Number of visits offered',ylabel='Log₂ count',xticks=range(9),ylim=(-1,28))
    a=field(f,.56,'Matched overlap  ×  2704',.371)
    a.plot([q['p']/q['q'] for q in rows['leak']],[q['numerator']/q['q'] for q in rows['leak']],color=rust,lw=2)
    a.scatter([0,1],[232,432],color=rust,zorder=3)
    a.text(.05,222,'Permanent bit',color=rust)
    a.text(.95,440,'No trace',color=rust,ha='right')
    a.set(xlabel='Overlap of the two witness states',yticks=[232,282,332,382,432],ylim=(207,460))
    return footer(f,'The left budget allows access to held pulses and nine positions. The right score uses the uniform ordinary population after six or fewer answers.')

if __name__=='__main__':
    with PdfPages(out/'Atlas-18.pdf',metadata={'CreationDate':None,'Title':'Who paid for the bit? • Hidden return 18'}) as pdf:
        for i,fn in enumerate((first,second,third,fourth,fifth,sixth),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
