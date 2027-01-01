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
 'svg.hashsalt':'Obelisk-service','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REUSE 40            •     '+n,fontsize=12,color=teal,weight='bold')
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

p=read("phase");L=p['laws'];H=read('hybrid');run=read("local")
def g(x):
    import math
    return sum(-v*math.log2(v)for v in ((1+x)/2,(1-x)/2) if v>0)
def entropy(c):
    return sum((a+b)*g((a-b)/(a+b))for k,a,b in c['cells'])/512
f=start('02','Two ways to keep the first sign','Actual target grades on the two pinned histories. E at attempt five refuses. The final grade carries no sign.')
a=axis(f,0,'The signed gate on either installation')
for i,w in enumerate(('ABCDDCBA','ABCDDABC')):
    t=next(r[4] for r in read('native/cases')if r[1]==w)
    a.plot(range(10),[128]+t,'o-',c=(teal,red)[i],ms=8-i*3,lw=3-i,label=w[:4]+' · E · '+w[4:]+('   +','   −')[i])
a.axvspan(3.9,5.1,fc=gold,alpha=.11)
a.set(xticks=range(10),ylim=(116,263));key(a,'upper left');labels(a,'attempt   /   0 = installed bank','target grade')
for i,(c,u,v) in enumerate([(blue,'Terminal    /    10 roles','Hold XA = W   •   grade 164'),(teal,'Temporal    /    9 roles','Read a, then a ⊕ θ')]):
    x=.512+i*.229
    box(f,x,.61,.194,.10,u,v,c);arr(f,x+.096,.6,x+.096,.52)
    box(f,x,.397,.194,.115,['Read W⁻¹ X′ A','Carry one bit'][i],['24 actions before repair','35 E   /   31 U   •   short'][i],c)
    arr(f,x+.096,.39,.724,.31)
box(f,.529,.17,.4,.13,'Same θ with stable signed references','Repair, deliver and account for the surviving evidence',red)
done(f,'02-return','Add the actual refusal and the reads. The temporal tariff includes a three-socket meter. A faulty final sign breaks a word-only prediction.')

f=start('03','Replace a child with a retained parity','The rows compare outside changes against one another or against stable H. Unattached components can flip as a whole.')
for i,t in enumerate('EU'):
    a=axis(f,i,t+'   /   '+str(len(H[t]['panels']))+' panels, 67 query spaces')
    from collections import Counter
    for j,(cost,n) in enumerate(sorted(Counter(tuple(v['limits'])for v in H[t]['queries']).items(),reverse=True)):
        a.plot(range(5),cost,lw=1+n/6,c=colors[j%7],alpha=.66)
        for x,y in enumerate(cost):a.scatter(x,y,color=colors[j%7],s=28,zorder=6)
    a.set(xticks=range(5),yticks=range(5),ylim=(-.18,4.23))
    labels(a,'permitted temporal bits','least extra births')
    a.text(2.38,3.42,'Full discrepancy',color=teal,weight='bold')
    a.annotate('',(1,3),(2.38,3.5),arrowprops={'arrowstyle':'->','color':teal})
    pick=(4,2,0,0,0) if not i else (3,2,0,0,0)
    a.plot(range(5),pick,'o--',c=red,lw=2.5,zorder=8)
    a.text(1.79,2.22,'Example   '+str(pick[:3]),color=red,weight='bold')
done(f,'03-panels','Widths scale with the number of banks on each complete price curve. The dashed example has rank two. Section access is a separate permission.')

f=start('04','Finding the error after the sign is known','E layout, θ = 0. For θ = 1 toggle the three child bits. The U layout replaces grades 1, 8, 136 by 14, 11, 139.')
a=axis(f,0,'One additional reference fault allowed')
G=read('fault')['E'];a.set(xlim=(-.75,3.65),ylim=(11.6,-.6),xticks=range(4),xticklabels=['H','W₁','W₂','W₃'],yticks=range(12),yticklabels=['none']+G['refs'][1:])
for i,(_,v,k) in enumerate(G['rows'][:12]):
    for j in range(4):
        a.scatter(j,i,c=teal if k>>j&1 else '#d9e5e4',marker='s',s=185)
    a.text(3.5,i,str(k),ha='center',va='center',color=red)
