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
 'svg.hashsalt':'Obelisk-complement','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          RETURN 46            •     '+n,fontsize=12,color=teal,weight='bold')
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

def load(k):return json.loads(Path('../'+k+'.json').read_text())
G=load('grid');T=load('transport/transport');M=load('transport/spans');C=load('contacts')
P=load('source/three');S=load('stock')
def num(x):return sum(x)/2**25
k=4/np.sqrt(3)
def unit(a):
    a.set(xlim=(0,1),ylim=(0,1));a.set_aspect('equal')
def signed(a):
    a.set(xlim=(-1.05,1.05),ylim=(-1.05,1.05));a.set_aspect('equal')
    a.set_xticks([-1,-.5,0,.5,1]);a.set_yticks([-1,-.5,0,.5,1])
    labels(a,'x','z')
def arc(a):
    t=np.linspace(0,2*np.pi,801)
    a.plot(np.cos(t),np.sin(t),color=steel,lw=.85)
f=start('01','When can the same coefficient return?','Two uses of B. Each sample uses the independent real leaf bank and the original positive intermediate cap.')
for j,(key,s)in enumerate([('raw','Paired frame   /   k = 4'),('counted','Counted   /   k = 4/√3')]):
    a=axis(f,j,s)
    for h,color in enumerate([teal,blue,red]):
        pts=[(i/64,b/32)for b,row in enumerate(G[key]['samples'])for i,(l,m)in enumerate(row,1)if l==h]
        if pts:a.scatter(*zip(*pts),s=10,c=color,marker='s',clip_on=False)
    unit(a);labels(a,'Target radius r','Slope t = d/r')
done(f,'01-regions','grid.json   /   33 × 64 exact samples each.   Green   unit sides suffice.    Blue   one preparatory level.    Red   impossible.    t = 0 requires disk extension.')

f=start('02','Two depths must fit, and their product must suffice','Counted extension at R = 1/√2. Oriented incidences still have to be chosen. Values are dimensionless.')
a=axis(f,0,'Exact depth region for the two sides')
E=1/np.sqrt(np.sqrt(2)*k**3);cap=np.sqrt(3/8);v=np.linspace(E**2/cap,cap,501)
a.fill_between(v,E**2/v,cap,alpha=.15,color=teal)
a.plot(v,E**2/v,c=teal);a.plot([0,cap,cap],[cap,cap,0],c=blue)
a.scatter([E],[E],c=red,zorder=4)
a.annotate('Equal minimum',(E,E),xytext=(.37,.055),arrowprops={'arrowstyle':'-','color':ink})
a.text(.1,.68,'Depth cap √(3/8)',c=blue);unit(a);labels(a,'Left depth e','Right depth f')
a=axis(f,1,'Minimum common depth across the disk')
R=np.linspace(1/(2*k**3),1,1001);v=np.linspace(.0001,1,1001)
a.plot(R,np.sqrt(1/(2*k**3*R)),c=teal,label='Return lower bound')
a.plot(v,np.minimum(1,1/(k*v)),c=blue,label='Contact upper bound')
a.axvline(1/k,c=steel,lw=1,ls='--');a.axvline(2**-.5,c=red,lw=1,ls='--')
a.scatter([2**-.5],[E],c=red,zorder=3);a.set(xlim=(0,1),ylim=(0,1.04))
a.legend(loc='lower left',frameon=False,fontsize=10);labels(a,'Disk radius R   /   dashed lines at √3/4 and 1/√2','Depth')
done(f,'02-budget','Depth.md   /   Shading means ef ≥ 3√6 / 128 and both sides below or at the cap.   No double return below R = 1/(2k³), even with unit depths.')

f=start('03','Three original directions suffice for an exact return','Generated X = K(D,B), D = K(A,B). Both contacts L = K(A,X) and H = K(X,C) use X. Their product equals X without rescaling.')
a=axis(f,0,'The three counted unit seeds')
arc(a);signed(a)
for name,(xshift,zshift) in zip('ABC',[(-.23,.01),(-.18,-.13),(.08,.06)]):
    x,z=[num(P['counted'][name][m])for m in ['x','z']]
    a.scatter(x,z,c=teal,zorder=3);a.text(x+xshift,z+zshift,name,fontsize=13)
a=axis(f,1,'Actual radii and the excluded B,C shortcut')
tags=['D','X','L','H','return','illegalBC'];x=np.arange(len(tags))
for j,key in enumerate(['raw','counted']):
    u=[num(P[key][m]['r2'])**.5 for m in tags]
    a.bar(x+(j-.5)*.38,u,width=.36,label=['Paired','Counted'][j],color=[blue,teal][j])
a.set_xticks(x,['D','X','L','H','Result','K(B,C)']);a.axhline(1,ls='--',c=red,label='Cap 1')
a.legend(frameon=False);labels(a,'Product or input','Radius')
done(f,'03-return','source/three.json   /   Coordinates and squared radii enclosed to 2⁻²⁴.   Full vertical scale includes the failed shortcut.   The proof uses exact radicals.')

