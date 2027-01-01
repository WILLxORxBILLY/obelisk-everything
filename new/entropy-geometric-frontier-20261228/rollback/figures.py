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
 'svg.hashsalt':'Obelisk-rollback','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          REUSE 41            •     '+n,fontsize=12,color=teal,weight='bold')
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
L=read('ledger');laws=L['laws'];F=read('frontier');W=read('growth/sweep')
r=laws['raw']['cuts'];ts=np.arange(10)
g=lambda x:sum(-p*np.log2(p) for p in [(1+x)/2,(1-x)/2] if p>0)
t=2**-.5
f=start('02','What must survive one step back?','The 44 viable routes include the actual fifth refusal. Each point counts distinct possibilities at a known cut.')
a=axis(f,0,'Viable prefixes and forward states')
for col,c,n in [(1,teal,'Undo   ·   231 total'),(6,blue,'Signed   ·   85'),(4,gold,'Grade + charge'),(2,red,'Grade')]:
    a.plot(ts,[x[col] for x in L['profile']],'-o',color=c,label=n)
a.set_xticks(ts);key(a);labels(a,'Requests so far','Partition width')
a=axis(f,1,'Peak additional alphabet at that cut')
for col,c,n in [(3,red,'Given grade'),(5,gold,'Given grade + charge'),(7,blue,'Given signed state')]:
    a.plot(ts,[x[col] for x in L['profile']],'-o',color=c,label=n)
a.set_xticks(ts);key(a);labels(a,'Requests so far','Largest prefix fibre')
done(f,'02-partitions','Without a supplied cut the peak over grade is 59. Retaining a stable signed comparison reduces this peak to 43. Both require six fixed bits.')

f=start('03','One split changes the crossing','One counted exposure per active phase. The two signs have the same total at each of the four signed states at six.')
a=axis(f,0,'Eight rollback prefixes at six')
bins=r[6]['P']['cells'];x=np.arange(8)
for i,c,n in [(1,teal,'Positive'),(2,red,'Negative')]:
    a.bar(x+(i-1.5)*.4,[b[i]for b in bins],width=.37,color=c,label=n)
    for j,b in enumerate(bins):a.text(j+(i-1.5)*.4,b[i]+.6,str(b[i]),ha='center',fontsize=9)
a.set_xticks(x,[b[0].replace('E','·')for b in bins],rotation=28,fontsize=9);a.set_ylim(0,48);key(a,'upper right');a.set_ylabel('Occurrences')
a=axis(f,1,'Counted shell departure before disclosure')
for y,c,n in [('Q',blue,'Signed state'),('P',red,'Full rollback')]:
    a.plot(range(7),[1000000*(16/21-float(Q(i[y]['r'])))for i in r[:7]],'-o',label=n,color=c)
labels(a,'Requests so far','Millionths below r² = 16/21');key(a,'center left')
done(f,'03-fibres','Dot marks the E refusal. At seven both radii fall to 36/49. The exact full-prefix value at six is 1199351/1574370.')

f=start('04','How much of the route tells the sign?','The 512-phase histogram fixes these information prices. The mean can differ from the largest possible side record.')
a=axis(f,0,'Route entropy given the current reading')
for y,c,n in [('Q',blue,'H(route | Q)'),('P',teal,'H(route | P)')]:
    a.plot(ts,[i[y]['H']for i in r],'-o',label=n,color=c)
a.plot(ts,[i['P']['C']for i in r],'--',color=red,lw=2,label='C(P)')
labels(a,'Cut','Bits');key(a);a.set_xticks(ts)
a=axis(f,1,'Rollback adds two kinds of information')
cost=np.array([i['delta'] for i in r]);tell=np.array([i['Q']['C']-i['P']['C'] for i in r])
a.bar(ts,cost-tell,color=teal,label='Beyond sign');a.bar(ts,tell,bottom=cost-tell,color=red,label='About sign')
a.annotate('0.002848 bit about sign',xy=(6,1),xytext=(.05,1.65),arrowprops=dict(arrowstyle='->',color=red),color=red)
labels(a,'Cut','Additional bits given Q');key(a,'upper left');a.set_xticks(ts)
done(f,'04-retention','At seven the sign is determined. A further 0.996442 bit identifies the route. Registering each distinct phase would already reveal the sign.')

