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
 'svg.hashsalt':'Obelisk-Attach','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          ATTACHMENT 52            •     '+n,fontsize=12,color=teal,weight='bold')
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
T=read('twins');M=read('repair');S=read('seal');F=read('flux');L=read('lags');P=read('probe')
f=start('01','One transcript, four required histories','Stationary stock · signed operands, anonymous live products and results agree after every one of the 36 calls.')
a=axis(f,0,'Attained balances by cut')
r=np.array([np.cumsum([0]+t['steps'])for t in T['rows']])
for j,u in enumerate(r.T):
 a.scatter([j]*len(set(u)),sorted(set(u)),s=31,color=red if len(set(u))>1 else teal,zorder=3)
a.set(xticks=range(0,37,6),yticks=range(-3,3),ylim=(-3.35,2.35),xlim=(-1,37));labels(a,'Completed calls','Committed X minus U')
a=axis(f,1,'True call and grade after each choice')
a.set_axis_off();a.set(xlim=(0,1),ylim=(0,1))
for i,t in enumerate(['Order','Cut 12','Cut 15','Cut 36']):a.text(.04+.26*i,.9,t,weight='bold',c=steel)
for j,v in enumerate(T['rows']):
 a.text(.04,.77-.15*j,'ABCD'[j],weight='bold')
 for i,k in enumerate([11,14,35]):
  a.text(.30+.26*i,.77-.15*j,str(v['order'][k])+' → '+str(v['grades'][k]),color=teal if k==35 else red,weight='bold')
a.text(.04,.095,'Read p₁ at 12 and p₀ at 15 to separate all four.\nThe return to grade 46 alone hides both choices.',linespacing=1.6)
done(f,'01-transcript','Each point is an attained value. Disagreement is shown in red. No rates are inferred. Source · twins.json and stationary Report 51 stock, box 141.')
f=start('02','A trit corrects one missing update','First renewal · the stable residue is computed from visible stock uses and live products. The reader starts at a settled grade.')
a=axis(f,0,'Minimum effective turns')
a.set(xticks=range(6),yticks=range(6),xticklabels=range(-3,3),yticklabels=range(-3,3),xlim=(-.5,5.5),ylim=(-.5,5.5));a.set_aspect(1);a.grid(False)
for c in M['cases']:
 x=c['new']+3;y=c['old']+3
 a.add_patch(Rectangle((x-.49,y-.49),.98,.98,color=plt.cm.viridis(c['steps']/4)))
 a.text(x,y,str(c['steps']),color='white' if c['steps']<=2 else ink,ha='center',va='center',weight='bold',fontsize=14)
labels(a,'New balance','Old balance')
a=axis(f,1,'Four hits from grade 173 to grade 8')
r=next(r for t,r in M['cheap'][2]['routes']if r[0]==173 and set(r[1:-1])<=set(M['mini'][0]))
for y,g in enumerate(r):
 for x,i in enumerate(M['actors']):
  b=g>>i&1
  a.add_patch(Rectangle((x-.46,y-.46),.92,.92,color=teal if b else '#e4eded'))
  a.text(x,y,str(b),color='white' if b else ink,ha='center',va='center',weight='bold',fontsize=14)
a.set(xticks=range(5),yticks=range(5),xticklabels=['p'+str(k)for k in M['actors']],yticklabels=r,xlim=(-.5,4.5),ylim=(4.5,-.5));a.grid(False);a.set_aspect(1);labels(a,'Variable coordinate','Grade in execution order')
done(f,'02-turns','Blank pairs are unreachable in one step. Each effective turn toggles one coordinate. Grade labels are identifiers. Source · repair.json, eleven-grade support.')
f=start('03','An incomplete gate leaves a nonzero charge','Readings relative to the last complete gate. A partial mask is any nonempty proper subset of the three visible changes.')
a=axis(f,0,'216 partial masks · 36 gates × 6 masks')
u=np.zeros((4,3),int)
for i,m,c,h in S['partial']:u[c,h]+=1
a.grid(False);a.imshow(u,cmap='viridis',vmin=0,vmax=u.max())
for (j,i),m in np.ndenumerate(u):a.text(i,j,str(m),ha='center',va='center',weight='bold',fontsize=15,color='white' if m<u.max()*.55 else ink)
a.set(xticks=range(3),yticks=range(4),yticklabels=['00','01','10','11']);labels(a,'Trit change modulo three','Charge bits')
a=axis(f,1,'Gate 0 · every visibility order')
a.set_axis_off();a.set(xlim=(0,1),ylim=(0,1))
for i,t in enumerate(['Order','First','Second','Final']):a.text(.025+i*.26,.94,t,weight='bold',c=steel)
for j,t in enumerate(S['paths'][:6]):
 a.text(.025,.83-j*.12,' '.join('LRO'[k]for k in t['order']),weight='bold')
 for k,(c,h)in enumerate(t['states'][1:]):a.text(.285+.26*k,.83-j*.12,f'{c:02b}   /   {h}',c=teal if not c else red)
