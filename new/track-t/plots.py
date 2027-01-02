"""Render the print plate and bake the offline atlas."""
from pathlib import Path
import json,math
import numpy as np
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.ticker import MaxNLocator,LogLocator
p=Path(__file__).resolve().parent
data=json.loads((p/'data.json').read_text())
g=json.loads((p/'gain.json').read_text())
d=data['taper']
ink='#172c40'; green='#00786e'; red='#c5512e'; muted='#4f6576'; blue='#385fa0'
plt.rcParams.update({'font.size':10,'text.color':ink,'axes.labelcolor':muted,
 'axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#b4c3ce',
 'xtick.color':muted,'ytick.color':muted,'pdf.fonttype':42,'axes.axisbelow':True,
 'axes.titleweight':'bold','legend.frameon':False,'lines.linewidth':2})
fig,axes=plt.subplots(2,2,figsize=(12,8.8))
fig.subplots_adjust(left=.087,right=.96,top=.817,bottom=.115,wspace=.29,hspace=.64)
fig.text(.054,.945,'TRACK  T     /     GEOMETRY  &  TRANSPORT                                      CONE 3D     •     g = 0',color=green,weight='bold')
fig.text(.054,.893,'What survives a pooled measurement?',fontsize=24,weight='bold')
for ax,name in zip(axes.flat,('A    Cumulative rank  ·  four rings','B    Shared rate  ·  affine taper',
                             'C    Two normalized modes  ·  infinite window','D    Full-state inverse  ·  standard grid')):
    ax.set_title(name,loc='left',pad=12);ax.grid(axis='y',alpha=.25)
a,b,c,e=axes.flat
a.plot(data['ranks']['4'],color=green,marker='o',label='Standard grid')
a.plot([4,7,10,13,16,19,19],color=red,ls='--',marker='s',mfc='white',label='Certified blind example')
a.set(yticks=[4,7,10,13,16,19,20],xlabel='Highest derivative order',ylabel='Independent scalar rows',ylim=(3,21))
a.legend(loc='upper left',fontsize=9)
x,y,z=np.array(d['curve']).T
for t,col,lab in [(y,green,'Exterior'),(z,red,'Interior')]:b.plot(x,t,color=col,label=lab)
b.axvline(d['eps'],lw=1,ls=':',color=muted)
b.scatter(d['eps'],d['rate'],color=ink,zorder=3)
b.text(.53,.07,'Sensor angle %.1f°'%math.degrees(math.acos(d['cos'])),transform=b.transAxes,fontsize=10,weight='bold')
b.legend(fontsize=9,loc='upper left');b.set(xlabel='Taper ε',ylabel='Decay rate  −λ')
for angle,col in [(0,red),(3,blue),(30,green)]:
    s=np.linspace(0,1,600)
    rho=np.cos(np.deg2rad(angle))*np.sqrt(1-s*s)
    c.semilogy(s,1/np.sqrt(np.maximum(1-rho,1e-10)),color=col,label=f'{angle}°')
c.set(xlim=(0,1),ylim=(.9,100),xlabel='Relative rate gap  |a − b| / (a + b)',ylabel='Worst noise gain')
c.legend(title='Sensor angle',loc='upper right',fontsize=9)
for j,col,T in [(0,red,1),(1,green,5)]:
    e.semilogy(list(map(int,g)),np.array(list(g.values()))[:,j],marker='o',color=col,label=f'T = {T}')
e.legend(loc='upper left');e.yaxis.set_major_locator(LogLocator(numticks=6));e.set(xlabel='Number of rings  n',ylabel='1 / least singular value')
fig.text(.054,.034,'A   Exact over ℚ and isolated real roots.     B   Numerical branches at the v6 crossing.     C   Analytic.     D   65 / 90 digit Gram calculations, generator time.',color=muted,fontsize=9)
for fmt in ['pdf','png']:
    fig.savefig(p/('plate.'+fmt),dpi=185,metadata={'Creator':'Track T','CreationDate':None} if fmt=='pdf' else None)
if (p/'template.html').exists():
    (p/'atlas.html').write_text((p/'template.html').read_text().replace('/*DATA*/',json.dumps(dict(**data,gain=g))))
