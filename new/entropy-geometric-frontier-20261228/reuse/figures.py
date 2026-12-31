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
 'svg.hashsalt':'Obelisk-reuse','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REUSABLE RECEIPTS            •     '+n,fontsize=12,color=teal,weight='bold')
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
P=data('panel');C=data('cycle');T=data('native/coupling')
f=start('02','Which stage reveals the resident?','Rank six  •  launch 32, middle turn 16. Each column follows a real calculation on the declared profiles. The lanes are shown in audit order.')
for k,rec in enumerate(P[0]):
    a=axis(f,k,['E   /   five contacts','U   /   nine contacts'][k]);a.axis('off')
    a.set(xlim=(-.52,3.56),ylim=(-1.4,6.6))
    for i,v in enumerate(['Launch','Resident','Middle','Return']):a.text(i,6.2,v,ha='center',weight='bold',fontsize=12)
    for y,row in enumerate(rec['lanes']):
        a.plot(range(4),[5-y]*4,color='#afc3c8',lw=2)
        for j,v in enumerate(row):
            a.scatter(j,5-y,s=1030,color=red if v!=P[0][1-k]['lanes'][y][j] else teal,zorder=3)
            a.text(j,5-y,str(v),color='white',weight='bold',ha='center',va='center',zorder=4)
    a.text(1.5,-1.15,'Aggregate echo   '+str(rec['echo'])+'      •      Sign bit   '+str(rec['sign']),ha='center',weight='bold',fontsize=13)
done(f,'02-echo','Rust marks disagreement. An equal-profile copy passes the same arithmetic. Physical attachment needs a separate witness or enforced route.')

def xy(a,x,y,name,c):
    a.plot(x,y,lw=2.7,c=c,label=name)
def key(a,loc='best'):a.legend(frameon=False,loc=loc,fontsize=10)
e=np.linspace(0,.5,501);al=2*np.sqrt(e*(1-e))
f=start('03','Information left in a physical record','Left, one balanced binary question. Right, the same error allowance with a perfect contact but a compulsory revealing path on fraction ℓ of trials.')
a=axis(f,0,'Minimum leakage from the old row')
xy(a,e,(1-al)/2,'Coherent amplitude',teal);xy(a,e,.5-e,'Retained seed or stabilizer',blue)
xy(a,e,.5+0*e,'Always keep a perfect path',red);key(a);labels(a,'Worst error e','Leakage')
highlight(a,.2,.1,'1/10');highlight(a,.2,.3,'3/10')
a=axis(f,1,'Evidence cannot be softened afterwards')
l=np.linspace(0,1,1001);h=np.maximum(0,.6-l)
xy(a,l,.5*(1-np.sqrt(np.maximum(0,(1-l)**2-h*h))),'Coherent · e = 1/5',teal)
xy(a,l,np.maximum(.6,l)/2,'Retained seed · e = 1/5',blue);labels(a,'Permanently revealing fraction ℓ','Leakage');key(a,'upper left')
highlight(a,.6,.3,'Evidence alone suffices',(7,-23))
done(f,'03-evidence','In both models all preparation evidence is kept. The pure flag with amplitude ratio 2 to 1 requires access beyond a clean Boolean register.')

def R(n,d):return (np.sqrt(1-d)+np.sqrt((n-1)*d))**2/n
f=start('04','A later choice or a reusable answer','One protected uniform launch. A single legal name must answer every Boolean predicate consistently. The vertical axis is survival, so higher is better.')
for i,n in enumerate((32,512)):
    a=axis(f,i,['32 coefficient frames · supplied uniform law','512 phases · one active address'][i])
    xy(a,e,R(n,2*e*(1-1/n)),'Choose one · coherent',teal)
    xy(a,e,R(n,e),'One legal name · coherent',blue)
    xy(a,e,1/n+e,'One legal name · retained coins',red)
    labels(a,'Worst error per fixed predicate','Matched return');key(a,'upper left')
    a.axvline(.2,c=steel,lw=1,ls='--')
