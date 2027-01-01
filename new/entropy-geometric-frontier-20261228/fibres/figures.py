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
 'svg.hashsalt':'Obelisk-fibres','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REUSE 43            •     '+n,fontsize=12,color=teal,weight='bold')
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

P=read('packet')['panels'];W=read('bill');A=read('append/data')
H=read('native/tests')[-1]['ladder'];grid=read('slices')['grid']
num=lambda x:float(Q(x))
f=start('02','Which information must survive?','Start on finite cases. Each vertical step requires the premise on its own branch.')
for i,(left,mid,right) in enumerate([
 (('Guarded calls','N vertices • stationary misses'),('Future response rows','Minimal stable refinement'),('Quota and refusal','44 completions • 231 prefixes')),
 (('Products on one row','Order j • rational rank rⱼ'),('Population test','m − rⱼ directions still missing'),('Signed completion','60 → 61 → 85 with squares')),
 (('Sign and credits','Declared inventory per case'),('Charge on each row','Positive stock less negative'),('Exact prefix at cut six','Two contrasts x − y and x + y')),
 (('Reusable maximum','Width fits and charges vanish'),('F09 for that inventory','Orthogonality iff charges vanish'),('Counted shell','Eight fair active names • 16/21'))]):
    y=.65-.18*i
    for k,cell in enumerate([left,mid,right]):
        x=.055+.315*k;box(f,x,y,.255,.11,*cell,[teal,blue,red,gold][i])
    if i<3:arr(f,.498,y-.01,.498,y-.061)
    for u,v in [(.32,.36),(.68,.636)]:
        if i==3:u,v=v,u
        arr(f,u,y+.055,v,y+.055)
done(f,'02-dependencies','Products can determine the inventory. The values of its charges decide balance. The historical shell additionally fixes the inert stock.')
f=start('03','Which maximum?','The left plot varies a fair-axis inventory. The right plot holds the 286 inert names fixed at the historical calibration.')
a=axis(f,0,'Active panel at d = 0')
u=np.linspace(0,1,601)
def score(x):
    v=(1+np.sqrt(x))/2
    return -v*np.log2(v)-(1-v)*np.log2(np.maximum(1-v,1.e-30))
a.fill_between(u,u,score(1-u),color=teal,alpha=.09)
for y,c,label in [(score(u),blue,'Spectral S'),(score(1-u),teal,'Largest C'),(u,gold,'Smallest C'),(score(u)+score(1-u),ink,'Largest S + C')]:a.plot(u,y,c=c,label=label,lw=2)
highlight(a,.5,score(.5)*2,'2g(1/√2)',(-33,10));a.set_ylim(0,1.35);key(a,'lower center');labels(a,'Squared radius = active U','Bits')
a=axis(f,1,'Named panel at d = 6/7')
v=36/49+4*u/147
a.plot(u,3*v**2,c=blue,lw=2,label='3r⁴')
a.plot(u,64*4*u/147,c=teal,lw=2,label='64U on all names')
a.axvline(.5,lw=1,c=steel,ls=':');a.text(.48,.3,'Half-active',rotation=90,ha='right',color=steel)
highlight(a,1,64*4/147,'r² = 16/21',(-90,16));a.set_ylim(-.04,2);key(a,'lower right')
labels(a,'Average active residual','Scaled crossing terms')
done(f,'03-maxima','A fair cell maximizes conditional entropy. The limiting maximum of S + C needs equal absolute biases. The named crossing tests all active cells.')
f=start('04','Who pays to preserve the old ambiguity?','After an outward edit the public cut-six record is fair. Keeping the edit flag makes the old prefix readable.')
b=W['rows'];X=[v['k']for v in b];U=np.array([num(v['U'])for v in b]);C=np.array([v['C']for v in b])
for i in range(2):
    a=axis(f,i,['All 241 feasible budgets','Near the first exact recovery'][i])
    for z,c,label in [(U,teal,'F09 residual U'),(C,blue,'Conditional bits C')]:
        y=(max(z)-z)*1000 if i else z
        a.plot(X,y,lw=1.6,c=c,label=label)
    if i:
        a.set_xlim(215,297);a.set_ylim(-.04,.5)
        highlight(a,248,0,'248 minimum',(-63,46));highlight(a,256,0,'256 all cells',(10,17))
    else:
        a.set_ylim(.957,1.003);a.axhline(1,c=steel,ls=':');highlight(a,16,C[0],'16',(10,4))
    key(a,'upper right' if i else 'lower center');labels(a,'Changed commands out of 512','Loss from archive × 1,000' if i else 'Best retained ambiguity')
