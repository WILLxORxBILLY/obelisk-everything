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
D=json.loads(Path('source.json').read_text())
blocks=D["blocks"]
ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-294','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REPEATED USE            •     '+n,fontsize=12,color=teal,weight='bold')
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

def num(x):return float(Q(x))
def load(k):return json.loads(Path('../'+k+'.json').read_text())
wait=load("waiting"); cap=load("capacity"); native=load("native")
def ax(f,i,title):
    a=f.add_axes([.075+i*.48,.18,.39,.53],facecolor=paper)
    a.set_title(title,loc='left',pad=16,fontsize=14,color=ink,weight='bold')
    a.grid(True,axis='y',alpha=.18);a.set_axisbelow(True)
    return a
def dot(a,x,y,t,c,xy=(7,9)):
    a.scatter(x,y,s=66,color=c,zorder=5,edgecolor=paper)
    a.annotate(t,(x,y),xytext=xy,textcoords='offset points',color=c,weight='bold',fontsize=11)
def legend(a,pos='best'):
    a.legend(frameon=True,facecolor=paper,edgecolor='none',loc=pos,fontsize=10)
d=6/7;s=2/np.sqrt(147)
f=start('01','The point stays fixed. The observation changes.',
    'Depth d = 6/7     •     height 1 − d = 1/7     •     transverse radius s = 2/√147     •     t = r² = 16/21')
a=ax(f,0,'Meridian and counted crossing')
x=np.linspace(0,1,500); y=np.sqrt(1-x*x); q=2*x*x/(1+np.sqrt(1-3*x*x/16))
a.fill_betweenx(x,0,y,color='#e2f0ec')
a.plot(y,x,color=teal,lw=2,label='Sphere wall   r = 1')
a.plot([1,1],[0,1],color=blue,linestyle='--',label='Cylinder   s = 1')
a.plot(np.sqrt(q[q<=1]-x[q<=1]**2),x[q<=1],color=red,lw=2,label='64 U = 3 t²')
dot(a,s,d,'All three readings',red,(10,5));dot(a,np.sqrt(.5),0,'Equilibrium',teal,(-55,10))
a.plot([s,1],[d,d],ls=':',color=steel)
a.set(xlabel='Transverse radius s',ylabel='Depth d',xlim=(-.04,1.06),ylim=(-.04,1.06),aspect='equal');legend(a,'center')
a=ax(f,1,'Defect-weighted posteriors')
for i,(key,label) in enumerate(zip(['original','H1','H13'],['Original','H = 1','H = 13'])):
    for b in cap[key]['bins']:
        m=num(b['m']);w=num(b['mass'])*(1-m*m)*147/4
        if w>0:
            a.scatter(m,i,s=1150*w,color=colors[i],edgecolor=paper,zorder=5)
            a.annotate(b['m'],(m,i),xytext=(6 if m>.85 else -6,24 if m!=29/35 else -32),ha='left' if m>.85 else 'right',textcoords='offset points',color=colors[i],weight='bold')
a.axvline(d,ls='--',color=steel);a.set(yticks=[0,1,2],yticklabels=['Original','H = 1','H = 13'],xlabel='Mixed bias m     •     dot area proportional to Mδ / U',ylim=(-.5,2.55),xlim=(-.1,1.05))
a.text(.08,1.88,'Literal     a = 6/7\nOne mixed value',color=red)
a.text(.08,.90,'Literal     a = 6/7\nShares 17/32 and 15/32',color=blue)
a.text(.17,-.08,'Hidden diagonal vanishes',color=teal)
done(f,'01-chart','Area on the sphere and cylinder agrees at fixed depth. Occurrence is supplied. All 4,382 words survive each read.')

f=start('02','Closing the plane under repeated observation',
 'Uniform H-copy labels on the original words. The minimum counts directions reachable from the constant, preserving both T and J.')
a=ax(f,0,'An arithmetic test decides the carrier')
for c in D['costs']:
    h,k=c['H'],c['minimum']
    a.vlines(h,3.75,k,color=colors[6-k],alpha=.32)
    a.scatter(h,k,s=85,color=colors[6-k])
