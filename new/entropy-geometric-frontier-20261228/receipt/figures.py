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
 'svg.hashsalt':'Obelisk-receipt','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          GEOMETRY OF DISCLOSURE            •     '+n,fontsize=12,color=teal,weight='bold')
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

D=json.loads(Path('../../mass/mass.json').read_text()); M=D['models']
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

def data(k):return json.loads(Path('../'+k+'.json').read_text())
E=data('equilibrium');P=data('path');K=data('challenge');a0=4/147
def g(x):
    p=np.clip((1+np.array(x))/2,1e-16,1-1e-16)
    return -p*np.log2(p)-(1-p)*np.log2(1-p)
def total(x):return g(np.sqrt(d*d+a0*(1-x*x)))+a0*g(x)
def title(a,x,y,s,c=teal):a.text(x,y,s,color=c,weight='bold',ha='center',va='center')
f=start('02','Where equilibrium moves when names survive','The simultaneous objective adds spectral entropy and conditional answer entropy. Each curve assumes the stated access.')
a=axis(f,0,'Unrestricted envelope at depth 6/7')
x=np.linspace(0,1-d*d,400);S=g(np.sqrt(d*d+x));C=g(np.sqrt(1-x))
for Y,c,l in [(S,blue,'S'),(C,teal,'C ceiling'),(C+S,ink,'Sum')]:a.plot(x,Y,color=c,label=l,lw=2.5)
a.axvspan(0,a0,alpha=.11,color=red);a.legend(loc='lower center',frameon=False,ncol=3)
highlight(a,13/98,2*g(np.sqrt((1+d*d)/2)),'U = V = 13/98',(12,12));a.set_ylim(-.08,.485)
labels(a,'Unresolved variance  U','Entropy   /   bits')
a=axis(f,1,'With all 294 names • active magnitude b')
x=np.linspace(0,1,500)
a.plot(x,total(x),color=teal,lw=2.8)
highlight(a,0,total(0.),'Counted',(5,24))
highlight(a,np.sqrt(112/151),total(np.sqrt(112/151)),'√(112/151)',(-93,11))
highlight(a,1,total(1.),'Full sign',(-83,-8))
a.set_ylim(.368,.3742);a.ticklabel_format(useOffset=False);labels(a,'Constant active magnitude  b','S + C   /   bits')
done(f,'02-equilibrium','Red band at left is the entire region accessible by further disclosure. Its original point has U = 4/147. The upper envelope ignores committed pure leaves.')
f=start('03','One retained comparison attains the finite ceiling','The odd middle case matters. A mean of 221/256 is closer in magnitude but forces unequal leaf sizes. Supporting tangents settle all partitions.')
a=axis(f,0,'The prescribed 512 phases in one address')
a.grid(False);a.set_xlim(-1,32);a.set_ylim(16,-1)
for i,b in enumerate(E['minus']):
    j,k=i%32,i//32
    a.scatter(j,k,marker='s',s=98,c=red if b else teal,linewidth=0)
    if E['mark'][i]:a.scatter(j,k,s=17,c='white',linewidth=0)
a.set_yticks([0,4,8,12,15],['0','128','256','384','480'])
labels(a,'Offset in chronological row','Phase at left')
a=axis(f,1,'Sharp comparison near the maximum')
x=np.linspace(.848,.872,240);opt=total(np.sqrt(112/151))
a.plot(x,(opt-total(x))*1e6,c=steel,lw=2,label='Constant magnitude')
for j in range(218,224,2):
    z=j/256;highlight(a,z,(opt-total(z))*1e6,str(j)+'/256',(-66,8) if j<222 else (9,6))
a.scatter([np.sqrt(112/151)],[0],color=blue,marker='D',s=38,zorder=12)
a.axvline(221/256,color=gold,lw=1.1,ls='--');a.text(.8637,5.45,'Odd case',color=gold)
a.set_ylim(-.47,8.6);labels(a,'Hypothetical common magnitude','Gap to weighted optimum   /   microbits')
done(f,'03-mask','Teal is plus, red is minus. White marks flip 18 of each sign. Each output has 238 agreeing and 18 disagreeing words. The orange line is infeasible at constant magnitude.')
f=start('04','What each disclosure costs','Same initial word throughout. The selected direction, requested address and declared lag precede a delayed comparison and a final mark.')
for side,field,xt in [(0,'gain','Decrease in signed defect'),(1,'info','Conditional information   /   bits')]:
    a=axis(f,side,['Variance acquired at each field','Entropy acquired at each field'][side])
    stages=P['paths'][0]['stages'][2:]
    Y=[float(Q(str(s[field])))for s in stages]
    a.barh(range(5),Y,color=colors[:5],height=.53);a.set_yticks(range(5),[s['name']for s in stages]);a.invert_yaxis()
    a.set_xlim(0,max(Y)*1.35)
    for i,t in enumerate(Y):a.text(t+max(Y)*.02,i,f'{t:.7f}',va='center',color=ink)
    a.tick_params(axis='x',labelrotation=12);a.locator_params(axis='x',nbins=4)
    labels(a,xt,'')
