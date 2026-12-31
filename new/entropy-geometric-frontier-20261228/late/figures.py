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
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          LATE CHOICE            •     '+n,fontsize=12,color=teal,weight='bold')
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
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The inset ring on each section marks the 55/64 site, area 51π/7168.')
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
import csv
J=data('joint');C=json.loads(Path('../../reuse/cycle.json').read_text())
def rows(name):return list(csv.DictReader(open('../width/'+name+'.csv')))
blocks=rows('blocks')
def key(a,loc='best'):a.legend(frameon=False,loc=loc,fontsize=10)
def curve(a,x,y,k,c=teal):a.plot(x,y,color=c,label=k,lw=2.4)
def ent(x):
    p=(1+np.asarray(x))/2
    return -p*np.log2(np.maximum(p,1e-100))-(1-p)*np.log2(np.maximum(1-p,1e-100))
def err(R,H):
    E=(1-np.sqrt(1-R*R))/2
    if H<=R/2+E:return E
    d=(1+R)/2;l,h=E,.5
    for step in range(54):
        t=(l+h)/2;a,b=np.sqrt(1-t),np.sqrt(t)
        if (1-2*R*a*b)/(1-R*R)+max(0,H*(a+b)/(1+R)-b)**2/(d-H*H/d)>1:l=t
        else:h=t
    return h
f=start('02','One receiver, three possible endings','Optimal rank-265 receipt at error 1/5. The first letter supplies a real phase. The three outgoing paths are alternatives.')
a=f.add_axes([.03,.15,.94,.60]);a.set(xlim=(0,14),ylim=(0,6));a.axis('off')
def box(x,y,w0,t,m,c=teal):
    a.add_patch(FancyBboxPatch((x,y),w0,1.19,boxstyle='round,pad=0.09',fc='white',ec=c,lw=1.7))
    a.text(x+.18,y+.77,t,color=c,weight='bold',fontsize=14)
    a.text(x+.18,y+.27,m,fontsize=11.5)
def arrow(x,y,x1,y1,c=steel):a.annotate('',(x1,y1),(x,y),arrowprops=dict(arrowstyle='-|>',color=c,lw=1.9,mutation_scale=15))
box(.45,2.3,2.8,'Bound source','512 possible phases',ink);arrow(3.36,2.9,4.29,2.9)
box(4.4,2.3,3.47,'Unread carrier','512 b dimensions · rank',teal)
for i,(t,m,c) in enumerate([('Release an estimate','1,024 symbols at minimum',blue),('Ask one membership','Sharp error 0.15781252…',teal),('Return the exact phase','Two calls · closed size 1,281 b',red)]):
    y=4.38-2.08*i;box(9.72,y,3.85,t,m,c);arrow(7.98,2.90,9.62,y+.58,c)
a.text(.42,5.16,'A copy with the right values passes a profile check.',weight='bold',fontsize=14)
a.text(.42,4.58,'Token identity requires a witnessed route or unique allowed occupant.',color=steel)
a.text(.43,.96,'b = payload dimension.  Width includes the common loss monitor.',color=steel)
done(f,'02-service','Costs exclude supplying the initial letter, proving the connection and building the terminal detector. The reference never controls a gate.')

f=start('03','The edge that costs another reply','One residue of the low circle. Each vertex represents two phases separated by 256. Each edge joins them into a four-set.')
for j in range(2):
    a=axis(f,j,['Gap 96 · two bits suffice','Add gap 128 · a five-cycle appears'][j]);a.axis('off')
    a.set(xlim=(-1.37,1.37),ylim=(-1.35,1.31));a.set_aspect('equal')
    pts=[(np.sin(i*np.pi/4),np.cos(i*np.pi/4))for i in range(8)]
    for i in range(8):
        a.plot(*zip(pts[i],pts[(i+1)%8]),color=teal,lw=2.9)
        if j and i<4:a.plot(*zip(pts[i],pts[i+4]),color=red if not i else '#c5d5d2',lw=3 if not i else 1.7)
    for i,(x,y) in enumerate(pts):
        a.scatter([x],[y],s=1420,color=blue if i%2 else teal,zorder=3)
        a.text(x,y,str(96*i%256),ha='center',va='center',color='white',weight='bold')
