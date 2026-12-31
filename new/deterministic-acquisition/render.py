"""Deterministic offline data plates and complete browser viewer."""
from pathlib import Path
import base64,json,zlib
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle,FancyBboxPatch
from matplotlib.colors import ListedColormap
from math import floor,log2
import numpy as np
D=lambda name:json.loads(Path('data',name+'.json').read_bytes())
T=D('transport');L=D('retries')['traces']
trees=[base64.b64encode(zlib.compress(Path(f'data/t{i}.bin').read_bytes(),9)).decode() for i in range(3)]
payload=json.dumps(dict(native=T,traces=L,menu=D('menu'),trees=trees),separators=(',',':'))
Path('index.html').write_text(Path('template.html').read_text().replace('__PAYLOAD__',payload))
ink='#112f39';sea='#006f65';hot='#b84a29';ocean='#386d98';muted='#496370';bg='#f4f6f1';rule='#c7d6d4'
plt.rcParams.update({'font.family':'DejaVu Sans','axes.edgecolor':rule,'axes.labelcolor':muted,
                     'xtick.color':muted,'ytick.color':muted,'text.color':ink,'font.size':11})
def page(k,name,sub):
    f=plt.figure(figsize=(14,8.6),facecolor=bg,dpi=135)
    f.text(.055,.928,'OBELISK     /     ACQUISITION                                            RESEARCH PLATE    0'+str(k),color=sea,weight='bold',size=11)
    f.text(.055,.85,name,size=28,fontfamily='DejaVu Serif')
    f.text(.055,.797,sub,color=muted,size=13)
    return f
def save(f,name,foot):
    f.text(.055,.05,foot,color=muted,size=10.5)
    f.savefig('plates/'+name+'.png',dpi=135);plt.close(f)
def axis(f,rect,title):
    a=f.add_axes(rect,facecolor='white')
    a.set_title(title,loc='left',pad=13,fontsize=14,weight='bold')
    a.spines[['top','right']].set_visible(False)
    a.grid(axis='y',color=rule,alpha=.65);a.set_axisbelow(True)
    return a
def find(k,n,t,tag='U'):
    return next(v for v in T['runs'] if (v['policy'],v['n'],v['t'],v['label'])==(k,n,t,tag))
f=page(1,'The finite optimum','Adaptive identification  /  One stable orthonormal frame, one reliable status channel and T damaged scalar bits.')
a=axis(f,[.085,.395,.366,.297],'A   •   Exact worst-case calls')
for r,c,qs in [(6,ocean,[5,9,12]),(8,sea,[13,17,20])]:
    t=np.arange(3);a.plot(t,qs,'o-',lw=2.7,color=c,label='rank '+str(r),ms=8)
    for i,q in enumerate(qs):a.text(i,q+.9,str(q),color=c,ha='center',weight='bold')
a.set(xticks=t,xticklabels=['clean','1 flip','2 flips'],ylim=(0,24),xlim=(-.3,2.34),yticks=[0,5,10,15,20])
a.legend(frameon=False,ncol=2,loc='lower right',fontsize=10)
a=axis(f,[.55,.395,.395,.297],'B   •   Rank eight on U, two flips')
A=np.array(D('menu')[0]);err=np.zeros(len(A),dtype=int);parity=np.array([i.bit_count()%2 for i in range(256)])
counts=[4608];W=find('all',8,2)
for step in W['steps'][1:]:
    x,y,z=step['q'];c=(parity[A&x]*parity[A&y]*parity[A&z]).sum(axis=1)%2
    err+=(c!=step['seen'][0]);counts.append((err<=2).sum())
assert counts[-1]==1
a.set_yscale('log',base=2);a.plot(counts,color=sea,lw=2,marker='o',ms=4)
a.scatter([1,3],[counts[1],counts[3]],color=hot,zorder=4,s=69,label='flipped answer')
a.set(xticks=range(0,21,5),yticks=[1,8,64,512,4608],yticklabels=['1','8','64','512','4,608'],ylim=(.65,9800))
a.legend(frameon=False,loc='lower left');a.set_xlabel('Calls delivered');a.set_ylabel('Feasible frames')
for i,(lab,v,w) in enumerate([('CLEAN','4,608  >  4,096','12 calls cannot suffice'),('ONE FLIP','78,336  >  65,536','16 calls cannot suffice'),('TWO FLIPS','880,128  >  524,288','19 calls cannot suffice')]):
    x=.055+.305*i
    f.add_artist(Rectangle((x,.119),.284,.149,color='#e1ece6',zorder=0,transform=f.transFigure))
    f.text(x+.016,.228,lab,weight='bold',color=sea);f.text(x+.016,.18,v,size=16);f.text(x+.016,.142,w,size=11)
