import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
import numpy as np,json
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'states','font.size':10})
ink='#102C44';blue='#2A5FAD';teal='#007967';rust='#B9461A';gray='#50677B';line='#d8e3ec'
s=json.load(open('state/policy.json'))
x=list(range(4,20));h=[s['hist'][str(i)] for i in x]
v=np.array([1])
for n in (9,5,3,2):v=np.convolve(v,np.ones(n,dtype=int))
assert list(16*v)==h and sum(i*j for i,j in zip(x,h))==49680
f=plt.figure(figsize=(12,6.3))
def text(x,y,t,n=11,c=ink,w='normal'):f.text(x,y,t,fontsize=n,color=c,weight=w)
text(.055,.915,'How many signed readings identify a state?',21,ink,'bold')
text(.055,.856,'All 4,320 admissible states   /   Exact coefficient access   /   At most three native turns per chosen location',11,gray)
text(.058,.75,'Four scans, four independent signs',13,ink,'bold')
text(.058,.702,'Each square is one possible location of the next hit.',10,gray)
a=f.add_axes([.058,.245,.35,.405]);a.set_xlim(-.3,11.8);a.set_ylim(-.7,3.65);a.axis('off')
for j,(n,t) in enumerate(zip([9,5,3,2],[270,30,6,2])):
    a.scatter(np.arange(n)+.2,[3-j]*n,s=490,marker='s',color=[teal,blue,teal,blue][j])
    for k in range(n):a.text(k+.2,3-j,str(k+1),ha='center',va='center',color='white',weight='bold')
    a.text(n+.05,3-j,str(t)+' → '+str(t//n),va='center',color=ink,weight='bold',fontsize=10)
text(.058,.17,'19 worst case     ·     11.5 uniform mean',12,teal,'bold')
text(.515,.75,'Query count over the complete bank',13,ink,'bold')
a=f.add_axes([.525,.235,.43,.44])
a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0);a.grid(axis='y',color=line);a.set_axisbelow(True)
a.bar(x,h,width=.79,color=[teal]*15+[rust]);a.set_xticks(x);a.set_ylabel('States',color=ink)
a.axvline(11.5,color=ink,lw=1.5,ls='--')
a.annotate('16 require all 19',xy=(19,16),xytext=(15.4,350),arrowprops=dict(arrowstyle='->',color=rust),color=rust)
a.set_xlabel('Adaptive readings',color=ink)
text(.055,.064,'A fixed list needs 37–38 readings. The adaptive policy uses 70 distinct locations across all paths.',11,gray)
for n in ['svg','png']:f.savefig('states.'+n,dpi=152,metadata={'Date':None} if n=='svg' else None)
