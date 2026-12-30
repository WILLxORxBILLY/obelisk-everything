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
D=json.loads(Path('envelope.json').read_text())

ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-294','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          FOURTH TURN            •     '+n,fontsize=12,color=teal,weight='bold')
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
P=load("port"); N=load("native"); O=json.loads(Path("orbit.json").read_text()); Z=load("arithmetic")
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

d=6/7;U=4/147;M=1-U;V=M-d*d
def g(x):
    p=(1+x)/2
    return -(p*np.log2(np.maximum(1e-100,p))+(1-p)*np.log2(np.maximum(1e-100,1-p)))
def nodes(a,tau):
    B=U*(M-a)/V
    j=[[d,V**.5,0],[V**.5,-d,max(0,B)**.5],[0,max(0,B)**.5,tau]]
    x,b=np.linalg.eigh(j)
    return np.clip(x,-1,1),b[0]**2
def upper(a):
    t=(M-a)/V
    l=-1+t*(1+d);r=1-t*(1-d)
    G=lambda u:float(np.dot(g(nodes(a,u)[0]),nodes(a,u)[1]))
    L,R=G(l),G(r)
    for _ in range(50):
        x=(2*l+r)/3;y=(l+2*r)/3
        if G(x)<G(y):l=x
        else:r=y
    return [L,R,max(G((l+r)/2),L,R)]
def curves(a):
    b=1-U*a/M
    return [a,U*g(a**.5)/(1-a),1-M*(1-g(b**.5))/b,*upper(a)]
rows=np.array([curves(a) for a in np.linspace(d*d,M,241)])
for r in D['profiles']:assert abs(upper(num(r['a']))[-1]-num(r['high'][0]))<1e-10
Path("curves.json").write_text(json.dumps(np.round(rows,14).tolist(),separators=(',',':'))+'\n')
f=start('01','The compression remembers a fourth moment',
 'Counted d = 6/7     •     height 1/7     •     √U = 2/√147     •     r² = 16/21     •     64U = 3r⁴     •     W = ‖Q⁴e − e‖² / 16')
a=ax(f,0,'Cone meridian   /   same counted position')
s=np.linspace(0,1,400)
a.fill_between(s,1-np.sqrt(1-s*s),1,color='#e4efed')
a.plot(s,1-np.sqrt(1-s*s),color=teal,lw=2,label='Sphere wall')
a.plot(s*3**.5/8,1-np.sqrt(s-3*s*s/64),color=red,lw=2,label='Crossing')
a.axhline(1,color=blue,ls='--')
dot(a,np.sqrt(U),1-d,'All three records',ink,(17,4))
dot(a,2**-.5,1,'Equilibrium  t = 1/2',blue,(-75,-23))
a.set(xlabel='Transverse radius   √U',ylabel='Height   1 − d',xlim=(-.01,1.03),ylim=(0,1.05))
a.set_aspect('equal');legend(a,'lower right')
a=ax(f,1,'Signed orbit   /   four applications on one row')
s=np.linspace(0,np.pi*2,360)
a.plot(np.cos(s),np.sin(s),color=steel,alpha=.4)
for j,(x,k) in enumerate([(0,'Original active'),(15/17,'H = 1   A'),(6/7,'H = 13   A')]):
    z=np.exp(-1j*np.arange(5)*np.arccos(x))
    a.plot(z.real,z.imag,color=colors[j],lw=2,marker='o',label=k)
    a.scatter(z.real[-1],z.imag[-1],s=114,marker='D',color=colors[j],zorder=5)
a.set_aspect('equal');a.set(xlabel='Visible',ylabel='Hidden',ylim=(-1.13,1.13),xlim=(-1.14,1.14))
legend(a,'upper right')
done(f,'01-geometry','Diamonds locate the fourth image of a normalized record input.  The counted mixed row returns.  The two literal repairs have the same depth and defect.')

f=start('02','How many signs were in the word?',
 'R = three triple parities   •   active word weight one   •   each address contains 512 equal atoms   •   one private pair and listener access')
a=ax(f,0,'A reversible rotation of the nine free bits')
angles=np.pi/2-np.arange(9)*np.pi*2/9
for j,t in enumerate(angles):
    X,Y=np.cos(t),np.sin(t)
    a.scatter(X,Y,s=1200,color=teal if j==0 else blue)
    a.text(X,Y,['n','w₀','w₁','w₂','w₃','w₄','w₅','w₁₀','w₁₁'][j],color=paper,weight='bold',ha='center',va='center')
    a.annotate('',xy=(np.cos(angles[j-1]),np.sin(angles[j-1])),xytext=(X,Y),arrowprops={'arrowstyle':'->','lw':2,'shrinkA':20,'shrinkB':20,'color':ink})
