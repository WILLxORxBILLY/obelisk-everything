"""Rebuild the four atlas plates. Python 3.12, NumPy, Matplotlib."""
from pathlib import Path
import os
os.environ.setdefault('SOURCE_DATE_EPOCH','1798416000')
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
from matplotlib.backends.backend_pdf import PdfPages
from matplotlib.patches import Circle
from math import sqrt

out=Path(__file__).resolve().parent
print('numpy',np.__version__,'matplotlib',matplotlib.__version__)
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'mathtext.fontset':'dejavusans',
                     'pdf.fonttype':42,'axes.spines.top':False,'axes.spines.right':False})
ink='#112942'; muted='#435e70'; teal='#007a72'; gold='#b15d0c'; red='#b03150'; gray='#dae4e6'
bg='#f8f8f4'; purple='#61429a'
cm=LinearSegmentedColormap.from_list('bits',['#182748','#275482','#007e80','#79c4ab','#ffe6a3'])
pdf=PdfPages(out/'Obelisk-atlas.pdf',metadata={'Title':'Where one bit lives  /  Obelisk entropy atlas'})
def page(n,title,sub):
    f=plt.figure(figsize=(12,8.4),facecolor=bg)
    f.text(.054,.947,'OBELISK     /     ENTROPY AND GEOMETRY',fontsize=10,weight='bold',color=teal)
    f.text(.945,.947,'ATLAS     %02d   /   04'%n,fontsize=10,ha='right',color=muted)
    f.text(.052,.882,title,size=24,weight='bold',color=ink)
    f.text(.054,.843,sub,size=11,color=muted)
    return f
def box(f,x,y,w,h,title,hide=False):
    ax=f.add_axes([x,y,w,h],facecolor=bg)
    ax.set_title(title,loc='left',fontweight='bold',color=ink,pad=10,fontsize=12)
    if hide: ax.axis('off')
    else:
        ax.tick_params(colors=muted,labelsize=9)
        ax.spines[['bottom','left']].set_color('#a5b8bc')
        ax.grid(alpha=.5,color=gray,lw=.8)
        ax.set_axisbelow(True)
    return ax
def end(f,n,s):
    f.text(.054,.04,s,fontsize=10,color=muted)
    pdf.savefig(f,dpi=190)
    f.savefig(out/('plate%d.png'%n),dpi=145)
    plt.close(f)
def g(x):
    p=np.clip((1-np.abs(x))/2,0,1)
    return -p*np.log2(np.maximum(p,1e-80))-(1-p)*np.log2(np.maximum(1-p,1e-80))
def note(ax,xy,text,at,col=ink):
    ax.annotate(text,xy,at,color=col,fontsize=10,ha='center',va='center',
                arrowprops={'arrowstyle':'-','color':col,'lw':.9})
def ell(ax,r,d,col,lw=1,alpha=1,ls='-'):
    t=np.linspace(0,2*np.pi,301)
    ax.plot(r*np.cos(t),d+.26*r*np.sin(t),color=col,lw=lw,alpha=alpha,ls=ls)
