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
 'svg.hashsalt':'Obelisk-process','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          PROCESS 37            •     '+n,fontsize=12,color=teal,weight='bold')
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
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The blue ring is the inner setpoint of the cone.')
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

def key(a,loc='best'):a.legend(frameon=False,loc=loc,fontsize=10)
def box(f,x,y,w,h,title,sub,c=teal):
    f.add_artist(FancyBboxPatch((x,y),w,h,boxstyle="round,pad=.006,rounding_size=.008",fc=c+'0F',ec=c,lw=1,transform=f.transFigure))
    f.text(x+.012,y+h*.62,title,color=c,weight='bold',fontsize=13)
    f.text(x+.012,y+h*.2,sub,fontsize=11)
def arr(f,x,y,u,v,c=steel):
    from matplotlib.patches import FancyArrowPatch
    f.add_artist(FancyArrowPatch((x,y),(u,v),arrowstyle='-|>',mutation_scale=15,color=c,lw=1.3,transform=f.transFigure))

def dat(f):return json.loads(Path('../'+f+'.json').read_text())
p=dat('../marked/data');v=dat('visits');z=dat('audit');rounds=dat('rounds')
def mid(a):a.axhline(0,c=ink,lw=.7)
f=start('02','Why two rounds are enough','An actual rank-six edge. Take w = 1 and a = 4. The comparison H consists of all neighbours of a.')
B=p['B']
def test(x,y):return sum(((x>>i)&1)*(c&y).bit_count()for i,c in enumerate(B))%2
w=1;b=4
H=[i for i in range(64)if test(i,b)]
u=next(i for i in H if test(w,i)and i!=w^b)
y=next(i for i in H if test(w,i)and test(u,i))
for i,(x1,x2,c)in enumerate([(y,u,teal),(w^b,u^b,red)]):
    ypos=.599-.289*i
    box(f,.32,ypos,.198,.106,'via '+str(x1),'positive contact',c)
    box(f,.627,ypos,.288,.106,'endpoint '+str(x2),f'weight ratio     x[{x2}] / x[{x2^b}]',c)
    arr(f,.23,.502,.31,ypos+.054,c);arr(f,.53,ypos+.054,.615,ypos+.054,c)
box(f,.058,.447,.161,.11,'start  1','mate  5',blue)
arr(f,.772,.587,.772,.43)
f.text(.785,.50,'reciprocals',color=steel,weight='bold')
f.text(.06,.162,'256 paths     /     15 disjoint reciprocal pairs     /     at least 15 terms at or below 1',weight='bold',fontsize=17)
done(f,'02-paths','On each edge the second ratio is a positive average. Positive support makes the largest edge ratio strictly contract unless all shares coincide.')
f=start('03','A growing inventory can settle in proportion','Exact once-only inventories from the six taps. Zero has no positive partners and is omitted from the 63 bars.')
a=axis(f,0,'Share of each meaning')
for t,c in [(0,steel),(1,red),(4,teal),(10,blue)]:a.plot(range(1,64),rounds['once'][t]['p'],color=c,lw=1.25,label='depth '+str(t))
a.set_ylim(0,.038);a.legend(loc="upper center",ncol=2,fontsize=9,frameon=False);labels(a,'Decimal profile','Fraction of nonzero inventory')
a=axis(f,1,'Excess of the largest edge ratio over one')
for m,c,s0 in [('map',gold,'o'),('once',teal,'+'),('repeat',red,'x')]:
    a.semilogy([r['k']-1 for r in rounds[m]],s0+'-',color=c,label=m,mfc='none',ms=7)
labels(a,'Depth or round','K − 1   ·   log scale');key(a)
done(f,'03-rounds','The three curves nearly coincide. The exact once-only inventory needs 7,155 bits at depth 10. The first generation contains 62,216 actual production slots.')
f=start('04','The same complete trees, two different cuts','Serial production in one six-bit bank. The first sign in each late batch alternates. The observer counts either signed visits or entire levels.')
a=axis(f,0,'A late batch under an admissible order')
for t,c in [(3,red),(4,teal),(7,blue),(8,gold)]:
    X,Y=np.array(v['batches'][t-1]).T
    a.plot(X,Y,'o-',c=c,mfc=paper,label='level '+str(t))
mid(a);key(a);labels(a,'Fraction of final inventory reached','Running signed mean')
a=axis(f,1,'Stopping in the middle changes the limit')
for j,c,t in [(2,red,'favoured sign exhausted'),(3,teal,'level complete')]:
    a.plot(range(1,9),[r[j][1]for r in v['batches']],'o-' if j==3 else 'o',c=c,label=t)
