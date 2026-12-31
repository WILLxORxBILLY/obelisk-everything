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
 'svg.hashsalt':'Obelisk-triangle','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          GEOMETRY OF ACTION            •     '+n,fontsize=12,color=teal,weight='bold')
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

D=json.loads(Path('../packet.json').read_text());cards=D['charts'];levels=D['levels']
def axis(f,i,title):
    a=f.add_axes([.084+.474*i,.18,.384,.536],facecolor=paper)
    a.set_title(title,weight='bold',loc='left',fontsize=14,pad=19)
    a.grid(axis='y',lw=.55,color='#d6e4e5');a.set_axisbelow(True)
    return a
def labels(a,x,y):a.set_xlabel(x,labelpad=11);a.set_ylabel(y,labelpad=10)
def highlight(a,x,y,lab,offset=(9,10)):
    a.scatter([x],[y],s=50,c=red,zorder=9,edgecolor=paper)
    a.annotate(lab,(x,y),offset,textcoords='offset points',color=red,weight='bold',zorder=10)
f=start('01','One point before and after the fold','The counted crossing has height 1/7, depth 6/7, squared radius 16/21 and transverse area 4π/147.')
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
    path(.22,np.array([0,v]),z,red,2,1)
    highlight(a,*point(.22,v,z),'√U' if i else 'r')
    if i:path(theta,2**-.5,0,gold,2,1)
    else:path(theta,d,z,blue,1.5,1)
    a.text(-1.21,1.28,['Apex at h = 1','Pole at d = 1'][i],color=blue,weight='bold')
done(f,'01-fold','Along a fixed depth the two areas agree by s ds = r dr. The gold circle is the limiting entropy equilibrium. No sampling rule is used.')
f=start('02','The forbidden region for a single exchanging pair','A conditional move sign gives the whole oriented pair up to exchange. Mixtures reach the empty region below the green band.')
a=axis(f,0,'Admissible transverse variance');x=np.linspace(0,1,301);y=1-x*x
a.fill_between(x,2*y/(3+x),y,color='#b8deda');a.plot(x,y,c=teal);a.plot(x,2*y/(3+x),c=teal)
a.plot(x,y/2,'--',c=blue,label='Equal variance')
a.plot(x*np.sqrt(1-3*x*x/64),3*x**4/64,c=red,label='First shell')
highlight(a,d,4/147,'Counted',(-133,15));a.legend(frameon=False,loc='upper right');labels(a,'Oriented depth d ≥ 0','U')
b=axis(f,1,'Mean contrast defect at d = 6/7')
x=np.linspace(0,13/49,301)
b.fill_between(x,x*x/(13/49),1-(7*x-1)**2,color='#d6e7f6');b.plot(x,x*x/(13/49),c=blue);b.plot(x,1-(7*x-1)**2,c=blue)
b.vlines(4/147,16/5733,152/441,color=red,lw=2)
highlight(b,4/147,152/441,'152/441',(8,-13));highlight(b,4/147,16/5733,'16/5733',(15,10))
labels(b,'U at the supplied mean','Mean under hit weighting')
done(f,'02-region','Right panel allows arbitrary balanced or unequal pairs with the given move sign. The 17 negative inactive packet labels require separate calibration.')
f=start('03','The same signed equilibrium, different actions','At zero depth every maximizer here has equal mass at biases ±1/√2. The transfer between paired labels remains observable.')
a=axis(f,0,'Spectral law on the displayed contrast');z=2**-.5;w=1/(1+z)
for i,p in enumerate([[.5,0,.5,0],[1-w,w/2,0,w/2]]):
    a.bar(np.arange(4)+(i-.5)*.36,p,.34,color=[teal,blue][i],label=['Equal masses','Most unequal pairs'][i])