a.set_xlabel('terminal changes    /    code at right');a.set_ylabel('changed resident')
a=axis(f,1,'Residual multiplicities per target value')
for j,(sizes,c) in enumerate([([6,2,2,2],blue),([3,3,2,1,1,1,1],teal),([1]*12,red)]):
    x=0
    for n in sizes:
        a.barh(2-j,n,left=x,height=.49,color=c,edgecolor=paper,lw=2)
        a.text(x+n/2,2-j,str(n),ha='center',va='center',color=paper,weight='bold')
        x+=n
    a.text(0,2.34-j,['Three direct replies','Add the H change','Three coded replies + two temporal parities'][j],weight='bold')
a.set(yticks=[],ylim=(-.48,2.88),xlim=(0,12),xlabel='possible causes   /   no occurrence weights')
done(f,'04-location','Five binary replies are necessary for 24 deviations. Keeping two temporal parities requires seven sampled originals with three terminal bits, five with all four.')

f=start('05','The same 512 signed returns, different choices','Dots are historical four-slide signs, teal positive and rust negative. The white holes mark changed outward routes.')
for j,name in enumerate(('few','feedback')):
    a=axis(f,j,['164 changes   /   first path optimum','236 changes   /   receipt optimum'][j])
    for i,(u,v) in enumerate(zip(L['raw']['routes'],L[name]['routes'])):
        x,y=i%32,i//32
        a.scatter(x,y,c=red if u.bit_count()%2 else teal,s=85)
        if u!=v:a.scatter(x,y,c=paper,s=25)
    a.set(xlim=(-1,32),ylim=(16,-1),yticks=range(0,16,3),yticklabels=range(0,512,96))
    a.grid(False);labels(a,'phase offset in row','first phase in row')
done(f,'05-edits','Both keep the new outward counts 109 : 19 up to orientation. Keeping the change bit gives U = 323/696 at left and 16465/32568 at right.')

f=start('06','The finite radius and the entropy maximum','On a balanced active address S = g(√U). The upper envelope needs constant absolute cell means in addition to the right radius.')
a=axis(f,0,'Spectral plus conditional entropy')
u=np.linspace(0,1,600)
a.fill_between(u,[g(x**.5)+x for x in u],[g(x**.5)+g((1-x)**.5) for x in u],color='#d3e9e6')
a.plot(u,[g(x**.5)+g((1-x)**.5) for x in u],c=teal,lw=2)
for n,v,o in [('radius','Exact half',(12,-5)),('best','Finite peak',(-35,10)),('raw','Original rows',(-123,10)),('fair','Fair',(-50,-1))]:
    row=L[n]['row'];x=float(Q(row['U']));highlight(a,x,g(x**.5)+entropy(row),v,o)
a.set(xlim=(-.04,1.05),ylim=(.97,1.24));labels(a,'r² = U','bits')
a=axis(f,1,'Gap below the limiting bound   /   bits')
for i,(n,l) in enumerate([('radius','half'),('few','164'),('feedback','236'),('local','238')]):
    for j,k in enumerate(['row','receipt']):
        c=L[n][k];gap=2*g(2**-.5)-entropy(c)-g(float(Q(c['U']))**.5)
        a.bar(i+(.19 if j else -.19),gap,width=.34,color=[teal,red][j],label=None if i else ['first path','path + change bit'][j])
a.set_yscale('log');a.set(xticks=range(4),xticklabels=['exact half','164','236','238'],ylim=(1e-6,1));key(a,'upper right')
labels(a,'policy by outward changes','entropy shortfall   /   log scale')
done(f,'06-optima','The exact half gives C = 1/2. The best single-lap sums are 1.201734934 with the first path and 1.201704789 with the receipt as well.')

