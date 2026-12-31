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
 'svg.hashsalt':'Obelisk-capture','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          THE CAPTURED SITE            •     '+n,fontsize=12,color=teal,weight='bold')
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

D=json.loads(Path('../../mass/mass.json').read_text()); M=D['models']
def axis(f,i,title):
    a=f.add_axes([.084+.474*i,.18,.384,.536],facecolor=paper)
    a.set_title(title,weight='bold',loc='left',fontsize=14,pad=19)
    a.grid(axis='y',lw=.55,color='#d6e4e5');a.set_axisbelow(True)
    return a
def labels(a,x,y):a.set_xlabel(x,labelpad=11);a.set_ylabel(y,labelpad=10)
def highlight(a,x,y,lab,offset=(9,10)):
    a.scatter([x],[y],s=50,c=red,zorder=9,edgecolor=paper)
    a.annotate(lab,(x,y),offset,textcoords='offset points',color=red,weight='bold',zorder=10)
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The inset ring on each section marks the finite optimum, area 51π/7168.')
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

def data(k):return json.loads(Path('../'+k+'.json').read_text())
R=data('rig');P=data('price');Z=data('reuse');a0=4/147
def g(x):
    p=np.clip((1+np.array(x))/2,1e-16,1-1e-16)
    return -p*np.log2(p)-(1-p)*np.log2(1-p)
def total(x):return g(np.sqrt(d*d+a0*(1-x*x)))+a0*g(x)
def title(a,x,y,s,c=teal):a.text(x,y,s,color=c,weight='bold',ha='center',va='center')

def box(a,x,y,w,h,text,c=ink):
    a.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=.009,rounding_size=.021',fc='#f2f6f4',ec=c,lw=1.3))
    a.text(x+w/2,y+h/2,text,ha='center',va='center',color=c,weight='bold',linespacing=1.5)
def arrow(a,x,y,u,v,c=steel):
    a.annotate('',(u,v),(x,y),arrowprops=dict(arrowstyle='->',color=c,lw=1.7))
f=start('02','A receipt that can execute the next turn','Four fixed turns on the installed input. The changed address distinguishes completed sites. A separate live test rejects partial execution.')
a=f.add_axes([.052,.12,.91,.62]);a.axis('off');a.set_xlim(0,6);a.set_ylim(0,3)
for j,(label,c)in enumerate([('G = 0',blue),('G = 1',teal),('Omission',red)]):
    y=2.42-j*1.08
    box(a,.02,y,.78,.48,label,c)
    cols=[['Two hits','Two misses','u','u','Site 26'],['Two misses','Two hits','v','v','Site 27'],['One hit','No hit','p or p + u','0','Refuse']][j]
    for i,name in enumerate(cols):
        box(a,1.05+i,y,.79,.48,name,c);arrow(a,.815+i,y+.24,1.04+i,y+.24,c)
for i,t0 in enumerate(['Command','First pair','Second pair','Difference','Live filter','Future use']):
    title(a,.427+i,.1,t0,steel)
done(f,'02-contact','Omission shown on the first pair. An individual second pulse can imitate an address change. The filter uses one additional turn and three profile additions.')
f=start('03','One acquisition schedule, 129 different scores','The count, signs, arms and phase order stay fixed. Each operating point uses four post-installation turns for contact and one for certification.')
a=axis(f,0,'The exact deterministic sweep')
x=np.arange(129);b=1-x/128
a.plot(x,total(b),c=teal,lw=2.1);a.scatter(x,total(b),s=7,c=teal)
highlight(a,18,total(55/64),'18 errors per polarity',(9,12))
highlight(a,0,total(1.),'Sign',(6,-11));highlight(a,128,total(0.),'Crossing',(-77,8))
a.set_ylim(.3679,.3742);a.ticklabel_format(useOffset=False);labels(a,'Errors per polarity in one address','S + C   /   bits')
a=axis(f,1,'What the tap resolves')
for b0,c,l in [(a0*(1-b*b),blue,'Defect U'),(a0*g(b),teal,'Conditional bits C'),(a0*b*b,red,'Variance resolved after name')]:
    a.plot(x,b0,color=c,label=l,lw=2.2)
