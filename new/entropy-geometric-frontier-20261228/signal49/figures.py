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
 'svg.hashsalt':'Obelisk-Anchors','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CLOSURE 49            •     '+n,fontsize=12,color=teal,weight='bold')
    f.text(.047,.861,title,fontsize=24,weight='bold')
    f.text(.048,.81,subtitle,fontsize=12,color=steel)
    return f
def done(f,name,foot):
    f.text(.05,.042,foot,fontsize=10.5,color=steel)
    f.canvas.draw()
    for z in f.findobj(mpl.text.Text):
        if not z.get_visible() or not z.get_text() or z not in f.texts:continue
        lo,_,hi,top=z.get_window_extent().extents
        assert lo>=0 and hi<=f.bbox.width and top<=f.bbox.height,(name,z.get_text())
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
def read(x):return json.load(open('../'+x+'.json'))
d=read('live');h=read('hidden');sp=read('panels');exp=read('experiment');g=read('grid')
def rad(v):return ((int(v[1])+int(v[2]))/(1<<81))**.5
f=start('01','Two retained references sustain all six phases','Mask 255 on the 120-grade tour. One lap takes 384 scans. Products have separate gains of 199/200 or 201/200 in a seven-attempt cycle.')
a=axis(f,0,'Moving payload after each scan')
s=d['steps']
a.scatter(range(384),[rad(q[5]) for q in s],s=10,c=teal);a.axhline(.125,ls='--',color=red,label='Detection floor   1/8')
a.set(xlim=(-2,385),ylim=(0,1.025));labels(a,'Scan index','Radius in outer-wall units');a.legend(frameon=False,loc='lower right',fontsize=10)
a=axis(f,1,'Every attempt is counted')
for row,col,l in [(lambda q:len(q[-1]),blue,'Total'),(lambda q:q[-2],teal,'Renewal only')]:
 a.scatter(range(384),list(map(row,s)),color=col,s=9,label=l)
a.axhline(400,c=red,ls='--',label='Proved ceiling');a.set(xlim=(-2,385),ylim=(0,420));labels(a,'Scan index','K attempts per scan');a.legend(frameon=False,loc='upper left',bbox_to_anchor=(0,.94))
done(f,'01-payload','live.json    /    Squared-radius intervals rounded outward at 80 places in base two. Midpoints give subpixel uncertainty. No physical measurements.')
f=start('02','One-step prediction separates all nine groups','Each row is a totally singular four-space with zero omitted. Within a row, the binary comparison of every pair is silent.')
a=f.add_axes([.08,.255,.86,.46]);a.set_axis_off()
for i,p in enumerate(sp['spread']):
 a.text(-.65,i,chr(i+65),weight='bold',ha='center',va='center')
 for j,x in enumerate(p[1:]):
  c=teal if str(x) in h['hidden']else '#e0e8ea'
  a.add_patch(Rectangle((j-.45,i-.42),.9,.84,fc=c,ec='none'))
  a.text(j,i,str(x),color='white' if c==teal else ink,ha='center',va='center',fontsize=10.5)