done(f,'04-receipt','Both frontiers are certified by rational comparisons. At 16 edits the joint U reaches 4667639/4823280. The old ceiling is 42671/42840.')
f=start('05','Four equal ranks, three different outcomes','One count per signed state on the six-vertex middle layer. Every present reading starts with two fair cells.')
for i,h in enumerate(H):
    y=.64-.16*i
    f.text(.06,y+.018,h['name'],weight='bold',fontsize=17)
    for k,(x,z) in enumerate(h['cells']):
        boxx=.151+k*.033
        for j in range(x+z):
            f.add_artist(Rectangle((boxx,y+j*.036),.027,.03,fc=teal if j<x else red,transform=f.transFigure))
    f.text(.846,y+.025,'C = '+h['U'],weight='bold',fontsize=15,color=ink)
f.text(.15,.115,'20 final cells     /     two cases per cell     /     teal +     /     rust −',color=steel)
done(f,'05-readers','Same closure counts 2 → 12 → 20. Same linear ranks 11 → 20. A cell contributes one bit per case precisely when its two tiles differ.')
f=start('06','One matrix, two independent tests','The columns name actual return words after E. Outward sign groups are rows 0 and 3, then 1 and 2.')
for i,k in enumerate(['raw','swap','orbit']):
    a=f.add_axes([.066+i*.319,.29,.242,.39]);v=P[k];N=np.array(v['N'])
    a.imshow(N,cmap='Blues',vmin=17,vmax=45)
    a.set_title(['Archived','Column exchange','Fair repair'][i],loc='left',weight='bold',pad=20,fontsize=14)
    for (y,x),z in np.ndenumerate(N):a.text(x,y,z,color='white' if z>=33 else ink,weight='bold',ha='center',va='center',size=14)
    a.set_xticks(range(4),read('packet')['post']);a.set_yticks(range(4),read('packet')['pre'])
    a.axvline(1.5,c=red,lw=2)
    x,y=v['D'][0]
    f.text(.094+i*.319,.181,f'Row 0    x − y = {x-y}     x + y = {x+y}',weight='bold')
    f.text(.094+i*.319,.135,'Rank '+str(v['ranks'][0])+'     U₄ = '+v['four']['U'],color=steel)
done(f,'06-contrasts','The left two tables have identical normalized completion spectra at every cut. Only the right table passes the public cut-six test.')
f=start('07','What survives the actual issue order?','Same 512 credited phases. The fifth issue is the stationary E refusal. The seventh reveals the sign to both readers.')
v=A['panels']['phase']
a=axis(f,0,'Recorded distinctions')
for k,c,t in [('rows',ink,'Exact prefixes'),('profiles',blue,'Profiles'),('rank',teal,'Weighted completion rank')]:
    a.step(range(10),[x[k]for x in v],color=c,label=t,where='mid',lw=2)
a.set_xticks(range(10));labels(a,'Issued letters','Count');key(a,'upper left')
a=axis(f,1,'Before disclosure at seven')
for k,c,t in [('UP',red,'Exact prefix'),('UQ',teal,'Signed monitor')]:
    a.plot(range(7),[num(x[k])for x in v[:7]],'o-',c=c,label=t,lw=2)
a.set_ylim(.9955,1.0006);a.ticklabel_format(useOffset=False)
labels(a,'Issued letters','Active U');key(a,'center right')
done(f,'07-cuts','The signed monitor returns to U = 1 at four. The exact prefix has already disclosed a bias. At seven both have U = C = 0.')
f=start('08','Loop comparisons recover four degrees at a time','Elementary returns on the same grade use disjoint opposite pairs. Final-sign experiments include the initial sign as a possible query.')
for i,(n,p) in enumerate([(12,6),(19,9)]):
    a=axis(f,i,f'N = {n}    p = {p}')
    z=next(x for x in grid if (x['N'],x['p'])==(n,p))
    for k,c,label in [('a',teal,'Comparison'),('v',blue,'Final sign')]:
        y=z[k]
        a.plot(y,'o-',lw=2,color=c,label=label)
        for j,x in enumerate(y):
            if j>0:a.annotate(f'{x:,}',(j,x),(-5 if j==len(y)-1 else 0,8 if k=='v' else -17),textcoords='offset points',color=c,ha='right' if j==len(y)-1 else 'center')
    a.set_xlim(-.08,len(z['v'])-.78);a.set_ylim(-.24*z['h'],2.4*z['h']);a.set_xticks(range(len(z['v'])))
    labels(a,'Maximum product order','Rational population rank');key(a,'upper left')
