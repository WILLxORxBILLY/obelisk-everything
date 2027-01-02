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
D=json.load(open('data/results.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR27','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      27',weight='bold',size=11,color=green)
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
def draw_band(a):
    rows=D['bands'];phi=(1+5**.5)/2
    for j in range(7):
        x=float(D['xi'][0])*phi**j;a.axvline(x,color=gray,lw=1.2,ls='--',zorder=0)
    for i,h in enumerate(rows):
        l,r,x=[float(h[t][0])for t in ('B','U','R')]
        if r>=l:
            a.plot([l,r],[i,i],color=green if h['excluded'] else red,lw=8,solid_capstyle='round')
        else:a.text(.14,i,'Empty interval',va='center',fontsize=12,color=red)
        a.scatter([x],[i],color=ink if h['excluded'] else red,s=78,edgecolors=white,zorder=3)
        a.text(6,i,'Excluded' if h['excluded'] else 'Unresolved',va='center',color=green if h['excluded'] else red,weight='bold',size=13)
    a.set_ylim(6.6,-.7);a.set_xlim(0,6.92)
    a.set_yticks(range(len(rows)),[r['name']+'   '+r['x']+' , '+r['y'] for r in rows]);a.set_xlabel('Natural log per letter     ·     dashed lines at ξ φʲ')
    a.spines['left'].set_visible(False);a.tick_params(axis='y',length=0,pad=12)
def read(T,w):
    p=[Fraction(1,5)]*5
    V=[p]
    for c in w:
        p=[sum(Fraction(z)*s for z,s in zip(col,p))for col in zip(*T['columns'][c=='B'])]
        V.append(p)
    return V
with PdfPages(base/'Atlas-27.pdf') as book:
    f=start(1,'When a rational approximation is impossible','Each segment is the closed interval [B, φ²d − B]. A point marks the first target growth scale at or above B.')
    a=plane([.268,.199,.66,.50]);draw_band(a)
    end(1,'Scalar updates only. A point inside the interval excludes the required height. A miss gives no evidence for existence.')
    f=start(2,'Two limits survive the cancellation','Integer shears give one-sided rational contacts. Exact intervals resolve the error far below machine precision.')
    a,b=axes()
    R=D['contacts'];x=np.array([r['i']for r in R])
    a.semilogy(x,[r['gap_bits'] for r in R],'o-',lw=2.2,c=green)
    label(a,'Bits of agreement');style(a,'Substitution index i','Floor of −log₂ error  ·  log axis')
    for parity,col in enumerate([green,red]):
        b.axhline(float(D['kappa'][parity][0]),c=col,lw=1,ls='--')
        b.plot(x[parity::2],[float(r['k0'])for r in R[parity::2]],'o-',lw=2.1,c=col,label=['Even','Odd'][parity])
    style(b,'Substitution index i','16 Xᵢ² (m − mᵢ)');label(b,'Scaled error');b.set_ylim(.875,1.19);b.legend(frameon=False,loc='center right')
    end(2,'Both limits are transcendental. A competing rational periodic approximation in the forbidden band would force an integer contradiction.')
    f=start(3,'A quadratic rule selects every B','At the jth occurrence, compare position n to n + 1. Advancing by one place in time costs δⁿ Q(n, j) when c = 0.')
    a,b=axes()
    x=np.arange(1,27);y=np.arange(1,10)
    X,Y=np.meshgrid(x,y)
    h=X*X-3*X*Y+Y*Y
    a.pcolormesh(x,y,np.ma.masked_where(X<Y,np.sign(h)),cmap=mpl.colors.ListedColormap(['#f4c1a2','#77caba']),edgecolors=white,linewidth=.6)
    a.scatter(np.ceil(y*(3+5**.5)/2),y,c=ink,s=32)
    a.plot(y*(3+5**.5)/2,y,'--',color=ink,lw=1.1)
    label(a,'First positive position');style(a,'Position n','B occurrence j');a.set_yticks(y);a.grid(False)
    n=np.arange(4,16);v=n*n-12*n+16
    b.bar(n,v,color=[red if t<0 else green for t in v]);b.axhline(0,c=ink,lw=1.3)
    label(b,'Fourth B wins at 11');style(b,'Position n','Scaled loss Q(n, 4)');b.set_xticks(n[::2])
    end(3,'Orange favors waiting. Teal favors taking the current place. The maximizing positions are compatible and recover the complete L.')
    f=start(4,'Four coordinates behind one prediction','Two implementations of the same affine response  /  Rational spectra and commuting linear parts on differences')
    a=plane([.054,.17,.89,.50]);a.axis('off')
    def box(x,y,w,h,title,txt,c):
        a.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=.012,rounding_size=.018',facecolor='#fffefa',edgecolor=c,lw=1.6))
        a.text(x+.015,y+h*.63,title,fontsize=16,color=c,weight='bold')
        a.text(x+.015,y+h*.23,txt,fontsize=12.5)
    def ar(x,y,u,v):a.add_patch(FancyArrowPatch((x,y),(u,v),arrowstyle='-|>',mutation_scale=18,lw=1.7,color=sub))
    box(.02,.38,.185,.255,'Open site','A or B emits blank',green)
    box(.328,.684,.325,.256,'Five classical states','Update barycentric probabilities',violet)
    box(.328,.058,.325,.256,'Three quantum levels','Measure a pair, prepare a density',violet)
    box(.755,.38,.228,.255,'Move closes','Shift one or two',green)
    ar(.22,.5,.315,.8);ar(.22,.5,.315,.19);ar(.668,.8,.742,.51);ar(.668,.18,.742,.5)
    a.text(.49,.53,'x  ↦  δ Mₗ x + δ l v',ha='center',fontsize=19,color=ink)
    a.text(.49,.42,'Read  ½ + x₁ / 8',ha='center',fontsize=15,color=sub)
    end(4,'These are alternative carriers for the peak experiment. Reopening restores x = 0. No implementation on native physical stock is inferred.')
    f=start(5,'Inference about the cut, action at the gate','Five-state example  /  Half-unit reward offset  /  Issued waits BAABABAABA, then shift one')
    a,b=axes();dev=D['devices'][1];w='BAABABAABA'
    P=read(dev,w);post=[];h=list(map(Fraction,dev['read']))
    for k in range(len(w),-1,-1):
        u=[x*y for x,y in zip(P[k],h)];Z=sum(u);post.insert(0,[x/Z for x in u])
        if k:h=[sum(Fraction(p)*t for p,t in zip(col,h))for col in dev['columns'][w[k-1]=='B']]
    mat=np.array([[float((x-Fraction(1,5))*10000)for x in r]for r in P]).T
    im=a.imshow(mat,aspect='auto',cmap='BrBG',vmin=-14,vmax=14)
    a.set_xticks(range(len(w)+1),['∅',*w]);a.set_yticks(range(5));a.set_xlabel('Wait issued');a.set_ylabel('Classical state')
    f.colorbar(im,ax=a,pad=.025).set_label('Mass minus ⅕   ×   10⁴');label(a,'Filtering')
    tv=[float(sum(abs(i-j)for i,j in zip(p,r))/2)for p,r in zip(P,post)]
    b.semilogy(range(len(tv)),tv,'o-',c=violet,lw=2.3);style(b,'Earlier cut index','Total variation change  ·  log axis');label(b,'Smoothing from the final answer')
    end(5,'Exact fractions keep the earliest posterior shifts visible. Conditioning changes the estimate. Repair prepares a uniform distribution.')
    f=start(6,'Two tests for the same proposed device','Reversed history at the late maximum  /  Single-read error over all legal waits')
    a=plane([.065,.165,.88,.515]);a.axis('off')
    for i,(name,what,result,c) in enumerate([
      ('Rational height','Can the proposed recurrence return m?','Forbidden band',green),
      ('Global maximum','Does its response peak at L?','Linear reward fails',green),
      ('Quadratic control','Can four coordinates select L?','Yes, wrong height',red),
      ('Full attainment','Can a rational matrix series give m?','Still open',red)]):
        y=.9-i*.255
        a.text(.012,y,'0'+str(i+1),weight='bold',color=c,fontsize=18)
        a.text(.075,y,name,fontsize=16,weight='bold')
        a.text(.34,y,what,fontsize=14)
        a.text(.785,y,result,fontsize=14,weight='bold',color=c)
        a.plot([.01,.99],[y-.083]*2,color=gray,lw=1)
    a.set_xlim(0,1);a.set_ylim(0,1)
    end(6,'If any rational optimum exists, the common refresh probability can approach one in fixed finite dimension. Exactly one fails.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
print('Six mathematical plates rendered')