a.text(.025,.038,'Read charge / trit.  L, R debit the inputs.  O credits the result.',fontsize=10)
done(f,'03-writes','All three contributions are observable once each. With overlap, partials from gates 1 and 2 can imitate a complete X. Source · seal.json, Line.obl.')
f=start('04','Equal receipt entropy, unequal loss','Stationary trial pair orders keyed to two actual phase bits. Both choices below give four groups of 128 words per active name.')
for i,k in enumerate([3,4]):
 a=axis(f,i,'Lag '+str(k)+' · loss '+L[k]['loss'])
 p=(128+np.array(L[k]['z']))//2
 a.bar(range(4),p,color=teal,label='Positive');a.bar(range(4),128-p,bottom=p,color=blue,label='Negative')
 a.axhline(64,lw=1,color=ink,ls='--')
 for j,y in enumerate(p):
  for d,count in [(y/2,y),((y+128)/2,128-y)]:a.text(j,d,str(count),color='white',weight='bold',ha='center')
 a.set(xticks=range(4),xticklabels=list('ABCD'),ylim=(0,128),yticks=range(0,129,32));labels(a,'History · order on plate 01','Words per active name')
done(f,'04-entropy','Teal · positive four-slide sign. Blue · negative. The dashed line marks equal counts. Source · original packet.csv, winner.txt and lags.json.')
f=start('05','How many truths fit the same live products?','First renewal · census of viable cuts under actual dependencies and exclusions. This is an enumeration, with no process weights.')
for i,(k,t) in enumerate([('byBalance','Viable cuts by true balance'),('hist','Visible inventories by ambiguity')]):
 a=axis(f,i,t);D=F[k];x=sorted(map(int,D));y=[D[str(j)]for j in x]
 a.bar(x,y,color=teal if not i else blue,width=.69)
 for j,v in zip(x,y):a.text(j,v+9800,f'{v:,}',ha='center',fontsize=10)
 a.set(xticks=x,ylim=(0,660000));a.yaxis.set_major_formatter('{x:,.0f}');labels(a,'X minus U' if not i else 'Distinct balances per inventory','Cuts' if not i else 'Inventories')
done(f,'05-inventory','The right panel hides stock debits. One reading of three values suffices to lift the ambiguity on this support. Source · flux.json, full finite enumeration.')
f=start('06','What the historical cap can see','Gates 0 and 13 have the same signed result. Given the actual left input and a high reference on the right axis, the third probe separates them.')
for i in [0,1]:
 a=axis(f,i,['Gates 0 and 13 · consecutive attempts','After two earlier preparation hits'][i])
 x=np.arange(3 if not i else 2)
 for j,p in enumerate(P[:2]):
  y=[float(Q(q))**.5 for q in (p['squares'][3:]if i else p['squares'][:3])]
  a.bar(x+(2*j-1)*.18,y,width=.34,color=[blue,teal][j],label='Gate '+str(p['gate']))
 for z in [.125,1]:a.axhline(z,color=red,lw=1.6,ls='--')
 a.set(xticks=x,xticklabels=['Retained null','Test']if i else ['m','n','o'],ylim=(0,1.55),yticks=[0,.125,.5,1,1.5]);labels(a,'Expression','Candidate radius');a.legend(frameon=False,loc='upper left',ncol=2,fontsize=10)
