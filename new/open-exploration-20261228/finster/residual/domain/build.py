"""Rebuild the exact rational atlas records and analytic illustrations."""
import csv
import itertools
import math
import sys
from fractions import Fraction as Q

import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

assert __debug__, "Run without -O"
def table(path, columns, rows):
    with open(path, 'w', newline='') as f:
        w = csv.writer(f, lineterminator='\n')
        w.writerow(columns.split())
        w.writerows(rows)
    print(f"{path}  {len(rows)} exact records")

def membership(w,d,xi):
    u = (1-w*w)/2-d*d
    v = xi-w*d
    m1, m = (u+v)/2, (u-v)/2
    assert w>=0 and 3*d*d<=1 and m1>=m>=0 and xi>=0 and xi*xi >= d*d*(1-2*d*d)
    n = (w+Q(1,100))**2>=Q(1,2) and (w-Q(1,100))**2<=Q(1,2) and xi<=Q(1,100)
    b = max(xi,abs(d)) <= (1-w*w)/2**18+Q(1,2**56)
    return ("Both" if b else "N only") if n else ("B only" if b else "Neither")

def generate():
    print("Python",sys.version.split()[0],"Matplotlib",mpl.__version__,"NumPy",np.__version__)
    pts=[]
    cuts = [Q(0),Q(1,2),Q(7,10),Q(9,10),Q(1)]
    for i in range(-300,501):
        t = Q(i,1200)
        d = 2*t/(1+2*t*t)
        r = (1-2*t*t)/(1+2*t*t)
        assert r*r+2*d*d==1 and r>=0
        lo, hi = max(Q(0),2*d-r), min(r,2*d+r)
        if lo>hi:
            continue
        for w in sorted(set([lo,hi]+[w for w in cuts if lo<=w<=hi])):
            xi0,xi1 = abs(d)*r, (1-w*w)/2-d*d+w*d
            m = (xi1-xi0)/2
            assert 4*m == (r-abs(d))**2-(w-d)**2
            assert (w-2*d)**2+2*d*d<=1 and w*w+2*d*d<=1
            if w*(r-w)*(r+w-2*d)*(r-w+2*d)==0 and w>0:
                assert m==0
            pts.append((t,d,r,lo,hi,w,xi0,xi1,m,membership(w,d,xi0),membership(w,d,xi1)))
    table("shapes.csv","t d sqrt1m2d2 w_min w_max w xi_min xi_max m_max at_xi_min at_xi_max",pts)
    grid=[]
    points = [(Q(7,10),Q(0)),(Q(7,10),Q(1,200)),(Q(1),Q(0)),(Q(1,2),Q(1,50))]
    for (w,i),(v,j) in itertools.product(points,repeat=2):
        a,b=membership(w,Q(0),i),membership(v,Q(0),j)
        label = ("Both" if a==b=="Both" else "N" if {a,b}<={"Both","N only"}
            else "B" if {a,b}<={"Both","B only"} else "Residual")
        grid.append((w,i,v,j,a,b,label))
    assert len(set(x[4] for x in grid))==4 and sum(x[-1]=="Residual" for x in grid)==9
    table("pairs.csv","w xi w_prime xi_prime class class_prime delegation",grid)
    rows=[]
    for k in range(601):
        u = Q(k,600)
        U,V = Q(9,256)*(1+u),Q(9,256)*(1-u)
        assert 256*U*V == Q(3,4)**4*(1-u*u)
        rows.append((u,U,V,256*U*V,Q(5,4)))
    table("weights.csv","u U V s_min_fourth s_max",rows)
    roots=[]
    for k in range(601):
        x = Q(k,1800)
        defect = x*x*(6+8*x+3*x*x)
        mu,ratio = 1-defect,(1+x)/4
        assert 256*(3*ratio**4-ratio**3)+mu==0 and 6*x*x<=defect<=9*x*x
        roots.append((x,defect,mu,ratio))
    table("roots.csv","x defect mu r_over_s",roots)
    # Independent integer sign bracket on a grid, with explicit near-fold challenges.
    cases=[]
    for mu in [Q(k,64) for k in range(65)] + [1-Q(1,2**k) for k in (53,100,160,240)]:
        lo, hi, den = 0, 2**128, 3*2**128
        def sign(i):
            return mu.denominator*i*i*(6*den*den+8*den*i+3*i*i)-(mu.denominator-mu.numerator)*den**4
        while lo+1<hi:
            j=(lo+hi)//2
            if sign(j)<=0:
                lo=j
            else:
                hi=j
        assert sign(lo)<=0<=sign(hi)
        a,b = (1+Q(lo,den))/4, (1+Q(hi,den))/4
        assert 256*(3*a**4-a**3)+mu <=0<=256*(3*b**4-b**3)+mu
        assert b-a==Q(1,12*2**128)
        cases.append((mu,a,b))
    table("brackets.csv","mu r_over_s_lo r_over_s_hi",cases)
    return grid,rows,roots

