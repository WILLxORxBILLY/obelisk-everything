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
 'svg.hashsalt':'Obelisk-glue','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          GEOMETRY OF RECORDS            •     '+n,fontsize=12,color=teal,weight='bold')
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

D=json.loads(Path('../../mass/mass.json').read_text()); M=D['models']; C=json.loads(Path('../merge.json').read_text())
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

f=start('02','The cost of hiding the last distinction','A and B are disjoint cells. Their signed biases are m and β. Merging once more adds exactly st(m − β)² / (s + t) to the unresolved variance.')
a=axis(f,0,'Area gained by merging')
t=np.linspace(-1,1,151)
for u,c in [(0,teal),(.5,red),(-.5,blue)]:
    a.plot(t,2/3*(t-u)**2,label='β = '+str(u),color=c,lw=2.5)
    a.scatter(u,0,color=c,s=46,zorder=3)
a.legend(frameon=False);labels(a,'Active bias m','Additional U × 294')
a=axis(f,1,'The address comparisons');a.axis('off')
def cube(i):
    return .15+.55*(i&1)+.16*(i>>2),.09+.57*(i>>1&1)+.19*(i>>2)
for i in range(8):
    for j in [1,2,4]:
        if i&j:
            on=[i,i^j] in C['cube']
            a.plot(*zip(cube(i),cube(i^j)),lw=3.3 if on else 1.6,color=teal if on else '#bdc7cc',ls='-' if on else '--')
for i in range(8):
    x,y=cube(i)
    a.scatter(x,y,s=1200,c=ink,zorder=4)
    a.text(x,y,format(i,'03b'),ha='center',va='center',size=11,color='white',zorder=5)
a.set_xlim(0,1);a.set_ylim(-.14,1);a.text(.5,-.13,'Seven edges suffice after the delay test',ha='center',weight='bold',color=teal)
done(f,'02-loss','Left panel uses s = 2/294 and t = 1/294. Each green edge at right tests the actual four-slide toggle in one address direction, from a uniform phase law.')
f=start('03','Which requirements close the gaps?','Rank 285 joins every flat weight. A span of dimension three compares all eight addresses after the phase test.')
a=axis(f,0,'Degrees of freedom after one crossing')
a.set_frame_on(False)
for i,k in enumerate([1,2,4,285]):
    for r in range(4):
        n=k+2**(3-r)-2
        a.add_patch(Rectangle((r,i),.96,.93,fc=teal if not n else '#f7dfd4' if n<20 else '#f2c4ac'))
        a.text(r+.48,i+.465,str(n),ha='center',va='center',color='white' if n==0 else ink,size=17,weight='bold')
a.set(xlim=(0,4),ylim=(4,0),xticks=np.arange(4)+.48,yticks=np.arange(4)+.46)
a.set_xticklabels(range(4));a.set_yticklabels([1,2,4,285]);a.tick_params(length=0)
labels(a,'Rank of phase-dependent address changes','Flat components')
a=axis(f,1,'Flat support at full address rank')
a.set_xlim(-1,18);a.set_ylim(-2,18);a.set_aspect('equal');a.axis('off')
for i in range(286):
    x=i%17;y=16-i//17
    a.scatter(x,y,c=red if i>=269 else teal,s=25)
a.text(8,-1.8,'269 plus    /    17 minus    /    285 tree edges',weight='bold',ha='center')
done(f,'03-rank','The bottom row uses just one tested flat edge. Uniform phase alone leaves 284 free parameters even when all three address slides are tested.')
f=start('04','One reciprocal shift, sometimes two laws','Normalized mass in units of 1/294, after a common change of all positive reciprocals by t and of negative reciprocals by −t.')
cert=json.loads(Path('../gauge.json').read_text())
def T(c,t):
    return (261+c)/(1+t)+(17-c)/(1-t)+(8-c)*(1/(2/3+t)+1/(2-t))+c*(1/(2+t)+1/(2/3-t))
for i,c in enumerate([0,8]):
    a=axis(f,i,['269 labels  ·  all eight attachments plus','277 labels  ·  all eight attachments minus'][i])
    t=np.linspace(-.15,.663,390);a.plot(t,T(c,t),color=blue,lw=2.6)
    a.axhline(294,color=steel,lw=1.25,ls='--')
    a.set_ylim(172,370);labels(a,'Reciprocal shift t','Total mass × 294')
    highlight(a,0,294,'Counted')
    if c:
        t=float(Q(cert['second'][8][0]));highlight(a,t,294,'t ≈ %.6f'%t,(-108,11))
    else:a.text(.28,217,'No second law',weight='bold',color=teal)
