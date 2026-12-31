"""Static plates for the atlas. Rational source values are converted for plotting."""
from pathlib import Path
import os,json
from fractions import Fraction as Q
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle,FancyBboxPatch
from matplotlib.backends.backend_pdf import PdfPages
from datetime import datetime,timezone
os.chdir(Path(__file__).resolve().parent/'atlas')

ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-purify','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          JOINT RETURN            •     '+n,fontsize=12,color=teal,weight='bold')
    f.text(.047,.861,title,fontsize=24,weight='bold')
    f.text(.048,.81,subtitle,fontsize=12,color=steel)
    return f
def done(f,name,foot):
    f.text(.05,.042,foot,fontsize=10.5,color=steel)
    f.savefig(name+'.svg',metadata={'Date':stamp.isoformat()})
    svg=Path(name+".svg")
    svg.write_text("\n".join(line.rstrip() for line in svg.read_text().splitlines())+"\n")
    pdf.savefig(f)
    if 'PROOFS' in os.environ:f.savefig(Path(os.environ['PROOFS'])/(name+'.png'),dpi=86)
    plt.close(f)

def axis(f,i,title):
    a=f.add_axes([.084+.474*i,.18,.384,.536],facecolor=paper)
    a.set_title(title,weight='bold',loc='left',fontsize=14,pad=19)
    a.grid(axis='y',lw=.55,color='#d6e4e5');a.set_axisbelow(True)
    return a
def labels(a,x,y):a.set_xlabel(x,labelpad=11);a.set_ylabel(y,labelpad=10)
def highlight(a,x,y,lab,offset=(9,10)):
    a.scatter([x],[y],s=50,c=red,zorder=9,edgecolor=paper)
    a.annotate(lab,(x,y),offset,textcoords='offset points',color=red,weight='bold',zorder=10)
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The inset ring on each section marks the finite optimum, area 51π/7168.')
theta=np.linspace(0,np.pi*2,141);d=6/7;r=(16/21)**.5;s=(4/147)**.5
for i in range(2):
    a=axis(f,i,['Original meridian on the cylinder','Signed upper half-ball'][i])
    a.axis('off');a.set_aspect('equal');a.set_xlim(-1.26,1.26);a.set_ylim(-.5,1.43)
    def point(t,v,h):return v*np.cos(t),.43*v*np.sin(t)+.903*h
    def path(t,v,h,c=steel,l=.68,alpha=.44):a.plot(*point(t,v,h),c=c,lw=l,alpha=alpha)
    for z in np.linspace(0,1,11):
        path(theta,(1-z*z)**.5 if i else 1,z)
        if not i:path(theta,1-z,z,blue,alpha=.35)
    for t in np.arange(12)*np.pi/6:
        z=np.linspace(0,1,101)
        path(t,(1-z*z)**.5 if i else np.ones_like(z),z)
        if not i:path(t,1-z,z,blue,alpha=.38)
    path(theta,1,0,teal,2,1)
    z=d if i else 1-d;v=s if i else r;v0=0 if i else d
    a.fill(*point(np.r_[theta,theta[::-1]],np.r_[theta*0+v,theta*0+v0],z),color=red,alpha=.3)
    path(theta,v,z,red,1.8,1)
    path(theta,(51/7168+(0 if i else d*d))**.5,z,ink,1.4,1)
    path(.22,np.array([0,v]),z,red,2,1)
    highlight(a,*point(.22,v,z),'√U' if i else 'r')
    if i:path(theta,2**-.5,0,gold,2,1)
    else:path(theta,d,z,blue,1.5,1)
    a.text(-1.21,1.28,['Apex at h = 1','Pole at d = 1'][i],color=blue,weight='bold')
done(f,'01-fold','Along a fixed depth the two areas agree by s ds = r dr. The gold circle is the limiting entropy equilibrium. No sampling rule is used.')
def data(name):return json.loads(Path('../'+name+'.json').read_text())
def g(x):
    p=np.clip((1+np.array(x))/2,1e-16,1-1e-16)
    return -p*np.log2(p)-(1-p)*np.log2(1-p)
def legend(a):a.legend(frameon=False,fontsize=10,loc='best')