f=start('04','When does the whole stock regenerate?','Counted coefficient plane. Coordinates show the spatial part of each expression. Depth is stated separately. No clock is imposed.')
for j,key in enumerate(['triple','pentagon']):
    a=axis(f,j,['Two nulls and one strict expression','All strict   /   minimum five rays'][j])
    signed(a);arc(a)
    if not j:
        pts=[tuple(float(Q(x))/k for x in t)for t in S['nodes']]
        names='ACD'
        spec=[(2,0),(2,1)]
    else:
        v=np.arange(5)*2*np.pi/5;t=np.sqrt(np.cos(v[1]));r=1/(2*k*t*np.sin(v[1]))
        pts=[(r*t,r*np.cos(s),r*np.sin(s))for s in v];names='01234'
        spec=[(i,(i+1)%5) for i in range(5)]
    for l,m in spec:
        assert abs(pts[l][0]*pts[m][0]-np.dot(pts[l][1:],pts[m][1:]))<1e-12
        a.plot(*zip(pts[l][1:],pts[m][1:]),color=steel,lw=1)
    for i,(d,x,z) in enumerate(pts):
        a.scatter(x,z,c=teal,zorder=4);a.text(x+(.05 if x>=0 else -.13),z+.04,names[i])
    a.text(0,-.82,['Depths A, C, D = (5, 10, 6)/(8k)','Depth = 1/(2k sin(2π/5))'][j],ha='center',fontsize=10)
done(f,'04-stock','Population.md and stock.json   /   Circles bound the unit radius. Lines encode distinct perpendicular pairs. A and C are also self-perpendicular.')

f=start('05','Which ordered contacts can ever carry balanced flow?','Rational antipodal reconstructions in clockwise order. Every mark is an allowed ordered pair at k = 4. Numbering starts at zero.')
for j,n in enumerate([50,52]):
    a=axis(f,j,['50 positions   /   50 of 96 survive','52 positions   /   104 of 104 survive'][j])
    for live,col in [(0,red),(1,teal)]:
        s=[(i,h)for i,h,b,*_ in C[str(n)]['edges']if live==b]
        if s:a.scatter(*zip(*s),c=col,marker='s',s=11)
    a.set(xlim=(-1,52),ylim=(-1,52));a.set_aspect('equal');labels(a,'Source position','Destination position')
done(f,'05-support','contacts.json   /   Green edges lie in some full pairing. Red edges occur in none. The 50-position bank forces one pairing. The 52-position bank permits two.')

f=start('06','A counted crossing can lose its original scale','The squared radius at the packet crossing is 16/21. The variance there is 4/147. These coordinates come from different readings.')
a=axis(f,0,'Original cone and cylinder meridian')
u=np.linspace(0,1,501);depth=u*np.sqrt(1-u*u/(4*k*k))
a.plot(u,1-u,c=ink,label='Cone');a.plot(u,1-depth,c=teal,label='First shell')
a.plot([1,1],[0,1],c=steel,lw=2,label='Wall',clip_on=False)
p=np.sqrt(16/21)
a.scatter([p],[1/7],c=red,zorder=4)
a.annotate('Counted',(p,1/7),xytext=(.56,.08),arrowprops={'arrowstyle':'-'})
a.scatter([1/k,2**-.5],[1,1],c=[blue,gold],clip_on=False,zorder=5)
a.text(.08,.89,'Critical',color=blue);a.text(.53,.89,'Equilibrium',color=gold)
a.legend(frameon=False,fontsize=10,loc='center left',bbox_to_anchor=(0,.26));unit(a);labels(a,'Radius r','Height 1 − d')
a=axis(f,1,'Returned fraction of parent scale')
a.plot(u,k*np.sqrt(u),c=teal)
a.axhline(1,color=steel,lw=1);a.scatter([4/147,1/k**2,.5],[8/21,1,k/np.sqrt(2)],c=[red,blue,gold])
a.text(.07,.29,'8/21',color=red);a.text(.23,.82,'Exact at U = 3/16',color=blue)
a.set(xlim=(0,1),ylim=(0,2.5));labels(a,'U = r² − d²','Gain k√U')
done(f,'06-fold','Geometry.md   /   The gain uses the two null parents producing the target. Values above one are algebraic gains. Output acceptance must still be tested.')

f=start('07','Equal comparisons can hide a different sixth call','Archive versus the four-successor rival. All 512 rank-indexed comparison rows agree. Eight delayed answers differ.')
a=axis(f,0,'Changes at their exact raw ranks')
for i,(name,tag)in enumerate([('successors','Successor'),('changes','Sixth call')]):
    v=T[name];a.scatter(v,[i]*len(v),c=[blue,red][i],marker='|',s=450)
    a.text(5,i+.19,', '.join(map(str,v)),fontsize=10)
a.set(yticks=[0,1],yticklabels=['Step','Call'],xlim=(0,511),ylim=(-.45,1.48))
labels(a,'Raw rank   /   adjacent marks may overlap','')
a=axis(f,1,'Attained memories after adding actor 19')
m=M['listener']
a.bar(np.arange(5),[m['hist'][str(i)]for i in range(5)],color=teal)
a.set_xticks(range(5));labels(a,'Dimension in comparison image','Subspaces')
done(f,'07-observer','transport/transport.json and spans.json   /   52 of 67 spaces reached with optional recording. Reachability uses clean inverse paths and a specified listener.')

