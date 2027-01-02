from pathlib import Path
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
data = {d: {j: [] for j in range(1, 11)} for d in [9,10]}
for line in Path("counts.txt").read_text().splitlines():
    if line.startswith("survivor"):
        _, d, j, p = line.split()
        data[int(d)][int(j)].append(int(p))
fig, axes = plt.subplots(1,2,figsize=(11,4.8),gridspec_kw={'width_ratios':[9,6]})
ink = '#102f45'
fig.subplots_adjust(top=.74,bottom=.24,wspace=.22,left=.07,right=.97)
fig.text(.035,.90,'Which single prefix could carry the large identities on one arm?',size=17,weight='bold',color=ink)
fig.text(.035,.825,'The printed bits run through the first fair contact. No row has two strings that differ only in the last bit.',size=11,color=ink)
for ax,d in zip(axes,[9,10]):
    cols = sorted(set(sum(data[d].values(),[])) | {1948>>(12-d)})
    for j in range(1,8):
        for i,p in enumerate(cols):
            good = p in data[d][j]
            ax.add_patch(Rectangle((i-.48,j-.47),.96,.94,facecolor=('#13776d' if not ((p>>(d-j))&1) else '#344f9a') if good else '#ecf1f5'))
            if good:
                ax.text(i,j,format(p,f'0{d}b')[:j],ha='center',va='center',size=10,color='white',family='monospace')
    ax.set(xlim=(-.5,len(cols)-.5),ylim=(7.5,.5),xticks=range(len(cols)),xticklabels=cols,yticks=range(1,8))
    ax.tick_params(length=0,colors=ink)
    ax.set_title(f'{d} bits   /   {2**(d-1)} normalized prefixes',loc='left',size=12,color=ink,pad=9,weight='bold')
    ax.set_xlabel("Prefix as an integer",color=ink)
    ax.get_xticklabels()[cols.index(1948>>(12-d))].set_color('#be4e20')
    for s in ax.spines.values(): s.set_visible(False)
axes[0].set_ylabel('First fair contact',color=ink)
fig.text(.035,.056,'Only columns with a survivor and the prefix of report 1948 (orange label) are shown. Blank cells failed the test.',size=10.5,color=ink)
fig.savefig("prefixes.png",dpi=175)