f=start('07','When a prefix count misses a shortage','The target is one half. Each choice serves a least-used sign among those on offer. One step means one actual credited service.')
for j in range(2):
    a=axis(f,j,['Delivered excess','Largest forced interval excess'][j])
    for i,(k,name)in enumerate([('balanced','both always'),('rare','alternate forced / both'),('blocks','doubling blocks')]):
        t=run['tests'][k];x=np.arange(1,len(t)+1)
        a.plot(x,[(v[2]-v[3] if not j else v[-1])/2 for v in t],label=name,c=[teal,blue,red][i],lw=2-i*.2)
    labels(a,'completed local services','events');key(a,'upper left')
done(f,'07-availability','Each doubling epoch first offers both, then forces plus. Every prefix admits a retrospective rounding. No single path achieves the limiting half.')

f=start('08','Learn the required split from delivered counts','Input repeats the actual lap only for this test. Totals and signed sums drive the decision. No table of phases is in the local rule.')
a=axis(f,0,'First lap   /   old rows in order')
for i,(n,b)in enumerate(run['runs'][0][4]):
    a.bar(i,b/n,color=(teal,blue)[i%2])
    a.text(i,b/n+.02,f'{b}/{n}',ha='center')
a.axhline(2**-.5,ls='--',c=red);a.set(xticks=range(8),xticklabels=['stay','edit']*4,ylim=(.55,.8))
labels(a,'oriented by the new row','mean sign after orientation')
a=axis(f,1,'Convergence with the change bit')
def gap(v):return 2*g(2**-.5)-g(float(Q(v[3]))**.5)-sum(n*g(b/n) for n,b in v[-1])/(512*v[0])
x=np.arange(1,513)
a.loglog(x,[gap(v)for v in run['runs']],c=teal,lw=1.15,label='measured gap')
a.loglog(x,.0007/x**2,ls='--',c=red,label='slope −2 guide')
key(a);labels(a,'completed laps','gap in S + C   /   bits')
done(f,'08-learning','The first lap makes 235 changes and misses two margins by one each. A calibrated rule attains all four margins and both finite peaks at once.')