W=data('audit')
f=start('02','A clean flag collects a live answer','The system and its correlated reference can both return. A future query of the dual flag detects what had to change.')
for i in (0,1):
    a=axis(f,i,['Blank flag','Dual bit set'][i]);a.axis('off');a.set_xlim(-.24,2.48);a.set_ylim(-.8,3.9)
    for j,s in enumerate(['Input','Turn f','Turn f + d']):a.text(j,3.4,s,ha='center',color=teal,weight='bold')
    for j,(name,L) in enumerate([('System',['x','x + f','x' if not i else 'x + f']),('Reference',['r']*3),('Flag y',['0','0',str(1-i)]),('Dual z',[str(i)]*3)]):
        y=2.8-.88*j
        a.text(-.28,y,name,va='center',ha='right',fontsize=10)
        for k,v in enumerate(L):
            if k:a.annotate('',(k-.25,y),(k-.75,y),arrowprops=dict(arrowstyle='->',color=steel))
            a.text(k,y,v,va='center',ha='center',color='white',weight='bold',bbox=dict(boxstyle='round,pad=.52',fc=red if v!=L[0]else teal,ec='none'))
    a.text(1,-.58,['Exact capture and restoration','Changed input, wrong uncorrected flag'][i],ha='center',color=[teal,red][i],weight='bold')