a.axvline(18,color=ink,lw=1,ls='--');a.legend(loc='lower right',framealpha=.92)
a.set_ylim(-.001,.03);labels(a,'Errors per polarity','Packet contribution')
done(f,'03-frontier','The weighted optimum lies between 17 and 18 at 128(1 − √(112/151)). Mixing the settings needs an independent hidden choice. The packet does not make it.')
f=start('04','What certainty about the site costs','At the 55/64 setting, let u be one minus twice the Bayes site error. The lower envelope uses a binary symmetric channel on the captured site.')
x=np.linspace(0,1,251);u=55/64
a=axis(f,0,'Least information and sign contrast')
a.plot(x,1-g(x),color=teal,label='Site information, bits',lw=2.5)
a.plot(x,u*u*x*x,color=blue,label='Least explained variance',lw=2.5)
a.fill_between(x,u*u*x*x,u*u*x,color=blue,alpha=.12,label='Variance range')
a.legend(loc='upper left',frameon=False);labels(a,'Site reliability  u','Conditional on activity')
a=axis(f,1,'A merger after recoding the receipt')
for div,col,lab in [(12,red,'Allow a random split of idle'),(20,teal,'Deterministic recoding')]:
    a.plot(x,1000*a0*u*u*x*x/div,c=col,lw=2.5,label=lab)
a.legend(loc='upper left',frameon=False);labels(a,'Site reliability  u','Least worst merger loss   ×   1,000')
highlight(a,1,1000*a0*u*u/20,'605/602112',(-100,10))
done(f,'04-robust','One opposite flat pair and one active address. The bounds change because the idle label can be sent to both sites under stochastic recoding.')
f=start('05','Four labels close under the half-turn','Rows pair phases 256 steps apart. Two labels stay fixed, two exchange. All four labels have exactly 119 agreements and nine exceptions.')
a=axis(f,0,'Partner relation for every phase pair')
a.set_xlim(-.65,15.65);a.set_ylim(15.8,-.8);a.grid(False)
for i in range(256):
    x=i%16;y=i//16
    code=Z['routes'][2]['bits'][i]
    a.scatter(x,y,s=172,c=gold if Z['swap'][i] else [teal,blue][code],marker='s')
    if Z['swap'][i]!=(i%4<2):a.scatter(x,y,s=28,c='white')
a.set_xticks([0,3,7,11,15]);a.set_yticks([0,4,8,12,15]);labels(a,'Phase modulo 16','Block of 16 pairs')
a=axis(f,1,'Label update at 256')
a.axis('off');a.set_xlim(0,3);a.set_ylim(0,3)
for i,(x,y,c,status)in enumerate([(.08,1.87,teal,'Fixed +'),(1.8,1.87,blue,'Fixed −'),(.08,.45,gold,'Swap +'),(1.8,.45,gold,'Swap −')]):
    box(a,x,y,1.08,.79,status+'\n'+str([119,9,119,9][i])+' +   /   '+str([9,119,9,119][i])+' −',c)
arrow(a,1.17,.96,1.79,.96,gold);arrow(a,1.79,.74,1.17,.74,gold)
title(a,1.5,1.49,'Polarity rank 270   /   swap rank 14',ink)
done(f,'05-swap','White centers mark the change of the original split predicate on residues 1 and 3 modulo 16. A four-cycle cannot square to this single transposition.')
f=start('06','Closing an action is stronger than repeating it once','Each series starts at the same finite entropy maximum. The bit acquired on each fixed visit is retained, including after reset of the address.')
a=axis(f,0,'Distinct signatures under a subgroup')
for j,(c,label0) in enumerate([(steel,'Raw mark · 511'),(teal,'Linear site · 259'),(red,'Half-turn · 270')]):
    y=[s0['cells'] for s0 in Z['routes'][j]['subs']]
    a.plot(range(10),np.log2(y),marker=['o','s','d'][j],c=c,lw=2,label=label0)
