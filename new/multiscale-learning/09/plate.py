"""Offline atlas and print plate from the archived DXF execution."""
from pathlib import Path
import os,json,base64
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
get=lambda n:json.loads(Path(n+'.json').read_text())
geo=get('geometry');profile=get('travel');info=get('motion')
navy,teal,red,ochre,gray,paper='#173546','#007c70','#be482e','#af6b0c','#546675','#faf9f4'
plt.rcParams.update({'text.color':navy,'axes.labelcolor':gray,'xtick.color':gray,'ytick.color':gray,'font.size':10,'font.family':'DejaVu Sans','axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#cad2d6','pdf.fonttype':42})
fig,axes=plt.subplots(2,2,figsize=(13,9),facecolor=paper)
fig.subplots_adjust(left=.088,right=.957,top=.786,bottom=.132,hspace=.72,wspace=.34)
def title(a,t):
    a.set_facecolor(paper)
    a.set_title(t,loc='left',pad=13,fontweight='bold',fontsize=12.8)
    a.grid(axis='y',color='#e2e5e4');a.set_axisbelow(True)
fig.text(.065,.937,'OBELISK   /   MULTISCALE GEOMETRY AND LEARNING                                                IX    •    MECHANICAL TRANSPORT',size=11,color=teal,weight='bold')
fig.text(.065,.875,'A relationship survives the gap between inputs.',size=26,family='DejaVu Serif')
a,b,c,d=axes.flat
title(a,'01    Write, retain, compare')
v=np.array(profile['110'])
x=np.arange(361)/4
for theta,s in [(21,'E'),(51,'P'),(82,'F')]:
    a.axvline(theta,color='#91a6ab',ls=':',lw=1)
    a.text(theta,9.15,s,ha='center',weight='bold')
a.plot(x,v[:,0],color=teal,lw=3,label='N')
a.plot(x,v[:,1],color=red,lw=2,ls='--',label='R')
a.set(xlim=(0,90),ylim=(-1.1,10.6),xticks=range(0,91,15),xlabel='Travel through one sector (degrees)    ·    XYT = 110',ylabel='Displacement (mm)')
a.legend(loc='center right',ncol=1,frameon=False,bbox_to_anchor=(.50,.46))
title(b,'02    Most ambiguous retained view')
r=np.array(geo['small_views'])[:,0]
b.bar(range(9),r,color=[red]*3+[teal]*6,width=.64)
for i,v in enumerate(r):b.text(i,v+.19,str(v),ha='center')
b.set(xticks=range(9),ylim=(0,8.25),xlabel='Pair readings chosen optimally',ylabel='Largest fiber (labels)')
title(c,'03    Cost of reader protection')
c.step(range(9),np.array(geo['best'])[:,0],where='post',color=teal,lw=2.5)
c.scatter(range(9),np.array(geo['best'])[:,0],color=teal,zorder=5)
c.scatter(7,4,color=red,zorder=8,s=48);c.text(6.72,4.04,'VII simplex',ha='right',color=red)
c.text(7.67,3.37,'IX',color=teal,weight='bold')
c.set(xticks=range(9),yticks=range(5),xlim=(-.25,8.25),ylim=(-.15,4.65),xlabel='Raw readings',ylabel='Best minimum distance')
title(d,'04    A sharp registration limit')
u=np.linspace(0,3,400)
d.fill_between(u,2*u,8-2*u,where=u<=2,alpha=.14,color=teal)
d.plot(u,2*u,label='Same · upper bound',color=teal,lw=2.25)
d.plot(u,8-2*u,label='Different · lower bound',color=red,lw=2.25)
d.axhline(4,color=navy,lw=.9,ls='--');d.axvline(1.5,color=gray,lw=.9,ls=':')
d.text(1.42,.35,'design limit',ha='right',color=gray)
d.plot(2,4,'o',color=navy);d.text(2.04,5.45,'collision',weight='bold')
d.set(xlim=(0,3),ylim=(0,8.2),xlabel='Maximum error per registered marker (mm)',ylabel='Separation (mm)')
d.legend(loc='upper center',bbox_to_anchor=(.78,1.035),frameon=False,fontsize=9)
fig.text(.065,.045,'01    Exported guide contours, ideal unilateral contact         02–03    Exhaustive finite results         04    Deterministic bounds        •        No bench data',color=gray,size=10)
for ext in ['png','pdf']:fig.savefig('Plate.'+ext,dpi=175)
model=dict(profiles={k:np.round(p[0],4).tolist() for k,p in get('profiles').items()},travel=profile,reuse=get('reuse'),**geo)
page=Path('atlas.in').read_text().replace('MODEL_DATA',json.dumps(model,separators=(',',':')))
for key,img in [('PHOTO_IX','IX.png'),('FIG_IX','Plate.png')]:
    page=page.replace(key,base64.b64encode(Path(img).read_bytes()).decode())
Path('atlas.html').write_text(page)
