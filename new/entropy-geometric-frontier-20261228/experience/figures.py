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
 'svg.hashsalt':'Obelisk-experience','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          EXPERIENCE 38            •     '+n,fontsize=12,color=teal,weight='bold')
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


read=lambda n:json.loads(Path('../'+n+'.json').read_text())
E=read('native/edges');R=read('fixtures/roles');L=read('limits');G=read('geometry');T=read('charge')
f=start('02','Two cuts through one production history','The left panel counts complete inventories. The right panel allows interruption at any point of an independent new block.')
a=axis(f,0,'All 63 meanings approach equal shares')
a.plot(range(1,7),[float(Q(t['spread'])) for t in L['rounds']],'-o',color=teal,lw=2)
a.axhline(1,color=steel,ls=':')
labels(a,'Completed depth','Largest / smallest positive count')
a.text(3,7.5,'One 512-start address\n14 inert zero profiles\n498 active seeds',color=teal)
a=axis(f,1,'Fair endpoints can hide large excursions')
for k,c in [(1,blue),(9,gold),(99,red)]:
    x=np.linspace(0,1,241)
    a.plot(x,np.minimum(x,1-x)*k/(1+k*x),color=c,lw=2.5,label='New / old = '+str(k))
a.set_ylim(-.02,1.05);key(a,'upper right')
labels(a,'Fraction of next block issued','Absolute mean after positive-first issue')
done(f,'02-cuts','Illustrative balanced block, unit events and a balanced past. For either sign orientation the worst cut is the end of the first sign group.')

f=start('03','The rare-contact threshold is strict','A service ratio compares actual children with accumulated fractions of ready pairs. The service test also requires the production score.')
import csv
a=axis(f,0,'Proper connected supports, ranks 4 and 6')
for rank,c,marker in [(4,red,'s'),(6,teal,'o')]:
    vs=[tuple(map(int,t)) for t in list(csv.reader(open('../closures.csv')))[1:] if int(t[0])==2**rank and int(t[2])]
    a.scatter([s for q,s,d,p,k in vs],[d/(2*p) for q,s,d,p,k in vs],s=[50+11*np.log(k) for *_,k in vs],marker=marker,color=c,label='Rank '+str(rank))
a.axhline(2/3,color=teal,ls=':');a.axhline(.75,color=red,ls=':')
a.set_ylim(.43,.8);labels(a,'Support size','Reciprocal peak amplification')
a.text(13,.687,'2/3 · 315 supports',color=teal);a.text(11,.76,'3/4 · 6 supports',color=red);key(a,'lower right')
a=axis(f,1,'A lawful history converging to twelve meanings')
j=np.arange(1,27)
for ar,c,t in [([int(x[2])/int(x[1]) for x in L['stages']],teal,'Share on the twelve'),([(int(x[3])-int(x[4]))/(int(x[3])+int(x[4])) for x in L['stages']],red,'Hit bias'),([1/float(Q(x[5])) for x in L['stages']],blue,'Inverse current amplification')]:
    a.plot(j,ar,color=c,lw=2,label=t)
a.set_ylim(-.12,1.23);key(a,'upper left');labels(a,'Stage k = 2ʲ, horizontal axis j','Actual stage endpoint')
done(f,'03-floor','Marker area grows with log multiplicity. The right curve in blue uses instantaneous opportunity for outsider 1. Its limit is 2/3. The floor concerns cumulative opportunity.')

f=start('04','The price of surviving a reversal','Every dot is an actual phase. The filter reads the endpoints of a directed step and pays only on genuine hits.')
for j,t in enumerate(['h','t']):
    a=axis(f,j,['Four slides · 54 paid steps per lap','Original · 62 paid steps per lap'][j])
    s=1-2*np.array(E[t]);p=np.array(E['records'][j]['pay'])
    for i,(ar,name,c) in enumerate([(s,'All',steel),(s*np.array(E['g']),'Hit',blue),(s*p,'Filtered',teal)]):
        a.scatter(np.where(ar)[0],1.25*(2-i)+ar[np.where(ar)[0]]*.18,c=[teal if z>0 else red for z in ar if z],s=6)
    pot=np.r_[0,np.cumsum(s*p)]
    a.plot(np.arange(513),-1.55+(pot-pot.min())/np.ptp(pot),c=blue,lw=1.6)
    a.set_yticks([-1.1,0,1.25,2.5],['Potential','Paid','Hit','All'])
    a.set_xlim(-3,516);a.set_ylim(-2,3.2);a.set_xlabel('Phase at departure')
    a.text(18,-1.89,'Potential range = '+str(int(np.ptp(pot))),color=blue)
done(f,'04-ring','Upper teal is positive, lower rust negative. A paid step and its inverse cancel. The potential bounds excess on every path, conditional on the declared filter.')

