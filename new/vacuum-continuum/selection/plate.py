"""Data, publication plate and offline atlas. No network, no time-dependent build metadata."""
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import json,sys
from pathlib import Path
out=Path(sys.argv[1])
out.mkdir(exist_ok=True,parents=True)
raw=json.loads(Path('data/counts.json').read_text())
data=[dict(m=r['m'],Z=str(r['Z']),a=r['marked']/r['Z'],sector=[x/r['Z'] for x in r['sectors']]) for r in raw]
def distance(n,alpha):
    N=n+1
    E=np.tile(2*np.sin(np.pi*(2*np.arange(n//2)+1)/(2*N)),2)
    L=1/np.sin(np.pi/(2*N))
    mistakes=np.array([0.])
    for v in E:mistakes=np.r_[mistakes,mistakes+v]
    return [1-1/np.sum((1-mistakes/L)**(2*round(x*n*n))) for x in alpha]
def limit(x):
    return 1-np.exp(-2*np.log1p(np.exp(-np.pi**2*x*(2*np.arange(300)+1))).sum())
X=np.linspace(.01,.65,170)
curves={n:[[j/n**2,d] for j,d in enumerate(distance(n,np.arange(int(.65*n*n)+1)/(n*n)))] for n in [4,8,12,16]}
# Independent formula for the actual rank-eight count totals.
for r in data:
    assert abs(curves[8][r['m']][1]-(1-(1/np.sin(np.pi/18))**(2*r['m'])/int(r['Z'])))<1e-13
mpl.rcParams.update({'svg.hashsalt':'charged-8','font.family':'DejaVu Sans','font.size':10,
                     'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
                     'axes.edgecolor':'#b5c8ce','ytick.major.size':0,'axes.axisbelow':True,
                     'axes.labelcolor':'#354a5e','text.color':'#142e40','xtick.color':'#354a5e','ytick.color':'#354a5e'})
ink,teal,red,purple='#1e3e57','#00796f','#c44c29','#7058ab'
fig,(a,b)=plt.subplots(1,2,figsize=(12,5.1))
fig.subplots_adjust(left=.067,right=.98,wspace=.22,bottom=.21,top=.74)
fig.text(.033,.91,'What deep closed words select',size=21,weight='bold')
fig.text(.033,.84,'All 256 profiles enter the eight-site census.  The limiting half-filled sector and the full vacuum have different convergence tests.',size=10.5,color='#415f71')
for ax,title in [(a,'A    Share of closed words by sector'),(b,'B    Distance to the full sea')]:
    ax.set_title(title,loc='left',size=12,weight='bold',pad=12)
    ax.grid(axis='y',color='#deeaed')
for j,(idx,c) in enumerate(zip([0,4,8],[ink,red,teal])):
    a.bar(np.arange(9)+.24*(j-1),data[idx]['sector'],.224,color=c,label='m = '+str(data[idx]['m']))
a.set_xticks(range(9));a.set_xlabel('Occupied addresses');a.set_ylim(0,.84)
a.legend(frameon=False,loc='upper left')
for n,c in zip([4,8,16],[red,teal,purple]):
    x,y=np.array(curves[n]).T
    b.plot(x,y,'o-',color=c,ms=3.4 if n<16 else 2,lw=1,label=f'n = {n}')
b.plot(X,[limit(x) for x in X],color=ink,lw=2,ls='--',label='Limit')
b.legend(frameon=False,loc='upper right')
b.set_xlim(0,.65);b.set_ylim(-.02,1.03)
b.set_xlabel('Half-word length  m / n²')
fig.text(.033,.034,'A    Exact integer counts from evaluated F18 turns, n = 8.',size=10)
fig.text(.535,.034,'B    Spectral enumeration and the infinite product in (5).',size=10)
fig.savefig(out/'sea.svg',metadata={'Date':None})
if len(sys.argv)>2:fig.savefig(sys.argv[2],dpi=110)
p=out/'sea.svg'
p.write_text('\n'.join(line.rstrip() for line in p.read_text().splitlines())+'\n')
(out/'atlas.html').write_text(Path('atlas.in').read_text().replace('COUNTDATA',json.dumps(data)).replace('CURVES',json.dumps(curves)))