a.set_xticks([0,1,3,5,7,9],['1','2','8','32','128','512']);a.set_yticks([1,2,4,6,8,9],['2','4','16','64','256','512'])
a.legend(loc='lower right',frameon=False);labels(a,'Subgroup order','Signatures   /   log scale')
a=axis(f,1,'Additional variance gain at the half-turn')
y=[1e6*float(Q(t['loss'][256]))for t in Z['routes']]
a.bar(np.arange(3),y,color=[steel,teal,red],width=.56)
for i,z in enumerate(y):title(a,i,z+1.8,('%.6f'%z if z else 'Exactly 0'),ink)
a.set_xticks(range(3),['Raw mark','Linear site','Half-turn']);a.set_ylim(0,max(y)*1.14);labels(a,'Rank 511, 259 and 270 respectively','Whole-packet variance gain   ×   10⁶')
done(f,'06-reuse','Every full-advance closure identifies all 512 phases. One extra visit preserves the peak at 2, 14 or 3 lags, respectively, counting lag zero.')
f=start('07','The nearest nonzero loss','Inside an optimal 238 : 18 orientation, let a site split off p agreeing and q disagreeing rows. The variance gained depends on 9p − 119q.')
a=axis(f,0,'All 4,539 admissible proper binary splits')
x=np.arange(239);z=np.arange(19);X,Y=np.meshgrid(x,z);n=X+Y
loss=(9*X-119*Y)**2/(4096*np.maximum(n*(256-n),1))
a.scatter(X,Y,c=np.log10(np.maximum(loss,1e-8)),s=5,cmap='viridis')
highlight(a,119,9,'Free',(6,9));highlight(a,66,5,'66 + 5',(12,-28));a.set_ylim(-1,19)
labels(a,'Agreements p','Exceptions q')
a=axis(f,1,'Best nonzero loss at each exception count')
a.plot(z,[min(t[t>0])for t in loss],color=blue,marker='o',markersize=4)
a.set_yscale('log');a.set_xticks(range(0,19,3));labels(a,'Exceptions q','Conditional loss   /   log scale')
highlight(a,5,1/53800960,'1 / 53,800,960',(10,10))
done(f,'07-gap','Darker cells have lower loss. Splits (66, 5) and (172, 13) agree by complementation. Gating one orientation at one address divides this price by 588.')
f=start('08','From the December 21 sign to a live destination','Two actors with the same high nibble can change the same real site. The next action uses the receipt. A private reply can change its successor.')
a=f.add_axes([.047,.14,.92,.59]);a.axis('off');a.set_xlim(0,6);a.set_ylim(0,3)
for y,txts,c in [(2.18,['F09 • sign','F10 • fold','F11 • access','Four turns'],ink),(1.17,['Installed input','Site 0  /  u','Receipt 789','Private reply'],teal),(.16,['Actors 81, 83','Site 1  /  v','Receipt 837','Next site 27'],blue)]:
    for i,s0 in enumerate(txts):
        box(a,.08+i*1.5,y,1.29,.55,s0,c)
        if i and not(i==1 and y!=2.18):arrow(a,1.385+(i-1)*1.5,y+.27,1.56+(i-1)*1.5,y+.27,c)
for y in [1.45,.43]:
    for t0 in [1.45,.43]:arrow(a,1.38,y,1.57,t0,steel)
title(a,3,2.0,'Two distinct destinations on the installed bank',steel)
done(f,'08-link','Blueprint 14 tape • 18,236 turns and 38,406 sums through undo. The packet bridge adds 15 turns and 10 sums each way with the disclosed custody contract.')
pdf.close()
