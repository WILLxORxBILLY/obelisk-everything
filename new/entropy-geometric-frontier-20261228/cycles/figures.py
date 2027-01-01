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
 'svg.hashsalt':'Obelisk-cycles','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CYCLES 44            •     '+n,fontsize=12,color=teal,weight='bold')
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
def read(k):return json.loads(Path('../'+k+'.json').read_bytes())
D=read('data');P=D['panels'];S=D['S'];L=read('native/traces');M=read('macros/catalog');B=read('bounds')
def key(a,where='best'):a.legend(frameon=False,fontsize=10,loc=where)
def h(a,x,y,t,c=ink):a.text(x,y,t,c=c,va='center',ha='center',weight='bold',fontsize=11)
f=start('01','How much of the phase must survive?','One active address. Each of 512 departures contributes its exact charge vector. Equal heights give the least enforcing state.')
names=['Centre','Sign','Rim cells','Cut six','Both']
ks=['centre','scalar','rim','six','both']
for i in range(2):
    a=axis(f,i,['Distinct cumulative levels','What can still follow a departure?'][i])
    y=[P[k]['stats']['H']['n'] if not i else P[k]['legal'] for k in ks]
    a.bar(names,y,color=teal if not i else blue,width=.67)
    for j,n in enumerate(y):h(a,j,n+(18 if not i else 1450),f'{n:,}')
    a.set_ylim(0,560 if not i else 40000)
    if i:a.axhline(512,c=red,lw=1,ls='--')
    else:a.set_yticks([0,128,256,384,512])
    labels(a,'Required cancellations',['States','Compatible ordered edges'][i])
done(f,'01-returns','data.json • panels.H and legal. Centre uses unsigned rim coordinates. Both tests signed cut and rim separately. The 512 original edges are included.')
f=start('02','One terminal action, different accumulated charges','Start at AC on the positive sheet. Words 60 and 7 both return the grade and reverse its sign. Their hit timing matches exactly.')
def path(w):
    states=[2]
    for c in w:states.append(M['steps'][ord(c)-65][states[-1]])
    return states
for i in range(2):
    a=axis(f,i,['Count all 24 issues','Count only the 16 hits'][i])
    for k,c,title in [(60,teal,'60 then 60'),(7,red,'60 then 7')]:
        w=L['words'][60]+L['words'][k];t=path(w)
        b=[(-1)**x for x,y in zip(t,t[1:])if not i or x!=y]
        z=np.cumsum([0]+b)
        a.plot(range(len(z)),z,'o-',lw=1.4,ms=4,c=c,label=title)
        a.text(len(b)*.96,z[-1]+1.65,str(z[-1]).replace('-','−'),color=c,weight='bold')
    a.set_xticks(range(0,len(b)+1,4));a.set_xlim(0,len(b));a.set_ylim(-len(b),len(b))
    labels(a,'Credits already counted','Sum of departure signs');key(a,'upper left')
done(f,'02-reversals','native/traces.json • words indexed from zero. Positions connect consecutive partial sums. Word 60 is CBDABDCADCBA and 7 is ABDCBDACDABC.')
f=start('03','Two fair margins hide sixteen biased cells','Counts within the original 512-phase lap. A positive charge means more positive than negative answers. Every row and column cancels.')
for i in range(2):
    a=axis(f,i,['Stock in the intersection','Signed charge in the intersection'][i])
    a.set_xticks(range(4),['+x','−y','+y','−x']);a.set_yticks(range(4));a.set_aspect('equal')
    a.set_xlim(-.5,3.5);a.set_ylim(3.5,-.5);a.grid(False)
    for u in range(4):
        for v in range(4):
            q=[s for s,k in zip(S,P['join']['F'])if k==u+4*v]
            z=sum(q)if i else len(q)
            a.add_patch(Rectangle((v-.5,u-.5),1,1,fc=paper,ec='#bbcdcd',lw=.8))
            h(a,v,u,f'{z:+}'if i else z,ink if not i else teal if z>0 else red)
    labels(a,'Rim direction','Signed cut label Q')
