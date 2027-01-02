from blocks import *
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.colors import ListedColormap
from matplotlib.ticker import MaxNLocator
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'forced37','font.size':10})
D=Path(os.environ['OUT'])
P=json.load(open('native/deployment.json'))
n=len(P)
depths=[len(t[2]) for t in P]
records=[bytes(A[x][i] for x,*_ in P) for i in range(4320)]
loss=[4320-len({r[:i]+r[i+1:] for r in records}) for i in range(n)]
assert min(loss)>0
stat=dict(without={x[0]:l for x,l in zip(P,loss)},depths=dict(Counter(depths)))
(D/'stats.json').write_text(json.dumps(stat,indent=1)+'\n')
f=plt.figure(figsize=(13.4,8.4))
ink='#102C44';gray='#49627A';green='#00796B';blue='#275CAF';red='#B84421'
def text(x,y,t,size=11,c=ink,w='normal'):f.text(x,y,t,fontsize=size,color=c,weight=w)
text(.05,.925,'Why the fixed panel needs 38 readings',22,ink,'bold')
text(.05,.879,'4,320 signed states    /    Exact coefficient access    /    All 135 locations admitted in the lower bound',12,gray)
text(.05,.802,'37 readings fail in both remaining cases',14,ink,'bold')
text(.05,.757,'Each row must contain exactly one selected axis. No column selection satisfies every row.',11,gray)
for i,R in enumerate(json.load(open('blocks.json'))):
    p=.056+.485*i
    a=f.add_axes([p,.447,.415,.213])
    m=[[int(v>>j&1) for j in range(64)] for v,*_ in R]
    assert len(m) in (21,22)
    a.imshow(m,cmap=ListedColormap(['#EFF3F6',green if i==0 else blue]),aspect='auto',interpolation='nearest')
    a.set_xticks(list(range(0,64,8))+[63],[outer[j] for j in list(range(0,64,8))+[63]])
    a.set_yticks([0,9,len(m)-1],[1,10,len(m)])
    a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0,pad=4)
    text(p,.683,f'Case {i+1}    /    {len(m)} pairs × 64 exterior axes',11,green if i==0 else blue,'bold')
    a.set_xlabel('Grade number in ascending order',color=gray)
text(.05,.324,'38 readings distinguish every state',14,ink,'bold')
text(.05,.284,'Each bar shows the number of distinct records lost when one location is removed from the new panel.',11,gray)
a=f.add_axes([.061,.103,.897,.145])
a.spines[:].set_visible(False)
a.set_axisbelow(True);a.grid(axis='y',color='#DFE8ED')
a.bar(range(n),loss,color=[red if y==min(loss) else green for y in loss])
a.set_xticks(range(n),[v[0] for v in P],rotation=50)
a.set_xlim(-.7,n-.3);a.yaxis.set_major_locator(MaxNLocator(nbins=4,integer=True))
a.tick_params(length=0,colors=gray,labelsize=8)
text(.05,.022,'Axis in discovery order',10,gray)
text(.47,.022,f'Smallest loss   {min(loss)} distinct records',10,red,'bold')
text(.799,.022,f'{sum(depths)} turns with resets',10,gray)
for ext in ['svg','png']:
    f.savefig(D/f'plate.{ext}',dpi=135,metadata={'Date':None} if ext=='svg' else None)
