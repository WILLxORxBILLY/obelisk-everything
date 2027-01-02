import numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
plt.rcParams['font.family']='DejaVu Sans'
t=np.linspace(0,7.2,900); r=.25
cs={'exterior':(np.cos(r*t),'#257de0','Exterior: two real masses'),'boundary':(1+0*t,'#f47230','Boundary: Turok\'s field'),'interior':(np.cosh(r*t),'#00b894','Interior: complex masses')}
f,a=plt.subplots(figsize=(9,5),dpi=200); f.patch.set_facecolor('#fff')
a.axhspan(-1.05,0,color='#f3f3f3',lw=0); a.axhline(0,color='#999',lw=1)
for c,col,l in cs.values(): a.plot(t,(1-np.cos(t)*c)/2,color=col,lw=2,label=l)
for k,(dy) in {'exterior':0,'boundary':0,'interior':0}.items():
    c,col,l=cs[k]; a.text(7.28,(1-np.cos(7.2)*c[-1])/2,k.capitalize(),va='center',color='#191919',fontsize=10)
a.axvline(2*np.pi,color='#ccc',lw=1,ls=(0,(3,3))); a.text(2*np.pi-.07,1.42,'one full turn, t = 2π',ha='right',color='#666',fontsize=9)
a.text(.12,-.12,'below zero: not a probability',color='#666',fontsize=9,va='top')
a.set_xlim(0,7.2);a.set_ylim(-1.05,1.55);a.set_xlabel('time × energy gap',color='#666');a.set_ylabel('chance of finding it in the second place',color='#666')
a.set_title('In the model, only complex masses drive the chance below zero',loc='left',color='#191919',fontsize=13,pad=34)
a.legend(loc='lower left',bbox_to_anchor=(0,1.0),ncol=3,frameon=False,fontsize=9,labelcolor='#191919',handlelength=1.4,columnspacing=1.6)
for s in ('top','right','left'):a.spines[s].set_visible(False)
a.spines['bottom'].set_color('#ddd');a.tick_params(colors='#666',length=0);a.grid(axis='y',color='#eee',lw=.8);a.set_axisbelow(True)
f.subplots_adjust(left=.08,right=.89,top=.83,bottom=.11); f.savefig('ghost_regions.png')