def charts(ax,ball=False):
    ax.set_aspect('equal')
    ax.set(xlim=(-1.49,1.49),ylim=(1.55,-.52))
    for d in np.linspace(1,0,13):
        rr=np.sqrt(1-d*d) if ball else np.ones_like(d)
        ell(ax,rr,d,muted,.75,.38)
        if not ball: ell(ax,d,d,teal,.85,.6)
    for a in np.linspace(0,2*np.pi,19)[:-1]:
        d=np.sin(np.linspace(0,np.pi/2,200))
        rr=np.sqrt(1-d*d) if ball else np.ones_like(d)
        ax.plot(rr*np.cos(a),d+.26*rr*np.sin(a),color=muted,alpha=.23,lw=.8)
        if not ball: ax.plot(d*np.cos(a),d+.26*d*np.sin(a),color=teal,alpha=.44,lw=.9)
    ell(ax,1,0,red,1.8,ls='--')
    ax.plot([0,0],[0,1],color=teal,lw=2,ls='-' if ball else ':')
    ax.scatter([0],[0],facecolor=bg,s=50,edgecolor=ink,zorder=5)
    note(ax,(0,0),'A',(0,-.4))
    note(ax,(.85,-.14),'equator' if ball else 'upper rim',(.94,-.4),red)
    if ball:
        ax.scatter([0],[1],color=gold,zorder=5)
        note(ax,(0,1),'pole',(.43,1.28),gold)
        note(ax,(0,.55),'axis',(-1.1,1.17),teal)
    else:
        ell(ax,1,1,gold,2)
        note(ax,(.3,1.25),'bottom cleavage',(.3,1.48),gold)
        note(ax,(-.5,.5),'cone',(-1.26,.75),teal)
        note(ax,(1,.48),'wall',(1.25,.31))
f=page(1,'Unfurling the exterior cell','Corresponding meridians keep depth d = 1 − h. The sphere keeps length r and replaces cylindrical radius by √(r² − d²).')
charts(box(f,.055,.45,.42,.319,'01   Original cylinder and conical interface',True))
charts(box(f,.538,.45,.42,.319,'02   Bloch reading, single sign of the axis',True),True)
ax=box(f,.08,.148,.36,.25,'03   Setpoints in the original meridian')
ax.set(xlim=(0,1.05),ylim=(0,1.09),xlabel='original radius  r',ylabel='height  h')
x=np.linspace(0,1,401)
ax.fill_between(x,1-x,1,color='#d6ebe3')
ax.plot(x,1-x,color=teal); ax.plot([0,1],[1,1],'--',color=red)
ax.plot([.28,.77,.77],[.72,.72,.23],'o-',color=gold)
ax.text(.80,.735,'P');ax.text(.12,.58,'(d, h)');ax.text(.52,.12,'(r, 1−r)')
ax.text(.48,.78,'r − d',color=gold); ax.text(.8,.47,'r − d',color=gold)
ax=box(f,.555,.148,.37,.25,'04   Height density under two uniform measures')
ax.plot(x,x*0+1,color=gold,lw=2,label='wall area')
ax.plot(x,1.5*(2*x-x*x),color=teal,lw=2,label='half-ball volume')
ax.set(xlim=(0,1),ylim=(0,1.66),ylabel='density',xlabel='height  h')
ax.legend(frameon=False,loc='lower right')
end(f,1,'Dashed boundaries have d = 0 and belong to the closure. The bottom circumference maps to one pole per sign. Both densities integrate to one.')
f=page(2,'Which entropy is maximal here?','The three maps use the same original meridian. A point on the top edge represents a whole circle when r > 0.')
r,h=np.meshgrid(np.linspace(0,1,420),np.linspace(0,1,420));d=1-h
for i,(s,z) in enumerate([('State  S = g(r)',g(r)),('Comparison  H = g(d)',g(d)),('Axial gain  H − S',g(d)-g(r))]):
    ax=box(f,.075+.31*i,.495,.235,.294,s)
    ax.grid(False)
    im=ax.pcolormesh(r,h,np.ma.masked_where(r<d-1e-8,z),shading='auto',vmin=0,vmax=1,cmap=cm,rasterized=True)
    ax.plot([0,1],[1,0],color=teal);ax.plot([0,1],[1,1],color=ink,ls='--')
    ax.set(xlabel='r',ylabel='h',xticks=[0,.5,1],yticks=[0,.5,1])
    if i==1: ax.plot([0,1],[1,1],color=red,lw=3)
    else: ax.scatter([0 if i==0 else 1],[1],s=75,color=red,edgecolor=bg,clip_on=False,zorder=5)
    ax.text(.04,.14,['A only','full disk','rim only'][i],weight='bold',color=red)