done(f,'06-probe','Red · floor 1/8 and upper cap 1. Above-cap candidates are refused. Heights are square roots of exact rational inputs. Source · probe.json.')
f=start('07','Seven nonzero lags preserve the crossing','Left · every nonzero phase lag. Right · all four integer charges on selected receipts, ordered A to D. No sample uncertainty.')
a=axis(f,0,'Loss of active four-slide defect')
for d in L[1:]:a.scatter(d['k'],float(Q(d['loss'])),c=teal if d['loss']!='0'else red,s=10 if d['loss']!='0'else 32,zorder=3,clip_on=False)
a.set(xlim=(0,512),ylim=(0,.04),xticks=range(0,513,128));labels(a,'Second offset · phases','Lost fraction')
a=axis(f,1,'Signed sum per history')
for j,k in enumerate([10,491,4,28]):a.bar(np.arange(4)+.21*(j-1.5),L[k]['z'],width=.2,color=colors[j],label=str(k))
a.axhline(0,color=ink,lw=1);a.set(xticks=range(4),xticklabels=list('ABCD'),ylim=(-33,39));labels(a,'History','Net signs');a.legend(frameon=False,ncol=4,fontsize=10,loc='upper center')
done(f,'07-lags','Lossless offsets · 3, 7, 10, 224, 256, 266, 286. Least positive loss 1/16,383 at 491. Largest 37/1,015 at 28. Source · lags.json.')
f=start('08','What the counted crossing can and cannot select','Left · true-scale cone section. Right · continuous equality family at zero bias and constant conditional magnitude.')
a=axis(f,0,'Folded radius and absolute bias')
x=np.linspace(0,1,401)
a.fill_between(x,x,1,color='#e6f2f2');a.plot(x,x,c=steel);a.plot(x,np.sqrt(32/3*(1-np.sqrt(1-3*x*x/16))),c=gold,lw=2,label='Crossing')
a.scatter([6/7,0],[np.sqrt(16/21),np.sqrt(.5)],c=[red,blue],clip_on=False,s=53,zorder=3)
a.set(xlim=(0,1),ylim=(0,1));a.set_aspect(1);a.legend(frameon=False,loc='lower right');labels(a,'d','r')
a=axis(f,1,'Spectral and conditional entropy')
def g(z):
 p=(1+np.sqrt(z))/2
 return -(p*np.log2(p)+(1-p)*np.log2(np.maximum(1-p,1e-99)))
for j,y in enumerate([g(x),g(1-x),g(x)+g(1-x)]):a.plot(x,y,c=[blue,teal,ink][j],label=['Spectral','Conditional','Sum'][j])
a.axvline(.5,c=steel,ls=':');a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False);labels(a,'Squared radius','Bits')
done(f,'08-geometry','Red · d = 6/7 and r² = 16/21. Blue · d = 0 and r² = 1/2. The two experiments have different hypotheses. Sources · packet.csv and Geometry.md')

K=read('corner')
f=start('09','One outside comparison breaks the symmetry','Five actors act as adjacent swaps. Every row joins two complementary grades. The five local readings agree within each row.')
a=axis(f,0,'All ten indistinguishable pairs')
a.set(xlim=(-1,7),ylim=(10.6,-1.2));a.set_axis_off()
pairs=[(x,x^134)for x in K['grades']if x<(x^134)]
for i,t in enumerate(['Grade','Triple','Hits','Triple','Grade']):a.text(-.5+i*1.69,-.65,t,weight='bold',ha='center',color=steel)
for i,(x,y)in enumerate(pairs):
 v,w=[K['triples'][K['grades'].index(q)]for q in [x,y]]
 hits=''.join(str(int(u!=r))for u,r in zip(v,v[1:]))
 for j,t in enumerate([x,v,hits,w,y]):
  a.text(-.5+j*1.69,i+.35,str(t),ha='center',weight='bold'if hits=='11111'else 'normal',color=red if hits=='11111'else ink,fontname='DejaVu Sans Mono')
a=axis(f,1,'Future classes under unrestricted turns')
for j,(key,name)in enumerate([('bank','Five hits'),('extra','Gated probe'),('both','Both')]):
 rr=K['ranks'][key];a.plot(range(6),rr+[rr[-1]]*(6-len(rr)),color=colors[j],marker='o',label=name)
a.set(xlim=(-.13,5.14),ylim=(0,21),xticks=range(6),yticks=range(0,21,5));a.legend(frameon=False,loc='lower right');labels(a,'Future depth · turns','Distinct classes')
done(f,'09-orientation','Hit order 2, 0, 1, 5, 7. The gated probe reads p₃ only on the highlighted pair. It separates grades 10 and 140. Source · corner.json and Corner.obl.')
pdf.close()