f=start('08','Unfolding area is independent of occurrence','Left, equal axial bands on a hemisphere. Right, spectral plus conditional entropy at zero depth for the same squared radius.')
a=axis(f,0,'Hemisphere meridian and cylinder')
t=np.linspace(0,np.pi/2,501);a.plot(np.cos(t),np.sin(t),c=teal)
for i in range(8):
    v=1-i/8;a.plot([np.sqrt(1-v*v),1],[v,v],c=steel,lw=1)
a.plot([1,1],[0,1],c=blue,lw=3,clip_on=False);unit(a);labels(a,'Distance to axis','Depth')
a=axis(f,1,'Exact entropy band over freely weighted records')
def g(x):
    p=(1+x)/2
    return -sum(i*np.log2(i)for i in [p,1-p]if i)
x=np.linspace(0,1,1001);s=np.array([g(y**.5)for y in x]);hi=s+s[::-1]
a.fill_between(x,s+x,hi,color=teal,alpha=.15)
a.plot(x,s+x,c=blue,label='Pure and fair mixture')
a.plot(x,hi,c=teal,label='Constant absolute bias')
a.scatter([.5],[hi[500]],c=red,zorder=4);a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False,loc='lower center')
labels(a,'Squared radius','Entropy sum  (bits)')
done(f,'08-unfold','Geometry.md   /   Each complete band has area π/4 in unit area on either surface. The shaded interval uses the chord and Jensen bounds. No inferred weights.')
J=load("joins")
f=start('09','One shift word reaches opposite return bounds','Shortest walks. Translate the same 104 steps by 13 sites. All consecutive shift types occur 26 times each in both placements.')
a=axis(f,0,'Double gain at each visit')
r=J['short']['rows']
for h,c in [(0,teal),(13,red)]:
    target=[float(Q(J['gains'][(i+h)%52][2*(u-1)+v-1])) for i,u,v in r]
    a.scatter(range(104),target,color=c,marker='o' if h==0 else 'x',s=18,label='Offset '+str(h))
a.set(ylim=(0,1),xlim=(-1,104));a.legend(frameon=False,ncol=2,loc='center')
labels(a,'Visit in one closed walk  /  zero based','Returned scale / original scale')
a=axis(f,1,'How the placement changes the mean')
y0=Q(J['runs'][1]['mean'])
for data,c,m,t in [(J['short'],blue,'s','104 steps'),(J,teal,'x','208 steps')]:
    w=np.array([float((Q(x)-y0)*10000)for x in data['means']])
    a.scatter(range(52),w,color=c,marker=m,s=19,label=t)
a.axhline(0,color=steel,lw=.7)
a.set(xlim=(-1,52),ylim=(-4,4))
a.legend(frameon=False,ncol=2,loc='upper center')
labels(a,'Translation  /  positions clockwise','Mean gain minus product baseline  (units of 0.0001)')
done(f,'09-position','joins.json   /   Overlapping marks are equal values at plot resolution. The baseline is the table with all four local pairs equally represented. No random redraw.')
f=start('10','Which premises does each conclusion need?','Each row is a proof dependency. Each arrow adds the stated hypothesis or operation. Spatial separation has no numerical meaning.')
a=f.add_axes([.047,.097,.91,.646],facecolor=paper);a.set_axis_off();a.set_xlim(0,1);a.set_ylim(0,1)
dep=[
('5:27–5:47  /  unit cap','Fitted arcs • k = 4','Both arcs fit','Gain ≤ √63 / 8','52-site bank • paired','104 supported edges','Fix all pair counts','104 visits suffice'),
('6:48  /  reuse','Signed product K','Test actual cap','Two pairing tests','Generate H via B','Line on joint support','Real unit bank','Sharp depth threshold'),
('F09  /  signed answer','Attained cases','Declare weights','U = mean residual²','Use shared chart','U = r² − d²','Two null parents','Parent gain k√U'),
('Packet  /  four slides','4,382 rows','Counted names','Q and R both fair¹','Add inactive flats','r² = 16/21','Specific parents','Double gain 64/441'),
('F18  /  total turns','Two preparations','Internal reads','Eight calls differ²','Add actor 19','J₁₀ resolves call³','Grant excursions','52 reachable spans')]
for i,row in enumerate(dep):
    y=.9-i*.2
    a.plot([0,1],[y-.085]*2,lw=.8,color='#bbcace')
    for j,x in enumerate([0,.266,.53,.8]):
        a.text(x,y+.038,row[j*2],fontsize=11,color=teal,weight='bold')
        a.text(x,y-.028,row[j*2+1],fontsize=12.5,color=ink)
        if j<3:a.annotate('',(x+.253,y),(x+.209,y),arrowprops=dict(arrowstyle='->',color=steel,lw=1.5))
done(f,'10-logic','¹ Active cells on the archive.    ² Despite identical boundary comparisons.    ³ With public rank on the prepared carrier.    Sources and proof scopes in Replay.md.')
pdf.close()