f=start('05','The sharp binary frontier inside one balanced cell','Write the two new conditional means as +a and −b. Their weights must be b/(a+b) and a/(a+b).')
a=axis(f,0,'Sign and missing-route entropy')
v=np.linspace(0,1,401);hi=np.array([g(z**.5) for z in v]);lo=[g(z)/(1+z)for z in v]
a.fill_between(1-v,lo,hi,color=blue,alpha=.18)
a.plot(1-v,hi,color=teal,label='Equal magnitudes');a.plot(1-v,lo,color=red,label='One pure branch')
labels(a,'U = 1 − ab','C in bits');key(a,'upper left')
a=axis(f,1,'Same radius, different rollback cost')
for eta,c in [(.1,teal),(.5,red),(.8,blue)]:
    z=np.linspace(eta**.5,1,151)
    a.plot([g((k*k-eta)/(k*k+eta)) for k in z],[(eta*g(k)+k*k*g(eta/k))/(eta+k*k) for k in z],color=c,lw=3,label='U = %.1f'%(1-eta))
labels(a,'H(branch | balanced cell) in bits','C in bits');key(a,'lower left')
done(f,'05-binary','Real conditional allocations within a single cell. For a finite experiment all four sign counts must be integers and any required margins must also hold.')

f=start('06','Which maximum does an edit preserve?','Labels count changed outward requests on one lap. Keeping the edit restores access to the old orientation.')
a=axis(f,0,'Active F09 residual at cut six')
names=['raw','orbit','safe','rotor','half','least','joint'];labs=['Raw','16','24','256','164 A','164 B','236']
for j,(y,c,n) in enumerate([('Qe',blue,'Q + edit'),('P',teal,'P'),('Pe',red,'P + edit')]):
    a.bar(np.arange(7)+.24*(j-1),[float(Q(laws[k]['cuts'][6][y]['U']))for k in names],width=.22,color=c,label=n)
a.set_xticks(range(7),labs);labels(a,'Edits   ·   A half radius, B prefix peak','U');a.set_ylim(0,1.21);a.legend(frameon=False,ncol=3,loc='upper center')
a=axis(f,1,'The 39 exact half-radius profiles')
def entropy(pair):
    return sum((n+j*d)*g(z/(n+j*d))for d,A,B in pair for n,z in [(70,A),(58,B)] for j in (1,-1) if n+j*d)/512
scores=sorted(g(t)+entropy(y)for y in F['half'])
a.scatter(range(1,40),scores,color=blue)
a.axhline(2*g(t),ls='--',color=teal);highlight(a,39,scores[-1],'Best 1.198718',(-133,-21))
labels(a,'Rank by sum (absolute profiles)','S + C in bits')
done(f,'06-edits','The dashed line is 2g(1/√2). The best exact half radius and the optimal prefix both admit 164 edits. The optimum with the edit visible costs 236.')