ink,sub,grid,sea,mint,blue,ice,amber,cream = ('#142E40','#445e70','#dce5e8','#007C71','#d5f2ea','#3455a0','#e1eafb','#a13e12','#ffe7d3')
mpl.rcParams.update({'text.color':ink,'axes.labelcolor':ink,'axes.edgecolor':sub,'xtick.color':sub,'ytick.color':sub,'font.size':10,
                    'axes.spines.right':False,'axes.spines.top':False,'axes.titleweight':'bold','axes.titlelocation':'left',
                    'axes.titlepad':13,'axes.labelpad':6,'axes.linewidth':0.75,'legend.frameon':False,'savefig.facecolor':'white'})
def sheet(code,title,desc,foot):
    fig=plt.figure(figsize=(12.8,8.4))
    fig.text(.068,.942,'FINSTER   /   RESIDUAL DOMAIN     •     '+code,color=sea,fontsize=9,weight='bold')
    fig.text(.067,.885,title,fontsize=22,weight='bold')
    fig.text(.068,.845,desc,fontsize=11,color=sub)
    fig.text(.068,.032,foot,fontsize=9.4,color=sub)
    return fig
def panel(fig,x,y,w,h,title,xlabel,ylabel):
    ax=fig.add_axes([x,y,w,h])
    ax.grid(True,color=grid,lw=.65,zorder=-2)
    ax.set_axisbelow(True)
    ax.set(title=title,xlabel=xlabel,ylabel=ylabel)
    ax.tick_params(length=2)
    return ax

def one(gridrows):
    fig=sheet('01   /   SPECTRA','Which pairs still need a comparison?',
        'Two ellipses determine each shape. The two prior estimates delegate pairs only when both points meet the same test.',
        'Analytic curves and prior certificates. Residual means outside those two tests, before further verification. The matrix counts classes, not volume.')
    ax=panel(fig,.076,.498,.39,.267,'A    Exact projection','radius coordinate  w','split offset  d')
    w=np.linspace(0,1,1001)
    c=1/np.sqrt(3)
    lo=(2*w-np.sqrt(6-2*w*w))/6
    hi=np.minimum((2*w+np.sqrt(6-2*w*w))/6,np.sqrt((1-w*w)/2))
    ax.fill_between(w,lo,hi,color=mint)
    ax.plot(w,lo,color=sea,lw=2)
    ax.plot(w[w<=c],hi[w<=c],color=sea,lw=2)
    ax.plot(w[w>=c],hi[w>=c],color=blue,lw=2)
    ax.plot([0,0],[lo[0],hi[0]],color=ink,lw=1.4,ls=':')
    ax.scatter([c,1],[c,0],s=25,color=ink,zorder=4)
    ax.text(.08,.264,r'$(w-2d)^2+2d^2\leq 1$',color=sea)
    ax.text(.295,.097,r'$w^2+2d^2\leq 1$',color=blue)
    ax.annotate(r'$w=d=1/\sqrt{3}$',(.578,.576),(.64,.585),fontsize=9)
    ax.text(.045,-.25,r'$0\leq m\leq m_{\max}$')
    ax.set(xlim=(-.025,1.04),ylim=(-.46,.685))
    ax=panel(fig,.57,.498,.39,.267,'B    Vertical fibers','split offset  d','maximum  m')
    for wi,col in zip((0,.5,.7,.9),(ink,sea,blue,amber)):
        delta=math.sqrt(6-2*wi**2)
        d=np.linspace((2*wi-delta)/6,min((2*wi+delta)/6,math.sqrt((1-wi**2)/2)),601)
        m=((np.sqrt(1-2*d*d)-abs(d))**2-(wi-d)**2)/4
        ax.plot(d,m,lw=2,color=col,label=f'w = {wi}')
    ax.legend(loc='upper right',fontsize=9)
    ax.set(ylim=(0,.265))
    ax=panel(fig,.076,.121,.39,.235,'C    Prior tests at d = 0','radius coordinate  w','split  ξ   •   log scale')
    x=np.linspace(0,1,2001)
    g=(1-x*x)*2**-18+2**-56
    ax.set_yscale('log')
    ax.fill_between(x,1e-9,(1-x*x)/2,color='#eef1f5')
    ax.fill_between(x,1e-9,np.minimum(g,(1-x*x)/2),color=mint)
    ax.plot(x,g,color=sea,lw=1.7)
    mid=1/np.sqrt(2)
    ax.fill_between([mid-.01,mid+.01],1e-9,.01,color=ice,edgecolor=blue,lw=1.6)
    ax.text(.08,9e-4,'Outside both tests',color=sub)
    ax.text(.08,7e-8,'B   •   all radii',color=sea,weight='bold')
    ax.text(.74,.002,'N   •   near',color=blue,weight='bold')
    ax.set(xlim=(0,1),ylim=(1e-9,1))
    ax.set_yticks([1e-9,1e-6,1e-3,1])
    ax=fig.add_axes([.57,.121,.39,.235])
    ax.set_title('D    Pair delegation before the new audit')
    classes=['Both','N only','B only','Neither']
    for *_,a,b,q in gridrows:
        i,j=classes.index(a),classes.index(b)
        bg,fg={'Both':('#e6ebef',ink),'N':(ice,blue),'B':(mint,sea),'Residual':(cream,amber)}[q]
        ax.add_patch(plt.Rectangle((j-.48,i-.47),.96,.94,color=bg,lw=0))
        ax.text(j,i,q,ha='center',va='center',color=fg,weight='bold',fontsize=9)
    ax.set(xlim=(-.5,3.5),ylim=(3.5,-.5))
    ax.set_xticks(range(4),classes)
    ax.set_yticks(range(4),classes)
    ax.tick_params(length=0)
    for s in ax.spines.values(): s.set_visible(False)
    fig.savefig('spectra.png',dpi=135)
    plt.close(fig)