done(f,'04-budget','The name itself has already resolved 5/21 of the variance. All later gains are computed relative to the actual prefix. This is one specified policy.')
f=start('05','The delay that unmasks a free merger','Condition on the counted union of flats 0, 269 and address 0. Keep the first sign. Each point tests a new fixed delay on that same start.')
a=axis(f,0,'Extra defect for the next sign')
ys=[float(Q(v))for v in P['lag']]
a.scatter(range(512),ys,c=blue,s=10,alpha=.62);a.axhline(16481/73728,color=teal,lw=1.5)
highlight(a,133,ys[133],'22201/73728',(12,7));highlight(a,0,0,'Only zero lag')
a.set_ylim(-.02,.35);labels(a,'Lag modulo 512','Conditional variance gap')
a=axis(f,1,'After a constant prefix • active share')
x=np.arange(5);y=[1/3,1/3,1/5,1/9,0]
a.bar(x,y,color=[teal,teal,blue,blue,red],width=.62)
for i,s in enumerate(['1/3','1/3','1/5','1/9','0']):title(a,i,y[i]+.02,s)
a.set_xticks(x,['Start','0','2','256','258']);a.set_ylim(0,.42)
labels(a,'Last offset read in the four-answer panel','Posterior on a constant branch')
done(f,'05-delay','Mean gap at left is 16481/73728. On the right, active strings have odd parity. A constant fourth answer certifies a flat. A change certifies an active word.')
f=start('06','The trap in a selected comparison','Two positive flats exchange mass only in settings that omit them. Every selected pair looks balanced. Every setting has full conditional support.')
a=axis(f,0,'Positive flat masses in units of 1/294')
for i,(r,c,n) in enumerate([(1,blue,'Touches 1 or 2'),(1.5,teal,'Omits both'),(1+4378/8760,red,'Common input')]):
    a.bar(np.array([0,1])+.22*(i-1),[r,2-r],width=.195,color=c,label=n)
a.set_xticks([0,1],['Flat 1','Flat 2']);a.set_ylim(0,1.97);a.legend(ncol=2,loc='upper left',frameon=False)
labels(a,'Setting-conditioned and original laws','Relative mass')
a=axis(f,1,'Only two settings fail on the common input')
Y=[float(Q(y))*1e6 for _,y in K['fail']]
a.bar([0,1],Y,width=.5,color=red)
a.scatter([0,1],[0,0],s=70,c=teal,zorder=7)
for i,t in enumerate(Y):title(a,i,t+13,f'{t:.3f}',red)
a.set_ylim(-18,278);a.set_xticks([0,1],['4112','4113']);labels(a,'Setting index from zero','Additional defect   ×   10⁶')
done(f,'06-selection','Teal points are the selected results. Restricting attention to the commands that occurred can conceal a mismatch even with 4,380 positive selection probabilities.')
f=start('07','Two ways to audit what the transcript hides','Use equiprobable posterior splits. Parent endpoint masses are both 1/294. A shared change is invisible to ordinary area in expectation.')
a=axis(f,0,'Exact relative changes after disclosure')
x=np.linspace(0,.8,151)
for v,l,c in [(x*x/(1-x*x),'Reciprocal rise • both',ink),(x*x,'Area drop • opposite',red),(x*0,'Area drop • shared',teal)]:a.plot(x,v,label=l,c=c,lw=2.4)
a.legend(frameon=False,loc='upper left');labels(a,'Fractional change in endpoint masses','Expected change / original reading')
a=axis(f,1,'The 2,191-pair reciprocal certificate')
for i,n in enumerate(K['plus']):
    a.barh(i,512-n,color=red,height=.66)
    a.barh(i,n,left=512-n,color=teal,height=.66)
    a.text(525,i,str(n),va='center',color=teal,weight='bold')
a.axvline(256,color=ink,ls=':',lw=1.4);a.set_xticks([0,63,256,512]);a.set_xlim(0,605);a.invert_yaxis()
labels(a,'Negative (red) and positive (teal) events per address','Address')
done(f,'07-audit','For each address the displayed sign may vary with lag. Exactly 256 positive appearances would create a dependence. Ordinary area needs 4,381 contrasts.')
f=start('08','From the first comparison to a reusable receipt','Arrows record dependencies. The dotted connection requires a law and controlled measurements. No action is inferred from a maximum.')
a=f.add_axes([.035,.12,.93,.635]);a.set_xlim(0,3);a.set_ylim(0,3);a.axis('off')
for i,(name,body,c)in enumerate([
('Midnight • architecture','Cover, address, nine bits\n286 + 8 × 512 starts',ink),('F09 • compression','Signed answer and projection\nD = L*L   ·   U = E(1 − m²)',teal),('F10 • geometry','Balanced fibre, quarter turn\nVariance fold and entropy',blue),
('F11 • access','One retained preparation\nor a declared restoration',ink),('Causal budget','Chosen field, answer, receipt\nTwo prediction processes',teal),('Committed equilibrium','Weighted  √(112/151)\nDeterministic  55/64',blue),
('Controlled mergers','285 contrasts and rank 3\nSame input for each test',ink),('Robust release','Every binary recoding safe\nOnly activity can pass',teal),('All conditional crossings','Every output passes too\nNo word information',blue)]):
    x=i%3;y=2-i//3
    a.add_patch(FancyBboxPatch((x+.06,y+.115),.88,.77,boxstyle='round,pad=0.012,rounding_size=.024',ec=c,fc='#f2f7f7',lw=1.25))
    title(a,x+.5,y+.665,name,c)
    a.text(x+.5,y+.37,body,ha='center',va='center',color=steel,linespacing=1.5)
    if x:a.annotate('',(x+.055,y+.51),(x-.055,y+.51),arrowprops=dict(arrowstyle='->',lw=1.6,color=steel,linestyle=':'if i==1 else '-'))
    if i in [3,4,5,6,7]:a.annotate('',(x+.5,y+.89),(x+.5,y+1.11),arrowprops=dict(arrowstyle='->',lw=1.4,color=steel,linestyle=':'if i in [6,7] else '-'))
done(f,'08-dependence','The two bottom conclusions require the full fixed-reader bank. If choices depend on the input, the conditional experiment must be identified separately.')
pdf.close()
