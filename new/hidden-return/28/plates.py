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
D=json.load(open('data/design.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR28','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      28',weight='bold',size=11,color=green)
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
def q(r):return float(Fraction(str(r)))
from math import pi
def grid(a):
    a.set_axisbelow(True)
    a.grid(alpha=.4,color=sub,lw=.6)
def dot(a,x,y,color,sz=45):a.scatter(x,y,s=sz,c=color,zorder=4,edgecolor=white,lw=1)
def box(a,x,y,w,h,c):
    a.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=.012,rounding_size=.024',fc=c,lw=0))
def bounds(t,k):
    p=pi/k
    return np.cos(p)/np.cos(np.maximum(t,p-t))
with PdfPages(base/'Atlas-28.pdf') as book:
    f=start(1,'The cost of a late choice','One occupied pair, any shared turns, one stop. The original charged panel stays available until a port gate is issued.')
    a=plane([.177,.21,.73,.47])
    for i,(label0,vals) in enumerate([('Quantum',[120,120]),('Classical · mixed',[256,512]),('Classical · point',[256,768])]):
        y=2-i
        a.barh(y,vals[1],height=.38,color='#add6ca' if i else green)
        a.barh(y,vals[0],height=.38,color=green)
        a.text(vals[0]-15,y,str(vals[0]),ha='right',va='center',weight='bold',color=white,size=16)
        if i:a.text(vals[1]+14,y,str(vals[1]),va='center',weight='bold',size=16)
    a.set(yticks=range(3),yticklabels=['Classical · point','Classical · mixed','Quantum'],xlim=(0,850),xlabel='Persistent points or Hilbert dimension')
    a.grid(axis='x',color=gray);a.set_axisbelow(True)
    f.text(.177,.716,'■  Original panel',weight='bold',color=green)
    f.text(.409,.716,'+   with the asymmetric I, A, B alternative',color=sub)
    end(1,'Closed permutations or unitaries. Terminal sampling is allowed. An unrestricted open switch restores the original three prices.')
    f=start(2,'The two-character aperture','Four signed preparations are made from two charged comparisons. The axes are Fourier coefficients of a single binary mean.')
    for k,a in enumerate(axes()):
        x=np.arange(0,2.001,.001)*pi
        if k==0:x,y=np.cos(x)*7/15,np.sin(x)*7/15
        else:
            x,y=np.array([(7,4),(4,7),(-4,7),(-7,4),(-7,-4),(-4,-7),(4,-7),(7,-4),(7,4)]).T/15
        label(a,['Positive pair  ·  1 and 2','Silent pair  ·  1 and 8'][k])
        a.fill(x,y,color='#d4ebe3');a.plot(x,y,color=green,lw=2.5)
        a.axhline(0,color=gray);a.axvline(0,color=gray)
        a.plot([0,.49],[0,.49],ls='--',color=sub)
        t=[7*np.sqrt(2)/30,11/30][k]
        dot(a,.25,.25,red,100);dot(a,t,t,ink,70)
        a.text(.22,-.41,['disk','square + diamond'][k],color=sub,ha='center',fontsize=11)
        a.set(aspect='equal',xlim=(-.54,.54),ylim=(-.54,.54),xlabel='Coefficient of first actor',ylabel='Second actor')
    end(2,'Rust marker at (¼, ¼) gives the BM-010 setting. The dark dot is the exact diagonal limit, λ = 7√2/15 on the left or 11/15 on the right.')
    f=start(3,'Why 511 points fail','Restrict the possible sources of a memory point to the 135 nonzero even grades. Count list orbits under the eight installed turns.')
    a=plane([.055,.19,.89,.515]);a.set_axis_off()
    for i,(h,t,v,c) in enumerate([('3,060','candidate size pairs','1 ≤ t ≤ 255\n2 ≤ d ≤ 13',ink),('2','pass pair counts','120 × 9\n240 × 9',violet),('0','pass triple counts','40,320 ∤ 10,080\n40,320 ∤ 20,160',red),('≥ 512','points required','2τ ≤ 98/975\n½(1−a) > 2τ',green)]):
        x=i*.257
        box(a,x,.06,.206,.84,c)
        a.text(x+.103,.694,h,color=white,ha='center',fontsize=29,weight='bold')
        a.text(x+.103,.53,t,color=white,ha='center',fontsize=13)
        a.text(x+.103,.225,v,color=white,ha='center',fontsize=14,linespacing=1.7)
    end(3,'One seed atom exceeds 1/225. Each of its 256 images needs an exclusive point. The remaining mass τ cannot conceal an overlap.')
    f=start(4,'One gate gives the wrong optimum','BM-010 absolute probability error. The two stationary centers have the same envelope under word reversal and probe duality.')
    a=plane([.094,.216,.5,.46]);b=plane([.679,.216,.26,.46])
    x=np.arange(14);y=np.array([[int(u[0])/int(D['scale'])/4 for u in row]for row in D['levels']])
    for j,c in enumerate([red,green]):
        a.plot(x,y[:,j],'-o' if not j else '--',c=c,lw=2,ms=5)
    a.axhline(y[0,0],color=sub,ls=':');a.set(xticks=x,xlabel='Issued gates',ylabel='Worst error  ×  1,000',ylim=(0,14));grid(a)
    a.annotate('ABAB',xy=(4,y[4,0]),xytext=(6.5,12.5),arrowprops=dict(arrowstyle='->',color=red),color=red)
    label(a,'All words through length 13')
    b.bar([0,1],y[4,:]-12.84,bottom=12.84,color=[red,green],width=.5)
    b.set(ylim=(12.84,12.92),xticks=[0,1],xticklabels=['Center','Z × 1.001'],ylabel='Peak × 1,000   ·   detail')
    b.ticklabel_format(axis='y',useOffset=False);label(b,'Strict improvement')
    end(4,'Independent interval propagation through seven gates. The analytic bound beyond thirteen is below 0.01284 for both readouts.')
    f=start(5,'Two ways to place the response polygon','Six states. A small angle favors the bisector placement. A large angle favors an offset by half a vertex pitch in the reflected image.')
    a,b=axes()
    for j,u in enumerate([a,b]):
        k=6;p=pi/k;d=[.3*p,.83*p][j];t=np.arange(k+1)*2*p+(d-j*p)/2
        z=np.exp(1j*t);u.fill(z.real,z.imag,color='#dfefea');u.plot(z.real,z.imag,color=ink,lw=2)
        for al,c in [(0,green),(d,red)]:
            w=bounds(d,k)*np.exp(1j*(2*al-t));dot(u,w.real,w.imag,c,80)
            u.plot([-1.2*np.cos(al),1.2*np.cos(al)],[-1.2*np.sin(al),1.2*np.sin(al)],'--',color=c,lw=1)
        dot(u,z.real,z.imag,ink)
        u.set_aspect('equal');u.axis('off');label(u,['Bisector','Index'][j]+'   ·   a = %.5f'%bounds(d,k))
    end(5,'The colored points are images of all vertices at the sufficient scale. The endpoint theorem also covers devices without a global polygon.')
    f=start(6,'What the rotation alone misses','The product eigenvalue gives the dashed sector bound. The endpoint proof uses both gate squares and their commutator.')
    for a,k in zip(axes(),[4,8]):
        p=pi/k;t=np.linspace(0,p,401);r=bounds(t,k);s=np.sqrt(np.cos(p)/np.cos(2*t-p))
        a.fill_between(t/p,r,s,color='#f5dfca')
        a.plot(t/p,r,color=green,lw=2.5);a.plot(t/p,s,'--',color=red,lw=2)
        label(a,f'{k} points  ·  π / k = {180/k:g}°')
        a.set(xlabel='Angle / (π/k)',ylabel='Common scale');grid(a)
    end(6,'Solid curve gives the regular construction. Rigidity holds sufficiently close to both endpoints. The colored gap is not a feasibility claim.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
print('Six mathematical plates rendered')
