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
D=json.loads(Path('levels.json').read_text())

ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-294','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          SHARED CONTEXT            •     '+n,fontsize=12,color=teal,weight='bold')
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
wait=load("precision"); perm=json.loads(Path("period.json").read_text()); B=load("native")["bridge"]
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

u,v=map(num,(D['u'],D['v']))
f=start('01','One crossing, two different spectra',
 'Counted depth d = 6/7   •   height 1 − d = 1/7   •   transverse radius √U = 2/√147   •   r² = 16/21   •   64U = 3r⁴')
a=ax(f,0,'Cone section   /   positive transverse half')
z=np.linspace(0,1,401)
a.fill_between(np.sqrt(1-z*z),1-z,1,color='#e3eeeb')
a.plot(np.sqrt(1-z*z),1-z,lw=2,color=teal,label='Sphere wall  r = 1')
t=np.linspace(0,1,500)
a.plot(np.sqrt(3)*t/8,1-np.sqrt(t-3*t*t/64),color=red,label='Crossing')
dot(a,2/np.sqrt(147),1/7,'Counted',ink,(14,4))
a.plot([0,1],[1,1],color=blue,ls='--')
dot(a,1/np.sqrt(2),1,'Equilibrium  t = 1/2',blue,(-65,-21))
a.set(xlabel='Transverse radius   √U',ylabel='Height   1 − d',xlim=(0,1.035),ylim=(0,1.04))
a.set_aspect('equal');legend(a,'lower right')
a=ax(f,1,'Same moments through seven active signs')
for i,c in enumerate([teal,red]):
    x=np.arange(8)
    m=u+np.sqrt(2*v)*np.cos((np.pi*2*x+i*np.pi)/8)
    a.plot(x,m,marker='o',lw=2,color=c,label='Phase '+('π' if i else '0'))
a.axhline(u,color=steel,ls=':')
a.text(0,-.208,'First TV  =  v⁴/8  ≈  %.5g'%num(D['tv8']),weight='bold')
a.set(xlabel='Early address  R  •  one hidden uniform name',ylabel='Conditional mean of the sign',ylim=(-.22,.003),xticks=x)
legend(a,'upper right')
done(f,'01-crossing','Right panel uses u = −1155/10519, v = 259087/110649361.  At the counted pole v vanishes.  Repeating a fixed word cannot sample either conditional law.')

f=start('02','A common pulse reveals the fourth product',
 'Early history   /   4,096 words   •   sign-preserving address translations   •   uniform completion inside each sign   •   one shared shift')
a=ax(f,0,'Which leaves does each product need?')
for i,s in enumerate([7,3,5,6,1,2,4,0]):
    for j in range(12):
        yes=j>=9 or not s>>(j%3)&1
        a.add_patch(Rectangle((j+.045,i+.08),.91,.84,color=(teal if s in [1,2,4,7] else steel) if yes else '#e0e7e7'))
    a.text(12.25,i+.48,str(12-3*s.bit_count()),va='center',weight='bold')
a.set(xlim=(0,13.25),ylim=(8,0),xticks=np.arange(12)+.5,xticklabels=['z'+str(j) for j in range(9)]+['c0','c1','c2'],
 yticks=np.arange(8)+.5,yticklabels=['111','011','101','110','001','010','100','000'],ylabel='Mask s',xlabel='Shaded leaves survive cancellation')
a.grid(False)
a=ax(f,1,'Shift likelihood rank with known coefficients')
for S,c in [([1,2,4,7],teal),([1,2,4],red),([1,2,3,4,5,6,7],blue)]:
    row=next(r for r in D['support'] if sorted(r['S'])==S)
    w=row['raw']
    a.step(range(32),[sum(x!=None and x<=i for x in w) for i in range(32)],where='post',lw=2.5,label='Masks  '+(', '.join(map(str,S)) if len(S)<6 else '1 to 7'),color=c)
a.axvline(30,color=gold,ls=':')
a.text(29,1.1,'Blind test at 30',ha='right',color=gold,weight='bold')
a.set(ylabel='Number of accessible characters',xlabel='Passive leaf calls',ylim=(.6,8.5),xticks=range(0,31,3))
legend(a,'center right')
done(f,'02-pulse','Teal masks XOR to zero.  With unknown array and uniform common shift, their signs can first separate at 3 + 9 + 9 + 9 = 30.  Fresh shifts erase this effect.')

f=start('03','Matching ranks and matching experiments',
 'Each row indexes one five-cycle. The five edge signs become five Walsh coefficients of magnitude √(v/5) at the same latitude.')