a.text(0,0,'Read (−1)ⁿ\nRotate\nRead again',ha='center',va='center',size=15,weight='bold')
a.set(xlim=(-1.28,1.28),ylim=(-1.27,1.27));a.set_aspect('equal');a.axis('off')
a=ax(f,1,'Support cost of a conditional fair trace')
n=np.arange(1,14)
a.plot(n,2.**n,'o-',color=red,label='Required by fresh fair signs')
a.plot(n,np.minimum(512,2.**n),'o--',color=teal,label='One retained active fibre')
a.plot(n,[2]*len(n),color=steel,label='Hold or repeat one leaf')
dot(a,9,512,'512',ink,(-26,14))
a.set(xlabel='Number of signs including the initial sign',ylabel='Distinct sign strings',yscale='log',xticks=n)
legend(a,'upper left')
done(f,'02-rotation','One fixed implementation uses 57 binary additions compiled to 171 transvections per update.  At the tenth sign TV is exactly 1/2.  No update is compelled.')

f=start('03','The repaired observation blocks the score',
 'H = 1   /   bin B   •   6,125 mass units   •   4,608 frozen flats   •   480 paired swaps per calibrated comparison')
a=ax(f,0,'Overlap of the two pivot events')
r=N['bins'][1];data=[r['leafOverlap'],*[x['K'] for x in r['pathChecks']],r['overlap'],r['separated'],num(r['ideal'])]
for j,h in enumerate(data):
    a.bar(j,h,color=[red,red,red,blue,blue,teal][j],width=.7)
    a.text(j,h+13,str(h) if j<5 else '36864/245',ha='center',fontsize=10,weight='bold')
a.set(xticks=range(6),xticklabels=['One\nleaf','Leaf\npaths','Leaf\nbridge','All odd\nmasks','Mobile\nbridge','Ideal'],ylim=(0,870),ylabel='K   /   mass of the common event')
a=ax(f,1,'The best signed score misses in every bin')
for j,k in enumerate(N['bins']):
    a.bar(j-.18,num(k['W']),width=.32,color=teal,label='Target W in bin' if not j else None)
    a.bar(j+.18,num(k['transportProxy']),width=.32,color=red,label='Best with mobile transport' if not j else None)
a.axhline(0,color=ink,lw=1);a.set(xticks=range(3),xticklabels=['H = 1   A','H = 1   B','H = 13   A'],ylabel='Conditional signed score',ylim=(-.31,.28))
legend(a,'lower left')
done(f,'03-frozen','If both pivot probabilities equal t, the deficit is 4(K/M − t²).  Every inert word avoids both pivots.  Even a mobile bridge cannot change these words.')

f=start('04','How much of the law has survived?',
 'Scalar coherent returns   •   Kₙ has entries c|i−j|   •   a first singular matrix fixes the unlabelled bias law')
a=ax(f,0,'Gram rank through the observed prefix')
for j,(k,r) in enumerate(D['orbits'].items()):
    a.plot(range(11),r['ranks'],color=colors[j],lw=3-j*.6,marker=['s','o','x'][j],ls=['-','--',':'][j],label=k)
a.set(xticks=range(11),yticks=range(1,8),xlabel='Last available turn n',ylabel='Minimum cyclic dimension',ylim=(.5,7))
legend(a,'lower right')
a=ax(f,1,'The same ranks can hide different returns')
for j,(k,r) in enumerate(D['orbits'].items()):
    a.plot(range(17),list(map(num,r['allC'])),color=colors[j],marker=['s','o','x'][j],ls=['-','--',':'][j],label=k)
a.set(xticks=range(0,17,2),xlabel='Turn j',ylabel='Scalar return   ⟨e, Qʲe⟩',ylim=(.60,1.03))
legend(a,'lower left')
done(f,'04-closure','Original and H = 13 share the rank curve.  Retaining every named row instead costs 302, 266 and 265 dimensions for original, H = 1 and H = 13.')


f=start('05','The sixth dimension and the missing entropy',
 'Fixed literal third moment   •   a = W/U   •   ε = (a − d²)/(5/21)   •   optimal displacement and entropy gain are both of order ε¹⁶⁹')
a=ax(f,0,'Sharp weighted interval at counted depth')
x,y,o,l,r,k=rows.T
a.fill_between(x,y,k,color='#d4e7e1')
for z,c,t,ls in [(y,teal,'Sharp minimum','-'),(k,blue,'Sharp maximum','-'),(o,steel,'Even returns only, upper','--'),(r,red,'One five-dimensional endpoint',':')]:
    a.plot(x,z,lw=2,ls=ls,label=t,color=c)
dot(a,num(D['profiles'][0]['a']),num(D['actual'][0]),'H = 1',ink,(5,20))
a.set(xlabel='Defect-weighted second moment a',ylabel='Conditional entropy   /   bits',xlim=(.728,.984),ylim=(.036,.064))
legend(a,'lower right')
a=ax(f,1,'H = 1   /   resolving the optimizer')
a.axis('off')
for j,(v,t) in enumerate([('0.03809878264','Minimum at this fourth return'),('0.03823981614','Actual repaired partition'),('0.03959562749','Maximum at the same four returns'),('(1.096, 1.139) × 10⁻²⁴³','Strict gain over the best five-dimensional law, in bits')]):
    a.text(.02,.91-.24*j,v,weight='bold',size=21,color=[teal,ink,blue,red][j],transform=a.transAxes)
    a.text(.02,.82-.24*j,t,fontsize=11,color=steel,transform=a.transAxes)