f=start('07','One policy reaches four finite peaks','On the first lap the controller issues the jointly optimal plan. The order of the input phases is unchanged.')
a=axis(f,0,'Original phases and edit decisions')
for i,(old,new) in enumerate(zip(laws['raw']['routes'],laws['joint']['routes'])):
    a.scatter(i%32,15-i//32,marker='s',s=67,c=teal if old.bit_count()%2==0 else red)
    if old!=new:a.scatter(i%32,15-i//32,c=paper,s=9)
a.set_yticks([0,4,8,12,15],[480,352,224,96,0]);labels(a,'Offset within block','First phase in block')
a=axis(f,1,'Pooled solution at consecutive lap counts')
for j,n in enumerate(['Outward','Outward + edit','Prefix','Prefix + edit']):
    def gap(b):
        N=sum(u for u,v in b)
        return 2*g(t)-g(max(0,1-sum(v*v/u for u,v in b)/N)**.5)-sum(u*g(v/u)for u,v in b)/N
    a.semilogy([k for k,z in F['curves'][:70]],[gap(z[j]) for k,z in F['curves'][:70]],label=n,color=colors[j],alpha=.86)
labels(a,'Laps K','Gap to continuous peak in bits');key(a,'lower left')
done(f,'07-precision','White centres mark 236 edits. For the four views together the sharp gap has order dist(K/√2, integers)² / K². Selected horizons reach order K⁻⁴.')

f=start('08','Why waiting and growth differ','Left shows a sharp witness for a specified ring. Right shows successive legal prefixes of one growing register.')
a=axis(f,0,'Fixed waiting net on 512 installed phases')
a.plot(W['wait'][0]['heights'],color=teal,lw=1.6)
labels(a,'Position on ring','Service count at a maximizing prefix')
a=axis(f,1,'Ordered births, projected to 16 codes')
def metrics(s):
    v=list(map(int,s['counts']));n=int(s['total'])
    d=sum((-1)**i.bit_count()*m for i,m in enumerate(v))/n
    U=sum(4*v[i]*v[i^4]/(v[i]+v[i^4]) for i in range(16) if not i&4)/n
    return d*d+U,sum((v[i]+v[i^4])*g((v[i]-v[i^4])/(v[i]+v[i^4])) for i in range(16) if not i&4)/n
for j,n in enumerate(['r²','C']):a.plot([metrics(s)[j] for s in W['steps']],label=n,color=[blue,red][j],lw=2)
a.set_xticks(range(0,193,32),['Mixed','Archive','Fair','Half','Near','Plus','End'],fontsize=10)
labels(a,'Inventory milestones within depth four','Active geometric reading');key(a)
done(f,'08-order','The ring bounds sign excess by 6,136. Growth can approach every route law along subsequences. Neither installation grants physical attachment.')

f=start('09','The dependency of a retained answer','Horizontal arrows require the stated contract. The native tests evaluate values. Each causal assumption remains visible.')
for j,(left,mid,right) in enumerate([
 (('05:47  /  pairing','4,382 words and 294 names'),('F09  /  projection','Conditional signed residual'),('Two setpoints','r² = d² + U,  area = πU')),
 (('Four taps  /  mask 51','A chosen path and return'),('Bound transfer','Same call updates Q and rank'),('Rollback partition','231 nodes over 85 states')),
 (('Fork  /  W = XA','Common live target at birth'),('Stable reference','Compare current lifted charge'),('Actual relative sign','Late flips separate from route')),
 (('Credited occurrences','One declared observation rule'),('Ordering constraints','Waiting or growing register'),('Attained law','Convergence needs a proof'))]):
    y=.63-.17*j
    for k,item in enumerate([left,mid,right]):box(f,.055+k*.314,y,.26,.11,*item,[teal,blue,red,gold][j])
    for k in range(2):arr(f,.322+k*.314,y+.055,.36+k*.314,y+.055)
done(f,'09-dependencies','Read the top row with the partition from the second, the observable from the third and the measure from the fourth. No row supplies the others.')
Z=read('bridge')
f=start('10','How much order is enough?','Use the same 512 seeds. Each row takes both orientations against older compatible parents. Four initial orders change the first passage.')
a=axis(f,0,'First passage on the parent line')
for j,v in enumerate(Z['curves']):
    a.plot([p[0]for p in v],[float(Q(p[2])) for p in v],color=colors[j],label=['Archived','Reversed','Meaning ↑','Meaning ↓'][j])
labels(a,'Later parents completed','Projected U at cut six');key(a)
a=axis(f,1,'Completed inventories on a log scale')
a.semilogy(range(8),[float(Q(p[2]))for p in Z['series']],'-o',c=teal,label='Largest edge ratio minus one')
a.semilogy(range(8),[abs(float(Q(p[3]))-440/441)for p in Z['series']],'-o',c=red,label='Distance from U = 440/441')
labels(a,'Depth completed','Absolute gap');key(a)
done(f,'10-slack','Every order converges exactly when the band cap divided by the preceding inventory tends to zero. No gate delivery is inferred.')
T=read('receipts')['front'];m=np.arange(1,513)
f=start('11','How many occurrences can the source distinguish?','Unchanged 512 phases, cut six. A retained label may group occurrences. Each optimum is attained by an exact integer partition.')
a=axis(f,0,'Maximum remaining sign uncertainty')
a.plot(m,[x[1] for x in T],c=red,lw=3,label='Conditional entropy C')
a.plot(m,[float(Q(x[0])) for x in T],c=teal,lw=1.8,ls='--',label='Residual U')
a.axvspan(1,24,color=teal,alpha=.14)
highlight(a,24,T[23][1],'24 lossless labels',(4,-24));highlight(a,272,240/256,'272  ·  C = U',(-73,-35))
key(a,'lower left');labels(a,'Distinct labels m','C or U')
a=axis(f,1,'Smallest carrier attaining both maxima')
a.plot(m,[x[4]for x in T],c=blue,lw=2.5)
for k,pos in [(24,(12,1)),(240,(-123,5)),(272,(6,-32)),(512,(-90,-48))]:
    highlight(a,k,T[k-1][4],str(k)+' → '+str(T[k-1][4]),pos)
labels(a,'Distinct labels m','Alphabet beyond the current bank')
done(f,'11-receipts','Terminal disturbances on X and W only. A calibrated sample is permitted. This prices alternatives before diagnosis, without a supplied stopping flag.')
pdf.close()