a.set(yticks=[4,5,6],xticks=[1,3,5,7,9,11,13,15,17],xlabel='Auxiliary size H',ylabel='Least real dimension',ylim=(3.65,6.4))
a.text(1.1,5.38,'Two mixed, two pure values',color=teal)
a.text(7.2,4.18,'One mixed posterior',color=red)
a.text(8.9,4.79,'Two mixed, one pure',color=blue)
a=ax(f,1,'Where finite periods stop')
a.axvspan(-.5,.5,alpha=.10,color=blue)
a.axvline(6/7,color=red,lw=1.3,ls='--')
a.plot([.5,6/7],[.55,.55],color=steel);a.text(.59,.60,'5/14',weight='bold')
for m,lab in [(-.5,'−1/2'),(0,'0'),(.5,'1/2')]:dot(a,m,.36,lab,blue)
dot(a,6/7,.78,'Target   6/7',red,(-95,7))
a.plot([.5,np.sqrt(3)/2],[.15,.15],color=teal,lw=3)
a.text(-.51,.86,'Rational masses\nand rational d, U',color=blue,weight='bold')
a.text(-.51,.13,'Irrational split, period 12',color=teal,weight='bold')
a.set(xlabel='Defect-weighted mean a',yticks=[],xlim=(-.6,1.02),ylim=(0,1))
done(f,'02-closure','The three dots show possible recurrent mixed biases when rational. The shaded mean bound also holds for irrational biases with rational masses.')

f=start('03','Three kinds of repetition',
    'H = 1   •   bin B   •   m = 29/35   •   a supplied coherent reflection pair   •   tick n counts applications of Q = JT')
a=ax(f,0,'Keep the signed amplitudes')
theta=np.linspace(0,2*np.pi,400);a.plot(np.cos(theta),np.sin(theta),color=steel,alpha=.32)
v=-np.arange(10)*np.arccos(29/35)
a.plot(np.cos(v),np.sin(v),color=teal,alpha=.7)
for i,t in enumerate(v):
    a.scatter(np.cos(t),np.sin(t),color=teal,s=46)
    a.text(1.14*np.cos(t),1.14*np.sin(t),str(i),ha='center',va='center',color=teal)
a.plot([0,np.cos(v[1])],[0,np.sin(v[1])],color=red,lw=2)
a.set(xlabel='Record coordinate',ylabel='Hidden coordinate',aspect='equal',xlim=(-1.3,1.3),ylim=(-1.3,1.3))
a=ax(f,1,'Read the sign at different times')
for j,(k,name) in enumerate([('coherent','Only at the end'),('read','Initially and at every tick')]):
    a.plot([num(z[k]) for z in blocks[2]['turns'][:19]],'o-',lw=2,ms=4,color=colors[j],label=name)
a.plot(np.arange(0,19,2),(16/21)**np.arange(10),'s:',color=red,label='Projected plane, even n only')
a.set(ylabel='Sign mean or projected amplitude',xlabel='Tick n',xticks=np.arange(0,19,2),ylim=(-1.15,1.48));legend(a,'upper right')
done(f,'03-rotor','The red series is a separate experiment. The projection B² = (16/21)I contracts both directions. The unreduced sign satisfies T² = I.')

f=start('04','Two public turns attain the binary limit',
    'H = 1  •  label and law preserved   •   old addresses can move only where allowed   •   the signed target still lies outside the binary alphabet')
a=ax(f,0,'Maximum pairs under the stated access')
order=['name','c0','c1','c2','signed','both']
vals=[next(x['pairs'] for x in native['rows'] if x['H']==1 and x['mode']==k) for k in order]
a.barh(range(6),vals,color=[steel,blue,blue,blue,steel,teal],height=.62)
for i,z in enumerate(vals):a.text(z+20,i,str(z),va='center',weight='bold')
a.set(yticks=range(6),yticklabels=['Address','c₀','c₁','c₂','+ sign','Two turns'],xlim=(0,1300),xlabel='Opposite-sign pairs moved')
a=ax(f,1,'The price of keeping the old address')
z=np.arange(447)
a.plot(2*z,657+z,color=teal,lw=3)
dot(a,0,657,'657 internal',blue,(9,-19));dot(a,892,1103,'1,103 pairs',teal,(-105,10))
dot(a,802,1024,'Next sign independent',red,(-114,-27))
a.text(14,1060,'Global minimum MSE\n45/896',color=teal,weight='bold',fontsize=14)
a.set(xlabel='Words changing address',ylabel='Opposite-sign pairs moved',xlim=(-40,950),ylim=(605,1180))
done(f,'04-dispatch','+ sign permits a whole-cell command using old address and sign. The independent read uses a different number of A and B swaps from the frontier.')

f=start('05','One initial seed or an open random port?',
 'Given a starting sign   •   arbitrary schedules of projective sign reads through tick N   •   the control history is available separately')
a=ax(f,0,'Exact equiprobable seed cost')
n=np.arange(0,13)
for i,(k,label) in enumerate([(1,'Original  ·  1'),(354025,'Both H = 1 bins  ·  354025ᴺ'),(49,'H = 13  ·  49ᴺ')]):
    a.plot(n,np.log2(k)*n,'o-',color=colors[i],label=label,ms=4)