f=start('05','What the paired echo exposes','Historical four-slide sign, on the same 512 phases. The order comparison on qualifying pairs is always negative.')
for j,t in enumerate(['exists','all']):
    a=axis(f,j,['Pay once at a qualifying phase','Pay once per ordered qualifying pair'][j]);a.set_xlim(0,1)
    for k,(r,c) in enumerate([('6','E'),('6','U'),('8','E'),('8','U')]):
        data=R[r]['frames'][c]['stages']
        v=[sum(min(1,z['M'][15]) if t=='exists' else z['M'][15] for z in data if z['s']==s) for s in (1,-1)]
        b=v[0]/sum(v)
        a.barh(3-k,b,color=teal,height=.53);a.barh(3-k,1-b,left=b,color=red,height=.53)
        for u,strval in zip([.19,.81],v):a.text(u,3-k,str(strval),color=paper,ha='center',va='center',weight='bold')
    a.set_yticks(range(4),['8 U','8 E','6 U','6 E']);a.axvline(.5,color=ink,lw=1.5,ls='--')
    a.set_xlabel('Share in row · teal positive, rust negative')
done(f,'05-echo','In rank six, frame U misses positive starts 11 and 52, each fifteen times. At both ranks, paying all pairs destroys the conditional maximum in each frame.')

f=start('06','A single seed changes the available order signs','The four teal vertices generate ten profiles. One of the five missing grades in this space opens the specified silent mate.')
for j,star in enumerate(read('fixtures/seeds')):
    a=axis(f,j,['Origin square · volume 96','Historical chart · volume 204'][j]);a.axis('off');a.set_aspect('equal')
    a.set_xlim(-1.7,1.7);a.set_ylim(-1.52,1.5)
    pts=np.array([[-1,.8],[1,.8],[-1,-.25],[1,-.25]])
    def vertex(x,v,c):
        a.scatter(*x,s=1170,color=c,edgecolor=paper,zorder=5);a.text(*x,str(v),ha='center',va='center',weight='bold',color=paper,zorder=6)
    for ix,x in enumerate(pts):
        for y in pts[:ix]:a.plot(*zip(x,y),color=red if (y[1]!=x[1]) else ink,lw=2,zorder=0)
    for x,v in zip(pts,star['G']):vertex(x,v,teal)
    w=star['w'];vertex(np.array([0,-1.08]),w,blue)
    for x,v in zip(pts[2:],star['G'][2:]):
        a.annotate('',xy=(x[0],-1.08),xytext=(x[0],-.25),arrowprops=dict(arrowstyle='-|>',lw=1.8,color=steel))
        a.plot([0,x[0]],[-1.08]*2,color=blue,lw=2);vertex([x[0],-1.08],w^v,gold)
    a.text(0,1.27,'First sum '+str(star['G'][0]^star['G'][1]),ha='center',color=blue)
    a.text(0,-1.48,'Tap phases for volume   '+', '.join(map(str,star['seeds'][str(w)])),ha='center',color=steel)
done(f,'06-star','The rust edges are the four cross hits. Replacing the second pair by the gold pair silences all four and leaves its XOR fixed. The tap is an input opportunity only.')

f=start('07','One issued output, two possible histories','Every first pair stays fixed. A matching of eligible second parents can be switched in pairs of slots.')
box(f,.06,.565,.23,.13,'Fixed first contact','p, q   →   y = p + q')
box(f,.39,.565,.23,.13,'Silent order','r, s   →   t = w + y',blue)
box(f,.72,.565,.21,.13,'Same output','B(p, r) = 0    •    Z = +1',blue)
box(f,.39,.293,.23,.13,'All-one order','r + y, s + y   →   t',red)
box(f,.72,.293,.21,.13,'Same output','B(p, r + y) = 1   •   Z = −1',red)
arr(f,.29,.63,.386,.63);arr(f,.29,.61,.386,.36);arr(f,.62,.63,.716,.63);arr(f,.62,.36,.716,.36)
f.text(.062,.39,'4,032 issued acts',weight='bold',fontsize=15);f.text(.062,.34,'480 comparisons',fontsize=14)
f.text(.064,.16,'Rank 6    /    30 sums × 8 switches = 240 bits                       Rank 8    /    126 sums × 32 switches = 4,032 bits',weight='bold',color=teal,fontsize=14)
done(f,'07-trace','Receipt bound for exact late queries in the switch family. Fairness is a theorem for the complete join. Temporal adjacency alone permits a constant sign.')

f=start('08','The full range behind one child trace','For two equally occupied labels with means a and b, d = |a + b| / 2 and v = |a − b| / 2.')
a=axis(f,0,'Allowed folded radii')
x=np.linspace(0,1,500);a.fill_between(x,2*x-x*x,1,color=teal,alpha=.16)
a.plot(x,2*x-x*x,c=teal,lw=2,label='Two-label lower edge')
a.plot(x,(1+x*x)/2,color=gold,lw=2,label='Equal variance')
a.plot(np.sqrt(x-3*x*x/64),x,color=red,lw=2,label='Historical shell')
highlight(a,6/7,16/21,'Counted',(-80,6));a.set_xlim(-.03,1.04);a.set_ylim(-.02,1.06);labels(a,'Depth d','Folded r²');key(a,'lower right')
a=axis(f,1,'Balanced opposite biases, d = 0')
def g(x):
    u=np.clip((1+x)/2,1e-15,1-1e-15);return -u*np.log2(u)-(1-u)*np.log2(1-u)
