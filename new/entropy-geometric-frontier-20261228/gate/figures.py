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
 'svg.hashsalt':'Obelisk-gate','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          JOINT GATE 39            •     '+n,fontsize=12,color=teal,weight='bold')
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
R=read('routes');C=read('centre');M=read('restore')
f=start('02','The fifth attempt has a definite answer','The ten simultaneous layouts share this slot-7 trace. Nodes are target grades. Letters are the acting axes.')
a=f.add_axes([.035,.31,.93,.43]);a.axis('off');a.set_xlim(-.6,9.55);a.set_ylim(-1.6,1.6)
a.axvspan(4.61,5.39,color='#fceccf')
for y,rest,ops,c in [(1,[196,164],'CBA',teal),(-1,[163,195],'ABC',red)]:
    P=[(i,(y if i in [7,8] else 0))for i in range(10)]
    for j,(x,v) in enumerate(P):
        if j and (j>=7 or y==1):
            a.plot([j-1,j],[P[j-1][1],v],lw=2,color=c if j>=7 else steel)
            a.text(j-.5,(P[j-1][1]+v)/2+.15,('ABCDE'+ 'D'+ops)[j-1],color=c if j>=7 else steel,ha='center',weight='bold',size=14)
        if j not in [7,8] and y<0:continue
        a.scatter(x,v,s=1800,color=gold if j==5 else c if j in [7,8] else ink,zorder=5)
        a.text(x,v,str(([128,164,196,135,228,228,135]+rest+[128])[j]),ha='center',va='center',zorder=6,color='white',weight='bold',size=13)
        a.text(x,1.42,str(j),ha='center',color=steel)
    a.text(6.4,y,'+'if y==1 else '−',color=c,size=25,weight='bold',ha='right',va='center')
a.text(5,-.65,'refusal',ha='center',color=gold,weight='bold')
for i,(h,b) in enumerate([('Five axes','36   96   67   99   100'),('Successful counts','2      2      2     2      0'),('Setup   /   gate   /   undo','5    +    8    +    5   =   18 writes')]):box(f,.06+.307*i,.115,.266,.114,h,b,colors[i])
done(f,'02-traces','The formal sign compares the successful products with grouped squares. A recorded refusal requires seeing the attempt.')
f=start('03','Which receipt separates the routes?','All 44 successful words, conditioned on the same fixed bank and attempted refusal.')
for i in range(2):
    a=axis(f,i,['Distinct receipt values','Largest remaining history fibre'][i])
    labs=['Endpoint','Sign','Cut 4','Odd bag','Even bag','Cuts 2, 6','2, 4, 6']
    for j,l in enumerate(['endpoint','sign','middle','oddBag','evenBag','twoMiddle','trace']):
        p=R['profiles']['broad'][l]['ops'];v=p[i]
        a.barh(6-j,v,.56,color=teal if not p[3] else red)
        a.text(v+.7,6-j,str(v),va='center',weight='bold')
    a.set_yticks(range(7),labs[::-1]);a.set_xlim(0,49);a.grid(False);a.set_xlabel(['Number of cells','Required distinguishable states'][i])
done(f,'03-fibres','Teal means every cell fixes the sign. Rust means some ambiguity survives. Counting values does not give their frequencies.')
f=start('04','The fourth coordinate is a pairing','Each half is a complete route from AC to BD. A return reverses the second. The sign is positive on equal parities.')
for i in range(2):
    a=axis(f,i,['One active address   /   512 blocks','A different pairing   /   512 blocks'][i])
    t=np.array(C['counts']).reshape(4,4).T if i==0 else np.full((4,4),32)
    a.set_xlim(-.51,3.51);a.set_ylim(3.51,-.51)
    for j in range(4):
        for k in range(4):
            c=red if (j^k) in [1,2] else teal
            a.add_patch(Rectangle((k-.48,j-.48),.96,.96,color=c,alpha=t[j,k]/48))
            a.text(k,j,str(t[j,k]),ha='center',va='center',color='white',weight='bold',size=18)
    a.set_yticks(range(4),C['paths']);a.set_xticks(range(4),C['paths']);a.grid(False)
    a.set_xlabel(['First leg retained     U = 255/256','First leg retained     U = 1'][i],labelpad=12)
done(f,'04-pairing','All eight margins are 128. Both assignments have 256 of each sign. Nine joint directions are lost without the pairing.')
f=start('05','What can a comparison bank preserve?','All 67 binary spans of the four phase taps. Each record is scored on the unchanged 512-phase census.')
a=axis(f,0,'Fate of the sign by rank')
bottom=np.zeros(5)
for v,l,c in [([1,11,12,0,0],'Fair',teal),([0,3,16,8,0],'Partly biased',gold),([0,1,7,7,1],'Disclosed',red)]:
    a.bar(range(5),v,bottom=bottom,color=c,label=l,width=.65)
    for j,w in enumerate(v):
        if w:a.text(j,bottom[j]+w/2,str(w),ha='center',va='center',color='white',weight='bold',size=10)
    bottom+=v