done(f,'03-intersection','data.json • join.F = Q + 4R. Each count is an integer number of phases. Each direction has two positive and two negative cell charges.')
f=start('04','Finite-state ceilings for visible controllers','One credited event per transition. Each mark bounds a supremum over closed walks, with no selected occurrence law.')
for i,k in enumerate(['C','U']):
    a=axis(f,i,['Conditional sign entropy','Mean F09 residual'][i])
    d=[t for t in B if t['K']<=32]
    a.scatter([t['K']for t in d],[sum(t[k])/2e9 for t in d],s=24,color=[teal,blue][i],clip_on=False)
    a.set_xlim(0,33);a.set_ylim(0,1);a.set_xticks([0,2,4,8,12,16,20,24,28,32]);a.set_yticks(np.linspace(0,1,6))
    labels(a,'State budget K','Bits per event' if not i else 'Dimensionless U')
    a.text(10,.33,['K = 4    0.69424 bits','K = 4    0.68629'][i],color=steel)
done(f,'04-ceilings','bounds.json • K = 2 to 32. Enclosures have width at most 2 billionths, smaller than each point. Four-state labels rounded to five decimals.')
f=start('05','Where the two entropy questions land','The meridian uses equal length units. Each marker represents a computed coordinate or the stated continuous optimum.')
a=axis(f,0,'Cone feet and the counted crossing')
a.set_aspect('equal');a.set_xlim(0,1);a.set_ylim(0,1)
z=np.linspace(0,1,601);d=6/7;r=(16/21)**.5
a.plot(z,1-z,c=steel,label='Cone  h = 1 − r')
a.plot(z,1-z*np.sqrt(1-3*z*z/64),c=red,lw=1.4,label='First crossing')
a.plot([d,r,r],[1-d,1-d,1-r],c=ink,lw=1.5)
a.scatter([r],[1-d],color=red,s=32);a.scatter([2**-.5],[1],s=24,c=teal,clip_on=False)
a.annotate('r² = 1/2',xy=(2**-.5,1),xytext=(.65,.87),color=teal)
a.annotate('r² = 16/21',(r,1-d),xytext=(.64,.44),arrowprops=dict(arrowstyle='->',color=red),color=red)
key(a,'lower left');labels(a,'Radius r','Height h = 1 − d')
a=axis(f,1,'Zero-depth active panel')
def ent(t):
    p=(1+np.sqrt(t))/2
    return -p*np.log2(p)-(1-p)*np.log2(np.maximum(1-p,1e-30))
for y,c,t in [(ent(z),blue,'Spectral S'),(ent(1-z),teal,'Upper C'),(z,steel,'Lower C'),(ent(z)+ent(1-z),ink,'Upper S + C')]:
    a.plot(z,y,c=c,label=t)
