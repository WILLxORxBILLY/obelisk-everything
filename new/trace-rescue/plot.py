from pathlib import Path
import matplotlib.pyplot as plt
fig,(a,b)=plt.subplots(1,2,figsize=(10.2,4.1),layout='constrained')
rr=[int(l.split()[-1]) for l in Path('sibling.txt').read_text().splitlines() if l.startswith('report')]
a.bar(range(4),rr,color=['#15827d']*2+['#a64826']*2,width=.65)
a.set(xticks=range(4),xticklabels=range(1948,1952),ylabel='Independent columns (out of 64)',ylim=(0,72),title='After the eleventh comparison',xlabel='Final report')
for i,n in enumerate(rr):
    a.text(i,n+1,str(n),ha='center')
a.axhline(64,color='black',lw=1,ls=':',alpha=.45)
for k,c in zip(Path('counts.txt').read_text().split('suffix calls ')[1:],['#15827d','#a64826']):
    L=[int(l.split()[-1]) for l in k.splitlines() if l.startswith('calls')]
    b.semilogy(range(len(L)),L,'o-',lw=2,color=c,label=k[0]+' calls left')
b.set(xlabel='Calls used since the cut',ylabel='States expanded or terminal visits',title='Checking arbitrary continuations')
b.legend()
for ax in (a,b):
    ax.spines[['top','right']].set_visible(False)
    ax.grid(axis='y',alpha=.18)
fig.savefig('rescue.png',dpi=160)