a.set_xticks(range(4),['−1/√2','0','1/√2','1']);a.set_ylim(0,.68);a.legend(frameon=False,ncol=2,loc='upper center')
labels(a,'Action eigenvalue','Squared weight')
b=axis(f,1,'Average entropy along the maximizing family');x=np.linspace(0,w,100);H=.6008760366928563
b.plot(x,x*0+H,c=teal,label='Conditional sign')
b.plot(x,(1-x)*H+x/2,c=blue,label='Action spectrum')
b.plot(x,x*0+.5,'--',c=steel,label='Lower chord')
b.legend(frameon=True,facecolor=paper,framealpha=1,edgecolor="none",loc="lower left",bbox_to_anchor=(0.02,.15));b.set_ylim(.49,.61);labels(b,'Mass on unequal pairs','Bits')
done(f,'03-equilibrium','The action and sign returns agree at all orders exactly at the left endpoint. The graph compares spectral averages with the signed conditional reading.')
f=start('04','A comparison moves an address in two turns','Projected active names only. A fixed mask sends half of each address to the neighboring address and leaves half in place.')
a=axis(f,0,'Transition on eight names')
M=np.array([[.5 if i^j<2 else 0 for j in range(8)]for i in range(8)])
a.grid(False);a.imshow(M,cmap='PuBuGn',vmin=0,vmax=.62)
for i,j in zip(*np.nonzero(M)):a.text(j,i,'½',ha='center',va='center',color='white',weight='bold',fontsize=16)
labels(a,'After the two turns','Initial address')
b=axis(f,1,'Eigenvalues of two different defects')
for i,v in enumerate([[1]*8,[1]*4+[0]*4]):
    b.bar(np.arange(8)+.36*(i-.5),v,.33,color=[teal,blue][i],label=['Signed answer','Address pullback'][i])
