import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
f,(a,b)=plt.subplots(2,1,figsize=(11,6.5),gridspec_kw={'height_ratios':[1,1.4]},layout='constrained')
navy='#213849'
red='#b35435'
teal='#127367'
purple='#694490'
for ax in (a,b):ax.axis('off')
a.set(xlim=(-.75,11.75),ylim=(-.6,2.1))
a.set_title('Report 1948   ·   chronological calls and phase transfers',loc='left',color=navy)
for i,(label,d) in enumerate(zip(['bell','x','y','X','bell','read x','bell','read u','Y','V','join','bell'],'011110011100')):
    color=[navy,teal,red,teal,navy,purple,navy,purple,red,purple,teal,navy][i]
    a.add_patch(FancyBboxPatch((i-.42,.5),.84,.54,boxstyle='round,pad=.035',color=color))
    a.text(i,.77,label,ha='center',va='center',color='white',size=10)
    a.text(i,1.35,str(11-i),ha='center',color=navy)
    a.text(i,0,d,ha='center',color=navy,size=14,weight='bold')
a.text(5.5,-.5,'Capital letters are complemented visits. The two sign reads issue new blocks u and v.',ha='center',size=10)
b.set(xlim=(-.1,10.4),ylim=(-.2,3.65))
b.set_title('All-outcome protocol   ·   the third packet begins inside a comparison',loc='left',color=navy)
def box(x,y,w,h,s,c):
    b.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=.05',ec=c,fc='white',lw=1.6))
    b.text(x+w/2,y+h/2,s,color=c,ha='center',va='center',size=11)
def link(u,v,c):
    b.annotate('',xy=v,xytext=u,arrowprops={'color':c,'arrowstyle':'->','lw':1.7})
box(.1,1.05,2,1.15,'Two exclusions\nab = cd = 0\n≤ 28 calls',navy)
box(2.8,1.05,2.2,1.15,'Open x X\nCompare a and c\n+ 3 calls',purple)
box(5.9,2.3,2.2,.84,'Different\nRead a',teal)
box(5.9,.15,2.2,1.02,'Equal\nFinish Y X x\n+ 3 calls',red)
box(8.8,2.3,1.22,.84,'≤ 31',teal)
box(8.8,.15,1.22,1.02,'≤ 34',red)
link((2.16,1.62),(2.72,1.62),navy)
for y,c in [(2.72,teal),(.66,red)]:
    link((5.05,1.62),(5.83,y),c)
    link((8.18,y),(8.72,y),c)
f.savefig('reuse.png',dpi=155)
