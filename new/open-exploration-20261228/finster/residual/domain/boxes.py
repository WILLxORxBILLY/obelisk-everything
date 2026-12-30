"""Exact witness or exclusion for every one-point box on the historical grid."""
import csv
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import sys

def clip(a,b,x):
    return min(b,max(a,x))

def witness(a,b,c,e,l,u):
    """Inputs are closed rational intervals [a,b], [c,e], [l,u] in w,d,m."""
    assert all(isinstance(k,Q) for k in (a,b,c,e,l,u))
    assert 0<=a<=b and c<=e and 0<=l<=u
    d=clip(c,e,Q(0))
    w=clip(a,b,d)
    x=(1-w*w)/2-d*d+w*d-2*l
    delta=x*x-d*d*(1-2*d*d)
    result=("offset" if 3*d*d>1 else "sign" if x<0 else
            "square" if delta<0 else "valid")
    return w,d,l,x,delta,result

def grid():
    # The imported routine only performs rational sign/exclusion tests here.
    sys.path.insert(0,str(Path('../../bulk').resolve()))
    from audit import outside
    rows=[]
    for i,j,k in product(range(16),range(8),range(17)):
        w,d,m,x,D,status=witness(Q(i,16),Q(i+1,16),Q(k-7,16),Q(k-6,16),Q(j,32),Q(j+1,32))
        prior=int(not outside(i,j,k))
        if status=='valid':
            assert prior
            assert (w-2*d)**2+2*d*d<=1 and w*w+2*d*d<=1
            assert x>=0 and D>=0 and 3*d*d<=1
        rows.append((i,j,k,prior,w,d,m,x,D,status))
    assert len(rows)==2176 and sum(x[3] for x in rows)==800
    with open('boxes.csv','w',newline='') as f:
        out=csv.writer(f,lineterminator='\n')
        out.writerow('i j k previously_retained w d m xi signed_square test'.split())
        out.writerows(rows)
    for old in (True,False):
        n=sum(row[3] if old else row[-1]=='valid' for row in rows)
        print('prior necessary filter' if old else 'exact box intersection',n,'of',len(rows),
              'closed boxes,',n*(n+1)//2,'unordered pairs')
    counts={key:sum(x[-1]==key for x in rows) for key in ['offset','sign','square','valid']}
    print(counts)
    seam=[row[:3] for row in rows if row[-1]=='valid' and row[-2]==0]
    assert seam==[(8,6,6),(8,6,7)]
    print('Touching only',seam,'at (w,d,m)=(1/2,0,3/16)')
    return rows

def draw(rows):
    from build import plt, mpl, ink, sea, amber, blue, sub, grid
    import numpy as np
    from matplotlib.patches import Patch
    colors=['#eff2f4','#f5c6ad',sea,blue]
    fig,axes=plt.subplots(2,4,figsize=(12.8,7.8))
    fig.subplots_adjust(left=.074,right=.969,bottom=.14,top=.75,hspace=.46,wspace=.29)
    fig.text(.07,.94,'FINSTER   /   RESIDUAL DOMAIN     •     03   /   EXACT GRID',color=sea,fontsize=9,weight='bold')
    fig.text(.07,.875,'Which boxes actually contain a shape?',fontsize=22,weight='bold')
    fig.text(.07,.832,'The previous filter kept 800 boxes. Exactly 734 intersect the closed domain, including two that touch at a single shared point.',color=sub,fontsize=11)
    for j,ax in enumerate(axes.flat):
        m=np.zeros((17,16),dtype=int)
        for i,h,k,old,*_,D,status in rows:
            if h!=j: continue
            m[k,i] = (3 if D==0 else 2) if status=='valid' else old
        ax.imshow(m,origin='lower',extent=(0,1,-7/16,10/16),aspect='auto',
                  interpolation='nearest',cmap=mpl.colors.ListedColormap(colors),vmin=0,vmax=3)
        ax.set_xticks([0,.5,1])
        ax.set_yticks([-.25,0,.25,.5])
        for x in np.arange(17)/16:ax.axvline(x,color='white',lw=.45)
        for y in np.arange(-7,11)/16:ax.axhline(y,color='white',lw=.45)
        ax.set_title(f'm ∈ [{j}/32, {j+1}/32]   ·   {np.sum(m>=2)}',fontsize=10.5,pad=7)
        ax.tick_params(length=2,labelsize=9)
        if j%4==0: ax.set_ylabel('offset  d',fontsize=10)
        if j>=4:ax.set_xlabel('radius coordinate  w',fontsize=10)
    fig.legend(handles=[Patch(color=c,label=l) for c,l in zip(colors,
       ['Already excluded','New exact exclusion','Contains interior','Single point'])],loc='lower center',ncol=4,
       bbox_to_anchor=(.5,.018),fontsize=10)
    fig.savefig('boxes.png',dpi=135)
    plt.close(fig)

if __name__=='__main__':
    assert __debug__,"Run without -O"
    draw(grid())