a=ax(f,0,'Twelve designs on the seven-sphere')
o=D['design']
for i,row in enumerate(o['z']):
    for j,x in enumerate(row):
        a.add_patch(Rectangle((j+.03,i+.045),.94,.91,color=teal if x>0 else '#e1e8e9'))
        a.text(j+.5,i+.52,'+' if x>0 else '−',ha='center',va='center',color=paper if x>0 else ink)
a.set(xlim=(0,5),ylim=(12,0),xticks=np.arange(5)+.5,xticklabels=['01 → 7','12 → 3','23 → 5','34 → 6','04 → 1'],yticks=np.arange(12)+.5,
 yticklabels=[('A' if num(y)>0 else 'B')+'  %02d'%(i+1) for i,y in enumerate(o['polarity'])],xlabel='Observer edge → packet mask')
a.grid(False)
a=ax(f,1,'First difference in rank at two preparations')
for i,(r,label,c) in enumerate([(o['rank'],'Observer and packet',teal),([1,6,12,12],'Beal   (J, H)',red),([1,3,6,6],'Repaired switch',blue)]):
    a.plot(np.arange(4),r,color=c,lw=2,ls='--' if i==1 else '-',marker='o',label=label)
for k,l,offset in [(2,11,(-15,-19)),(2,12,(-22,7)),(1,6,(-8,8)),(2,6,(-7,-20))]:
    a.annotate(str(l),(k,l),xytext=offset,textcoords='offset points',weight='bold')
a.set(xlabel='Independent preparations given one fixed latent row',ylabel='Rank',xticks=range(4),ylim=(0,13.5))
legend(a,'lower right')
done(f,'03-design','Whole blocks are counted here.  The orbit distinction costs 9 observer calls, 9 controlled packet outputs or 15 passive packet leaves.  The Beal count runs from 0 to 11.')

f=start('04','The routing that survives a reset',
 'H = 1   /   active R = 2 inside repaired A   •   32 of 66 gates enabled   •   same named sign channel for every mask')
a=ax(f,0,'Two hidden priors on six implementations')
for (x,y),w in zip(B['types'],B['W']):
    c=teal if w>0 else red
    a.scatter(x,y,s=500*abs(w),c=c)
    a.text(x,y,('+' if w>0 else '−')+str(abs(w))+'/8',ha='center',va='center',fontsize=9,color=paper,weight='bold')
a.set(xlim=(-.45,4.45),ylim=(-.4,2.4),xticks=range(5),yticks=range(3),xlabel='E   /   enabled gates in the two double groups',ylabel='P   /   double groups with both gates')
a.text(-.22,2.07,'Both means match.\nOnly P² splits the last tie.',va='top',color=steel)
a=ax(f,1,'The price of a private initial sign')
for k,label,c in [('sign_ranks','Count every sign',teal),('switch_ranks','Free first sign per word',blue)]:
    r=B[k]
    a.step(range(11),r+[6]*(11-len(r)),where='post',lw=2.5,label=label,color=c)
for i,t in zip([4,5,8,9,10],['E','P','E²','EP','P²']): dot(a,i,B['sign_ranks'][i],t,teal,(3,-20))
a.set(xticks=range(11),ylim=(.6,6.6),xlabel='Calls across all preparations',ylabel='Rank of transcript likelihoods')
legend(a,'upper left')
done(f,'04-routing','Repeat hold → F → c₀ → c₁ → F on two fresh words under the same mask.  Sharp TV at ten signs = 1/2832334848.  Independent mask redraws give zero.')

f=start('05','How close is the twelfth turn?',
 'Full named operator norm   /   ρ = arcsin(e/2)/(πL)   •   e below √3   •   L tested periods   •   literal moments exact')
a=ax(f,0,'Two fixed repairs, variable even period')
for i,(k,seq) in enumerate(perm['turns'].items()):
    x=[z['t'] for z in seq];y=[z['norm'] for z in seq]
    a.step(x+[600],y+[y[-1]],where='post',marker='o',color=colors[i],label=k,lw=2)
a.set(xscale='log',yscale='log',xlabel='Period limit  •  2 through 600',ylabel='Best single-period norm error')
legend(a)
a=ax(f,1,'Changing the partition at fixed period 12')
for i,(k,z) in enumerate([('wide','Twelve labels'),('narrow','One mobile mixed mean')]):
    x=[-np.log2(r[k]['norm']) for r in perm['sequence']]
    y=[np.log2(int(r[k]['H'])*1.) for r in perm['sequence']]
    a.scatter(x,y,color=colors[i],s=52,label=z)
    a.plot(x,y[0]+(np.array(x)-x[0])*(1+i*.5),ls=':',color=colors[i])