b.set_xticks(range(8),range(1,9));b.set_ylim(0,1.33);b.legend(ncol=2,frameon=False,loc='upper left')
labels(b,'Active eigenvalues in descending order','Squared loss')
done(f,'04-action','The four antisymmetric sectors reproduce the sign operator. The 286 inactive directions have zero defect. All 511 nonzero raw masks give this table.')
f=start('05','Same crossing, different budgets','For each residue the counted conditional law is uniform. All ten records update under the same supplied advance.')
a=axis(f,0,'Gain in log₂ common actor count');x=np.arange(10)
gains=[t['cells'][0]['q']-269 for t in levels]
a.plot(x,gains,'o-',c=teal,label='Loaded phases')
a.plot(x,x,'o-',c=blue,label='Information disclosed')
highlight(a,5,256,'256',(6,-25));a.set_ylim(-9,286);a.legend(frameon=False,loc='center right')
labels(a,'Phase bits retained','Bits')
b=axis(f,1,'Fourth return and the first failed crossing')
b.bar(x,[float(Q(t['cells'][0]['w'])) for t in levels],color=[teal]*6+[red]*4)
b.axvline(5.5,ls='--',lw=1,c=ink)
b.text(.05,.87,'Crossing preserved',transform=b.transAxes,color=teal,weight='bold')
labels(b,'Phase bits retained','Fourth return over all probes')
done(f,'05-budgets','The fourth return is averaged over a comparison bank at one address. The original sign alone stays balanced through five bits of refinement.')
f=start('06','A sign reveals more than its information price','The first nine signs are jointly uniform on each active address. The full effective menu is counted in the same rank-534 comparison space.')
a=axis(f,0,'Actual information and usable directions')
avg=[np.mean([x['q']-269 for x in t])for t in D['windows']]
a.plot(x,avg,'o-',c=teal,label='Mean gain in log₂ q')
a.plot(x,x,'o-',c=blue,label='Origin information')
highlight(a,1,65,'65');a.legend(frameon=False,loc='center right');labels(a,'Consecutive signs disclosed','Bits')
b=axis(f,1,'One more comparison');b.bar(x[1:],np.diff(avg)-1,color=blue);b.bar(x[1:],np.ones(9),bottom=np.diff(avg)-1,color=teal)
labels(b,'Position of next sign','Mean additional log₂ q')
done(f,'06-fibres','Blue on the right measures lost affine dimensions beyond the bit itself. Every step discloses one bit. The final gain in log₂ q is 264.')
f=start('07','Maximal reusable pulses do not determine the advance','Each square represents a chronological position. Blue marks a successor that can be reached by a single lifted odd pulse.')
for j,k in enumerate(['old','near']):
    a=axis(f,j,['Original optimum · 224 edges','Two positions exchanged · 222 edges'][j]);a.grid(False)
    p=np.array(cards[k]['edge']).reshape(16,32)>0
    a.imshow(p,cmap=mpl.colors.ListedColormap(['#e2ecee',blue]),aspect=1.45)
    for i in [7,263]:a.add_patch(Rectangle((i%32-1.45,i//32-.5),1.98,1,fc='none',ec=red,lw=2.4))
    a.set_xticks(np.arange(0,32,4));labels(a,'Low five phase bits','High four phase bits')
done(f,'07-edges','The same loader and 64 pulses serve both advances. Red frames include a changed phase and its predecessor. Counting the blue edges survives reversal.')
f=start('08','Keeping a fair terminal sign under repeated calls','Each mask is a parity on the original nine raw bits. A mask is compatible when all its delayed answers jointly leave the sign balanced.')
a=axis(f,0,'Masks compatible with advance');names=['Prescribed','Optimized','Rank three','Joint']
tot=[sum(1 for x in cards[k]['period'][1:] if x<=32)for k in ['literal','old','three','joint']]
a.bar(names,tot,color=[steel,blue,blue,teal],width=.62)
for j,l in enumerate(tot):a.text(j,l+1,str(l),ha='center',weight='bold')
a.set_ylim(0,36);labels(a,'Preparation','Nonzero original masks')
b=axis(f,1,'Two meanings of a hidden comparison')
b.bar(np.arange(4)-.16,[5,3,1,0],width=.32,color=blue,label='Fixed consecutive signs')
b.bar(np.arange(4)+.16,[5,5,5,5],width=.32,color=teal,label='Chosen joint bank')
b.set_xticks(range(4),[1,2,3,4]);b.set_ylim(0,6.6);b.legend(frameon=False,ncol=2,fontsize=10)
labels(b,'Number of fair signs required, including the original','Compatible phase bits, at most five')
done(f,'08-joint','The joint chart reaches 64 lifted pulses, 31 raw masks and five surviving bits simultaneously. Two inequivalent advances reach all three bounds.')
E=json.loads(Path('../echo.json').read_text())
f=start('09','Two slides recover the entire phase law','Each experiment ends with one address comparison. Vary the initial delay while keeping the separation of the slides fixed.')
a=axis(f,0,'Lost dimensions after all translated tests')
x=np.arange(1,13);counts=[512-r['rank']for r in E['rows'][:12]]
a.bar(x,counts,color=[blue]*8+[teal]*4)
for j,c in zip(x,counts):a.text(j,c+4,str(c),ha='center',weight='bold',color=teal if not c else ink)
a.set_ylim(0,296);a.set_xticks(x);labels(a,'Separation in advances','Missing nonconstant directions')
b=axis(f,1,'A hidden alternating prior becomes visible')
x=np.arange(16)
b.plot(x,x*0+8,'--',color=steel,label='Uniform phase')
b.plot(x,8-4*(-1)**x,'o-',color=teal,label='Alternating mass')
b.legend(loc='lower left',frameon=False);b.set_ylim(0,14);labels(b,'Initial delay at separation nine','Expected address sign × 1024')
done(f,'09-inversion','The two priors agree on every single-slide sign. At spacing nine the sharp maximum of worst-delay entropy is g(1/128), unique at uniform phase.')
Z=json.loads(Path('../area.json').read_text())
f=start('10','How five bits sweep exactly 31π of area','Both cuts have 32 states per address. The original sign is fair at every delay on the first cut. The second cut determines it.')
for j,mode in enumerate(['res','seq']):
    a=axis(f,j,['Phase modulo 32','First five chronological signs'][j])
    vals=[Q(sum(n for i,n in enumerate(Z[mode][5]) if i.bit_count()==d),512**2)for d in range(1,10)]
    assert sum(vals)==31
    a.bar(np.arange(1,10),np.array(list(map(float,vals))),color=[gold]+[teal]*8,width=.77)
    a.set_ylim(0,12.6)
    for i,q in enumerate(vals):a.text(i+1,float(q)+.35,str(q),ha='center',size=10,weight='bold')
    a.set_xticks(range(1,10));labels(a,'Slides in the address product','Swept area ÷ π')
done(f,'10-area','The 511 products attain the sharp bound for a linear area formula on every cut. The common action gains at rank 534 are 256 and 999/4 bits.')
pdf.close()
