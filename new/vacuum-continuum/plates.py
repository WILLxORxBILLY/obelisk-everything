"""Rebuild both vector plates deterministically."""
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from pathlib import Path
import sys
target=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
target.mkdir(parents=True,exist_ok=True)
navy,green,rust,slate='#133643','#087766','#bf4c22','#567385'
mpl.rcParams.update({'svg.hashsalt':'Obelisk-N3','font.size':11,'font.family':'DejaVu Sans',
    'text.color':navy,'axes.labelcolor':navy,'axes.edgecolor':'#94a9ab',
    'xtick.color':slate,'ytick.color':slate,'legend.frameon':False,'legend.fontsize':10,
    'axes.spines.right':False,'axes.spines.top':False,'lines.linewidth':2.1})
def setup(i,title,subtitle):
    fig,ax=plt.subplots(1,2,figsize=(12.8,5.7))
    fig.subplots_adjust(left=.078,right=.974,bottom=.225,top=.69,wspace=.28)
    fig.text(.047,.935,'OBELISK     /     N3        •        PLATE  0'+str(i),color=green,size=10,weight='bold')
    fig.text(.047,.844,title,family='DejaVu Serif',fontsize=23)
    fig.text(.047,.783,subtitle,color=slate)
    for a in ax:
        a.grid(axis='y',lw=.65,color='#dbe4e2')
        a.set_axisbelow(True)
        a.tick_params(length=3)
    return fig,*ax
def save(fig,name,foot):
    fig.text(.049,.048,foot,color=slate,size=10)
    fig.savefig(target/(name+'.svg'),metadata={'Date':None},facecolor='#fffef9')
    f=target/(name+'.svg')
    f.write_text('\n'.join(line.rstrip() for line in f.read_text().splitlines())+'\n')
    plt.close(fig)
fig,a,b=setup(1,'A missing pair can erase the central curvature',
 'One crossing omitted at the middle node of a 16-bin mirror scan. The density error is small even where its second derivative changes by two.')
x=np.linspace(.28,.72,1001)
n=16
d=abs(n*(x-.5))
box=lambda t:np.maximum(t,0.)**3
# B3 represented by its two polynomial pieces
def cubic(t):
    t=abs(t)
    return np.where(t<1,(4-6*t*t+3*t**3)/6,box(2-t)/6)
y=x*(1-x)
m=np.arange(4,13)
v=m*(n-m)-(m==8)
a.step(m/n,v/n**2,where='mid',label='Recorded count / n²',color=slate,lw=1.5)
a.plot(x,y-1/(3*n**2),color=green,label='Intact average')
a.plot(x,y-(1/3+cubic(d))/n**2,color=rust,label='One miss')
a.set(xlabel='Cut position  x',ylabel='Density',xlim=(.28,.72),ylim=(.177,.255))
a.legend(loc='lower center')
b.axhline(-2,color=green,label='Intact')
for r,c in [(1,rust),(3,navy)]:
    # The two derivative differences leave a convolution of a box and the hold.
    def tri(u):
        return np.minimum(1,np.maximum(0,(r+1)/2-abs(u)))/r
    b.plot(x,-2+(2*tri(d)-tri(d-r)-tri(d+r))/r**2,color=c,label=str(r)+'-bin aperture')
b.set(xlabel='Cut position  x',ylabel='Second derivative',xlim=(.28,.72),ylim=(-3.2,.18))
b.legend(loc='upper right')
save(fig,'defect','Nearest-node hold followed by three centered averages. The single error occupies one node at every resolution. Wider boxes reduce its effect.')
fig,a,b=setup(2,'The same crossing log permits different energy readings',
 'Left, the normalized current is a difference of generator rates. Right, the entropy slope depends on the state and its support.')
x=np.linspace(0,1,500)
q=x*(1-x)
a.plot(x,q,color=navy,label='Flat  ·  g = 1')
a.plot(x,q*(1+2*x)/4,color=green,label='Cone  ·  g = 1')
a.axhline(0,color=rust,label='Exchange off')
a.axvline(.5,color=slate,lw=.9,ls=':')
a.set(xlabel='Cut position  x',ylabel='Normalized current',xlim=(0,1),ylim=(-.02,.29))
a.legend(loc='lower center',ncol=3,bbox_to_anchor=(.5,.96),fontsize=9)
t=np.geomspace(1e-7,.1,500)
def H(p):return -p*np.log(p)-(1-p)*np.log1p(-p)
for beta,col,name in [(0,navy,'Flat'),(2*np.pi,green,'BW odds')]:
    p=1/(1+np.exp(beta))
    b.semilogx(t,(H(p+t)-H(p))/t,color=col,label=name)
b.semilogx(t,H(t)/t,color=rust,label='Pure + leakage')
b.set(xlabel='Excited weight increment  t',ylabel='Entropy difference / t  (nats)',xlim=(1e-7,.1),ylim=(-1,19))
b.legend(loc='upper right')
save(fig,'calibration','The ring-weighted and flat hosts share the mirror involution. The two-level gap is one. A pure cut has no fixed-support direction opening a new level.')