f.colorbar(im,cax=f.add_axes([.946,.495,.01,.294])).ax.set_title('bits',fontsize=10)
ax=box(f,.054,.084,.41,.286,'Balanced disk  d = 0',True);ax.set_aspect('equal')
ax.set(xlim=(-1.42,2.34),ylim=(-1.14,1.12))
for radius,color,tt,at in [(1,red,'hidden bit',(.0,-.17)),(1/sqrt(2),purple,'equilibrium',(.0,.1)),(sqrt(3)/4,gold,'critical circle',(.0,.28))]:
    ax.add_patch(Circle((0,0),radius,facecolor=bg,edgecolor=color,lw=2))
ax.scatter([0],[0],color=ink,zorder=8)
for pt,label,at,col in [((.68,-.73),'1   hidden',(1.7,-.88),red),((.62,-.34),'1/√2   equilibrium',(1.64,-.29),purple),
                       ((.4,.16),'√3/4   cap',(1.58,.25),gold),((0,0),'0   recovered',(1.61,.87),ink)]:
    note(ax,pt,label,at,col)
ax=box(f,.545,.145,.37,.227,'One-bit readings along a disk radius')
ax.plot(x,g(x),color=ink,lw=2,label='state')
ax.fill_between(x,x*x,g(np.sqrt(1-x*x)),color='#9bdaca',label='conditional range')
ax.plot(x,g(np.sqrt(1-x*x)),color=teal,lw=1.8);ax.plot(x,x*x,color=teal,lw=1)
ax.axvline(1/sqrt(2),ls=':',color=purple);ax.scatter([1/sqrt(2)],[g(1/sqrt(2))],color=purple,zorder=5)
ax.set(xlim=(0,1),ylim=(0,1.04),xlabel='r',ylabel='bits');ax.legend(frameon=False,fontsize=9,loc='center left')
end(f,2,'The equilibrium point uses constant absolute bias and maximizes the sum. The critical circle is set by the cap for a unit-rim incident expression.')
f=page(3,'Where a counted crossing can occur','Symmetric normalization  k = 4/√3. These plots use scalar coordinates and do not identify the two azimuths.')
t=np.linspace(0,1,1001);u=3*t*t/64
ax=box(f,.078,.49,.367,.276,'First crossing in the original meridian')
ax.fill_between(x,1-x,1,color='#deefe9')
ax.plot(x,1-x,color=teal,lw=1.5,label='cone')
ax.plot(x,1-x*np.sqrt(1-3*x*x/64),color=gold,lw=2.5,label='first crossing')
xe=np.linspace(1/sqrt(2),1,301);ax.plot(xe,1-np.sqrt(np.maximum(0,2*xe**2-1)),ls='--',color=purple,label='equal variances')
ax.set(xlabel='r',ylabel='h',xlim=(0,1),ylim=(0,1.04));ax.legend(frameon=False,fontsize=9,loc='lower left')
ax=box(f,.558,.49,.368,.276,'Magnified distance from the cone')
ax.plot(x,x*(1-np.sqrt(1-3*x*x/64)),color=gold,lw=2)
ax.set(xlabel='r',ylabel='r − d',xlim=(0,1),ylim=(0,.026))
ax.scatter([np.sqrt(16/21)],[np.sqrt(16/21)-6/7],color=ink,zorder=6)
note(ax,(np.sqrt(16/21),np.sqrt(16/21)-6/7),'294 contexts',(.57,.021))
ax=box(f,.078,.14,.367,.237,'Fair pivotal realization along the shell')
ax.plot(t,u,color=teal,lw=2,label='free mass')
p=(1-u-np.sqrt(t-u))/2
ax.plot(t,p,color=gold,lw=2,label='forced-one mass')
ax.fill_between(t,p,0,where=p<0,color=red,alpha=.5);ax.axhline(0,color=ink,lw=.8)
ax.axvline(.9587675262,color=red,ls='--');ax.set(xlim=(.74,1),ylim=(-.016,.066),xlabel='squared radius  t',ylabel='mass')
ax.legend(loc='upper center',fontsize=9,frameon=False)
ax=box(f,.558,.14,.368,.237,'End of the arc, arbitrary records')
v=g(np.sqrt(1-u))
d=np.sqrt(t-u)
a=np.maximum(0,(d-1+u)/np.maximum(1-d,1e-10))
lo=np.where(a>0,(1-d)*g(a)/np.maximum(1-a,1e-10),u)
ax.fill_between(t,lo,v,color='#acdcca',label='conditional range')
ax.plot(t,v,color=teal,lw=2); ax.plot(t,lo,color=teal)
ax.plot(t[t<=.9587675262],u[t<=.9587675262],color=gold,lw=3,label='fair pivot')
ax.axvline(.9587675262,color=red,ls='--')
ax.set(xlim=(.74,1),ylim=(0,.1),xlabel='squared radius  t',ylabel='bits')
ax.legend(loc='upper left',frameon=False,fontsize=9)
end(f,3,'The dashed red line marks t ≈ 0.958768. Above it a fair pivotal model would need negative mass. The geometric shell continues to t = 1.')
f=page(4,'The record behind a point','Equal second moments can support different force answers. Conditional bias retains the sign in each attained record.')
for i,(title,bs,col) in enumerate([('F   /   one forced fibre',[1]+[0]*7,ink),('G   /   eight free fibres',[.75,.25,.25,-.25,.25,-.25,-.25,.25],teal)]):
    ax=box(f,.078+.48*i,.534,.365,.235,title)
    xx=np.arange(8); ax.vlines(xx,0,bs,color=col,lw=3);ax.scatter(xx,bs,color=col,zorder=4,s=48)
    ax.axhline(0,color=ink,lw=.7)
    ax.set(ylim=(-.36,1.1),ylabel='signed bias',xticks=xx,xlabel='observed triple x  (binary index)')
    ax.text(.38,.76,'U = 7/8\nC = %.9f bits'%np.mean(g(np.array(bs))),transform=ax.transAxes,color=col,weight='bold')
