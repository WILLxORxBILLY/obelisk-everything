from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
import numpy as np
rows=[x.split() for x in Path('replay.txt').read_text().splitlines() if x.startswith('record ')]
assert len(rows)==8
M=np.array([[i in list(map(int,row[4:]))for i in range(1,13)]for row in rows],int)
assert M.sum(1).tolist()==[12,10,10,6,6,6,6,12]
fig,(a,b)=plt.subplots(1,2,figsize=(11,4.1),gridspec_kw={'width_ratios':[1.32,1]},layout='constrained')
a.imshow(M,cmap=ListedColormap(['#e8eef0','#06786b']),aspect='auto')
a.set_xticks(range(12),range(1,13))
a.set_yticks(range(8),range(1,9))
a.set_xticks(np.arange(12)-.5,minor=True)
a.set_yticks(np.arange(8)-.5,minor=True)
a.grid(which='minor',color='white',lw=2)
a.set(xlabel='Deleted call in chronological order',ylabel='Record',title='Nonzero deletions in the eight identities')
v=None
for x in Path('counts.txt').read_text().splitlines():
    if x.startswith('initial mask 2048'):v=[]
    if v is None:continue
    if x.startswith(('0 ','1 ','2 ','3 ')):v.append(int(x.split()[-1]))
    if len(v)==4:break
assert v==[30205,1935797,199,0]
b.bar(range(4),v,color=['#237580','#237580','#237580','#237580'],width=.6)
b.set_xticks(range(4),range(4))
b.set(yscale='log',ylim=(1,24000000),xlabel='Independent split equations retained',ylabel='States expanded (log scale)',title='Causal search rejects both openings')
for i,t in enumerate(v):
    b.text(i,max(t,1)*1.5,f'{t:,}',ha='center',color='#14374b')
for ax in [a,b]:
    ax.tick_params(which='both',length=0)
    for edge in ax.spines.values():edge.set_visible(False)
fig.savefig('deletions.png',dpi=175)