c=g(np.sqrt(1-x));s=g(np.sqrt(x))
for z,col,tag in [(c,teal,'Conditional C'),(s,blue,'Spectral S'),(s+c,gold,'S + C')]:a.plot(x,z,lw=2.3,c=col,label=tag)
highlight(a,.5,2*g(2**-.5),'r² = 1/2',(-24,9));a.set_ylim(0,1.36);key(a,'lower center');labels(a,'Folded r² = U','Bits')
done(f,'08-region','The green region is exact for two equally exposed labels. The counted point lies outside it. Keeping all child sums opens a different region.')

f=start('09','Even the counted coordinates can be reproduced','Seven periods suffice in both ranks. Each negative fraction uses n switch slots out of K per retained sum. Zero entries are omitted.')
for j,rk in enumerate(['6','8']):
    a=axis(f,j,'Rank '+rk+'   /   K = '+str(G[rk]['den'])+'   /   C = '+['0.042012','0.032871'][j]+' bit')
    z=[k for k in G[rk]['neg'] if k];y=np.arange(len(z))+1
    a.bar(y,np.array(z)/G[rk]['den'],color=teal)
    for i,b in zip(y,z):a.text(i,b/G[rk]['den']+.028,str(b),ha='center',color=ink)
    a.set_ylim(0,1.22);a.set_xticks(y);labels(a,'Nonzero label in order','Negative fraction')
    a.text(1,1.13,'d = 6/7     U = 4/147     r² = 16/21',weight='bold',color=blue)
done(f,'09-counterfeit','Packet conditional entropy = 4/147 bit. Matching U and C would require a noninteger number of fair cells. Neither retelling recovers the whole signed law.')

f=start('10','Forty-five meanings can imitate fifteen','A ten-vertex complete graph represents the exceptional component. Each edge is one attained grade. Neither set of five vertices is attained.')
a=axis(f,0,'10 old + 25 crossing + 10 shifted edges')
a.axis('off');a.set_aspect('equal')
p=np.arange(5)*np.pi*2/5+.3
pts=np.c_[np.cos(p),np.sin(p)]
for i in [0,1]:
    arr1=pts+[i*3,0]
    for ii,xx in enumerate(arr1):
        for yy in arr1[:ii]:a.plot(*zip(xx,yy),color=[teal,red][i],lw=2.1)
        if not i:
            for yy in pts+[3,0]:a.plot(*zip(xx,yy),color=blue,lw=.8,alpha=.52)
    a.scatter(*arr1.T,s=130,color=paper,edgecolor=[teal,red][i],lw=2,zorder=4)
    a.text(3*i,-1.44,['Five hidden axes','Five complementary shifts'][i],ha='center',weight='bold',color=[teal,red][i])
a.text(1.5,1.62,'Every single axis hits 24 / 45 = 8 / 15',ha='center',color=blue,weight='bold')
a=axis(f,1,'How many successive taps suffice?')
for j,(name,c) in enumerate([('Origin 96',red),('Historical 204',teal)]):
    runs=read('axis')[j]['starts']
    z=np.arange(1,17)
    a.bar(z-.19+.38*j,[runs.count(k) for k in z],width=.38,color=c,label=name)
a.set_xticks(z);key(a);labels(a,'First window with any true axis derivable','Cyclic starting phases')
done(f,'10-axes','The ambient reader sees the same single-axis law. One old edge has hit rate 16/45 instead of 8/15. Windows assume every new tap is enlisted.')
f=start('11','What is needed for a physical claim','Each arrow uses the stated input. Three independent routes meet only under an explicitly identified observation.')
for y,l,m,n,c in [
(.63,('F00–07 · incidence','Source, hits, fusion'),('Origin + PairFold','Actual operands and return'),('F18 · order test','Reference still required'),teal),
(.415,('C087–088 · production','Pair ledger and progress'),('A–C · time test','Service or causal matching'),('Occurrence cells','Specify exposure and labels'),blue),
(.20,('F08–10 · signed fold','Cone, radius and loss'),('C132 · compression','Use that same law and sign'),('F11 · late use','Retained receipt and cost'),gold)]:
    for x,pair in zip([.055,.377,.70],[l,m,n]):box(f,x,y,.25,.112,*pair,c)
    for x in [.305,.627]:arr(f,x,y+.056,x+.066,y+.056,c)
arr(f,.83,.625,.83,.536,red);arr(f,.824,.407,.575,.319,red)
f.text(.066,.11,'Red links require an actual joined record. The shared ledger does not certify them by naming the branches.',color=red,weight='bold')
done(f,'11-dependencies','Original evidence → Report 37 → installed controls → Report 38. The missing link is testable by substitution, no-act and alternative-order controls.')
pdf.close()