key(a,'lower left');a.set_ylim(-1.6,1.15);labels(a,'Level','Signed mean at cut')
done(f,'04-schedule','Lines at left join exact inventory cuts. The late segment first serves all equal-height pairs with one sign. Every pair eventually acts.')
f=start('05','A second use of the same colour','Record 10 updates by exchanging labels 1 and 2 on projected calibration. Compare its fibres under three actual or limiting readings.')
for i,(name,k0,cnts) in enumerate([('512 starts','phase',[(63,63),(96,96),(97,97)]),('63 meanings','all',[(5,8),(13,12),(13,12)]),('32 hits','hit',[(4,4),(6,6),(6,6)])]):
    a=f.add_axes([.064+.316*i,.22,.244,.45]);a.set_title(name,loc='left',pad=37,fontsize=15,weight='bold')
    a.set_xlim(-.8,2.8);a.set_ylim(0,1);a.set_xticks(range(3),['0','1','2']);a.set_xlabel('Visible label')
    for j,(l,r0)in enumerate(cnts):
        q=l/(l+r0);a.bar(j,q,.64,color=teal);a.bar(j,1-q,.64,bottom=q,color=red)
        for yy,n in [(q/2,l),((q+1)/2,r0)]:a.text(j,yy,str(n),ha='center',va='center',color='white',weight='bold',fontsize=14)
    a.axhline(.5,c=ink,ls=':',lw=1.4)
    a.text(.02,1.05,'U = '+['1','20224 / 20475','1'][i],transform=a.transAxes,color=steel)
done(f,'05-colours','Positive counts in teal, negative in rust. Hit is B(63,X) = 1. The 31 refusals must be kept separately if refusal is observable.')
f=start('06','A public comparison sees a different tag law','Uniformity here means equal weights on all attained tags within each nonempty public cell. Each column represents one public rank.')
for i,cols in enumerate([[1,2,4],[5,6,7]]):
    a=axis(f,i,['Uniform conditional tag','Fair four-slide sign and descent'][i]);xx=np.arange(7)
    for j,l in enumerate(cols):
        row=np.array(z['ranks'])[:,l]
        a.bar(xx+(j-1)*.26,row,.25,color=[red,teal,blue][j],label=['phase','63 meanings','hits','phase','hits','D descends'][i*3+j]+'  ·  '+str(sum(row)))
    a.set_yscale('log');a.set_ylim(.6,5000);key(a,'upper right');labels(a,'Rank of public mask span','Number of spaces   ·   log scale')
done(f,'06-tags','The five records fixing every tag are included. The empty cell is ignored. A single remaining tag always has a uniform law on its support.')

f=start('07','The first public clock bit costs area','A reusable quotient of a single 512-cycle is phase modulo a divisor. Every nonconstant quotient remembers parity.')
a=axis(f,0,'Mean unresolved area within one address')
for j,c in [(0,blue),(1,red)]:
    a.plot(range(10),[float(Q(l[j]))for l in z['lag']],'o-',c=c,label=['Original sign','Four slides'][j])
key(a,'lower left');a.set_xticks(range(10),[2**j for j in range(10)]);labels(a,'Number of phase classes','U on the active address')
a=axis(f,1,'Signed imbalance of chronological prefixes')
for field,c in [('t',blue),('h',red)]:
    a.plot(np.r_[0,np.cumsum(1-2*np.array(p[field]))],c=c,lw=1.3,label=['Original','Four slides'][field=='h'])
mid(a);key(a);labels(a,'Phases visited from 0','Positive minus negative count')
done(f,'07-quotients','Even and odd phases give 118 : 138 and 138 : 118 for the four-slide sign. The first loss is 25 / 4096 of the active area.')
f=start('08','Every edge can be used while the sign locks','After k² bounces at edge 36, traverse one lap each way and another forward lap. Repeat from k = 1 to 96.')
a=axis(f,0,'Departure means and signed edge means')
Z=np.array(v['hist'])
for j,c in [(1,teal),(2,red)]:a.plot(range(1,97),Z[:,j]/Z[:,0],lw=2.2,c=c,label=['four slides','original'][j-1])
a.axhline(0,c=blue,lw=2,ls='--',label='both edge currents');key(a);labels(a,'Completed blocks','Signed answer mean')
a=axis(f,1,'Where the 746,528 departures occurred')
ix=np.arange(29,45)
a.bar(ix,[288+299536*(i in [36,37]) for i in ix],color=[red if i in [36,37]else steel for i in ix])
a.axhline(96,c=blue,lw=2,ls='--');a.set_ylim(50,850000);a.set_yscale('log');labels(a,'Phase near the repeated edge','Visits and net flow   ·   log scale')
a.text(36.5,406000,'299,824 each',ha='center',color=red,weight='bold')
done(f,'08-current','All forward edge bins have net count 96. Unsigned departure counts outside the two favoured phases equal 288. Oriented flow needs matching inverse edges.')
f=start('09','One raw seed per word can recover the crossing','A conditional installation of nine hyperbolic pairs. Only observed active windows receive phase readings. Flat output ignores the second field.')
for i,(title,sub,col)in enumerate([('4,382 seeds','name and window',ink),('262,143 meanings','all nonzero pairs',blue),('150,528 accepted','names 1 to 294',teal)]):
    box(f,.052+.328*i,.591,.23,.119,title,sub,col)