a.set(xlabel='−log₂ ‖Q¹² − I‖   •   actual Pell repairs',ylabel='log₂ H   •   uniform auxiliary size')
legend(a,'upper left')
done(f,'05-precision','Dotted slopes 1 and 3/2 show the sharp orders, with arbitrary intercepts.  If only record masses need a common denominator, the sharp slope drops to 1/2.')

f=start('06','When probability precision limits the wait',
 'Rational tilted targets   •   supplied independent names   •   synchronized starts   •   common denominators with bounded prime support')
a=ax(f,0,'Two growing budgets')
h=np.arange(1,101)
for i,(y,t) in enumerate([(h,'B = h'),(h**1.5,'B ≈ h³ᐟ²'),(h*h,'B ≥ h²')]):
    a.plot(h,np.minimum(y,h*h),label=t,color=colors[i],lw=2.3)
a.set(xlabel='Predictive phases  h',ylabel='Order benchmark   min(h², B)',yscale='log',xscale='log')
legend(a,'upper left')
a=ax(f,1,'Explicit upper certificates for all eight tilts')
for row in wait['proxy']:
    x=row['phase_count']; y=-row['gap_at_most_power']
    dot(a,x,y,'≤ 2⁻'+str(y)+' bits',teal,(-25,14))
    a.annotate(str(row['sufficient_slot_bits'])+' slot bits',(x,y),xytext=(-36,-21),textcoords='offset points',color=steel)
a.set(xlim=(25000,75000),ylim=(7,53),xticks=[r['phase_count'] for r in wait['proxy']],xlabel='Phases of a specific rational construction',ylabel='Certified lower bound on −log₂ excess')
done(f,'06-wait','Left panel gives order only, with no fitted constants.  Right panel uses a long prefix, independent ports and 48-bit rounding.  A closed finite source fails on support.')


f=start('07','The fourth turn measures an entropy constraint',
        'Counted d = 6/7 and U = 4/147   •   a = ‖Q⁴e − e‖² / (16U)   •   b = 1 − aU/(1 − U)   •   all weighted sign laws')
def bits(m):
    p=(1+m)*.5
    return -(p*np.log2(np.maximum(1e-100,p))+(1-p)*np.log2(np.maximum(1e-100,1-p)))
U=4/147
x=np.linspace(0,1-U,500);z=1-U*x/(1-U)
low=U*bits(np.sqrt(x))/(1-x);high=1-(1-U)*(1-bits(np.sqrt(z)))/z
a=ax(f,0,'Sharp conditional entropy envelopes')
a.fill_between(x,low,high,color='#e3eeeb')
a.plot(x,low,lw=2,color=teal,label='Constant |m| on mixed rows')
a.plot(x,high,lw=2,color=blue,label='Constant |m| off zero')
a.axvline((6/7)**2,color=red,ls=':')
a.text(.71,.056,'Literal threshold',rotation=90,ha='right',color=red)
a.set(xlabel='Defect-weighted second moment   a',ylabel='Conditional entropy   /   bits',xlim=(-.025,1),ylim=(.02,.12))
rows=load('refresh')['orbit']
for i,(k,r) in enumerate(rows.items()):
    v=num(r['a']);h=sum(num(w)*bits(num(m)) for m,w in r['mass'].items())
    assert U*bits(np.sqrt(v))/(1-v)-1e-13<=h<=1-(1-U)*(1-bits(np.sqrt(num(r['b']))))/num(r['b'])+1e-13
    if i!=1:dot(a,v,h,['Counted','H = 1','H = 13'][i],ink,((10,27) if not i else (12,-18)))
legend(a,'upper left')
a=ax(f,1,'First dependent list of orbit lines')
for i,(k,r) in enumerate(rows.items()):
    a.plot(range(1,r['R']+1),[abs(num(c)) for c in r['cosines'][1:]],marker=['o','s','D'][i],ms=9-2*i,lw=1.8,color=colors[i],label=k)
a.axhline(139/147,color=gold,ls=':')
a.text(4.58,.949,'139/147',color=gold,weight='bold')
a.set(xlabel='Forward lag   j',ylabel='Absolute inner product   |⟨e, Qʲe⟩|',xticks=range(1,7),ylim=(.65,1.025))
legend(a,'lower left')
done(f,'07-entropy','H = 1 exceeds H = 13 in a by 3/4165.  Both repairs require a worst line motion of at least arcsin(2/√147) to fit a simultaneous basis at the first failure.')
pdf.close()
