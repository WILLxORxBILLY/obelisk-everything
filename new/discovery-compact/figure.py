"""Render verified costs and variation across pinned CPUs."""
import json
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'compact','svg.fonttype':'path'})
def read(s):return json.loads(Path(s+'.json').read_text())
p=read('simplify/results');d=read('shared/search');fig=plt.figure(figsize=(15.6,9.2),facecolor='#F8FAFC')
ink='#152F45';gray='#4B6376';thin='#CEDBE2';green='#00786C';blue='#265AC0';orange='#B04416'
def t(x,y,s,size=11,c=ink,b=False,**kw):
    fig.text(x,y,s,fontsize=size,color=c,weight='bold' if b else 'normal',**kw)
def bar(x,y,w,h,c=thin):
    fig.add_artist(Rectangle((x,y),w,h,lw=0,color=c,transform=fig.transFigure,zorder=-1))
t(.046,.944,'OBELISK    /    TEN-BIT CONTROLLER',12,green,True)
t(.046,.88,'Mutual exclusion without the 230-bit record',26,ink,True)
t(.046,.833,'Every compact circuit handles the same 8,192 inputs, including rejection, silent steps and undo.',14,gray)
t(.046,.768,'A   /   Where the products go',14,ink,True)
t(.046,.727,'State-only products',10,blue,True)
t(.169,.727,'Request decoder',10,orange,True)
t(.286,.727,'Mixed products',10,green,True)
names=['prior','compact','split','paired','fusion','rebase']
labels=['Previous compact','Pair routing','Pair static slices','Pair both','Joint compilation','Change basis']
base=[208,208,158,159,160,157]
t(.454,.727,'XORs',10,gray,True,ha='right')
for j,(n,a,label) in enumerate(zip(names,base,labels)):
    y=.66-j*.057;total=p[n]['change'];x=.19;f=.000835
    t(.046,y+.009,label,11,ink,n in ['compact','rebase'])
    for w,col in [(a,blue),(4,orange),(total-4-a,green)]:
        bar(x,y,w*f,.034,col);x+=w*f
    t(.195,y+.009,str(a),10,'white',True)
    t(x+.006,y+.008,str(total),10,ink,True)
    t(.454,y+.008,f"{p[n]['other']:,}",10,gray,False,ha='right')
bar(.48,.35,.001,.425)
t(.51,.768,'B   /   CPU time per dependent request',14,ink,True)
t(.51,.727,'Returns and pops',10,blue,True)
t(.646,.727,'Mixed requests',10,orange,True)
t(.956,.727,'ns per request',10,gray,ha='right')
ax=fig.add_axes([.64,.377,.308,.319],facecolor='none')
ax.set_yticks(range(6),labels[::-1]);ax.tick_params(length=0,pad=7,colors=gray,labelsize=10)
for x in ax.spines.values():x.set_visible(False)
ax.set_xlim(0,1000);ax.set_xticks([0,200,400,600,800,1000]);ax.set_ylim(-.3,5.3)
ax.grid(axis='x',color=thin,lw=.7)
runs=read('timing-cpu')['runs']+read('repeat-cpu')['runs']
for j,n in enumerate(names):
    for k,(s,c) in enumerate([('returns',blue),('mixed',orange)]):
        v=[q[s]['median'][n] for q in runs];y=5-j+.135-.27*k
        assert max(v)<1000
        ax.plot([min(v),max(v)],[y,y],lw=1,c=c)
        ax.scatter(v,[y]*len(v),s=19,alpha=.55,lw=0,c=c,zorder=2)
t(.51,.315,'Each dot is the median of 14 trials on one CPU. Two runs used five CPUs each.',9,gray)
bar(.046,.276,.91,.0014)
t(.046,.218,'C   /   Sharing work during discovery',14,ink,True)
count=sum((3**m.bit_count()-2*2**m.bit_count()+1)//2 for _,m,*r in d['rows'])
for j,(z,s) in enumerate([(count,'Separate searches'),(d['charges']['splits'],'Shared subplans')]):
    y=.143-j*.062
    t(.046,y+.009,s,11,ink,True)
    bar(.19,y,.303*z/count,.035,[gray,green][j])
    t(.2+.303*z/count,y+.01,f'{z:,} splits',10,ink,True)
t(.63,.154,'93.88% fewer split comparisons',15,green,True)
t(.63,.108,'All 968 cut scores agree. Both runs produce',11,gray)
t(.63,.072,'the same 238-product circuit, byte for byte.',11,gray)
fig.savefig('compact.png',dpi=160)
fig.savefig('compact.svg',metadata={'Date':None})