a.set(xlim=(-1.2,14.5),ylim=(8.6,-.6))
f.text(.085,.16,'Teal   100 hidden grades',weight='bold',color=teal);f.text(.35,.16,'Grey   35 other nonzero singular grades',weight='bold',color=steel)
done(f,'02-spread','panels.json    /    Entries are decimal masks ordered within each label. The current label and its eight possible successors separate all 135 grades.')
f=start('03','The sharp cost of a charged difference','Unknown positive reference in the 35-direction ball with √35 tan θ ≤ 1/20. The late return may never miss a true input.')
R=132731/210015;C=11296321/1764252009
a=axis(f,0,'Worst false return against any charged mask')
t=np.arange(301);p=(R+t*C)/(t+1)
a.plot(t,p,c=teal);a.axhline(.01,c=red,ls='--',label='False cap   1%');a.scatter([173],[p[173]],s=30,c=red,zorder=4)
a.set(ylim=(0,1),xlim=(0,300));a.legend(frameon=False);labels(a,'Extra matched copies','Probability')
a=axis(f,1,'First passing integer, in basis points')
z=np.arange(169,178);a.bar(z,p[z]*10000,color=[blue if j<173 else teal for j in z])
for j in z:a.text(j,p[j]*10000+3,f'{p[j]*10000:.2f}',fontsize=9,ha='center')
a.axhline(100,c=red,ls='--');a.set(ylim=(0,122),xticks=z);labels(a,'Extra matched copies','False probability × 10,000')
done(f,'03-copies','copies.py    /    Bar labels rounded to 0.01 basis point. The exact fractions in copies.log reject 172 and accept 173. Extra preparations are supplied.')
f=start('04','Two ways to use the same eight actors','Redraw counts every ordered pair, including silence. Complete production counts productive pairs once and keeps the eight seeds.')
a=axis(f,0,'Minimum of the 255 oriented contrasts');b=axis(f,1,'Difference from equal reader shares')
for key,clr in [('redraw',blue),('complete',teal)]:
 m=[];err=[]
 for N,vs,scores in exp[key]:
  m.append(min(map(int,scores))/int(N));err.append(sum(((120*int(i)-int(N))/(120*int(N)))**2 for i in vs)**.5)
 a.plot(m,'o-',label=key.title(),c=clr);b.plot(err,'o-',label=key.title(),c=clr)
a.axhline(1/15,c=red,ls='--',label='Optimal   1/15');a.set(ylim=(-.55,.11))
for q0,y in [(a,'Oriented signed count / total'),(b,'Euclidean distance of the share vectors')]:
 q0.set(xlim=(-.25,11.25),xticks=range(12));q0.legend(frameon=False);labels(q0,'Completed rounds',y)
b.set_ylim(0,.36)
done(f,'04-redraw','experiment.json    /    Markers at integer rounds. The joins guide the eye. Exact leading rates 3/5 and 2/7 apply to different stipulated laws.')
f=start('05','Why temporary storage cannot replace the pair','Left   Each point is a row of the two-parameter additive gauge. Right   The adversary enlarges its grid only at compatible retirements.')
a=axis(f,0,'Gauge coefficients by phase ID')
for i,(x,y) in enumerate(g['v']):
 a.scatter(x,y,s=90,c=teal if i%2==0 else blue);a.text(x+.085,y+.065,str(i),weight='bold')
a.axvline(0,c=steel,lw=.8);a.set(aspect='equal',xlim=(-1.32,1.32),ylim=(-1.32,1.32),xticks=[-1,0,1],yticks=[-1,0,1]);labels(a,'Coefficient of u','Coefficient of v')
a=axis(f,1,'Grid width for C = 2 and E = 1/256')
x=np.arange(g['first']+1);y=(8209/8208)**x/512
a.plot(x,y,c=teal);a.axhline(float(Q(g['bound'])),c=red,ls='--',label='3(C + E/4)');a.scatter(x[-1],y[-1],c=red)
a.legend(frameon=False,loc='center left');a.set(ylim=(0,6.6),xlim=(0,68000),xticks=[0,16000,32000,48000,65919]);labels(a,'Number of grid enlargements','Natural log radius units')
done(f,'05-gauge','Minimum.md and grid.json    /    65,919 enlargements suffice to lift bounded grid equations. No limit on the duration of a retirement epoch is implied.')
f=start('06','The work between sign readings','Mask 255. Each three-scan step reserves 1,200 attempts. An unchanged sign costs six scans and reserves 2,400.')
a=axis(f,0,'120 paid departures in order')
a.bar(range(120),[400*r[4]for r in d['lap']],width=.85,color=[teal if r[4]==3 else blue for r in d['lap']]);a.axhline(1280,c=red,ls='--',label='Mean   1,280')
a.set(xlim=(-1,120),ylim=(0,2900));a.legend(frameon=False,loc='upper center',bbox_to_anchor=(.5,1.01),facecolor=paper);labels(a,'Position in the cycle','Reserved K attempts')
a=axis(f,1,'Worst excess at critical mean load')
xs=range(120);ys=[row[0]-1280*j for j,row in enumerate(exp['windows'])]
a.scatter(xs,ys,c=teal,s=17);a.scatter(85,4000,c=red,s=42,label='85 completed, start 43')
a.set(xlim=(-1,120),ylim=(0,4800));a.legend(frameon=False);labels(a,'Services completed before pending reservation','Excess attempts including pending work')
done(f,'06-bills','experiment.json    /    Each point maximizes over 120 starts. This law bills reserved work. Early stopping can reduce actual attempts.')