a.set(xlabel='Horizon N',ylabel='log₂ of seed cardinality');legend(a,'upper left')
a=ax(f,1,'Same kernel, different local undo cost')
b=np.linspace(0,64/289,220)
a.plot(b,1-64/289-b,color=teal,lw=2,label='Identity')
a.plot(b,64/289-b,color=blue,lw=2,label='Flip')
a.plot(b,b,color=red,lw=2,label='Each constant')
a.text(.016,.41,'Any enabled constant needs\\ntwo receipt values'.replace('\\n','\n'),color=red,weight='bold')
a.set(xlabel='Mass b per constant command   •   A, m = 15/17',ylabel='Slot probability',xlim=(-.006,.23),ylim=(-.03,1.04))
legend(a,'upper right')
done(f,'05-memory','The inverse gets the slot. Radix one suffices with only permutations. The initial seed problem on the left allows no fresh slots.')

f=start('06','The information gap closes quadratically in log scale',
    'Original parser   •   independent unmarked names   •   p = 3/620   •   exact fairness and held biases   •   real edge probabilities')
a=ax(f,0,'One tilt, asymptotic coefficient')
a.plot([x['m'] for x in wait['curves']],[-x['log2_gap_per_h2'] for x in wait['curves']],color=teal,lw=3)
dot(a,.2,-wait['log2_gap_per_h2'],'m = 1/5',red,(-76,12))
a.set(xlabel='Absolute held bias',ylabel='Limit of −log₂(excess bits) / h²',ylim=(0,None))
a=ax(f,1,'Optimal leading phase shares')
v=100*np.array(wait['joint']['phase_shares'])
a.bar(range(8),v,color=[blue]*7+[teal])
for i,z in enumerate(v):a.text(i,z+.8,f'{z:.1f}',ha='center',fontsize=10,weight='bold')
a.set(xticks=range(8),xlabel='Old active address   •   report 18 witness',ylabel='Share of h phases (%)',ylim=(0,34))
a.text(-.15,26,'Joint limiting coefficient\n≈ 0.0000347545',color=blue,weight='bold')
done(f,'06-wait','Illustrative slopes are numerical. The theorem is for fixed nonzero interior tilts as h grows. It supplies no accuracy guarantee at a specific small h.')

f=start('07','Exact controls for the waiting construction',
 'Separate rational tail experiment    •    r = 1/2    •    d = 1/64    •    K positive-machine phases in paired modes before fixed overhead')
a=ax(f,0,'First mismatched term at index 2K')
rows=wait['controls'];ks=[v['K'] for v in rows]
for c,k,l in [(red,'log2_scale','Proved scale'),(teal,'log2_first_error','Exact error')]:
    a.plot(ks,[-v[k] for v in rows],marker='o',color=c,label=l,ms=4)
a.set(xlabel='Even order K',ylabel='−log₂ of absolute value',xticks=ks);legend(a)
a=ax(f,1,'The ratio stays bounded away from zero')
a.plot(ks,[2**(v['log2_first_error']-v['log2_scale']) for v in rows],'o-',color=blue)
a.set(xlabel='Even order K',ylabel='First absolute error / proved scale',xticks=ks,ylim=(0,None))
done(f,'07-control','Exact checks isolate real roots and verify the alternating weights. Changing d to 1 at K = 2 gives nonreal roots. The small-tail hypothesis matters.')

f=start('08','A stationary switch cannot reproduce the measured path',
 'Joint total variation on the repaired label and every sign through tick N   •   same initial law   •   independent slots are supplied only to the open device')
limits=json.loads(Path('path.json').read_text())
for i,k in enumerate(['H1','H13']):
    z=limits[k]
    a=ax(f,i,'No auxiliary' if i==0 else 'Thirteen uniform copies')
    t=np.arange(1,27)
    mixed=[(num(b['mass']),num(b['m'])) for b in cap[k]['bins'] if abs(num(b['m']))<1]
    err=sum(w*m*(1-m**(2*t)) for w,m in mixed)
    assert max(abs(err[:9]-np.array(list(map(num,z['matched'])))))<1e-14
    a.plot(t,err,color=teal,lw=2.5)
    a.scatter(t[:9],err[:9],s=40,color=teal)
    for nm,c,lab in [('closed',red,'Closed limit   '),('open',blue,'Open limit   ')]:
        v=num(z[nm]);a.axhline(v,color=c,ls='--',lw=1.6)
        a.text(1,v+.003,lab+z[nm],color=c,weight='bold',bbox=dict(facecolor=paper,edgecolor='none',pad=.5))
    a.text(4,.023,'One tick   8/343',color=teal,weight='bold')
    a.set(xlabel='Horizon N',ylabel='Transcript distance',ylim=(0,.121),xlim=(0,27))
done(f,'08-path','Dots enumerate every transcript through tick 9. Curves use the maximal matching with independent δ-slots. The closed limit assumes fixed finite deterministic memory.')
pdf.close()