done(f,'04-gauge','All visible pair areas agree at either root. The right-hand alternative even preserves uniform active words. One pooled reading separates the roots.')
f=start('05','How a return removes one free parameter','A question has two endpoints. A contact matches the common endpoint and carries the other to the other.')
for k,title in enumerate(['Three contacts  ·  star','Three contacts  ·  triangle']):
    a=axis(f,k,title);a.axis('off')
    pts=[(.5,.81),(.17,.25),(.83,.25),(.5,.44)]
    for i in range(3):a.plot(*zip(pts[i],pts[(i+1)%3 if k else 3]),c=[teal,red,blue][i],lw=4)
    for i,(x,y) in enumerate(pts[:3 if k else 4]):
        a.scatter(x,y,s=1850,c=ink,zorder=4)
        a.text(x,y,['0','269','488'][i] if k else 'abcd'[i],va='center',ha='center',color='white',weight='bold',zorder=5)
    a.set(xlim=(0,1),ylim=(0,1));a.text(.5,.02,['Identity return  ·  one gauge','Exchanging return  ·  no gauge'][k],weight='bold',ha='center')
done(f,'05-cycle','Right-hand vertices are raw row indices. Row 488 is at phase 4. It changes sign from minus to plus between delays 0 and 1. Pooling it requires individual raw access.')
f=start('06','The 269-label compression','At the minimum, pair 17 negatives and eight active addresses with different positive flats. The sign is retained jointly after each delay.')
a=axis(f,0,'The original names and their new labels')
a.axis('off')
for i in range(269):
    x=i%19;y=14-i//19
    col=red if i<17 else blue if i<25 else teal
    a.add_patch(Rectangle((x,y),.82,.83,fc=col))
    if i<25:a.text(x+.41,y+.41,'−'if i<17 else str(i-17),color='white',weight='bold',va='center',ha='center',size=9)
a.set(xlim=(-.2,19),ylim=(-2,16));a.text(0,-1.65,'Red includes a minus flat. Blue includes an address.',size=11)
a=axis(f,1,'Remaining raw dimensions')
def deficiency(t,k):return 4382-(286-k+8*(1+t) if t<512 else 286-k+4096+k)
for k,col in [(0,teal),(8,red)]:
    t=np.arange(504,513);a.plot(t,[deficiency(int(v),k) for v in t],marker='o',lw=2,label=str(277-k)+' labels',color=col)
a.legend(frameon=False);labels(a,'Distinct initial delays','Dimension of the kernel')
done(f,'06-chart','At 511 delays separate every active name. The compressed chart still has eight missing directions. At 512 delays the signed masses fix all 4,382 probabilities.')
f=start('07','Reading one actual phase','Columns are initial delays. The highlighted dots give a minimum fixed selection within the earliest feasible horizon.')
a=axis(f,0,'Distinct signatures of the 512 phases')
trace=D['trace']*2
t=np.arange(39);v=[len({tuple(trace[i:i+j+1]) for i in range(512)}) for j in t]
a.plot(t,v,c=teal,lw=2.5)
highlight(a,8,v[8],'195');highlight(a,38,512,'512',(-27,12));a.set_ylim(0,570)
labels(a,'Largest delay in the prefix','Signatures')
a=axis(f,1,'Disjoint witnesses for 17 required reads')
import ast
ss=ast.parse(Path('../native/horizon.py').read_text())
for n in ss.body:
    if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name) and n.targets[0].id in ('offsets','pairs'):globals()[n.targets[0].id]=ast.literal_eval(n.value)
for i,(u,v) in enumerate(pairs):
    for j in range(39):
        if trace[u+j]!=trace[v+j]:a.scatter(j,i+1,color=red if j in offsets else blue,s=43)
a.set_yticks([1,5,9,13,17]);a.invert_yaxis();labels(a,'Initial delay','Phase pair number')
done(f,'07-acquire','Each row needs a distinct differing slot. Nine adaptive reads work with feedback and restoration. Requiring increasing delays moves the nine-read bound to 85.')
f=start('08','What the experiment adds','Every arrow is conditional. The last column gives a sufficient set of actual equalities. Availability alone passes no statistical test.')
a=f.add_axes([.055,.14,.89,.58]);a.axis('off')
for j,(title,items) in enumerate([('Algebra',['Named inputs','F09–11 signed comparison','Joint name and answer','Finite Boolean indicators']),('Transport',['Two records on one start','Actual grouping access','Address differences','Flat contact components']),('Measured result',['No last-merge loss','Rank 285 and dimension 3','One original crossing','1/294 and 1/150528'])]):
    x=.014+.341*j;col=[teal,blue,red][j]
    a.text(x+.14,.96,title,color=col,size=15,weight='bold',ha='center')
    for i,u in enumerate(items):
        y=.74-.22*i
        a.add_patch(FancyBboxPatch((x,y),.28,.125,boxstyle='round,pad=.006',ec=col,fc='#f3f7f5'))
        a.text(x+.14,y+.06,u,ha='center',va='center',size=11)
        if i<3:a.annotate('',(x+.14,y-.084),(x+.14,y),arrowprops=dict(arrowstyle='->',color=col))
    if j<2:a.annotate('',(x+.334,.803),(x+.289,.803),arrowprops=dict(arrowstyle='->',color=ink))
done(f,'08-path','The arrival law, the controls actually issued, the conditional sign assignment and the clock remain separate. A proof of identification cannot generate visits.')
pdf.close()
