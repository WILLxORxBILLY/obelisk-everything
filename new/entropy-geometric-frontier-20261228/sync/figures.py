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
 'svg.hashsalt':'Obelisk-sync','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          WHICH RETURN            •     '+n,fontsize=12,color=teal,weight='bold')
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
N=data('native/words')[0];C=data('ceiling')['rows'];P=data('pair/data');B=data('spin')
def g(x):
    p=np.clip((1+np.array(x))/2,1e-16,1-1e-16)
    return -p*np.log2(p)-(1-p)*np.log2(1-p)
def legend(a):a.legend(frameon=False,fontsize=10,loc='best')
f=start('02','A closed path can leave a moved reader','Each chart uses the actual alternating installation. Every prepared input returns after 512 advances in both implementations.')
a=axis(f,0,'Rank of the residual after a power of two')
for key,c,name in [('ranks',red,'Original · 527 turns'),('repair',teal,'Lift · 528 turns')]:
    a.plot(range(11),N[key],label=name,color=c,lw=2.2,marker='o',ms=5)
a.set_xticks(range(11),[str(1<<i)for i in range(11)],rotation=43)
labels(a,'Advances','Moved dimensions');legend(a)
highlight(a,9,16,'16',(-38,18))
a=axis(f,1,'Exact reader return on the original carrier')
x=np.arange(235,266);a.plot(x,x+263,color=blue,lw=2.4)
a.axhline(512,ls='--',color=teal)
a.axvspan(249.5,266,color=red,alpha=.075)
highlight(a,249,512,'249  /  512',(-85,15));highlight(a,259,522,'Four slides',(-94,8))
a.set_xlim(235,266);labels(a,'Cyclic rank of the answer trace','Jordan chain length')
done(f,'02-return','The full 527-turn map has order 1,024. Its synchronized replacement uses one additional hyperbolic pair. Neither period is a constraint on JT.')

f=start('03','The price of a returning comparison','A single address contains 256 opposite pairs. Only the low eight phase bits survive a synchronized linear read on the original carrier.')
for i in range(2):
    a=axis(f,i,['Private decoder · three labels','Public linear bank · eight labels'][i])
    for j in range(256):
        c=C[i]['labels'][j];x=j%16;y=15-j//16
        a.scatter(x,y,s=186,marker='s',color=colors[c%7] if c<7 else ink,alpha=.93)
        if j%4<2:a.scatter(x,y,s=16,color=paper)
    a.grid(False);a.set_xlim(-1,16);a.set_ylim(-1,16);a.set_yticks([15,10,5,0],[0,5,10,15])
    labels(a,'Low four bits','Pair row')
    a.set_xticks([0,5,10,15])
    a.text(.5,-.172,'S + C = %.12f bits'%C[i]['total'],ha='center',transform=a.transAxes,color=ink,weight='bold')
done(f,'03-pairs','Colors identify retained labels within each design. A white center marks a pair with opposite true signs. The strict gap is certified by integer intervals.')

f=start('04','Equality by a transverse split','The chosen quantum instrument starts at 6/7. Its two outcomes have squared length 16/21 and nonzero, opposite transverse components.')
a=axis(f,0,'Weak measurement followed by feedback')
a.set_aspect('equal');a.plot(np.cos(theta),np.sin(theta),color=blue,lw=1.6)
a.plot(r*np.cos(theta),r*np.sin(theta),color=steel,ls='--')
z=np.sqrt(4/39);y=d*np.sqrt(1-z*z)
for t0 in [-1,1]:
    a.plot([d,y],[0,t0*z],color=gold,lw=1.7)
    a.scatter(y,t0*z,color=gold,s=47);a.scatter(d,t0*s,color=teal,s=62)
    a.annotate('',xy=(d,t0*s),xytext=(y,t0*z),arrowprops=dict(arrowstyle='->',lw=1.5,color=teal))
a.plot([d,d],[-s,s],color=teal,lw=2);a.scatter(d,0,color=ink,s=64)
a.text(.555,.355,'Before rotation',color=gold);a.text(.92,.157,'Output',color=teal)
a.text(.59,-.05,'Parent',color=ink)
a.set_xlim(.46,1.08);a.set_ylim(-.42,.42);labels(a,'Axial mean','Transverse mean')
a=axis(f,1,'Sharp gain at fixed old radius')
t=np.linspace(0,1-d*d,301)
a.plot(t,g(d)-g(np.sqrt(d*d+t)),c=teal,lw=2.6,label='Holevo cost')
a.plot(t,1-g(np.sqrt(t)),c=blue,lw=2.6,label='Accessible for the binary pair')
highlight(a,4/147,B['transverse'],'4/147',(-4,30));legend(a);labels(a,'Squared displacement v','Bits')
done(f,'04-split','Equal lengths give the sharp cost. This independent state preparation uses the counted coordinates. On the original packet, acquisition instead shrinks the folded disk.')

f=start('05','Equality can fail to give a physical recovery','The positive spin projection preserves every listed mean. Its behavior with an ancilla depends on the discarded operators.')
a=axis(f,0,'Largest completely positive scaling')
bars=['Two axes','Pauli triple','Both triples','Five axes']
a.bar(range(4),[.5,1,1/3,1/3],color=[teal,blue,red,gold],width=.6)
for i,(s0,y) in enumerate(zip(['1/2','1','1/3','1/3'],[.5,1,1/3,1/3])):a.text(i,y+.026,s0,ha='center',weight='bold')
a.set_xticks(range(4),bars);a.set_ylim(0,1.15);a.set_ylabel('Retained fraction of all means')
a=axis(f,1,'Opposite Pauli triples · sector probabilities')
for i,v0 in enumerate([[.5,.5],[.75,.25]]):
    a.bar(np.arange(2)+.34*i-.17,v0,width=.32,color=colors[i],label=['Canonical','Same means, same cost'][i])
