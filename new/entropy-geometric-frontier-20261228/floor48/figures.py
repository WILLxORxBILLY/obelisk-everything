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
 'svg.hashsalt':'Obelisk-Signal','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CLOSURE 48            •     '+n,fontsize=12,color=teal,weight='bold')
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
d=read('panel');s=read('stock');h=read('bridge');c=read('compass')
def bound(v):return (int(v[0])+int(v[1]))/(1<<385)
def stock(p):
 a,b,c=map(Q,p);return float(a*a+b*b+c*c-a*b-b*c-c*a)**.5
f=start('01','Closing the scale gap','The construction begins with the six Reentry operands. A reported radius is always measured in units of the outer wall.')
a=axis(f,0,'All 39 preparation products')
a.scatter(range(1,40),[float(Q(v[-1]))**.5 for v in s['start']],color=teal,s=32)
a.axhline(1/8,color=red,ls='--',label='Floor   1/8')
a.set(xlim=(0,40),ylim=(0,1));a.legend(frameon=False);labels(a,'Product index in construction order','Radius')
a=axis(f,1,'Two schedules for phase 0')
x=np.arange(120);top=np.array([bound(z[0][0])**.5 for z in h['banks']])
for k,col in enumerate([blue,teal,gold]):a.scatter(x,top/2**k,s=10,c=col,label=['Top','Middle','Low'][k])
a.axhline(.125,c=red,ls='--')
a.set(xlim=(-1,120),ylim=(0,1.16));a.legend(frameon=False,ncol=3,loc='upper center',bbox_to_anchor=(.5,1.01),facecolor=paper,framealpha=.95)
a.set_title('Phase 0 at each stock renewal',loc='left',pad=19,weight='bold',fontsize=14)
labels(a,'Step of the 120-turn program','Radius')
done(f,'01-floor','rail.py and bridge.py    /    Each column of three marks represents three distinct K outputs. The error of the squared-radius enclosure is below plot resolution.')
f=start('02','What the eight actors miss','All 255 nonzero differences, indexed by the original bit mask. Positive sign contrast means that the measured sign agrees with the charge convention.')
for i,idx in enumerate([0,1]):
 a=axis(f,i,['896 hits · original eight','120 hits · two more prepared actors'][i])
 n=len(d[['pure','short'][i]])
 a.scatter(range(1,256),np.array(d['scores'][idx])/n,s=11,c=teal)
 a.axhline(0,c=steel,lw=.8)
 a.scatter(255,d['scores'][idx][-1]/n,c=red);a.set(xlim=(0,264),ylim=(-.01,.084),xticks=[0,64,128,192,255])
 labels(a,'Difference mask   /   categorical index','Charge-oriented contrast')
done(f,'02-signal','charge.py    /    The original walk attains 1/16 or 1/14 except at mask 255 (red). The repaired lap attains 1/15 at every nonzero mask. Theoretical scores, no sampling.')
f=start('03','Production height and charged response','Complete-height counts start with one occurrence of each historical basis grade. The dashed line is the limiting contrast 1/15.')
a=axis(f,0,'Range over the 255 differences')
for j,(N,W,V)in enumerate(d['rounds']):
 z=[int(v)/int(N) for v in V];a.vlines(j,min(z),max(z),color=teal,lw=3);a.scatter([j,j],[min(z),max(z)],c=[red,teal],s=24)
a.axhline(1/15,color=steel,ls='--');a.set(xlim=(-.35,9.35),ylim=(-1.05,1.05));labels(a,'Completed height','Minimum and maximum signed score')
a=axis(f,1,'Share error and two linearized modes')
J=d['J'];M=d['M']
def B(x,y):return sum((y&r).bit_count()for i,r in enumerate(J)if x>>i&1)%2
A=np.array([[B(i,j)for i in M]for j in M])
err=np.array([[int(x)/int(n)-1/120 for x in w]for n,w,v in d['rounds']]);plus=err@(A+np.eye(120)*4)/12
for e,title,col in [(plus,'+2/7 mode',teal),(err-plus,'−1/7 mode',blue)]:
 a.plot(range(10),np.linalg.norm(e,axis=1),'.-',color=col,label=title)
