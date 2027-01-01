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
 'svg.hashsalt':'Obelisk-centre','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REUSE 42            •     '+n,fontsize=12,color=teal,weight='bold')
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
d=read('law');P=d['panels'];W=read('waits')['cases'];F=read('e6/front');G=read('hinge/hinge');S=np.array(d['S'])
def score(x):
    p=(1+np.sqrt(x))/2
    return -p*np.log2(p)-(1-p)*np.log2(np.maximum(1e-25,1-p))
def num(x):return float(Q(x))
def cells(a,h):
    z=np.array(h);k=np.arange(len(z))
    a.bar(k-.17,z[:,0],.34,color=teal,label='positive')
    a.bar(k+.17,z[:,1],.34,color=red,label='negative')
    a.set_xticks(k);key(a);a.set_ylim(0,max(z.flat)*1.28);labels(a,'Cell in first-appearance order','Occurrences')
f=start('02','When does the centre survive reuse?','Each node names its own prerequisite. Arrows indicate implication or a declared passage to a further experiment.')
for i,col in enumerate([
 [('05:27 · Form','Cross yields radial unit'),('05:47 · Support','Cases and a joint question'),('Composition','Advance or guarded turn'),('Timing','One exit per visit')],
 [('Trace chart','Normalize to I/2'),('Opposite twin','Both answers attainable'),('Least stable record','Separate future rows'),('Visible boundary','Parity totals −20 and 20')],
 [('Centre test','Weighted directions cancel'),('Fair pair test','One bit if equally credited'),('F09 · Cell counts','U = C = 1 iff balanced'),('Exit obstruction','No balance after closure')]]):
    for j,(h,b) in enumerate(col):
        x=.053+.316*i;y=.639-.173*j
        box(f,x,y,.258,.102,h,b,[blue,teal,gold,red][j])
        if i<2:arr(f,x+.264,y+.05,x+.307,y+.05)
for x in (.18,.495,.811):arr(f,x,.46,x,.406)
arr(f,.811,.282,.811,.232)
done(f,'02-dependencies','A temporal boundary constrains actual counts only with credited advances. A centre requires a chart and a notion of addition.')
f=start('03','The same 512 cases under three contracts','At cut six every sign cell remains free. Unequal counts already break the return equality under unlabelled undo.')
cells(axis(f,0,'Signed future Q₆   •   U = C = 1'),P['Q6']['h'])
cells(axis(f,1,'Reversible prefix P₆   •   U = 42671/42840'),P['P6']['h'])
done(f,'03-fibres','The third contract adds the next comparison at cut seven. Both records then resolve the sign. The applied phase order is unchanged.')
f=start('04','A scalar radius can miss the optimum','Every stable reading of a single cyclic address is one of the ten residue partitions. Each phase is counted once.')
a=axis(f,0,'The entropy region at zero depth')
u=np.linspace(0,1,201);a.fill_between(u,u,score(1-u),color=teal,alpha=.11)
a.plot(u,score(1-u),color=teal,label='Common absolute bias');a.plot(u,u,color=steel,label='Pure or fair')
a.scatter([num(t['U'])for t in d['stable']],[t['C']for t in d['stable']],color=blue,s=32)
highlight(a,.5,.5,'256',(11,-16));highlight(a,25/32,25/32,'128',(10,-16));highlight(a,.5,score(.5),'Circle',(-42,15));key(a,'upper left');labels(a,'Squared radius  =  U','Conditional entropy C  /  bit')
b=axis(f,1,'Active score S + C   •   all stable records')
z=[int(s['lo'])/10**27 for s in d['stable']];b.plot(range(10),z,'o-',color=blue)
b.set_xticks(range(10),[2**j for j in range(10)],rotation=40);labels(b,'Number of classes','Bits')
highlight(b,7,z[7],'1.10093823',(-148,10));highlight(b,8,z[8],'1.10087604',(-52,-29))
b.set_ylim(.994,1.12)
done(f,'04-score','Exact comparison uses 60 series terms with outward rounding. The radius 1/2 in squared units has 128 pure and 128 fair cells.')
f=start('05','Case separation and population separation','A translated sign total uses one marginal reading. A paired reading uses the same occurrence at two positions.')
a=axis(f,0,'Resolved phases by window length')
for k,col in zip(['Q6','P6','A','Axis','Rim'],colors):
    v=P[k]['rows'];a.step(range(1,len(v)+2),[t['n']for t in v]+[v[-1]['n']],where='post',label=k,color=col,lw=2)