a.set_xticks([0,1],['First sector','Second sector']);legend(a);a.set_ylim(0,1)
done(f,'05-channel','The six means are ±3/5 along the three axes. Neither direction of exact channel conversion can change the central weights at equality.')

f=start('06','Ten independent coordinates in the sealed walk','Calibrate one attempted move of the folded pair per tick. The actual tap at cut k reports the cumulative vertical mass through bin k.')
for i,plan in enumerate(P['plans'][:2]):
    a=axis(f,i,['Peer installation · determinant −12','New installation · determinant −270'][i])
    matrix=np.array([P['rows'][t-1][j]for t,j in plan['queries']])
    a.imshow(np.log1p(matrix),cmap='GnBu',aspect='auto',vmin=0)
    for (y,x),q in np.ndenumerate(matrix):
        if q:a.text(x,y,q,ha='center',va='center',color=ink if q<6 else paper,weight='bold',fontsize=10)
    a.set_xticks(range(10),['%d%d'%tuple(c)for c in P['coords']])
    a.set_yticks(range(10),['%d · %d'%tuple(c)for c in plan['queries']]);a.grid(False)
    labels(a,'Initial square','Tick · cut')
done(f,'06-taps','Matrix entries are scaled by 4 to the power of the tick. With the same three-site budget, the earliest four-tick schedule raises guaranteed separation sixfold.')

f=start('07','A useful decision can hide an entropy loss','Drive the 81-unit table by ten successive filtered sites of the original rank 259 installation. The phase is fixed at preparation.')
rows=P['packet']['prefix'];x=np.arange(11)
a=axis(f,0,'Initial sign after each authenticated prefix')
a.plot(x,[v['total']for v in rows],color=teal,lw=2.4,marker='o')
highlight(a,1,rows[1]['total'],'Peak',(-5,12))
a.set_xticks(x);labels(a,'Captured sites','S + C in bits');a.set_ylim(.3683,.3742)
a=axis(f,1,'Best sign prediction · active inputs')
a.plot(x[1:],[float(Q(v['success']))for v in rows[1:]],color=blue,lw=2.4,marker='o')
highlight(a,6,119/128,'119/128',(-50,12));highlight(a,10,247/256,'247/256',(-80,0))
a.set_xticks(x[1:]);a.set_ylim(.925,.97);labels(a,'Captured sites','Probability correct')
done(f,'07-packet','A first retained site gives the optimum. Every further distinct tap among the ten breaks it. The full retained history has 245 labels with a largest phase fibre of 17.')

f=start('08','The value of a quantum copy depends on timing','Independent calibrated bits, with one requested index hidden until after b taps. Quantum curves allow one additional five-qubit system.')
a=axis(f,0,'Worst case with a private random subset')
for i,k0 in enumerate(['Classical taps','Measure before index','Measure after index']):
    v0=[]
    for j in range(11):
        l=10-j
        v0.append(1 if not l else j/10+l/20*(1+[0,1/np.sqrt(10*l),1/np.sqrt(10)][i]))
    a.plot(x,v0,color=colors[i],lw=2.2,label=k0,marker='o',ms=4)
legend(a);a.set_xticks(x);labels(a,'Paid taps b','Success probability')
a=axis(f,1,'Without a copy at the answering party')
for i,k0 in enumerate(['chi','public','I']):
    a.plot(x,[v[k0]for v in P['prices']],label=['Private · Holevo','Public · Holevo','Private · classical'][i],lw=2.2,color=colors[i],marker='o',ms=4)
a.set_yscale('symlog',linthresh=.1);legend(a);a.set_xticks(x);labels(a,'Paid taps b','Bits · logarithmic above 0.1')
done(f,'08-prices','All curves assume the additional preparation. The full word takes 10 classical bits. Its quantum encoding has Holevo information 1 bit and accessible information 0.076501459 bit.')

f=start('09','Which permission makes the difference?','Each arrow requires the specific intervention or comparison listed in the study. Separate the old record, the acquired label and the next service.')
a=f.add_axes([.035,.105,.93,.62]);a.set_xlim(0,1);a.set_ylim(0,1);a.axis('off')
for j,row in enumerate([['F09 · signed loss','F10 · quarter turn','F11 · carrier','Actual selector'],['527 turns','512 phases','Reader returns?','Rank at most 249'],['PairFold tap','Actual site and tick','Required label','Future decision'],['Question means','Positive projection','Equality test','Sector weights']]):
    c=colors[j];y=.88-.25*j
    for i,name in enumerate(row):
        x=.115+.255*i
        a.add_patch(FancyBboxPatch((x-.098,y-.073),.196,.146,boxstyle='round,pad=.006',ec=c,fc='#f0f6f5'))
        a.text(x,y,name,color=ink,ha='center',va='center',weight='bold',fontsize=12)
        if i:a.annotate('',xy=(x-.105,y),xytext=(x-.15,y),arrowprops=dict(arrowstyle='->',color=c,lw=1.6))
done(f,'09-chain','Reading a value, acting on the registered input, keeping the evidence and returning the joint instrument are different requirements.')
pdf.close()