f=start('07','Three geometric questions, three different readings','Historical cone chart on an equal scale. The horizontal coordinate is absolute bias. The vertical coordinate is the unfolded radius.')
a=axis(f,0,'The actual counted and conditional points')
x=np.arange(401)/400
a.fill_between(x,x,1,color='#e5efed');a.plot(x,x,color=steel);a.plot(x,np.ones_like(x),color=steel)
goldr=np.sqrt(32/3*(1-np.sqrt(1-3*x*x/16)));a.plot(x[goldr<=1],goldr[goldr<=1],color=gold,lw=1.7)
for u,v,tag,col,dx,dy in [(6/7,np.sqrt(16/21),'Counted',red,-.23,-.015),(0,2**-.5,'Sum peak',blue,.04,-.02),(1/15,1,'Blind tour',teal,.04,-.07),(1/15,1/15,'Index kept',teal,.06,.0)]:
 a.scatter(u,v,color=col,zorder=4);a.text(u+dx,v+dy,tag,color=col)
a.set(xlim=(-.04,1.04),ylim=(-.04,1.04),aspect='equal');labels(a,'Absolute bias','Radius')
a=axis(f,1,'Entropy of a balanced-magnitude refinement')
def entropy(x):
 p=(1+x)/2
 return -(p*np.log2(p)+(1-p)*np.log2(np.maximum(1-p,1e-300)))
a.plot(x,entropy(np.sqrt(x)),color=blue,label='Spectral')
a.plot(x,entropy(np.sqrt(1-x)),color=teal,label='Conditional')
a.plot(x,entropy(np.sqrt(x))+entropy(np.sqrt(1-x)),color=ink,label='Sum')
a.scatter(.5,2*entropy(np.sqrt(.5)),color=red,zorder=5)
a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False,ncol=2,loc='upper center');labels(a,'Squared radius at zero bias','Bits')
done(f,'07-cone','Historical chart · Geometry.md    /    Gold is the small root of 4k²(r² − d²) = r⁴ inside the cell. Right panel assumes constant absolute local bias.')
f=start('08','What a detection floor cannot guarantee','The optimal 120-reader lap is held fixed. Each sign has an unknown positive intensity within one common interval [l, h].')
a=axis(f,0,'Worst oriented contrast')
x=np.linspace(0,1,501);z=(x-7/8)/(x+7/8)
a.plot(x,z,c=teal);a.axhline(0,c=steel,lw=.8);a.axvline(7/8,c=red,ls='--',label='Threshold   7/8');a.set(xlim=(0,1),ylim=(-1,.12))
a.legend(frameon=False,loc='center right');labels(a,'Intensity ratio   l / h   (zero is a limit)','Normalized signed excess')
a=axis(f,1,'Entropy range with the reader hidden')
upper=entropy(np.maximum(0,z));lower=entropy((8-7*x)/(8+7*x))
a.fill_between(x,lower,upper,color='#dcefeb');a.plot(x,upper,color=blue,label='Attainable upper');a.plot(x,lower,color=teal,label='Guaranteed lower')
a.set(xlim=(0,1),ylim=(0,1.05));a.legend(frameon=False,loc='center right');labels(a,'Intensity ratio   l / h   (zero is a limit)','Binary entropy of the sign in bits')
done(f,'08-intensity','Signal.md    /    This is a separate intensity-weighted law. An authenticated count per reading corresponds to the right endpoint.')
pdf.close()