done(f,'04-choice','With only parities the two coherent tasks coincide. Requiring all Boolean evaluations on the same name makes singleton tests compulsory.')

f=start('05','Fresh answers and the price of a common stopping rule','The true sign is fixed. The required outputs are independent at error 1/5 given that sign. Shared tape evidence stays in the comparison.')
rows=T['1/5'];n=np.arange(1,11)
a=axis(f,0,'Apparatus overlap after each reply')
for y,c,label in [(np.array([float(Q(v['independent'])) for v in rows]),red,'Fresh controls'),([float(Q(v['preissued'])) for v in rows],blue,'Optimal preissued seed'),(.8**n,teal,'Independent coherent flags')]:
    xy(a,n,y,label,c);a.scatter(n,y,c=c,s=26)
a.set_yscale('log');labels(a,'Replies retained','Overlap · logarithmic');key(a)
a=axis(f,1,'Joint price through the cut')
a.bar(n-.19,[v['products'] for v in rows],.38,color=teal,label='Sign-dependent products')
a.bar(n+.19,[v['states'] for v in rows],.38,color=blue,label='Streaming controller states')
labels(a,'Replies so far','Count');key(a,'upper left')
done(f,'05-prefix','Controller states are necessary for optimal indefinite service. A single cached bit cannot supply the specified conditional independence.')

f=start('06','A signed period changes the answer','Demand order dividing 512 for every requested test at the released record. Rational posteriors and an estimate held for reuse are required.')
a=axis(f,0,'Orbit rank controls the shortest circuit')
x=[q[0] for q in C['rank_table'][:-1]];y=[q[1] for q in C['rank_table'][:-1]]
a.step(x,y,where='post',color=teal,lw=3);a.set_yscale('log',base=2)
highlight(a,265,4,'265 · four');highlight(a,511,512,'511 · 512',(-90,-3));labels(a,'Binary orbit rank','Circuit size t')
a=axis(f,1,'Scaled optimal return · 512 F')
xy(a,e,1+6*e,'Rank 265',teal);xy(a,e,1+2*np.minimum(.5,e*511/510),'Rank 511',blue)
xy(a,e,1+2*e,'Boolean closure',red);labels(a,'Error per comparison','512 × matched return');key(a,'upper left')
highlight(a,.2,2.2,'11/5');highlight(a,.2,1.4,'7/5',(-5,-25))
done(f,'06-recurrence','At full rank there is no circuit. The rank 511 and Boolean curves nearly agree. At e = 1/5 their exact unscaled values are 893/326400 and 7/2560.')

f=start('07','Same price, different folded areas','The eight possible undirected gaps on the 265-dimensional orbit. A point counts the balanced four-sets per 256 oriented starts.')
a=axis(f,0,'Which sign is unresolved?')
x=np.arange(16,129,16)
for i,c,nm in [(0,teal,'Four-slide sign'),(18,blue,'55/64 site')]:
    y=C['counts'][i];xy(a,x,y,nm,c);a.scatter(x,y,s=50,c=c)
a.set_xticks(x);a.set_ylim(182,205);key(a,'lower left');labels(a,'Low-point gap','Balanced starts')
highlight(a,80,186,'186');highlight(a,128,200,'200',(-15,12))
a=axis(f,1,'Return geometry across all 129 sites')
a.grid(False);im=a.imshow(C['counts'],origin='lower',aspect='auto',cmap='viridis',extent=[8,136,-.5,128.5])
a.set_xticks(x);labels(a,'Low-point gap','Site errors per orientation')
f.colorbar(im,ax=a,pad=.025)
done(f,'07-gap','For the original sign, U = C = (4/147) × 2e × balanced starts / 256. Each interior minimal deterministic-guess release has 1,024 distinct labels.')