a.legend(frameon=False);a.set_yscale('log');a.set(ylim=(1e-8,1),xlim=(-.3,9.3));labels(a,'Completed height','Euclidean norm   /   log scale')
done(f,'03-share','panel.json    /    A line between dots guides the eye through discrete heights. There is no inference about elapsed physical time or observations between cuts.')
f=start('04','What survives the calibrated measurement','The retained twenty rows are expressed in the historical bivector basis. Channels and components are indexed from one, in acquisition order.')
a=axis(f,0,'Angular and trace sensitivity')
m=np.array([[float(Q(z))for z in row]for row in c['rows']])
a.grid(False);s1=a.imshow(m,cmap='RdBu_r',vmin=-np.max(abs(m)),vmax=np.max(abs(m)),interpolation='nearest')
a.set_xticks([0,4,9,14,19],[1,5,10,15,20]);a.set_yticks([0,4,9,13,16,18,19],[1,5,10,14,17,19,20])
labels(a,'Curvature component','Retained row');f.colorbar(s1,ax=a,shrink=.78,label='Response coefficient')
a=axis(f,1,'Row sums of absolute inverse coefficients')
s2=np.array([float(Q(v))for v in c['norm']]);a.bar(np.arange(1,21),15*s2,color=blue,label='Pooled first')
a.bar(np.arange(1,21),s2,color=teal,label='Sign retained')
a.set(xlim=(0,21),ylim=(0,300),xticks=[1,5,10,15,20]);a.legend(frameon=False,loc='upper left')
labels(a,'Curvature component','Worst error per unit channel noise')
done(f,'04-compass','compass.py    /    Matched calibration only. Using one charge sign until accumulation changes the largest inverse gain from 820/3 to 164/9. Fixed error bounds, no distribution.')
f=start('05','An exact price for crossing parity','A step is counted when the actor hits. Masks 3 and 252 are the only added resident actors. All other masks in the lap have Hamming weight one.')
a=axis(f,0,'Actor used at each departure')
order=[1,2,4,8,16,32,64,128,3,252]
a.scatter(range(120),[order.index(i)for i in d['actors']],s=24,c=[red if i in (3,252)else teal for i in d['actors']]);a.set_yticks(range(10),order)
a.set(xlim=(-1,120),ylim=(-.6,9.6));labels(a,'Departure index','Actor mask   /   categorical')
a=axis(f,1,'Optimal limiting margin under a usage cap')
a.plot([0,1/15,1],[0,1/15,1/15],color=teal,lw=2);a.scatter([0,1/15],[0,1/15],color=red,zorder=5)
a.set(xlim=(0,1),ylim=(0,.08));labels(a,'Allowed fraction of even-mask steps','Worst oriented contrast')
done(f,'05-cost','Charge.md and tour8.json    /    Eight even-mask steps are necessary and sufficient per 120 hits. Position in this list does not measure time.')
f=start('06','Signal through a moving reference','The same tour drives every read. The sign for mask 255 would alternate on a walk using only the eight original actors.')
a=axis(f,0,'Cumulative signed count on difference 255')
sig=np.array([1 if j=='+'else -1 for j in h['signals'][254]])
a.step(range(121),np.r_[0,np.cumsum(sig)],where='post',color=teal);a.axhline(0,color=steel,lw=.7)
labels(a,'Number of reads','Raw signed count');a.set_xlim(0,120)
a=axis(f,1,'One receiver fires per reading')
for i,cl in [(0,teal),(3,blue)]:
 sub=[(j,bound(v)**.5) for j,(k,_,_,__,v)in enumerate(h['examples']['255']) if k==i]
 a.scatter(*zip(*sub),s=18,color=cl,label='Right phase '+str((i-2)%6))
a.axhline(.125,color=red,ls='--');a.legend(frameon=False,loc='upper center',ncol=2,bbox_to_anchor=(.5,1.02))
a.set(xlim=(-1,120),ylim=(0,1.05));labels(a,'Departure index','Successful probe radius')
done(f,'06-reference','bridge.json    /    Dots are certified interval midpoints. Threshold 1/8 in red. The receiver is a two-contact protocol with authenticated refusal.')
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

f=start('08','The cost of retiring every operand','Left · variable log gain bounded by 1/256 per product. Right · keep six references and allow independent gains in [199/200, 201/200].')
d=read('faults')
a=axis(f,0,'Grid exclusion with complete retirement')
x=np.arange(6808);z=(1025/1024)**x/384
assert z[-2]<=2<z[-1]
a.plot(x,z,color=teal);a.axhline(2,color=steel,ls='--',label='Outer bound   2')
a.scatter([6807],[z[-1]],color=red,zorder=5)
a.set(ylim=(0,2.25),xlim=(0,7000),xticks=[0,1700,3400,5100,6807]);a.legend(frameon=False)
labels(a,'Epoch of complete retirement','Minimum absolute log radius ratio')
a=axis(f,1,'High and low contact multipliers')
for off,tag,col in ((5,'High',teal),(7,'Low',blue)):
 for j,row in enumerate(d['held']):
  lo,hi=[float(Q(v))**.5 for v in row[off:off+2]]
  a.vlines(j,lo,hi,color=col,lw=2)
  a.plot([j,j],[lo,hi],'_',c=col,ms=14,label=tag if not j else None)
a.axhline(1,c=steel,ls='--');a.set(xlim=(-.45,5.45),ylim=(0,3.25),xticks=range(6))
a.legend(frameon=False,ncol=2,loc='upper center');labels(a,'Right phase   /   odds made on request','Output radius divided by left radius')
done(f,'08-gain','faults.json and faults.py    /    Exclusion at 6807 is a sufficient bound. Right intervals are deterministic enclosures. Narrow intervals can overlap their end caps.')
pdf.close()