f=start('09','Length is itself an observation','Direct correction is allowed. Assign P = N = 256 in this completed test. At least six actions are necessary for a mixed correction length.')
for i in range(2):
    a=axis(f,i,['F09 defect','Conditional entropy'][i])
    for j,k in enumerate([512,1536,2304,2816]):
        pairs=[(x,min(256,(k-6*x)//5)) for x in range(min(256,k//6)+1)]
        y=[(4*x*z/(x+z) if not i else (x+z)*g((x-z)/(x+z)))/512 for x,z in pairs]
        a.plot([x for x,z in pairs],y,c=colors[j],label='extra '+str(k))
        if j==1:
            x,z=pairs[np.argmax(y)];highlight(a,x,max(y),str((x,z)),(3,14))
    key(a,'upper left');labels(a,'positive services at length six','retained uncertainty')
done(f,'09-price','At fixed x take the largest affordable negative count. Both optima use 1,536 extra actions but the two optimal pairs differ. Full pooling needs 2,816.')

f=start('10','Which conclusion uses which evidence?','Follow each column downward. The command-to-contact link and the local counts are independent proof obligations.')
for j,items in enumerate([
[('Source','Eight grades + permitted birth'),('Gate','16 or 44 possible histories'),('Reference','Terminal child or two samples'),('Attached read','Actual sign + attempted refusal')],
[('F09','Cell averages of the same events'),('Character bank','All parities give collision loss'),('Geometry','Fold U to the radius squared'),('Entropy','Common |m| + balance for equality')],
[('Record','Actual delivered alternatives'),('Availability','Bound all interval shortages'),('Feedback','Serve local deficits if authorized'),('Reuse','Keep or export missing distinctions')]]):
    for i,(t,v)in enumerate(items):
        x=.055+.307*j;y=.65-.164*i;c=[blue,teal,red][j]
        box(f,x,y,.269,.105,t,v,c)
        if i:arr(f,x+.135,y+.153,x+.135,y+.111,c)
done(f,'10-dependencies','05:47 identifies the lost pairing. F08 supplies area, F09 and F10 the signed return. Service and evidence determine which law, if any, can be read.')

orb=read('orbit')
f=start('11','The comparison the actuator cannot change','Every legal swap fixes mask 35. Its two sectors carry 280 and 232 events. Splitting each pair equally yields eight counts of 35 and eight of 29.')
a=axis(f,0,'Pair counts before and after equalization')
O=Counter(orb['raw']['routes']);M=Counter(orb['orbit']['routes'])
pairs=sorted([x for x in O if x<(x^3)],key=lambda x:(-M[x],x))
for i,x in enumerate(pairs):
    a.plot([i,i],[O[x],O[x^3]],lw=3,c='#aec4c6')
    a.scatter([i,i],[O[x],O[x^3]],color=[teal,blue],s=64)
    a.scatter([i],[M[x]],color=red,s=45,marker='D',zorder=5)
a.axvline(3.5,ls='--',c=gold)
a.set(ylim=(24,41),xticks=range(8),xticklabels=[str(x)+'·'+str(x^3) for x in pairs])
a.text(1.5,39.7,'β positive',ha='center',weight='bold');a.text(5.5,39.7,'β negative',ha='center',weight='bold')
labels(a,'route codes   /   diamonds show the midpoint','events')
a=axis(f,1,'Loss from disclosing the edit at fixed β')
for j,k in enumerate(['orbit','safe','rotor']):
    for i,u in enumerate(['U','loss']):
        v=float(Q(orb[k]['beta'][u])-Q(orb[k]['bundle'][u]))
        a.bar(j-.18+i*.36,v*1000,width=.33,color=[teal,red][i],label=['historical sign','all characters'][i] if not j else None)
        a.text(j-.18+i*.36,v*1000+.18,f'{v*1000:.3f}',ha='center',fontsize=10)
a.set(xticks=[0,1,2],xticklabels=['16   /   minimum','24   /   sign-safe','256   /   toggles'],ylim=(0,9.6))
key(a);labels(a,'changed first paths','decrease × 1,000')
done(f,'11-invariant','Each design reaches the same uniform fibres with only β visible. Keeping β and the switch, no design exceeds the original mean parity defect 355/406.')

cuts=read('monitor/cuts')
f=start('12','A compulsory comparison after the refusal','Expose the minimal continuation state and grade. These are single-cut observations of the same 512 arrivals. The sign is the faithful endpoint answer.')
a=axis(f,0,'Signed monitor   /   original attachment')
for z,(k,label) in enumerate([('legal','legal'),('history','full prefix'),('signed','signed')]):
    u=[float(Q(c['U']))for c in cuts['raw']['strict'+k]]
    a.plot(range(10),u,['o-','s--','d-'][z],c=colors[z],ms=11-z*2,lw=2,label=label)
a.set(xticks=range(10),ylim=(-.08,1.09));a.axvspan(5.96,7.04,color=gold,alpha=.10)
labels(a,'attempts completed   /   E at 5','conditional sign defect U')
key(a,'lower left')
for j,(k,c,l1,l2)in enumerate([('5   /   E',blue,'3','χ of first leg'),('6   /   first return',teal,'3, 32','35 is forced'),('7   /   next call',red,'3, 16, 32','51 is forced')]):
    box(f,.508+.153*j,.54,.137,.16,k,'Masks   '+l1,c)
    arr(f,.577+.153*j,.53,.577+.153*j,.433)
    box(f,.508+.153*j,.30,.137,.12,['U = 1','U = 1','U = 0'][j],l2,c)
f.text(.513,.206,'At six, each of the four cells has two opposite pairs.',fontsize=12)
f.text(.513,.163,'At seven, every such controller knows the formal sign.',color=red,fontsize=12)
done(f,'12-cuts','At six the full prefix gives 42671/42840. The minimal signed record keeps the quarter turn. Future insertion faults remain outside the prediction.')
pdf.close()