done(f,'05-envelope','The left graph is numerical.  The gain interval is certified with rational root and logarithm bounds.  Both sharp entropy extrema require dimension six in the interior.')

f=start('06','What the mutual cosines miss',
 'Uniform draws among six packet designs in one shared orbit   •   coordinates are the five active Walsh coefficients divided by c')
a=ax(f,0,'Gram entries on the centered arrays / c²')
a.imshow(O['gram'],cmap='BrBG',vmin=-5,vmax=5)
for i,r in enumerate(O['gram']):
    for j,v in enumerate(r):a.text(j,i,v,ha='center',va='center',weight='bold',color=paper if abs(v)>2 else ink)
a.grid(False);a.set(xticks=range(6),yticks=range(6),xticklabels=[k+1 for k in O['A']],yticklabels=[k+1 for k in O['A']],xlabel='Design number in the first orbit')
a=ax(f,1,'Orientation separates at five distinct designs')
a.plot(range(24),list(map(num,O['tv'])),lw=2.5,color=teal,label='Common proper rotation',marker='o',ms=4)
a.axhline(0,color=red,lw=2,label='Gram matrix alone')
dot(a,5,5/54,'5/54',teal,(-38,12))
a.set(xlabel='Whole array draws under one orbit',ylabel='Total variation',ylim=(-.04,1.04))
legend(a,'lower right')
done(f,'06-orientation','The first conclusive length has mean 87/10.  This is a comparison of full centered arrays.  The five Clifford points in Finster 27 have a different law.')

f=start('07','When the observer can supply the packet',
 'Each preparation reports one of ten edges and its membership in a fixed latent five-cycle   •   whole tables are conditionally independent')
a=ax(f,0,'Allocation of 1,000 paths per design')
for x,w,c in [(0,820,teal),(820,38,gold),(858,142,blue)]:a.barh(0,w,left=x,color=c,height=.44)
for x,y,t,c in [(400,.5,'820 ambiguous paths → flats',teal),(838,-.6,'38 identified → flats',gold),(925,.82,'142 identified → continue',blue)]:
    a.annotate(t,xy=(x,.2*np.sign(y)),xytext=(max(250,min(730,x)),y),ha='center',color=c,weight='bold',arrowprops=dict(arrowstyle='->',color=c))
a.set(xlim=(-15,1015),ylim=(-1,1.1),yticks=[],xlabel='Padded transcripts at depth three')
a=ax(f,1,'Minimum unresolved probability')
for i,r in enumerate(P['tail']):
    a.plot([j for j in range(2,13)],[r['n'][j]/10**j for j in range(2,13)],color=colors[i%3],alpha=.7,marker='o',ms=4)
a.set(yscale='log',xlabel='Whole tables consumed',ylabel='Probability of needing more tables',xticks=range(2,13))
dot(a,3,.142,'142 / 1000',ink,(5,12))
done(f,'07-conversion','One deterministic decoder attains all the tails together.  Each design has its own conditional law.  No finite-state decoder can generate the exact irrational marks.')

f=start('08','Precision can be paid during a miss',
 'Unrestricted prime support   •   synchronized start   •   exact controls for the arithmetic construction   •   supplied independent attempts')
a=ax(f,0,'A delayed lottery with four outcomes')
for key,label,c in [('direct_bits','Direct denominator bits',red),('slot_bits','Common slot bits',teal)]:
    a.plot([r['steps'] for r in Z['lottery']],[r[key] for r in Z['lottery']],marker='o',color=c,label=label,lw=2)
a.set(xlabel='Available guaranteed miss steps',ylabel='Bits   /   base 257 control')
legend(a,'upper left')
a=ax(f,1,'Correcting multiple rational rates')
for m,c in [(2,blue),(4,teal)]:
    r=[x for x in Z['modes'] if x['K']==m]
    for j,(key,sty) in enumerate([('max_residual_log2_floor','-'),('max_exit_error_log2_floor','--')]):
        a.plot([x['N'] for x in r],[-x[key] for x in r],marker='os'[j],ls=sty,label='K = '+str(m)+['   residual','   exit error'][j],color=c)
a.set(xlabel='Shared auxiliary length N',ylabel='−floor(log₂ error)   /   b = 32')
legend(a,'upper left')
done(f,'08-precision','These checks use rational proxy rates and sixteen exits.  The theorem concerns simultaneous approximation of the entire calibrated odds tuple.  Its arithmetic type is open.')
pdf.close()