done(f,'08-orders','N = 11 and p = 5 give the same two curves as the left plot. At N = 12, complementary grades remain inseparable through all such products.')
f=start('09','The orientation of the two column spaces','The fixed quota gives 60 profile directions. Each signed direction meets its unsigned partner at cosine |m|.')
a=axis(f,0,'One credit per attained prefix')
v=sorted(num(x['U'])for x in A['profiles'])
a.bar(range(60),v,color=[red if y==1 else teal for y in v]);a.axvspan(-.5,34.5,color=blue,alpha=.07)
a.text(3,.65,'35 pure profiles',weight='bold',color=blue)
a.text(3,.56,'19 intermediate',color=teal)
a.text(3,.47,'6 fair',color=red)
labels(a,'Profile index sorted by residual','F09 eigenvalue')
a=axis(f,1,'Incoming issue versus target')
x=[num(z['D'])for z in A['edges']];y=[1-(1-v)*num(z['m'])**2 for v,z in zip(x,A['edges'])]
from collections import Counter
a.plot([0,1],[0,1],c=steel,lw=1,ls='--')
for (u,v),nn in Counter(zip(x,y)).items():a.scatter(u,v,s=nn*23,alpha=.7,c=teal if u==v else red)
labels(a,'Loss against signed target','Loss against unsigned target')
done(f,'09-orientation','The difference on each edge is its share times its internal sign variance. Area counts coincident edges. Profile U averaged by stock is 29236/38115.')
f=start('10','How much can all low-order readings miss?','A categorical population discrepancy invisible through order j needs at least 2ʲ⁺¹ distinct response rows.')
from math import comb
a=axis(f,0,'Sharp example on the binary cube')
for k,c in [(4,teal),(8,blue),(12,red)]:
    y=np.cumsum([comb(k,i) for i in range(k+1)])/2**k
    a.plot(y,'o-',color=c,label=f'{k} bits')
labels(a,'Product order','Fraction of total rank');key(a,'lower right')
a=axis(f,1,'Three bits • same two-bit margins')
for i in range(8):
    x=i%4;y=i//4
    a.add_patch(Rectangle((x+.02,y+.03),.96,.94,fc=red if i.bit_count()%2 else teal))
    a.text(x+.5,y+.57,format(i,'03b'),weight='bold',c='white',ha='center',size=17)
    a.text(x+.5,y+.27,'−1' if i.bit_count()%2 else '+1',c='white',ha='center')
a.set_xlim(0,4);a.set_ylim(-.2,2.2);a.axis('off')
done(f,'10-cube','At the minimal support the discrepancy is parity. Each extra Boolean event on that support is constant or repeats one of the bits up to reversal.')
f=start('11','The centre as a counted comparison','The 512 phases use the actual rank order. The two axes use masks 9 and 36. Each rim point has equal stocks of the two answers.')
v=read('packet');S=v['S'];X=v['X']
a=axis(f,0,'Rim at one active address')
a.set_aspect('equal');a.plot(np.cos(theta),np.sin(theta),color=steel,lw=.9)
pts=[((u+t)//2,(u-t)//2)for x in X for u,t in [((-1)**(x&9).bit_count(),(-1)**(x&36).bit_count())]]
for (x,y),n in Counter(pts).items():
    a.scatter(x,y,s=n*4,c=teal);a.text(x*.7,y*.7,str(n),ha='center',va='center',color=teal,weight='bold')
a.axhline(0,lw=.6,c=steel);a.axvline(0,lw=.6,c=steel);a.scatter([0],[0],c=red)
a.set_xlim(-1.18,1.18);a.set_ylim(-1.18,1.18)
a=axis(f,1,'Smallest public repair • 16 marks')
for i,(z,e)in enumerate(zip(S,W['edits']['low'])):
    a.scatter(i%32,15-i//32,s=43,c=teal if z>0 else red)
    if e:a.scatter(i%32,15-i//32,s=11,c='white')
a.set_xlim(-1,32);a.set_ylim(-.9,15.9);a.axis('off')
done(f,'11-centre','White centres identify truthful changes. Every original answer stays fixed. Zero rim sum gives no guarantee of balance after conditioning.')
f=start('12','What a guarded call buys','Each edge is an original token pair exchanged oddly. Star is gold. The four words below return all tokens in 8, 10, 12 and 14 calls.')
for i,item in enumerate(read('calls')['proof']):
    d=item['k'];x=.055+i*.228
    a=f.add_axes([x,.36,.207,.36]);a.axis('off');a.set_aspect('equal');a.set_xlim(-1.3,1.3);a.set_ylim(-1.3,1.3)
    t=np.arange(d+1)*2*np.pi/(d+1)+np.pi/2+2*np.pi/(d+1)
    xy=np.stack([np.cos(t),np.sin(t)],axis=1)
    for j,k in item['E']:a.plot(*xy[[j,k]].T,c=ink,lw=1.8)
    for j,(u,v)in enumerate(xy):
        a.scatter(u,v,s=470,c=gold if j==d else teal,zorder=3)
        a.text(u,v,'∗' if j==d else j,ha='center',va='center',c='white',weight='bold',zorder=5)
    f.text(x+.104,.71,'Degree '+str(d),ha='center',weight='bold',fontsize=15)
    f.text(x+.104,.31,''.join(map(str,item['w'])),ha='center',fontfamily='monospace',size=15)
    f.text(x+.104,.248,'Parity sum   '+str(item['raw']),ha='center',color=steel,size=13)
f.text(.5,.136,'Exact call threshold     max(8, 2d + 2⌈d/6⌉)     for positive degrees on the supported slice',weight='bold',ha='center',color=teal,fontsize=14)
done(f,'12-calls','Closed walks of length two cancel at their slots. For higher degrees, concatenate these words with disjoint ordinary letters.')
pdf.close()
