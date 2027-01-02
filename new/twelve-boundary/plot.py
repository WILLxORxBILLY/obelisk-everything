from pathlib import Path
from collections import Counter
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
rows=[x.split() for x in Path('policy.txt').read_text().splitlines()]
fig,(a,b)=plt.subplots(1,2,figsize=(10,4),layout='constrained',gridspec_kw={'width_ratios':[1,1.2]})
X=list(range(1,13))
y=[0]*12
for s,c,label in [(True,'#186461','ordinary'),(False,'#de9957','remembered equation')]:
    n=Counter(int(r[1]) for r in rows if (int(r[3])<0)==s)
    a.bar(X,[n[i] for i in X],bottom=y,color=c,label=label)
    y=[u+n[i] for u,i in zip(y,X)]
a.set(title='Escape certificate by depth',xlabel='Raw calls',ylabel='Distinct proof nodes',xticks=[1,3,6,9,12])
a.spines[['top','right']].set_visible(False)
a.legend(frameon=False)
b.set(xlim=(0,1),ylim=(-.1,1.08),title='Report 64 at node 290')
b.axis('off')
for yl,x,y in [(.77,514,528),(.29,34,48)]:
    b.annotate('',xy=(.74,yl),xytext=(.26,yl),arrowprops={'arrowstyle':'->','color':'#364255','lw':2})
    b.text(.5,yl+.04,'XOR 18',ha='center',va='bottom')
    for xl,z in [(.16,x),(.84,y)]:
        b.text(xl,yl,str(z),ha='center',va='center',size=13,color='white',bbox={'boxstyle':'round,pad=.55','fc':'#a33936' if z==48 else '#186461','ec':'none'})
b.text(.5,.55,'Same signed class forces parallel rays',ha='center',size=10)
b.text(.5,.07,'Parallel transport reaches the zero class',ha='center',size=10)
fig.savefig('translation.png',dpi=170)