labels(a,'Inclusive window','Distinct future prefixes');key(a,'lower right')
a=axis(f,1,'Recovered scalar directions, including mass')
keys=['A','Original','Bond','Answer','Rim','Axis'];j=np.arange(6)
a.barh(j,[P[k]['p']for k in keys],color='#d3e0ed',label='After pairs');a.barh(j,[P[k]['rank']for k in keys],color=teal,label='Delayed totals')
for i,k in enumerate(keys):a.text(P[k]['rank']-9,i,str(P[k]['rank']),ha='right',va='center',color=paper,weight='bold')
a.set_yticks(j,keys);a.set_xlim(0,550);a.set_ylim(-.7,6.9);key(a,'upper right');labels(a,'Dimension over the rationals','')
done(f,'05-ranks','A = mask 9. Rim = (9, 36). Axis = 45. Bond = 58. Any 255 distinct rotations modulo 256 of the adjacent comparison close the gap for A.')
f=start('06','Four labels move. Every translated centre stays fixed.','The archived axes pair opposite directions. A hidden trade transfers two credits and changes the conditional question.')
a=axis(f,0,'Four actual phase pairs')
a.axis('off');a.set_xlim(-1.4,1.4);a.set_ylim(-1.43,1.43);a.set_aspect('equal')
a.plot(np.sin(theta),np.cos(theta),color=steel,lw=1)
for t,k,words in [(0,208,['0 −','277 +']),(np.pi,208,['256 +','21 −']),(np.pi/2,48,['1 −','16 +']),(-np.pi/2,48,['257 +','272 −'])]:
    x,y=np.cos(t),np.sin(t);a.plot([0,x],[0,y],color=steel,lw=1);a.scatter(x,y,s=k*4,color=teal)
    a.text(x,y+(.2 if y>=0 else -.23),'  /  '.join(words),ha='center',color=ink,weight='bold')
a.scatter(0,0,color=red,s=90)
b=axis(f,1,'Continuous relaxation of directional credits')
aa,bb=np.meshgrid(np.linspace(-1,1,161),np.linspace(-1,1,161));u=1-(13*aa**2+3*bb**2)/16
z=score(u)+(13*score(aa**2)+3*score(bb**2))/16
im=b.contourf(aa,bb,z,np.linspace(1,1.21,22),cmap='viridis',extend='both');b.contour(aa,bb,u,[.5],colors=paper,linewidths=1.2)
for i in [-1,1]:
    for j in [-1,1]:b.scatter(i/np.sqrt(2),j/np.sqrt(2),c=red,edgecolors=paper,s=70)
f.colorbar(im,ax=b,label='S + C   /   bits');labels(b,'First-axis bias a','Second-axis bias b')
done(f,'06-trade','Labels on the circle are phase and sign. White arcs mark U = 1/2. Only four points attain both equalities. At 512 credits the optimum is (±74/104, ±17/24).')
f=start('07','One trigger from two consecutive marks','The only seven-coordinate subset with a period-128 signal isolates phases 125, 253, 381 and 509.')
a=axis(f,0,'Twelve available taps, seven used')
r=np.array(read('construct')['R']);t=np.array([125,253,381,509]);j=np.arange(12)
a.imshow((r[t,None]>>j)&1,cmap=mpl.colors.ListedColormap(['#eaf2f4',teal]),aspect='auto',interpolation='nearest')
for i in j:
    if 2859>>int(i)&1:a.add_patch(Rectangle((i-.48,-.48),.96,3.95,fc='none',ec=red,lw=2))
a.grid(False);a.set_xticks(j,[('x'if i<6 else 'y')+str(i%6)for i in j]);a.set_yticks(range(4),t);labels(a,'Teal = 1    •    outlined columns feed the trigger','Phase')
b=axis(f,1,'Why the same radius gives two scores')
for k,col in [(128,teal),(256,blue)]:
    m=np.array([S[i::k].mean()for i in range(k)])
    b.bar(np.arange(3)+(.18 if k==256 else -.18),[(m==v).mean() for v in [-1,0,1]],.36,label='Modulo '+str(k),color=col)