for j in [0,1]:arr(f,.29+j*.328,.65,.366+j*.328,.65)
a=f.add_axes([.06,.242,.89,.18])
a.set_xlim(0,262143);a.set_ylim(0,1);a.axis('off')
for l,r0,c,lab in [(0,146432,teal,'286 inert flat reports × 512'),(146432,150528,red,''),(150528,262143,steel,'111,615 out of range')]:
    a.add_patch(Rectangle((l,.16),r0-l,.68,facecolor=c))
    a.text((l+r0)/2,.5,lab,ha='center',va='center',color='white',fontsize=14,weight='bold')
a.text(148480,1.15,'8 addresses × 512 active words',ha='center',color=red,weight='bold')
f.text(.059,.153,'17 bits can supply at most 131,071 nonzero inputs.    /    One 18-bit affine hit supplies only 131,072.',fontsize=14)
done(f,'09-window','The range test and the carrier are supplied. The limiting masses are proved by positive closure and contraction. Refusals are excluded from this observation.')
f=start('10','The crossing and the entropy equilibrium differ','The gold envelope bounds the sum S + C. The classical joint entropy is H(record) + C.')
def gg(x):
    a=np.clip((1+x)/2,0,1)
    return -a*np.log2(a.clip(1e-50))-(1-a)*np.log2((1-a).clip(1e-50))
a=axis(f,0,'Fixed depth d = 6/7 with flats retained')
x=np.linspace(0,4/147,101);S=gg(np.sqrt(d*d+x))
a.plot(x,S,c=blue,label='Spectral S');a.plot(x,x,c=teal,label='Conditional lower bound')
a.plot(x,4/147*gg(np.sqrt((1-x*147/4).clip(0))),c=red,label='Conditional upper bound')
highlight(a,x[-1],x[-1],'Crossing',(-74,13));key(a,'center');labels(a,'Unresolved U','Entropy in bits')
a=axis(f,1,'On the limiting top disk at d = 0')
x=np.linspace(0,1,181)
for line,c,label in [(gg(np.sqrt(x)),blue,'S'),(gg(np.sqrt(1-x)),teal,'C ceiling'),(gg(np.sqrt(x))+gg(np.sqrt(1-x)),gold,'S + C ceiling')]:a.plot(x,line,color=c,label=label,lw=2)
highlight(a,.5,2*gg(np.sqrt(.5)),'U = 1/2');key(a,'lower center');a.set_ylim(-.05,1.37);labels(a,'Unresolved U = r²','Bits')
done(f,'10-entropy','The conditional upper curves require a common absolute mean on all relevant cells. The top-disk optimum requires irrational conditional biases.')
f=start('11','Which dependencies reach the crossing?','Each row requires its own operation and observation. The top and bottom rows agree on the counted law only with the stated readout.')
for j,line in enumerate([
    [('T04   •   F08–F11','signed return and fold'),('Fixed counts','294 names and 512 phases'),('Counted crossing','d = 6/7     U = 4/147')],
    [('Six taps   •   F18','X and projected D'),('Conserved mask 51','Δ ≠ 0   +   fusion reuse'),('Disclosure','or constant on nonzero')],
    [('Enlisted trees','positive pair once'),('Height certificate','H > max(d, h₀) + 2'),('Equal census limit','63 gives 31 : 32')],
    [('Larger installation','nine hyperbolic pairs'),('Same tree theorem','full positive closure'),('Accepted range','150,528 → original law')]]):
    yy=.62-.161*j
    for i,(title,sub) in enumerate(line):box(f,.048+.327*i,yy,.245,.11,title,sub,[ink,red,blue,teal][j])
    for i in range(2):arr(f,.301+.327*i,yy+.055,.363+.327*i,yy+.055)
done(f,'11-dependencies','A closed census and actual visit frequencies can differ under identical permissions and costs. Contract, causal evidence and exposure all matter.')
pdf.close()
