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
 'svg.hashsalt':'Obelisk-Orbit','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CLOSURE 47            •     '+n,fontsize=12,color=teal,weight='bold')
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

import sys
sys.set_int_max_str_digits(60000)
def load(k):return json.loads(Path('../'+k+'.json').read_text())
P=load('path');M=load('menu');R=load('reach')
def coord(x):
 a,b,c=map(lambda t:float(Q(t)),x);return a+b+c,a-.5*(b+c),np.sqrt(3)/2*(c-b)
W=16/21;b=8/21;A=8192/9261;C=512/441;L=np.log(C/A);theta=-np.log(A)/L
def rr(x,y,*_):return np.sqrt(W)*float(Q(2**x,21**y))
rs=np.array([rr(*r)for r in P['path']])
assert np.all((rs>b*b*W)&(rs<1))
def unit(a):
 a.set(xlim=(0,1),ylim=(0,1),xticks=[0,.25,.5,.75,1],yticks=[0,.25,.5,.75,1]);a.set_aspect('equal')
def signed(a):
 a.set(xlim=(-1.05,1.05),ylim=(-1.05,1.05),xticks=[-1,-.5,0,.5,1],yticks=[-1,-.5,0,.5,1]);a.set_aspect('equal')
 s=np.linspace(0,2*np.pi,500)
 a.plot(np.cos(s),np.sin(s),c=steel,lw=.8);labels(a,'x','z')
def band(a):
 for j in range(3):
    a.axhspan(W*b**j,b**j,color=teal,alpha=.12)
f=start('01','Four unit directions suffice for dense reach','Signed occurrence coordinates mapped into the December 21 chart. Wall radius one. The plotted programmes make no scaling step.')
a=axis(f,0,'Inputs and computed tangent samples')
signed(a)
for name,x,offset in zip('PYZQ',M['seeds'][:4],[(-.14,.04),(-.12,-.09),(-.12,.05),(.05,.03)]):
 d,u,v=coord(x);a.scatter(u,v,s=50,c=red);a.text(u+offset[0],v+offset[1],name,weight='bold')
pts=np.array([coord(x[1])for x in R['samples']])
a.scatter(*pts[:,1:].T,color=teal,s=14,alpha=.82)
a=axis(f,1,'Five joins in a cone meridian')
unit(a)
a.plot([0,1],[1,0],color=steel,lw=1);a.plot([1,1],[0,1],c=ink,lw=2,clip_on=False)
for i,(v,pr,o,err)in enumerate(R['targets']):
 for s,values in enumerate([[Q(k,v[-1])for k in v[:3]],o]):
  d,u,z=coord(values);r=np.hypot(u,z)
  if not s:a.scatter(r,1-d,s=125,edgecolor=blue,facecolor='none',label='Target'if i==0 else None)
  else:a.scatter(r,1-d,s=23,color=teal,label='Actual'if i==0 else None)
a.legend(frameon=False,loc='lower left');labels(a,'Radius','Height  1 − d')
done(f,'01-dense','reach.json    /    Left, 160 outputs at radius near 0.8, overlapping. Right, all five errors below 1/100 in three dimensions. Density requires the proof.')
f=start('02','One crossing, three occupied radial bands','Sharp maintained floor 1024/9261. Each return consists of two legal products. The horizontal clock counts completed returns.')
a=axis(f,0,'First 42 returns from the actual B')
band(a)
a.plot(range(43),rs[:43],c=steel,lw=1,zorder=1)
for i in range(3):a.scatter(range(i,43,3),rs[i:43:3],s=24,color=[teal,blue,red][i],zorder=2)
a.set(xlim=(0,42),ylim=(0,1),xticks=np.arange(0,43,6));labels(a,'Return number','Actual radius')
a=axis(f,1,'Orbit distribution across all three bands')
r=np.linspace(0,1,1200)
cdf=sum(np.clip(np.log(np.maximum(r,1e-12)/(b**j*W))/L,0,1)for j in range(3))/3
a.plot(r,cdf,c=teal,label='Limit',lw=2.5)
a.step(np.r_[0,np.sort(rs[:36]),1],np.r_[0,np.arange(1,37)/36,1],where='post',c=red,label='First 36 states',lw=1.3)
a.legend(frameon=False);a.set(xlim=(0,1),ylim=(0,1));labels(a,'Actual radius','Cumulative fraction of observations')
done(f,'02-law','path.json and Floor.md    /    Each band receives one third. The upper band is [16/21, 1]. Its geometric mean is √(16/21). No sampling uncertainty.')
f=start('03','Two local admission tests replace a phase counter','On the extremal orbit, attempt Y. On success try P. On either refusal preserve the operand for the specified fallback.')
a=axis(f,0,'Full six-direction gain menu')
for i,g in enumerate([8/21,128/21,8,200/21]):
 a.plot([0,min(1,1/g)],[0,min(1,g)],c=colors[i],lw=2,label=['8/21','128/21','8','200/21'][i])