b.set_xticks(range(3),['−1','0','+1']);labels(b,'Within-cell sign mean','Fraction of cells');key(b);b.set_ylim(0,1.05)
b.set_title('Two future records with different radii',loc='left',pad=19,weight='bold')
done(f,'07-pulse','The plane detector uses four products. At 128 cells, 100 are fair. At 256 cells, 128 are fair. The raw sign sequence has full period 512.')
f=start('08','The clock exposes its exits','All five displayed comparisons below are fair after the intervention. A self-updating record must reveal the last tick of each run.')
a=axis(f,0,'Raw exit charge retained at mod 32')
t=np.arange(32);c=np.array([sum(S[i::32])for i in t]);a.bar(t,c,color=np.where(c>0,teal,red));a.axhline(0,color=ink,lw=1)
labels(a,'Residue of the advancing phase','Positive minus negative exits')
b=axis(f,1,'Maximum after exactly 40 extra ticks')
k=[2,4,8,16,32];y=np.arange(5)
b.bar(y-.18,[1]*5,.36,color=blue,label='Display only')
b.bar(y+.18,[num(W['peak'+str(j)]['U'])for j in k],.36,color=teal,label='Reusable U = C')
b.set_xticks(y,k);b.set_ylim(0,1.28);key(b);labels(b,'Displayed modulus','Residual or bits')
for i,j in enumerate(k):b.text(i+.18,num(W['peak'+str(j)]['U'])+.04,W['peak'+str(j)]['U'],ha='center',fontsize=10)
done(f,'08-exits','An extra tick on a fair residue cannot meet the minimum. The sharp prices in future states are 138 for the first three peaks and 276 for the last two.')
f=start('09','One paid lap, two different reversible records','Each alternative has 552 ticks and a balanced mod-32 display. Each line covers one complete original lap in temporal order.')
for t,k in enumerate(['32','peak32']):
    a=axis(f,t,['Seven or more taps available   •   U = 0','Residue-aware choice   •   U = 32/69'][t])
    w=np.array(W[k]['w'])-1;z=np.flatnonzero(w)
    a.vlines(z,0,w[z],color=blue,lw=2);a.scatter(z,w[z],s=56,color=[teal if S[i]>0 else red for i in z])
    labels(a,'Starting phase of a held run','Extra ticks');a.set_xlim(-4,515);a.set_ylim(0,9)
    a.set_title(['Nine tap coordinates   •   U = 0','Residue-aware choice   •   U = 32/69'][t],loc='left',pad=19,weight='bold')
done(f,'09-holds','Teal holds increase positive stock. Rust holds increase negative stock. The left display repeats after 552 ticks, the right after 276.')
f=start('10','A different control bank changes the price','Five-turn transport on 64 attained marks. The public label and the private tag with one extra bit must each update autonomously.')
a=axis(f,0,'Seven public labels at the unique optimum');cells(a,F['best']['rows'])
b=axis(f,1,'Public transition under the projected map')
b.axis('off');b.set_xlim(0,1);b.set_ylim(0,1)
for x,y,cyc,sz in [(.26,.6,[1,6,4,5],.21),(.76,.6,[2,3],.13),(.5,.15,[0],0)]:
    pts=[(x+sz*np.sin(t),y+sz*np.cos(t))for t in np.arange(len(cyc))*2*np.pi/len(cyc)]
    for t,pt in enumerate(pts):
        if sz:b.annotate('',pts[(t+1)%len(pts)],pt,arrowprops=dict(arrowstyle='-|>',lw=1.8,shrinkA=16,shrinkB=16,color=steel,connectionstyle='arc3,rad=.23'))
        b.scatter(*pt,s=800,color=teal);b.text(*pt,str(cyc[t]),color=paper,weight='bold',ha='center',va='center')
b.text(.56,.14,'fixed',color=steel)
done(f,'10-autonomy','U = 17038881271/17082868992 and C ≈ 0.99813952 bit. Public feedback restores the conditional peak with one bit. Autonomous recovery needs four private alternatives.')
f=start('11','Signed loops test all ten hidden discrepancies','The horizontal index is an edge among five vertices. Each row is an actual grade-return word on the guarded bank.')
a=axis(f,0,'Thirty-two loop sign patterns')
a.imshow(np.array([k for _,k in G['checks']]),aspect='auto',interpolation='nearest',cmap=mpl.colors.ListedColormap([red,teal]))
a.grid(False);a.set_xticks(range(10),G['edges']);labels(a,'Packed edge   •   rust means flipped','Kernel loop index')
b=axis(f,1,'Returned totals, ten cuts per phase')
z=np.array(G['totals']);b.barh(range(32),z,color=np.where(z<0,red,teal));b.set_ylim(31.5,-.5);labels(b,'Positive minus negative returns','Kernel loop index')
done(f,'11-loops','Translation cancels every cross term. The sum of squared totals equals 32 times the sum of squared edge discrepancies. Ten independent totals suffice.')
pdf.close()