f=start('08','A later cubic sees an unread phase','Uniform on the 32 abstract frames. Require a conditional error ceiling at every prefix of the five distinguishing tests. Use minimum leakage.')
u=1-2*e;pc=.5+u*(1+u**4)/4;pr=.5+u*np.maximum(1,(1+u**2)**2/2)/4
a=axis(f,0,'Best average success on (1, 6, 26)')
xy(a,e,pc,'Coherent receipt',teal);xy(a,e,pr,'Read transcript',red);key(a);labels(a,'Prefix error e','Success probability')
highlight(a,.2,.65,'13/20',(-64,-21));highlight(a,.2,2092/3125,'2092/3125')
a=axis(f,1,'Advantage in percentage points')
a.fill_between(e,100*(pc-pr),color=teal,alpha=.18);xy(a,e,100*(pc-pr),'',teal)
labels(a,'Prefix error e','Percentage points');highlight(a,.2,100*(2092/3125-.65),'1.944')
done(f,'08-future','Both policies have leakage 40951/100000 at e = 1/5. The advantage needs a joint measurement before classical readout.')

f=start('09','Two signs and a Clifford comparison','The signed multipliers always commute. Matching the scalar defect of either one leaves their joint four-letter product undetermined.')
x=np.arange(129);q=1-x/128
a=axis(f,0,'Fourth return on the installed packet')
xy(a,x,1+0*x,'Original signs',ink);xy(a,x,2*q*q-1,'Clifford word · real scalar',teal)
labels(a,'Site errors per orientation','Fourth return');key(a,'lower left');highlight(a,18,977/2048,'977/2048')
a=axis(f,1,'Minimum extra leakage on the refined record')
xy(a,x,(1-q*q)/2,'Sharp',blue);xy(a,x,(1-q*q)/10,'Coherent · e = 1/5',teal);xy(a,x,3*(1-q*q)/10,'Seed · e = 1/5',red)
labels(a,'Site errors per orientation','Leakage on active name');key(a,'upper left')
done(f,'09-wedge','At 55/64 the fourth-return shortfall is four times the sharp leakage 1071/8192. The wedge carrier is a supplied real representation.')


f=start('10','Two exact return angles reverse the entropy ordering','Rank 265 at error 1/5. Both optima use 1,024 released labels. The ordered four-slide phases and the eight active addresses are unchanged.')
a=axis(f,0,'Real and rational posterior laws')
c=np.cos(np.pi*np.arange(129)/256)
q=.75*(1-c);return4=(np.sqrt(1-q)+np.sqrt(3*q))**2
xy(a,q/1.5,return4,'Coherent · real masses',teal)
xy(a,q/1.5,1+4*q,'Rational or retained tape',blue)
highlight(a,.2,np.interp(.30,q,return4),'3.18739074449');highlight(a,.2,2.2,'11/5')
labels(a,'Error per comparison','512 × matched return');key(a,'lower right')
a=axis(f,1,'Change from gap 80 · millionths of a bit')
def ent(x):
    return 1-((1+x)*np.log2(1+x)+(1-x)*np.log2(1-x))/2
xx=np.arange(16,129,16)
w=(4/147)*np.array(C['counts'][0])/256
for nm,uu,cc,color in [('Rational',.4,.4,blue),('Real coherent',np.interp(.30,q,1-c*c),np.interp(.30,q[75:77],ent(c[75:77])),teal)]:
    sc=ent(np.sqrt(36/49+w*uu))+w*cc
    v=(sc-sc[4])*1e6
    xy(a,xx,v,nm,color);a.scatter(xx,v,c=color,s=36)
a.set_ylim(-53,42);a.set_xticks(xx);labels(a,'Common low gap','Change in S + C');key(a,'upper right')
done(f,'10-angles','Angles 75 and 76 in units of 2π/512 have orders 512 and 128. The upper hull uses 129 nodes. Integer bounds exclude all 109,166 surviving unequal triples.')
pdf.close()