a.set_xticks(range(5));labels(a,'Binary rank','Record spaces');key(a)
a=axis(f,1,'Active phases by leg')
for j,(_,x,h,_) in enumerate(C['phases']):
    a.scatter(j%32,15-j//32,marker='s',s=66,c=(red if h.bit_count()%2 else teal))
    if h%4==0:a.scatter(j%32,15-j//32,s=7,c=paper)
a.grid(False);a.set_yticks([0,5,10,15],[480,320,160,0]);labels(a,'Phase within row','Starting phase')
done(f,'05-phase','Top left is phase 0. Rust is negative, teal positive. White dots mark ABCD first. The 286 inactive names are outside this lap.')
def g(x):
    t=np.clip((1+x)/2,1e-16,1-1e-16)
    return -t*np.log2(t)-(1-t)*np.log2(1-t)
f=start('06','An exact radius can miss the maximum','Balanced route signs and 128 occurrences of each half. The first-leg means are (a, b, −b, −a).')
a=axis(f,0,'All real limits at the same occupation')
v=np.linspace(0,1,250)
for y,l,c in [(g(v),'C at a = b',teal),(g(np.sqrt(1-v*v)),'S at a = b',blue),(g(v)+g(np.sqrt(1-v*v)),'S + C',ink)]:
    a.plot(v,y,lw=2.5,color=c,label=l)
highlight(a,2**-.5,2*g(2**-.5),'1.201752…',(-105,-18));labels(a,'Bias magnitude','Bits');key(a,'lower center')
a=axis(f,1,'Finite census near the best pair')
x,y=np.meshgrid(np.arange(42,49),np.arange(42,49))
w=1e6*(2*g(2**-.5)-g(np.sqrt(1-(x*x+y*y)/8192))-(g(x/64)+g(y/64))/2)
a.grid(False);a.imshow(w,cmap='YlGnBu',origin='lower',extent=[41.5,48.5]*2,aspect='auto')
for i,j in np.ndindex(w.shape):a.text(j+42,i+42,str(round(w[i,j])),ha='center',va='center',color='white' if w[i,j]>950 else ink,size=10)
a.add_patch(Rectangle((44.52,44.52),.96,.96,ec=red,fc='none',lw=2))
labels(a,'64 |a|','64 |b|')
done(f,'06-precision','Right panel shows rounded microbits below the real optimum. At (45,45) r² is 2071/4096. At exactly r² = 1/2, C is only 1/2.')
f=start('07','Reading a signed bank after the undo','The same central discrepancy can move into four slots. The panel assumes a clean signed reference and stable actors.')
a=axis(f,0,'Negative words on 270 pinned layouts')
for j,(v,c,l) in enumerate([([127,117,24,2],blue,'Selected'),([190,71,8,1],teal,'Best at equal grade cost')]):
    a.bar(np.arange(1,5)+.36*(j-.5),v,.35,color=c,label=l)
    for k,b in enumerate(v):a.text(k+1+.36*(j-.5),b+4,str(b),ha='center')
a.set_ylim(0,218);a.set_xticks([1,2,3,4]);labels(a,'Local late corrections','Banks');key(a)
a=axis(f,1,'Layout-blind readout   /   two parities')
a.grid(False)
for i,t in enumerate(M['selected']['masks']):
    for j,k in enumerate([1<<s for s in range(9)]+[17,129]):
        a.scatter(j,12-i,s=149,marker='s',color=(teal if j>=9 else blue) if (t&k).bit_count()%2 else '#e3ecee')
a.set_xticks(range(11),list(range(9))+['P','Q']);a.set_yticks(range(13),M['selected']['masks'][::-1]);labels(a,'Slots 0–8     P = 0 ⊕ 4     Q = 0 ⊕ 7','Returned mask')
done(f,'07-receipt','A negative route lights P or Q. One parity fails on 3, 16, 19. All rows are invisible to the unsigned endpoint reader.')
f=start('08','One gate, three different costs','Masks are scalar comparisons against unchanged residents. Layout and timing are supplied. No signed sensor is counted.')
a=axis(f,0,'Capture on the 44 histories')
for i,V in enumerate([[5,4,6,6],[6,4,8,7]]):
    a.bar(np.arange(4)+i*.36,V,.34,color=[teal,blue][i],label=['Adaptive','Fixed'][i])
    for j,v in enumerate(V):a.text(j+i*.36,v+.12,str(v),ha='center')
a.set_ylim(0,10);a.set_xticks(np.arange(4)+.18,['Sign · 267','Sign · 3','Word · 267','Word · 3']);a.set_ylabel('Worst-case reads');key(a)
a=axis(f,1,'Grade work on the selected banks')
x=np.arange(18,29,2)
for y,b,c,l in [([6,15,30,35,34,15],0,teal,'E'),([6,14,35,44,28,8],np.array([6,15,30,35,34,15]),blue,'U')]:a.bar(x,y,1.3,bottom=b,color=c,label=l)
for j,k in zip(x,[12,29,65,79,62,23]):a.text(j,k+1,str(k),ha='center')
a.set_ylim(0,90);a.set_xticks(x);labels(a,'Successful grade writes per route','Banks');key(a)
done(f,'08-acquisition','All 44 histories need six binary storage positions in the worst case. A predicted sign needs one. Each gate includes a separate refusal.')
f=start('09','Fixed price, variable information','A supplied two-draw valuation and a returned moving target have different update rules.')
a=axis(f,0,'Class-uniform complete-pair production')
t=np.linspace(0,1,201);u=4*t*(1-t)/(3-2*t+3*t*t)
P=lambda t:658/375-208/375*((3*t-1)/2)**2+np.minimum(0,t*(60-73*t)/50)
for y,c,l in [(P(t),blue,'Before'),(P(u),teal,'After')]:a.plot(t,y,color=c,label=l,lw=2.6)
labels(a,'Mass on the five axes','Optimized price');key(a)
a=axis(f,1,'A diagnostic join of actual target visits')
a.bar([0,1],[-121/32400,509/10000],.55,color=[red,teal]);a.axhline(0,lw=1,color=ink)
a.set_xticks([0,1],['ABCDBADC','ABCDDCBA']);labels(a,'Two positive routes','Change in optimized price')
a.text(0,.004,'−121 / 32,400',ha='center');a.text(1,.045,'509 / 10,000',color=paper,ha='center',weight='bold')
done(f,'09-price','Uniform half histograms fix the gate price at 81/50 per successful-visit law, or 134/81 with refusal. The sign defect can still fill [0, 1].')
f=start('10','What each conclusion depends on','Horizontal arrows require the displayed observation. Each row has its own source and scope.')
for j,row in enumerate([
[('05:47   /   centre','Two rim coordinates'),('Separate half ledgers','Rank 35 on 44 histories'),('Paired sign','One extra linear total')],
[('Gate   /   F18','Nine occupied roles'),('Intermediate cuts','44 or 16 tracks by promise'),('Formal return','Five or four reads at most¹')],
[('F09   /   reuse','Attained sign and record'),('Cell masses','D = 1 − m² on each cell'),('F08–10   /   fold','r² = d² + U    •    C and S')],
[('Reported 512 phases','Four specified taps'),('Faithful route choice','All 16 path pairs attained'),('Counted shell','Also needs the flat bill')],
[('Signed execution','Stable actors and inverse'),('Signed comparison','Requires a clean reference'),('Restoration','One to four local changes')]]):
    y=.671-j*.134
    for k,(h,l) in enumerate(row):box(f,.057+.315*k,y,.251,.093,h,l,colors[j])
    for k in range(2):arr(f,.313+.315*k,y+.047,.365+.315*k,y+.047)
done(f,'10-dependencies','¹ Adaptive sign acquisition on the 44. No arrow creates a scheduler, a signed source or a physical reference.')
f=start('11','A sign reference before the target is named','Three possible tasks share one bank. A retained child can cover two outside slots exactly when their grades hit.')
for i,j in enumerate([271,276]):
    a=axis(f,i,['E   /   three children for detection','U   /   two children for detection'][i])
    a.axis('off');a.set_xlim(-1.9,1.9);a.set_ylim(-1.75,1.85)
    w=read('witness')[j];r=R['layouts'][j];o=w['outer'];P=[(-1,1),(1,1),(1,-.4),(-1,-.4)]
    assert r['seed']==67
    for m in w['edges']:
        if m.bit_count()==2:
            x,y=[P[k]for k in range(4)if m>>k&1]
            a.plot(*zip(x,y),'--',color=steel)
    G=set()
    for x,y in w['detect']:
        if x in o and y in o:a.plot(*zip(P[o.index(x)],P[o.index(y)]),lw=4,color=teal)
        else:G.add(x if x in o else y)
    for k,(x,y) in enumerate(P):
        a.scatter(x,y,s=4000,c=gold if o[k]in G else ink,zorder=4)
        a.text(x,y,'slot '+str(o[k])+'\n'+str(r['bank'][o[k]]),color=paper,ha='center',va='center',weight='bold',zorder=5)
    a.text(0,-1.25,'Detect    /    locate    /    recover all',ha='center',color=steel,size=13)
    a.text(0,-1.63,'          '.join(map(str,w['cost'])),ha='center',color=teal,size=15,weight='bold')
done(f,'11-witness','Simultaneous seed 67. Dashed edges hit. Teal lines are held products. Gold marks a retained child with a stable H actor.')
pdf.close()