done(f,'03-graph','Each color class must use a complementary pair of two-bit codes. Four outer steps plus the red diameter make an odd circuit.')

f=start('04','The accuracy of a question chosen later','H is the share of vertical overlap contributed by four-sets at low gap 128. The other gaps enter through total overlap R.')
for j,R in enumerate([.4,sum(J['overlaps'])]):
    a=axis(f,j,['Rational posterior · coherent lift','Real posterior · coherent lift'][j])
    x=np.linspace(0,R,301);ys=[err(R,z)for z in x];E=ys[0];v=R/2+E
    a.axvspan(0,v,color='#e3f3ef');curve(a,x,ys,'Optimal test')
    a.set_ylim(E-.13*(ys[-1]-E),ys[-1]+.2*(ys[-1]-E))
    highlight(a,v,E,f'{v:.5f}',(-19,15));highlight(a,R,ys[-1],f'{ys[-1]:.6f}',(-72,10))
    labels(a,'Opposite overlap H','Worst singleton error')
done(f,'04-risk','At left and right the shaded interval attains the vertical two-state bound. A pure opposite gap requires the four-name delayed-choice law.')

f=start('05','Which gap maximizes the score?','Both calculations use the original four-slide sign, the same error allowance and the same advancing record. Positive change favors the gap over 80.')
xx=np.arange(16,129,16)
for j in range(2):
    a=axis(f,j,['Rational posteriors','Real coherent posteriors'][j])
    if j:y=np.array([q['score'] for q in J['rows'] if q['gap75']==q['gap76']])
    else:
        u=np.array(C['counts'][0])/256*.4*(4/147);y=ent(np.sqrt(36/49+u))+u
    z=1e6*(y-y[4]);a.axhline(0,color=ink,lw=.8)
    a.bar(xx,z,width=10,color=[red if i==128 else teal for i in xx],alpha=.88)
    a.set_xticks(xx);labels(a,'Common low gap','Millionths of a bit · change in S + C')
    highlight(a,xx[np.argmax(z[:7])],max(z[:7]),'Best with two replies',(-98,12))
    a.set_ylim((-63,13) if not j else (-4,39))
done(f,'05-reversal','Red fails the sharpest delayed-choice ceiling. At minimum joint cost the extrema exchange gaps 80 and 96. The original real winner 128 needs a looser ceiling.')

f=start('06','Twenty-three dimensions fail exact signed return','One public balanced block. Two commands per sign, payload dimension three and one subsequent genuine sign. Sign interruption error at most 1/3.')
a=axis(f,0,'Cost of the closed receiver')
y=np.arange(3);left=np.zeros(3)
for col,lab,t in [(ink,'Initial',[3]*3),(teal,'Intermediate',[8,9,12]),(blue,'Final',[12]*3)]:
    a.barh(y,t,left=left,height=.56,color=col,label=lab)
    for i,v in enumerate(t):a.text(left[i]+v/2,i,str(v),color='white',ha='center',va='center',weight='bold')
    left+=t
for i,v in enumerate(left):a.text(v+.45,i,str(int(v)),weight='bold')
a.set_yticks(y,['Free','Real','Rational']);a.set_ylim(-.61,2.85);a.set_xlim(0,30);key(a,'upper left');a.set_xlabel('Dimension')
a=axis(f,1,'Allowed two-output recurrent tests')
a.scatter([int(s['i']) for s in blocks],[int(s['j'])for s in blocks],s=33,c=teal)
highlight(a,76,92,'S + C',(-25,15));highlight(a,100,100,'C',(-15,13));a.set_xlim(72,104);a.set_ylim(82,103)
labels(a,'First angle index','Second angle index')
done(f,'06-width','Free means no recurrence. Real and rational refer to posteriors in the sign interrupt. Only the real row meets both recurrence and optimal protected survival.')