a.scatter(rs[:72],rs[1:73],s=18,color=ink,zorder=5)
unit(a);labels(a,'Input radius','Output radius');a.legend(frameon=False,loc='upper right',fontsize=10)
a=axis(f,1,'Refusals and successes in 12 blocks')
seq=[r[2]for r in P['path'][:36]]
for i,j in enumerate(seq):
 u,v=[([0,1,2],[0,1,1]),([0,2,3],[1,0,1]),([0,2],[1,1])][j]
 a.scatter([i]*len(u),u,c=[teal if k else red for k in v],marker='s',s=26)
a.set(xlim=(-1,36),ylim=(-.5,3.5),yticks=range(4),yticklabels=['Y  right','Q  right','P  left','Q  left'],xticks=range(0,36,5))
a.invert_yaxis();labels(a,'Return number','Attempt')
done(f,'03-gate','menu.json and native.py    /    Left, occupied transitions in black. Right, green is accepted, red is refused. Blank means unattempted. Input must survive refusal.')
f=start('04','Scalar return can erase physical order','Every two-gate script below returns to the same ray. Only the ten listed scripts pass both orientation tests at sufficiently small radius.')
a=axis(f,0,'First side i and final side j')
for row in M['rows']:
 if row[6]:
  i,j,h=row[:3]
  a.scatter(i,int(j==3),s=550,color=[teal,blue][h],marker='s')
  a.text(i,int(j==3),['L','R'][h],color='white',weight='bold',ha='center',va='center')
  a.text(i,int(j==3)+.22,row[-1],ha='center',fontsize=10)
a.set(xlim=(-.55,5.55),ylim=(-.35,1.47),xticks=range(6),xticklabels=['P','Y','Z','Q','Q₁','Q₂'],yticks=[0,1],yticklabels=['P','Q'])
labels(a,'First external side','Last side')
a=axis(f,1,'Bits needed to retain the chosen scripts')
a.plot(np.arange(1537),[0]+[r[4] for r in P['path']],c=teal)
a.scatter(1536,1767,c=red,clip_on=False);a.text(1170,1810,'1,767 bits',color=red)
a.set(xlim=(0,1536),ylim=(0,2000),xticks=np.arange(0,1537,384));labels(a,'Completed returns','Worst-case receipt bits')
done(f,'04-receipts','menu.json and path.json    /    L or R is the side of the first external operand. The bit price assumes all compatible scripts remain available at each return.')
f=start('05','The missing scale appears as a rotation','At each top visit, the phase is −log(R) / log(21/16). The return is a translation modulo one. No phase estimate drives the certified path.')
a=axis(f,0,'Top-to-top map')
unit(a)
for u,v in [[0,1-theta],[1-theta,1]]:a.plot([u,v],[u+theta-int(u>0),v+theta-int(u>0)],lw=2,c=blue if u else teal)
ph=-np.log(rs[::3])/L
a.scatter(ph[:-1][:90],ph[1:][:90],s=14,color=ink,zorder=4);labels(a,'Current phase  /  turns','Next phase  /  turns')
a=axis(f,1,'Loss when timing attempted products')
a.plot(r,r,lw=2,color=teal,label='Per block')
a.plot(r,(9*r-np.maximum(0,r-1+theta))/(9-theta),lw=1.7,color=red,label='Per attempt')
unit(a);a.legend(frameon=False);labels(a,'Top phase  /  turns','Cumulative fraction')
done(f,'05-phase','Service.md    /    Left, 90 returns on the fitted branches. Right, each attempt credits the source block. Both axes show full ranges.')
f=start('06','Exact scale and a finite display have different prices','The original 512-phase experiment supplies B. The 512-block horizon here is a separate request about future expansion choices.')
a=axis(f,0,'Smallest reversible word display')
u=np.arange(1,513)
a.fill_between(u,u+1,2*u,color='#e5efed')
a.step(u,[t[1]+t[3]for t in P['gaps']],where='post',color=teal)
a.scatter(512,623,c=red,clip_on=False);a.text(402,535,'623 states',color=red)
a.set(xlim=(0,512),ylim=(0,1024));labels(a,'Horizon  /  blocks','States')
a=axis(f,1,'Literal multiplier at top visits')
a.plot(range(512),[(21**r[1]).bit_length() for r in P['path'][::3]],color=blue)
a.set(xlim=(0,512),ylim=(0,6000));labels(a,'Block index','Reduced denominator  /  bits')
done(f,'06-price','Horizon.md and path.json    /    Shading is the n+1 to 2n envelope. A display reproduces the language through n, without producing the coefficients.')
def g(x):
 p=(1+np.clip(x,-1,1))/2;q=1-p
 return -p*np.log2(p)-q*np.log2(np.maximum(1e-300,q))
