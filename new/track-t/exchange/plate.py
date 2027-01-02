"""Numerical views of proved loci. Build inputs from the hash-checked v6 arena."""
from decode import Decoder,H,here
import numpy as np
import json
from scipy.optimize import brentq
from scipy.linalg import expm
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
def polynomial(x,g):
    t=(x-1)**2/x
    return ((g-1)*(g+2)*(g**3-2*g**2+2*g+4)*t*t
            +(-2*g**4+3*g**3-18*g**2+64*g-32)*t+32*g*(2*g*g-7*g+8))
def critical(x):
    return brentq(lambda g:polynomial(x,g),0,1,xtol=1e-15)
d=Decoder(H.Cone3D(2))
R,A,B=[np.array(m,float) for m in (d.R,d.A,d.B)]
g=critical(3)
L=A+g*B
W=np.vstack([R]+[(R@np.linalg.matrix_power(L,k))[0] for k in (1,2,3)]+[(R@A@B)[0]])
u=np.linalg.inv(W)[:,-1]
assert np.linalg.norm(R@u)<1e-12
lam=float(u@L@u/(u@u))
assert np.linalg.norm(L@u-lam*u)<1e-11
def response(h,t):
    return (R@expm(t*(A+h*B))@u)[0]
def gain(p,h=4,t=.4):
    U=expm(p*L)
    D=np.vstack([R]+[(R@np.linalg.matrix_power(U,k))[0] for k in (1,2,3)]
        +[(R@expm(t*(A+h*B))@np.linalg.matrix_power(U,3))[0]])
    return float(np.linalg.norm(np.linalg.inv(D),np.inf))
assert abs(gain(.15)-7965.330326435934)<1e-5
curves=dict(g=g,lam=lam,u=u.tolist(),R=R.tolist(),A=A.tolist(),B=B.tolist(),
    phase=[[x,critical(x)] for x in np.linspace(1.1,10,179)],
    gains=[[p,gain(p)] for p in np.linspace(.03,.4,149)])
ink='#162f42'; green='#00796e'; red='#b94624'; gray='#516479';blue='#4164a6'
plt.rcParams.update({'font.size':10,'text.color':ink,'axes.spines.top':False,
 'axes.spines.right':False,'axes.edgecolor':'#a2b3ba','xtick.color':gray,'ytick.color':gray,
 'axes.labelcolor':gray,'axes.titleweight':'bold','axes.axisbelow':True,'legend.frameon':False,
 'pdf.fonttype':42,'lines.linewidth':2})
fig,ax=plt.subplots(2,2,figsize=(12,8.8))
fig.subplots_adjust(left=.091,right=.963,top=.805,bottom=.119,wspace=.31,hspace=.65)
fig.text(.058,.947,'TRACK T     /     EXCHANGE     •     TWO RINGS',weight='bold',color=green)
fig.text(.058,.89,'A blind direction and its one-switch repair',weight='bold',fontsize=23)
for a,name in zip(ax.flat,('A   Exactly one blind strength per ratio','B   A simple zero on the standard grid',
                           'C   Release of the hidden contrast','D   Five snapshots, one switch')):
    a.set_title(name,loc='left',pad=14);a.grid(axis='y',alpha=.24)
a,b,c,e=ax.flat
xx,yy=np.array(curves['phase']).T
a.plot(xx,yy,color=red)
a.scatter(3,g,color=ink,zorder=5)
a.annotate('Grid   (3, 0.18965…)',xy=(3,g),xytext=(4.2,.1),arrowprops=dict(arrowstyle='-',color=gray))
a.set(xlabel='Ring ratio  x',ylabel='Exchange strength  g',xlim=(1,10),ylim=(0,1))
a.text(1.5,.82,'Observable off the curve',color=green)
gs=np.linspace(0,.5,200)
b.plot(gs,polynomial(3,gs),color=blue);b.axhline(0,color=gray,lw=.9)
b.scatter(g,0,color=red,zorder=5)
b.annotate('Rank 5 / 6',xy=(g,0),xytext=(.04,18),arrowprops=dict(arrowstyle='-',color=gray))
b.set(xlabel='Exchange strength  g',ylabel='Determinant factor  P(4/3, g)')
ts=np.linspace(0,1.4,165)
for h,col,l in [(4,green,'4'),(1,blue,'1'),(g,gray,'no switch'),(0,red,'0')]:
    c.plot(ts,[response(h,t) for t in ts],color=col,label=l)
c.set(xlabel='Time since switch  /  generator units',ylabel='Bin-zero contrast',xlim=(0,1.4))
c.legend(loc='upper right',fontsize=9,ncol=2)
ps,ys=np.array(curves['gains']).T
e.semilogy(ps,ys,color=green)
e.scatter(.15,gain(.15),zorder=5,color=red)
e.annotate('Certified schedule\nspacing 0.15',xy=(.15,gain(.15)),xytext=(.155,3e4),arrowprops=dict(arrowstyle='-',color=gray))
e.set(xlabel='Spacing before switch  /  generator units',ylabel='Inverse gain  (max norm)')
fig.text(.058,.042,'A–B   Algebraic locus, plotted numerically.     C   Blind vector scaled to (RABu)₀ = 1 at the switch.     D   Last dwell 0.4 at g = 4. Nominal gain ≈ 7,965.',fontsize=9,color=gray)
for fmt in ['png','pdf']:fig.savefig(here/('exchange.'+fmt),dpi=180)
(here/'atlas.html').write_text((here/'template.html').read_text().replace('/*DATA*/',json.dumps(curves)))
