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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return13','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  13',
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
load=lambda k:json.loads(Path('data',k+'.json').read_text())

def contact():
    f=plate(1,'Which part of the history can be seen?',
        'A probe gives its entry sign. The required undo returns the same specimen to its starting point.')
    ax=field(f,.06,'One contact with entry profile + + +',.42)
    ax.axis('off')
    ax.set(xlim=(-.7,2.7),ylim=(-.5,2.6))
    for i,t in enumerate(['Entry','Inside','Restored']):ax.text(i,2.24,t,ha='center',color=dim)
    for j,(name,values) in enumerate([('Hold',['+++']*3),('Turn',['+++','−+−','+++'])]):
        y=1.55-j
        ax.text(-.65,y,name,va='center',weight='bold')
        for i,v in enumerate(values):
            ax.text(i+.09,y,v,ha='center',va='center',family=mono,size=17,color=paper,
                    bbox=dict(boxstyle='round,pad=.48',fc=rust if v!='+++' else teal,lw=0))
            if i<2:ax.text(i+.59,y,'→',ha='center',va='center',size=21,color=dim)
    ax.text(1,-.25,'A tap inside separates the actions.',ha='center')
    ax=field(f,.56,'Which observations distinguish parity?',.37)
    for i,(v,title) in enumerate([(0,'First answer'),(0,'Legal pair'),(1,'Extended triple')]):
        ax.barh(i,v,height=.38,color=[plum,plum,teal][i])
        ax.text(0,i-.26,title,weight='bold')
        ax.text(v+.028,i,str(v),va='center',color=rust,weight='bold')
    ax.set(yticks=[],xticks=[0,.5,1],xlim=(0,1.12),ylim=(2.55,-.65),xlabel='Total variation at zero read error')
    return footer(f,'The tap compares hold with turn. The third answer compares two preparations with opposite products of A, C and B.')