ax=box(f,.078,.139,.365,.247,'What if a parent record must survive?')
# Two equal parents of magnitudes 0 and 4/5. Linear allocation on either side of 0.64.
q=np.linspace(.32,1,501)
hi=(g(np.sqrt(np.maximum(0,2*q-.64)))+g(np.repeat(.8,len(q))))/2
hi[q>.64]=g(np.sqrt(q[q>.64]))
a=np.maximum(0,(.4-q)/.1)
lo=np.where(q<.4,.5+.1*g(a)/(1-a),1-q)
ax.fill_between(q,lo,hi,color='#a6d9ce',label='retain parents')
ax.plot(q,g(np.sqrt(q)),color=purple,ls='--',label='unrestricted ceiling')
ax.plot(q,hi,color=teal,lw=2);ax.set(xlabel='child second moment  Q',ylabel='bits',ylim=(0,.82),xlim=(.32,1))
ax.legend(loc='lower left',fontsize=9,frameon=False)
ax=box(f,.558,.139,.365,.247,'Hidden directions at a folded pole',True)
for j in range(3):
    for i in range(3):
        a=teal if i==j else '#e2e8e7'
        ax.add_patch(plt.Rectangle((i+.03,2-j+.03),.94,.94,color=a))
        ax.text(i+.5,2-j+.5,'pass' if i==j else 'fail',va='center',ha='center',color='white' if i==j else ink,weight='bold')
    ax.text(j+.5,3.28,'probe '+str(j+1),ha='center',color=muted)
    ax.text(-.12,2-j+.5,'seed '+str(j+1),ha='right',va='center',color=ink)
ax.set(xlim=(-1.4,3.4),ylim=(-.1,3.6))
end(f,4,'Equal parent weights and biases 0, 4/5. The three cyclic probes from Reentry.obl separate three directions collapsed by the chart.')
pdf.close()