a.scatter([.5,.5],[.5,2*ent(.5)],c=[red,ink],s=36)
a.set_xlim(0,1);a.set_ylim(0,2);key(a,'upper right')
labels(a,'Active U = r²','Bits')
done(f,'05-geometry','Packet.md • k = 4/√3. Radius alone cannot determine C. The lower red point uses the archived 256 half-pairs, the upper point the limiting sum.')
f=start('06','Four component balances in chronological order','Values are exact prefix sums before departure. Each coordinate only changes at its own cut label. The final point is after the lap.')
Z=np.array(P['six']['H']+[P['six']['end']])
for i in range(4):
    a=f.add_axes([.09+.461*(i%2),.49-.34*(i//2),.377,.23])
    a.plot(range(513),Z[:,i],c=blue,lw=1.25,drawstyle='steps-post')
    a.axhline(0,c=ink,lw=.6);a.set_ylim(-32,32);a.set_xlim(0,512);a.set_xticks(range(0,513,128));a.set_yticks([-32,-16,0,16,32])
    a.set_title('Q = '+str(i)+'    ·    '+str(P['six']['F'].count(i))+' phases',loc='left',size=12)
    a.set_ylabel('Charge')
    if i>1:a.set_xlabel('Completed departures')
assert abs(Z).max()<=32
done(f,'06-traces','data.json • six.H. All four coordinates return to zero. Their joint path has 444 distinct heights at the 512 departures.')
f=start('07','What switching costs','The bank has four guarded generators. Each action is counted once at its shortest word length. Endpoint credits use all signed starts.')
a=axis(f,0,'All 3,840 endpoint actions');x=np.arange(13);base=np.zeros(13)
for i,(c,t) in enumerate([(steel,'Fails scalar'),(blue,'Scalar only'),(teal,'Every grade')]):
    y=np.array([sum(len(r['w'])==j and r['end']==i for r in M['rows'])for j in x])
    a.bar(x,y,bottom=base,color=c,label=t);base+=y
a.set_xticks(x);a.set_ylim(0,base.max()*1.23);labels(a,'Shortest calls',' distinct actions'.strip().capitalize());key(a,'upper left')
a=axis(f,1,'Universally cancelling scalar menus')
y=[r['count']for r in M['frontier']]
a.bar(x[1:],y,color=teal);a.set_xticks(x[1:]);a.set_ylim(0,10500);labels(a,'Distinct actions in menu','Number of menus')
h(a,10,8500,'47,547 total');h(a,12,445,'7')
done(f,'07-switching','macros/catalog.json • rows and frontier. Each menu is an unordered nonempty set. For cancellation on every grade, width one is necessary.')
f=start('08','Only one controller symmetry forbids equal visits','Require one orbit covering every signed directed contact. The second contract commutes with sign reversal and keeps the actor unchanged.')
a=axis(f,0,'Minimum reversible orbit')
for i,(c,t) in enumerate([(blue,'Unrestricted'),(teal,'Sign blind')]):
    y=[len(z['states']) for z in M['coverage'] if z['blind']==bool(i)]
    assert y==[[48,80],[60,92]][i]
    a.bar(np.arange(2)+(i-.5)*.33,y,width=.33,color=c,label=t)
    for j,z in enumerate(y):h(a,j+(i-.5)*.33,z+4,z)
a.set_xticks(range(2),['Hits only','All calls']);a.set_ylim(0,125);labels(a,'Credit rule','Orbit states');key(a,'upper left')
a=axis(f,1,'Nearest uniform contact inventory')
for i,e in enumerate([24,40]):
    v=[x for x in M['precision']if x['E']==e]
    a.scatter([x['L']for x in v],[float(Q(x['tv']))for x in v],marker=['o','x'][i],s=24,c=[blue,teal][i],label=['24 hit contacts','40 total contacts'][i])
a.set_xlim(0,122);a.set_ylim(0,1);labels(a,'Half-period in credits','Minimum total variation');key(a,'upper right')
done(f,'08-coverage','macros/catalog.json • coverage and precision. Right panel shows all 97 sign-blind budgets through three times the directed base count.')
f=start('09','The entire shortest reversal bank','Each column is one of the 96 words of length 12. Start at AC on the positive sheet. The index is lexical in A, B, C, D.')
for i,k in enumerate(['issue','hit']):
    a=axis(f,i,['Credit every attempt','Credit successful hits'][i])
    x=range(96);y=[r[1][k] for r in L['stats']]
    a.vlines(x,0,y,color=steel,lw=.7);a.scatter(x,y,c=[teal if z>=0 else red for z in y],s=13)
    a.set_xlim(-1,96);a.set_ylim(-12,12);a.set_yticks(range(-12,13,4));a.set_xticks([0,16,32,48,64,80,95])
    labels(a,'Word index','Signed sum over one word')
done(f,'09-signs','native/traces.json • stats at grade index 1. Each word reverses the same terminal sign. Negative contributions use rust. The sums have no sampling error.')
G=read('gauge')
f=start('10','Can a change of sign convention fix the failure?','Relabel the two signs independently at each of ten grades. A failing link gives a two-hit return with absolute charge two.')
a=axis(f,0,'Every convention on the ten grades')
x=range(13);vals=[sum(len(w)==j for w in G['bad'])for j in x]
a.bar(x,vals,color=[red if j==10 else teal for j in x],width=.72)
for j,t in enumerate(vals):
    if t:h(a,j,t+12,t)
a.set_ylim(0,310);a.set_xticks(x);labels(a,'Failing links out of 12','Number of conventions')
a=axis(f,1,'Exact best fraction of links that fail')
for p,c,shape in [(2,blue,'o'),(3,teal,'x')]:
    z=[v for v in G['prices']if v[1]==p]
    a.scatter([v[0] for v in z],[v[3]/v[4]for v in z],s=25,color=c,marker=shape,label='p = '+str(p))
a.set_xlim(0,36);a.set_ylim(0,1);a.set_xticks(range(0,37,4));key(a,'upper left')
labels(a,'Total vertices N, including star','Minimum failing fraction')
done(f,'10-calibration','gauge.json • bad and prices. Rust marks the bin containing the installed convention. Right panel uses the complete hit bank. Fractions are counts, not probabilities.')
f=start('11','When do the possible frequencies collapse to one law?','Preserve every chronological edge. Admit all additional compatible jumps on these same sites. No jump permission follows from the test.')
v=read('flow')['cases']
ks=['centre','scalar','rim','six','centreSix','both','four']
modes=['Centre','Sign','Rim','Cut','Centre + cut','Cut + rim','Four masks']
a=f.add_axes([.135,.208,.339,.49],facecolor=paper)
a.set_title('One dimension per free frequency',weight='bold',loc='left',fontsize=14,pad=27)
z=np.array([v[k]['freedom'] for k in ks]);y=np.arange(len(ks))
assert all(P[k]['stats']['H']['n']+r==512 for k,r in zip(ks,z))
a.barh(y,512-z,height=.51,color=teal);a.barh(y,z,height=.51,left=512-z,color=blue)
for i,t in enumerate(z):
    for startx,x in [(0,512-t),(512-t,t)]:
        if x>=40:h(a,startx+x/2,i,x,'white')
        elif x:h(a,startx+x/2,i-.38,x,ink)
a.set_xlim(0,512);a.set_ylim(6.56,-.74);a.set_yticks(y,modes);a.set_xticks([0,128,256,384,512])
labels(a,'Controller states + free dimensions','')
a.text(0,-.93,'Least states',color=teal,weight='bold');a.text(230,-.93,'Free dimensions',color=blue,weight='bold')
a=f.add_axes([.525,.208,.433,.49],facecolor=paper)
a.set_title('Public balance on every compatible cycle',weight='bold',loc='left',fontsize=14,pad=27)
a.set_xlim(-.5,5.5);a.set_ylim(6.56,-.74);a.set_yticks([]);a.set_xticks([])
for j,(k,tag) in enumerate(zip(['scalar','six','rim','join','undo','boundary'],['Sign','Cut','Rim','Joint','Undo','Level'])):
    h(a,j,-1,tag)
    for i,c in enumerate(ks):
        w=v[c]['views'][k][1]
        h(a,j,i,str(w[1]) if w else 'All',red if w else teal)
a.set_xlabel('All = passes. Numbers give a failing interval length in phases.',labelpad=12)
f.text(.05,.103,'Rows set the cancellation requirement. Joint reads both labels together. Level reads the lower scalar height of the move.',size=11)
done(f,'11-laws','flow.json • 42 tests. Length is shortest among chronological intervals closed by one jump. A full lap has length 512. Flow.md proves the dimension formula.')
pdf.close()
