import math,csv
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
matplotlib.rcParams['svg.fonttype']='none'
import matplotlib.pyplot as plt
def phi(x):
    if x>=1:return 1.
    p=(1+x)/2
    return 1+p*math.log2(p)+(1-p)*math.log2(1-p)
m=4;base=phi(2**-m);rows=[]
for k in range(2*m+1):
    d=2*m-k;r=max(0,d-m);s=d-2*r
    bf=2**(-((d+1)//2));ef=2**-s*phi(2**-r)-base
    if k==0:ba=2**-m;ea=0.
    elif k>=m+1:ba=1.;ea=1-base
    else:ba=2**(k-m-1);ea=2**-k*phi(2**(k-m))+(1-2**(1-k))*phi(2**(k-m-1))-base
    rows.append([k,(1+bf)/2,(1+ba)/2,ef,ea])
out=Path(__file__).parent
with open(out/'j8.csv','w') as f:
    w=csv.writer(f);w.writerow(['budget','fixed_correct','adaptive_correct','fixed_MI','adaptive_MI']);w.writerows(rows)
fig,ax=plt.subplots(1,2,figsize=(10,4.2),layout='constrained')
for a,idx,label in [(ax[0],1,'Optimal Bayes correctness'),(ax[1],3,'Optimal mutual information (bits)')]:
    a.plot([r[0] for r in rows],[r[idx] for r in rows],'-o',label='Fixed panel',color='#317783')
    a.plot([r[0] for r in rows],[r[idx+1] for r in rows],'-s',label='Adaptive',color='#b84b39')
    a.axvline(5,color='#888888',linestyle=':',linewidth=1)
    a.set(xlabel='Exact binary queries',ylabel=label,xticks=range(9))
    a.grid(alpha=.2);a.legend(frameon=False)
fig.suptitle('J8 Arf-refinement acquisition: separate decision and information objectives',fontsize=12)
fig.savefig(out/'j8.svg')