save(f,'finite','Rank eight lower bounds compare required transcripts to available leaves. The upper bounds check every branch against actual cubic replies.')
f=page(2,'A wrong prefix can produce a true witness','Local evidence  /  The child can report an overlap. Its parent can test that report without trusting the child.')
a=axis(f,[.075,.33,.53,.36],'A   •   First 300 calls of stress trace 9')
R=L[8]
for j,(l,k,p,q,t,s) in enumerate(R['events'][:7]):
    a.barh(6-j,q-p,left=p,color=dict(retry=hot,witness='#bc821e',ok=sea)[s],height=.55)
    a.text((q+16 if j==2 else q+4),6-j,s,va='center',size=10)
a.axvspan(105,107,alpha=.8,color=hot)
a.set(yticks=list(range(7)),yticklabels=[str(x) for x in range(7,0,-1)],xlim=(0,300))
a.set_ylabel('Return order');a.set_xlabel('Cumulative scalar positions');a.grid(False)
f.text(.65,.715,'B   •   Lifting a report',weight='bold',size=14)
for j,(title,desc) in enumerate([('Local answer','C(v, w, x) = 1'),('Two protected products','y = (x ∗ v) ∗ w'),('Parent confirmation','C(Kᵢ, Kⱼ, y) = 1')]):
    h=.598-.134*j
    f.text(.65,h+.033,title,color=muted);f.text(.65,h-.012,desc,size=17,color=sea)
f.text(.075,.195,'The damaged calls at 106 and 107 prompt a witness. The parent retries at 150. The finished frame is U.',weight='bold',size=13)
f.text(.075,.142,'When the witness is genuine, each descendant lies in its parent. When it is false, at least one threshold was spent.',size=12,color=muted)
save(f,'witness','The trace uses a reduced local threshold for stress testing. Span lengths overlap along the recursion and must not be summed.')
f=page(3,'Two ways to acquire the same frame','Blueprint 19 transport  /  Stable rank-eight U, global budget two. Raw capture releases many more bits per installation.')
a=axis(f,[.075,.39,.425,.30],'A   •   Charged native turns')
for i,k in enumerate(['chart','all']):
    v=find(k,8,2);a.barh(i,v['turns'],height=.53,color=[ocean,sea][i])
    a.text(v['turns']+48,i,str(v['turns']),va='center',weight='bold')
a.set(xlim=(0,2800),yticks=[0,1],yticklabels=['Chart','Scalar'],xticks=np.arange(0,2501,500))
a.set_xlabel('Setup included, observation tariff differs')
a.grid(False)
f.text(.565,.719,'B   •   One transmitted chart',size=14,weight='bold')
h=find('chart',8,2)['steps'][0]
for j,title in enumerate(['Before delivery','After two flips']):
    a=f.add_axes([.563+j*.2,.381,.174,.287])
    cells=np.array(h['packet'][1:] if j==0 else h['seen']).reshape(8,8);mark=cells.copy()
    if j:mark[0,[0,2]]=2
    a.imshow(mark,cmap=ListedColormap(['#e1ece6',sea,hot]),vmin=0,vmax=2)
    for ix in np.ndindex(cells.shape):a.text(ix[1],ix[0],str(cells[ix]),color='white' if mark[ix] else ink,ha='center',va='center',size=9)
    a.set(xticks=[],yticks=[],xlabel=title)
f.text(.075,.238,'20 scalar bits  /  21 statuses',size=16,color=sea,weight='bold')
f.text(.565,.238,'64 chart bits  /  1 status',size=16,color=ocean,weight='bold')
f.text(.075,.16,'The chart decoder uses minimum distance eight for unordered frames. Ordered identity has distance four.',size=13)
save(f,'capture','Both jobs require independently retained sources. Passing numerical checks cannot establish that premise.')
