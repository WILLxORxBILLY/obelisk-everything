from native import rank
from ast import literal_eval
from pathlib import Path
from math import comb, log2,sqrt,ceil

def layout(g):
    n=len(g)
    area=[0];width=[0];prev=[0]
    hist=[0]*(n//2+1)
    for mask in range(1,1<<n):
        inside=[i for i in range(n) if mask>>i&1]
        r=rank([g[i]&~mask for i in inside])
        hist[r]+=1
        a,j=min((area[mask^(1<<i)],i) for i in inside)
        area.append(r+a)
        width.append(max(r,min(width[mask^(1<<i)] for i in inside)))
        prev.append(j)
    order=[];k=(1<<n)-1
    while k:
        order.append(prev[k]);k^=1<<prev[k]
    return area[-1],width[-1],order[::-1],hist
def cuts(g,order):
    m=0
    out=[0]
    for i in order:
        m|=1<<i
        out.append(rank([g[k]&~m for k in order if m>>k&1]))
    return out
def robust(s,q,eps=.25,b=1):
    return max(0,ceil(max((1-eps**2)*2**k*(q-k/2-log2(1+eps/sqrt(1-eps**2)))/(q+b) for k in range(s+1))))
if __name__=='__main__':
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    fig,axs=plt.subplots(2,2,figsize=(12,7.2),layout='constrained')
    ink='#132B43';sea='#06796D';warm='#B14821'
    for ax in axs.flat:
        ax.spines[['top','right']].set_visible(False)
        ax.spines[['bottom','left']].set_color('#909CAB')
        ax.grid(axis='y',color='#E1E7EC',lw=.7)
        ax.set_axisbelow(True)
        ax.tick_params(colors=ink)
    for i,t in enumerate('EU'):
        g=literal_eval(Path(t+'8.obl').read_text().splitlines()[0].split('compare = ')[1].split('}')[0])
        for h in [g,[r<<8 for r in g]+g]:
            a,w,o,hist=layout(h)
            v=cuts(h,o);assert sum(v)==a
            print(t,len(h),'area',a,'peak optimum',w,'order',o,'profile',v,'rank histogram',hist)
        ax=axs[0,i]
        ax.plot(cuts(h,range(16)),color=ink,marker='.',label='original   ·   area 64')
        ax.plot(v,color=sea,marker='.',label=f'minimum area   ·   {a}')
        ax.set(title=f'{t}   /   16 paired axes',xlabel='Ports to the left of cut',ylabel='Signed log₂ rank',xticks=range(0,17,2),ylim=(-.4,9))
        ax.legend(frameon=False,fontsize=9)
    ax=axs[1,0]
    Q=list(range(1,10))
    ax.plot(Q,[sum(comb(8,j) for j in range(q)) for q in Q],marker='o',color=ink,label='zero norm error, b = 0')
    ax.plot(Q,[robust(8,q) for q in Q],marker='o',color=sea,label='lower bound, ε = ¼, b = 1')
    ax.set(title='Balanced cut   /   E16 and U16',xlabel='Arithmetic precision q',ylabel='Rank',xticks=Q)
    ax.legend(frameon=False,fontsize=9)
    ax=axs[1,1]
    for j,(name,r) in enumerate([('replay',True),('reversed',False),('frame flip',False)]):
        for k,x in enumerate([0,8,20,46] if j==1 else [0,8,20]):
            ax.scatter(k+1,x,color=[sea,warm,ink][j],s=[116,54,14][j],label=name if k==0 else None,zorder=3)
    ax.text(3.98,36,'replay and flip\nvanish at 4',ha='right',fontsize=9,color=ink)
    ax.set(title='Separate device test   /   Core LXXXVI',xlabel='Minor size',ylabel='Minimum (1+i) valuation',xticks=[1,2,3,4],ylim=(-4,50))
    ax.legend(frameon=False,fontsize=9)
    fig.savefig('cuts.png',dpi=150)