f=start('07','Different measurements on the same 24 dimensions','The common receiver has three orthogonal payload modes. A terminal measurement selects one task. The sharp phase return uses the continuing branch.')
a=axis(f,0,'Sign interrupt · 112 angle pairs')
u=[float(q['U']) for q in blocks];cc=[float(q['C']) for q in blocks]
a.scatter(u,cc,c=[float(q['combined'])for q in blocks],cmap='viridis',s=42)
highlight(a,u[0],cc[0],'76, 92',(11,-6));highlight(a,u[-1],cc[-1],'100, 100',(-81,-1))
labels(a,'Folded variance U','Conditional bits C')
a=axis(f,1,'Worst error by late task')
y=[.1,.114271815415726,(1-1/np.sqrt(2))/2,1/3]
a.barh(range(4),y,color=[steel,teal,blue,gold],height=.56)
for i,v in enumerate(y):a.text(v+.007,i,'1/3 ceiling' if i==3 else f'{v:.6f}',va='center',weight='bold')
a.set_xlim(0,.44);a.set_yticks(range(4),['Single','Recurring','Split','Sign']);a.set_xlabel('Worst error')
done(f,'07-block','Single and recurring ask for one chosen phase. Split asks a remaining linear question. Sign shows the allowed budget. The public block was supplied.')

f=start('08','Publishing a label before the question','A randomized reader can use only the issued label. The 1,024-label real optimum just misses one fifth, even with the best gap choices.')
a=axis(f,0,'Worst membership error')
vals=[J['singleton'],err(sum(J['overlaps']),sum(J['overlaps'])),J['readRisk'],.2]
a.barh(range(4),vals,color=[teal,teal,red,blue],height=.5)
a.set_yticks(range(4),['Unread','128 only','1,024','1,536']);a.set_xlim(.14,.218)
for i,v in enumerate(vals):a.text(v+.001,i,f'{v:.7f}',weight='bold',va='center')
a.axvline(.2,color=ink,ls='--',lw=.9);a.set_xlabel('Error · axis begins at 0.14')
a=axis(f,1,'Two versus three directed types')
for i,groups in enumerate([[32,96],[16,48,80]]):
    for side,col in [(1,teal),(-1,blue)]:
        for n in groups:
            a.scatter(side*n,i,s=96,c=col)
            a.plot([0,side*n],[i,i],color=steel,alpha=.32,zorder=-1)
    a.scatter(0,i,c=red,s=110)
a.set_ylim(-.6,1.6);a.set_yticks([0,1],['1,024','1,536']);a.set_xlabel('Predecessor ← offset from target → successor')
done(f,'08-issued','Each extra advancing type costs 512 labels. Three directed types can spread false positives over six distinct low points.')

f=start('09','A single returning sign fixes three moments','One issued record, exact final phase and a payload. Coordinates on an active address. The blue chord is the entire rational recurrent law.')
z=np.arange(129)*np.pi/256;t=np.sin(z);c=ent(np.cos(z))
for i,v in enumerate([t*t,c]):
    a=axis(f,i,['Second moment of the folded radius','Mean sign entropy'][i])
    a.fill_between(t,v,t,color='#ddefeb');curve(a,t,v,'129 angle nodes');curve(a,t,t,'Rational chord',blue)
    a.scatter(t[::4],v[::4],s=15,c=teal);highlight(a,J['pair'][0],J['pair'][1+i],'e = 1/5',(-2,-25))
    labels(a,'Mean radius · 512 F − 1',['U / w','C / w'][i]);key(a,'upper left')
done(f,'09-hull','Projections of one convex hull. The same node mixture must serve both panels. The full three-dimensional facets are proved in the report.')

f=start('10','When one more allowed lag removes the last pair','Choose one future sign reading from lags 0 to k − 1. The permanent receipt must permit exact recovery at every allowed alternative.')
for j,(s,col) in enumerate([('F',teal),('G',blue)]):
    rr=[r for r in rows('lags') if r['sign']==s]
    x=np.arange(1,len(rr)+1)
    if not j:
        aa=axis(f,0,'Phases having some complement');bb=axis(f,1,'Attainable survival · real posterior')
    for ax,field in ((aa,'eligible'),(bb,'NF_real')):
        curve(ax,x,[float(q[field])for q in rr],'Four-slide' if j==0 else '55/64 site',col)
    highlight(aa,len(rr),0,str(len(rr)),(-8,14 if j else 29))
labels(aa,'Number of alternative lags','Eligible phases');labels(bb,'Number of alternative lags','512 F')
key(aa);key(bb)
done(f,'10-lags','The four-slide sign loses its last complementary pair at 40 allowed lags. The installed 55/64 site does so at 44. The two response laws remain separate.')
pdf.close()
