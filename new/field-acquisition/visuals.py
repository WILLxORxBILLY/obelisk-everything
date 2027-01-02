from bridge import *
from pathlib import Path
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import LogLocator
mpl.rcParams.update({"font.family":"DejaVu Sans","font.size":10,"axes.spines.top":False,
    "axes.spines.right":False,"axes.edgecolor":"#a7b6bc","text.color":"#142f41",
    "axes.labelcolor":"#142f41","xtick.color":"#395467","ytick.color":"#395467",
    "svg.fonttype":"none","svg.hashsalt":"arithmetic"})
D=report()
colors=["#52687b","#be4e28","#ae3671","#167b71","#344cb1"]
names=["Old ten","S integer","S fraction","O integer","O fraction"]
fig,axes=plt.subplots(2,2,figsize=(13,8.5))
fig.subplots_adjust(top=.835,left=.09,right=.96,bottom=.11,wspace=.29,hspace=.62)
fig.text(.055,.948,"The price of a joint parity read",fontsize=23,weight="bold")
fig.text(.055,.905,"Six rational data primes   /   64 states   /   ten fixed reads   /   one corrupted answer",fontsize=13)
a,b,c,d=axes.flat
for ax,title in zip(axes.flat,["A    Ratio along the meridian","B    Height required across masks","C    Ten settings after folding","D    Exact response correction"]):
    ax.set_title(title,loc='left',pad=11,fontweight="bold",color="#142f41",fontsize=13)
    ax.grid(color="#e3e9eb",axis="y",zorder=0)
rat=[10**(i/20) for i in range(151)]
a.loglog(rat,[2/(1+q) for q in rat],color="#142f41")
a.set(xlabel="Ratio Q",ylabel="Setting h")
a.set_yticks([1,1e-2,1e-4,1e-6])
b.set(xlabel="Nonzero masks available at or below H",ylabel="Ratio height H")
b.set_yscale('log')
c.set_xscale("log")
c.set(xlabel="Setting h   ·   logarithmic scale",yticks=range(5),yticklabels=names[::-1],ylim=(-.6,4.6))
for i,k in enumerate(['original','strictInteger','strictFraction','oddInteger','oddFraction']):
    bank=D[k if i else 'strictInteger']['bank']
    s=D[k]['best'] if i else D[k]
    qs=[u/v for u,v,_ in [bank[r] for r in s['rows']]]
    q=max(qs)
    a.scatter(q,2/(1+q),color=colors[i],s=60,edgecolor="white",zorder=4)
    if i:
        b.step(range(1,64),sorted(h for r,(h,v,f) in bank.items() if r),where='post',
               color=colors[i],lw=2,label=names[i])
    c.scatter([2/(q+1) for q in qs],[4-i]*10,color=colors[i],s=33,edgecolor="white",linewidth=.5,zorder=3)
    c.text(2.5,4-i,f"b = {s['absolute_error_bits']}",va="center",color=colors[i],fontsize=9)
c.set_xlim(8e-8,50)
b.legend(frameon=False,loc="upper left",ncol=2,fontsize=9)
from collections import Counter
hist=Counter(encode(s,OLD).bit_count() for s in range(1,64))
d.bar(list(hist),list(hist.values()),color="#167b71",width=.68,zorder=2)
for x,y in hist.items():d.text(x,y+.55,str(y),ha="center")
d.axvspan(-.5,2.5,color="#fae8de")
d.text(1,max(hist.values())*.6,"No other\ncodeword",ha="center",color="#a44524")
d.set(xlabel="Distance to zero in the original panel",ylabel="Nonzero codewords",xticks=range(11),ylim=(0,max(hist.values())+4),xlim=(-.5,10.5))
fig.text(.055,.025,"S  primes 1 mod 8     •     O  odd primes     •     Fraction permits inverse leaves     •     b  least bits with absolute error ≤ 2⁻ᵇ for setting identification",fontsize=10)
fig.savefig("plate.svg",metadata={"Date":None})
fig.savefig("plate.png",dpi=170)
Path("explorer.html").write_text(Path("explorer.in").read_text().replace("__DATA__",json.dumps(D,separators=(',',':'))))
svg=Path('plate.svg')
svg.write_text('\n'.join(line.rstrip() for line in svg.read_text().splitlines())+'\n')