def token():
    f=plate(2,'A return of the profile can miss the point',
        'Seven hidden phases. The recorder writes a token before the choice of two or four waits.')
    ax=field(f,.075,'Two waits per arrow',.35,h=.45,y=.19)
    ax.axis('off');ax.set_aspect('equal')
    tags=next(z['tags'] for z in load('service')['tags'] if z['h']==7 and z['L']==2)
    col=[teal,plum,rust,ink]
    t=2*np.pi*np.arange(8)/7
    x,y=np.sin(t),np.cos(t)
    for i in range(7):
        ax.annotate('',(x[i+1],y[i+1]),(x[i],y[i]),arrowprops=dict(arrowstyle='->',shrinkA=17,shrinkB=17,color=dim,lw=1.6))
        u=2*i%7
        ax.scatter(x[i],y[i],s=790,c=col[tags[u]],zorder=5)
        ax.text(x[i],y[i],str(u),color=paper,weight='bold',ha='center',va='center',zorder=6)
    ax.set(xlim=(-1.24,1.24),ylim=(-1.22,1.22))
    ax.text(0,.08,'Number = phase',ha='center')
    ax.text(0,-.14,'Color = token',ha='center')
    ax=field(f,.53,'Minimum number of token values')
    z=[7//(j+1) for j in range(1,7)]
    for j,v in enumerate(z,1):
        a=(7+v-1)//v
        ax.bar(j,a,color=teal if j!=2 else rust,width=.7)
        ax.text(j,a+.15,str(a),ha='center')
    ax.set(xlabel='Largest allowed delay in pairs of waits',ylim=(0,8),yticks=[0,2,4,6])
    return footer(f,'With two possible delays, each color covers at most two starts. Four colors also recover the start from the final phase.')

def loss():
    f=plate(3,'Two answers leave parity hidden',
         'Independent errors weaken the third answer. Retaining a clean first sign changes the prediction problem.')
    ax=field(f,.073,'Probability of correct identification')
    z=load('service')['noise']
    v=lambda k:np.array([float(F(j[k])) for j in z])
    ax.plot(v('error'),v('accuracy'),'-o',lw=2.4,c=teal,label='Three noisy signs')
    ax.axhline(.5,c=plum,lw=2,label='One or two')
    ax.set(xlim=(-.01,.51),ylim=(.46,1.03),xlabel='Independent error per read')
    ax.legend(frameon=False)
    ax=field(f,.54,'Squared packet loss at zero guess')
    for i,(k,c) in enumerate([('Positive',teal),('Negative',rust)]):
        a=36 if not i else 0
        x=[-.17+i*.34,.83+i*.34]
        ax.bar(x,[36,a],width=.31,label=k+' parity',color=c)
        for s,vv in zip(x,[36,a]):ax.text(s,vv+1,str(vv),ha='center')
    ax.set(xticks=[0,1],xticklabels=['All three','C and B given A = +'],ylim=(0,50),yticks=[0,12,24,36])
    ax.legend(loc='upper center',ncol=2,frameon=False,fontsize=10)
    return footer(f,'The right panel scores clean signs with a fixed prediction. The third moment changes while all even moments agree.')

def region():
    f=plate(4,'How adjacent defects reduce the repeat rate',
        'Each line is sharp. Every point between the line and the horizontal axis is feasible at that denominator.')
    for j,pair in enumerate([[5,6],[7,8]]):
        ax=field(f,.075+.47*j,'Denominators '+str(pair[0])+' and '+str(pair[1]))
        for p,c in zip(reversed(pair),[plum,teal]):
            rows=[k for k in load('region') if k['p']==p]
            y=[float(p*p*F(k['limit'])/2) for k in (rows[0],rows[3])]
            ax.fill_between([0,1],y,color=c,alpha=.12)
            ax.plot([0,1],y,color=c,lw=2.7,label=f'p = {p}')
            ax.scatter([float(p*p*F(k['h'])) for k in rows],[float(p*p*F(k['v'])/2) for k in rows],s=35,color=c,zorder=5)
        ax.set(xlim=(-.04,1.04),ylim=(-.3,max(p**2*float(F(rows[0]['limit']))/2+3,[4.6,9.7][j])),xlabel='Adjacent frequency  ×  p²',ylabel='Excess A repeats  ×  p²')
        ax.legend(frameon=False)
    return footer(f,'At p = 5 the upper line ends at zero. For odd p the minimum order jumps from p on the left edge to 2p everywhere else.')

def rank():
    f=plate(5,'The public tail can have rank one',
        'The hidden C trajectory needs nine independent shifts in this five-step example. The discrepancy grows with p.')
    ax=field(f,.079,'One period, one repetition',.35)
    ax.grid(False)
    x=np.array([[((i+j)%9)%2 for i in range(9)] for j in range(9)])
    ax.imshow(x,cmap=mpl.colors.ListedColormap([teal,'#e0d7ea']))
    ax.set(xticks=range(9),yticks=range(9),xlabel='Phase',ylabel='Shift')
    ax=field(f,.53,'Minimum dimension over completions')
    x=list(range(5,18,2))
    ax.plot(x,x,'o-',lw=2.6,c=teal,label='C trajectory')
    ax.plot(x,[1]*len(x),'o-',lw=2.6,c=rust,label='Public AC array')
    ax.legend(frameon=False);ax.set(xticks=x,yticks=[1,5,9,13,17],ylim=(0,19),xlabel='Forced odd length p')
    return footer(f,'Filtering C by adding the previous sign leaves a single pulse. Its p cyclic shifts are linearly independent.')

def twins():
    f=plate(6,'A short window can hide a later split',
        'These two closed walks have identical counts of every seven-sign block, including those across the join.')
    ax=field(f,.065,'Two marked positions per cycle',.855,h=.09,y=.55)
    z=load('support')['examples'][3]
    ax.grid(False)
    for i,k in enumerate('uv'):
        for j,s in enumerate(z[k]):ax.scatter(j,i,c=teal if s=='+' else rust,marker='s',s=185)
    ax.set(xticks=range(0,len(z['u']),2),yticks=[0,1],yticklabels=['U','V'],ylim=(1.65,-.65),xlim=(-.65,len(z['u'])-.35))
    ax=field(f,.065,'Absolute difference in product means',.855,h=.15,y=.20)
    v=[float(abs(F(i)-F(j))) for i,j in zip(z['x'],z['y'])]
    ax.bar(range(len(v)),v,color=[rust if i==8 else teal for i in range(len(v))])
    ax.set(xticks=range(0,len(v),2),xlim=(-.65,len(v)-.35),yticks=[0,4/len(v)],yticklabels=['0','4/34'],xlabel='Delay')
    return footer(f,'Here A equals C. The first split occurs at delay eight. The walks test a graph of allowed words before imposing the constant tail.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-13.pdf',metadata={'CreationDate':None,'Title':'What actually came back? • Hidden return 13'}) as pdf:
        for i,fn in enumerate((contact,token,loss,region,rank,twins),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