d=abs(1-2*theta);h=.125;t=(d*d+h)/(1+h)
f=start('07','A little extra width changes the entropy question','The observed sign names the expansion. The record is current top scale. The logarithmic width allowance grows by one eighth of log(21/16).')
a=axis(f,0,'Exact F09 feasible region for this experiment')
u=np.linspace(0,h,700);hi=h*g(np.sqrt(1-u/h))
a.fill_between(u,u,hi,color='#c9e0db');a.plot(u,hi,c=teal);a.plot(u,u,c=steel)
a.set_aspect('equal');a.set(xlim=(0,h),ylim=(0,h));labels(a,'Unresolved variance U','Conditional entropy  /  bits')
a=axis(f,1,'Spectral plus conditional upper envelopes')
for D,H,name,k in [(0,1,'Unrestricted disk',blue),(d,h,'Actual block sign',teal)]:
 u=np.linspace(0,H,700);x=u+D*D
 a.plot(x,g(np.sqrt(x))+H*g(np.sqrt(1-u/H)),label=name,color=k,lw=2)
 z=(D*D+H)/(1+H)
 a.scatter(z,(1+H)*g(np.sqrt(z)),color=red,zorder=5)
a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False);labels(a,'Squared action radius','Entropy sum  /  bits')
done(f,'07-f09','Receipt.md and Width.md    /    Peaks at (d² + 1/8)/(1 + 1/8) and 1/2. The action radius differs from the product radius. Limits precede bin refinement.')
f=start('08','The dependency chain and its limits','Each row lists a distinct mathematical implication. Columns separate the data, the additional permission, the result and the obstruction.')
a=f.add_axes([.05,.09,.89,.65]);a.set_xlim(0,1);a.set_ylim(0,1);a.set_axis_off()
D=[['Reentry · four letters','Store both branches','Dense in closed cell','Exact return fails'],
['B · six unit sides','Two ordered products','Four gain values','No choice law'],
['Four gains','Maximize retained floor','Three occupied bands','Scale never repeats'],
['Scale transitions','Keep script history','1,767 bits at 512 blocks','Gain hides order'],
['Local cap responses','Keep refused input','Feedback in two tests','Parity misses scale'],
['Expansion choices','Display all 512-windows','623 reversible states','No infinite display'],
['F09 · action sign','Allow 1/8 extra width','Sharp entropy region','Clock matters']]
for j,tit in enumerate(['Data','Premise','Conclusion','Boundary']):a.text(.25*j,.962,tit,weight='bold',color=teal,fontsize=13)
for i,row in enumerate(D):
 y=.85-i*.127;a.axhline(y+.059,c='#cfdbda',lw=.7)
 for j,s in enumerate(row):a.text(.25*j,y,s,fontsize=11.5)
done(f,'08-dependencies','Replay.md    /    All measurements and permissions are named. No arrow of inference runs from the existence of a script to its physical selection.')
h=json.load(open('../hex.json'))
f=start('09','The same six legal products, a different physical demand','Phase alone recurs. At age four every surviving rational run from this supply requires unbounded absolute sensitivity.')
a=axis(f,0,'Output phase by ordered input')
a.set_xlim(-.5,5.5);a.set_ylim(5.5,-.5);a.set_aspect('equal');a.grid(False);a.set_xticks(range(6));a.set_yticks(range(6))
for i,j,d,t,k in h['pairs']:
 a.add_patch(Rectangle((j-.5,i-.5),1,1,facecolor=teal if k>=0 else '#ebefee',edgecolor='white'))
 a.text(j,i,'S'+str(k) if k>=0 else '×',va='center',ha='center',weight='bold',color='white' if k>=0 else steel,fontsize=14)
labels(a,'Right input phase  /  × refused','Left input phase')
a=axis(f,1,'Detection threshold by chronological index')
def bits(index):
 x,y,z=map(Q,h['stock'][-index%6])
 return -.5*np.log2(float(x*x+y*y+z*z-x*y-y*z-z*x))-float(h['exponents'][index])*np.log2(float(Q(h['g'])))
U=np.array([bits(i)for i in range(513)])
assert U.min()>1 and U.max()<1e64
a.plot(range(513),np.log10(U),color=teal,lw=2,label='18-product rational stock')
a.axhline(np.log10(1.5),c=blue,label='Constant peer stock · 1.5 bits')
a.legend(frameon=False,loc='upper left');a.set(xlim=(0,512),ylim=(0,64),xticks=range(0,513,128),yticks=range(0,65,8))
labels(a,'Index  /  first five cells supplied','log₁₀ of −log₂(radius) in bits')
done(f,'09-feedback','Hex.md and hex.json    /    Right panel shows individual radii. A shared detector needs the largest bit range so far. The positions are unrelated to the 512 packet phases.')
pdf.close()