done(f,'02-flag','This example has B(f,x) = 1. A rank-k clean linear receipt costs exactly 2k fixed turns with preformed actors. The word is reversible.')
f=start('03','Four returns on the same sign statistics','Conditional on an active name. Only the horizontal axis is common to the four contracts. Each dot at 55/64 uses the installed comparison.')
a=axis(f,0,'The measured sign and site at one address')
a.grid(False);a.set_xlim(-1,32);a.set_ylim(-1.8,17);a.set_aspect(1.28)
for i,(s,w) in enumerate(zip(W['sign'],W['G'][18])):
    a.scatter(i%32,15-i//32,s=73,color=red if s else teal,ec=paper,lw=.6)
    if w!=s:a.scatter(i%32,15-i//32,s=14,color='white',ec='none')
a.set_yticks([15,11,7,3,0],[0,4,8,12,15])
labels(a,'Phase column','Row in the 512-step cycle')
a=axis(f,1,'The return depends on the prepared reference')
m=np.arange(129)/128
for j,(y,c,lab) in enumerate([(m*0+1,teal,'Classical comparison'),(.5+.5*np.sqrt(1-m*m),blue,'Sign · free amplitudes'),(1-m/2,red,'Sign · uniform seed'),(m*0+.5,steel,'Phase · copy only')]):
    a.plot(m,y,lw=2.4,label=lab,color=c)
    a.scatter(m[110],y[110],s=50,ec=paper,color=c,zorder=5)
a.axvline(55/64,color=gold,ls=':',lw=1.6)
a.set_ylim(.28,1.05);a.set_xlim(0,1);a.legend(frameon=False,loc='lower left',ncol=2,fontsize=9)
labels(a,'Posterior magnitude','Return on the stated test')
done(f,'03-packet','White centers mark 36 site errors. At 55/64 the uniform-seed ceiling is 73/128. Exactly 19 scores occur in the specified pairing family.')
f=start('04','One reference reading fixes the sharp price','December chart • axial mean 6/7 and gain 4/147. A positive drift in the reference plus probability is the only permitted change here.')
z=np.array(W['curve'])
a=axis(f,0,'The two wrong-sign intensities')
a.plot(z[:,0],z[:,2],color=teal,lw=3,label='x · system +, reference −')
a.plot(z[:,0],z[:,3],color=blue,lw=3,label='y · system −, reference +')
a.set_ylim(0,.0076);a.legend(frameon=False,loc='upper left',fontsize=9)
highlight(a,0,z[0,2],'x = y',(13,-5))
labels(a,'Allowed increase in reference +','Joint intensity')
a=axis(f,1,'Sharp squared overlap')
a.plot(z[:,0],z[:,1],lw=3,color=teal);a.fill_between(z[:,0],z[:,1],z[0,1],color=teal,alpha=.08)
a.axhline(z[-1,1],ls=':',color=blue)
highlight(a,0,z[0,1],'0.990796287923',(12,1))
highlight(a,*z[-1,:2],'0.993013287088',(-132,-25))
labels(a,'Allowed increase in reference +','Optimal return')
done(f,'04-drift','At every point the two conditional system states are identical to their values at the left end. The full benefit is reached at drift 0.005871929274.')
f=start('05','Sixty passing answers can miss a forbidden return','The candidate pair is z zᵀ + m(J ⊗ J), divided by 389. All real product readings are independent of m. Only m = 0 gives a genuine pool.')
a=axis(f,0,'Test all normalized two-wire answers')
r=np.linspace(0,14,200)
for i,j in W['cuts']:
    if j:a.plot(r,i+j*r,color=teal if j<0 else steel,alpha=.5,lw=1.6)
a.axhline(0,color=ink,lw=.8);a.set_ylim(-40,295);a.axvspan(12.25,14,color=red,alpha=.1);a.set_xlim(0,14)
highlight(a,12.25,0,'49/4',(-63,14))
labels(a,'Shift m','Numerator on 4 × 389 • varying lines')
a=axis(f,1,'Even the free bound fails')
a.plot(r,99225+340*r,color=red,lw=2.4)
for y,c,s in [(99225,teal,'Transverse'),(102361,blue,'Free')]:
    a.axhline(y,ls='--',color=c);a.text(.3,y+125,s,color=c,weight='bold')
highlight(a,12,103305,'m = 12',(-82,10));a.set_xlim(0,14)
a.axvspan(12.25,14,color=red,alpha=.1);a.ticklabel_format(style='plain',useOffset=False)
labels(a,'Shift m','Return numerator on 151321')
done(f,'05-menu','At m = 12 every answer is positive, yet one complex product has unnormalized score −1248. These are deliberately invalid candidate arrays.')
f=start('06','The three comparisons behind the bound','Tree edges CA and DB test the transverse signal. AD compares the two amplitudes that can return. Only these three quadratic inequalities enter.')
a=axis(f,0,'A joint table with a matched reference')
a.axis('off');a.set_xlim(-.65,1.65);a.set_ylim(-.42,1.46)
for x,y,u,v,c in [(0,1,0,0,blue),(1,1,1,0,blue),(0,1,1,0,teal)]:a.plot([x,u],[y,v],lw=4,color=c)
for i,(x,y) in enumerate([(0,1),(1,1),(0,0),(1,0)]):
    a.scatter(x,y,s=1420,color=teal if x+y==1 else blue,zorder=4)
    a.text(x,y,'ABCD'[i],color='white',ha='center',va='center',weight='bold',zorder=5)
    a.text(x,y-.24,['p − x','x','y','q − y'][i],ha='center')
for i in [0,1]:
    a.text(i,1.31,['Reference +','Reference −'][i],ha='center',color=steel)
    a.text(-.22,1-i,['Row +','Row −'][i],ha='right')
a=axis(f,1,'Wrong-sign cost at the counted depth')
p,q=13/14,1/14
xx=np.linspace(0,p*q,450)
cc=2*np.sqrt(xx)*(np.sqrt(p-xx)+np.sqrt(q-xx))
a.plot(xx,cc**2,color=blue,lw=2.4)
a.axhline(4/147,color=gold,ls=':')
highlight(a,z[0,2],4/147,'least x',(14,-12))
labels(a,'Common wrong-sign intensity x = y','Largest allowed squared gain')
done(f,'06-tree','The entries shown are intensities. Equality aligns the amplitudes on each of the three edges. The pooled Gram test is stronger than testing four nonnegative intensities.')
f=start('07','The exact optimum is a limit of counts','The rational constructions keep the five question means and both complete averaged marginals fixed. Only the joint overlap approaches its target.')
from decimal import Decimal as DD,getcontext
getcontext().prec=90
p=DD(13)/14;q=1-p;l=(DD(5)/21).sqrt()
star=(1-l)/112;opt=p*p+q*q+(p*q).sqrt()*l-(1-2*(p*q).sqrt())*star
def dec(s):
    h=Q(s);return DD(h.numerator)/h.denominator
for j in range(2):
    a=axis(f,j,['Excess wrong-sign intensity','Shortfall in squared overlap'][j])
    h=[float(dec(row['x'])-star if j==0 else opt-dec(row['f'])) for row in data('counts')]
    assert min(h)>0
    a.semilogy(range(1,26),h,lw=2.5,color=[teal,blue][j],marker='o',ms=5)
    labels(a,'Decimal truncation index','Positive difference • log scale')
done(f,'07-counts','Each point has a 4 × 4 rational coefficient matrix. Exact elimination verifies the pool. A finite projection score is rational, while the target is irrational.')
pdf.close()