def two(rows,roots):
    fig=sheet('02   /   BOUNDARIES','Two degeneracies, one exact root coordinate',
        'Hold w = w′ = ½ and d = d′ = ξ = 0. Increase the partner split to ξ′ = 3u/8. The right chart applies to every pair with s > 0.',
        'Curves follow from identities. Shading marks a necessary scalar enclosure. Neither the spectral weight nor the quartic root is a sampled action value.')
    ax=panel(fig,.076,.286,.375,.463,'A    Admissible weight bounds','fraction of partner split  u','spectral weight  s')
    u,U,V,low,high=np.array(rows,float).T
    low=low**.25
    ax.fill_between(u,low,high,color=mint)
    ax.plot(u,high,color=sea,lw=2)
    # Resolve the vertical tangent analytically at u = 1.
    v=np.linspace(0,1,1001)
    ax.plot(np.sqrt(1-v**4),.75*v,color=blue,lw=2)
    ax.scatter([1,0,1],[0,.75,1.25],color=ink,s=30,zorder=5)
    ax.text(.04,1.125,r'$s_{\max}=5/4$',color=sea)
    ax.text(.04,.835,r'$s_{\min}=3(1-u^2)^{1/4}/4$',color=blue)
    ax.text(.04,.43,'Below AM–GM',color=sub)
    ax.text(.04,.33,r'$s^4<256UV$',color=sub)
    ax.annotate('V = 0',xy=(1,.035),xytext=(.65,.15),arrowprops={'arrowstyle':'->','color':ink})
    ax.set(ylim=(-.04,1.37),xlim=(-.03,1.04))
    ax=panel(fig,.56,.286,.39,.463,'B    Largest real root of the doubled family',r'defect  $1-256UV/s^4$',r'root ratio  $r/s$')
    x,t,mu,y=np.array(roots,float).T
    low,high=(1+np.sqrt(t/9))/4,(1+np.sqrt(t/6))/4
    ax.fill_between(t,low,high,color=ice)
    ax.plot(t,low,ls='--',color=blue,lw=1)
    ax.plot(t,high,ls='--',color=blue,lw=1)
    ax.plot(t,y,color=sea,lw=2.5)
    ax.scatter([0,1],[.25,1/3],s=30,zorder=4,color=ink)
    ax.text(.05,.341,r'$3r^4-sr^3+UV=0$',color=sea)
    ax.text(.05,.331,r'$6x^2\leq 1-256UV/s^4\leq 9x^2$',color=blue)
    ax.annotate('Double root at ¼',xy=(0,.25),xytext=(.18,.262),arrowprops={'arrowstyle':'->','color':ink})
    ax.annotate('Simple at ⅓',xy=(1,1/3),xytext=(.68,.293),arrowprops={'arrowstyle':'->','color':ink})
    ax.set(xlim=(-.035,1.04),ylim=(.245,.356))
    fig.text(.076,.146,'At the determinant boundary',size=12,weight='bold')
    fig.text(.076,.110,'For s > 0 and UV = 0 the other three roots vanish.',size=10.5,color=sub)
    fig.text(.076,.078,'When s = 0 the polynomial reduces to 3r⁴.',size=10.5,color=sub)
    fig.text(.56,.146,'At the repeated root',size=12,weight='bold')
    fig.text(.56,.110,'Set x = 4r/s − 1. The defect is x²(6 + 8x + 3x²).',size=10.5,color=sub)
    fig.text(.56,.078,'It rises strictly on [0, ⅓], even with zero initial slope.',size=10.5,color=sub)
    fig.savefig('boundaries.png',dpi=135)
    plt.close(fig)

if __name__=='__main__':
    gridrows,rows,roots=generate()
    one(gridrows)
    two(rows,roots)
