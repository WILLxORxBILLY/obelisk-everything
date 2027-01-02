from collections import defaultdict
from itertools import product
def arcs(r,n):
    # chronological indices 0 through n-1
    p=[r>>(n-i-1)&1 for i in range(n)]
    bit=[1<<(n-1-i) for i in range(n)]
    v=[sum(bit[i] for i,h in enumerate(p) if x>>h&1) for x in range(4)]
    singles={z for z in v}
    for i in range(n):
        for a,b,c in product(v,v,range(2)):
            singles.add((a&-bit[i]*2)^(b&(bit[i]-1))^(c*bit[i]))
    groups=defaultdict(list)
    for i in range(n):
        for j in range(i+1,n):
            groups[p[i],p[j],j-i,sum(p[i:j])].append((i,j))
    rows=set()
    for pairs in groups.values():
        for a,b,c,d in product(v,v,range(2),range(2)):
            row=tuple(sorted(((a&(-bit[i]*2|(bit[j]-1)))^(b&((bit[i]-1) & (-bit[j]*2)))^(c*bit[i])^(d*bit[j])) for i,j in pairs))
            rows.add(row)
    return singles,rows
def close(r,n,B):
 S,T=arcs(r,n)
 R=B-S;start=len(R)
 while True:
    dead=set()
    for v in T:
        h=[t for t in v if t in R]
        if len(h)==1:dead.add(h[0])
    if not dead:break
    R-=dead
 return start,R

if __name__=='__main__':
 import numpy as np
 import matplotlib.pyplot as plt
 import os,subprocess,tempfile,json
 from math import prod,lcm
 from itertools import combinations_with_replacement
 from pathlib import Path
 def run(q):return subprocess.run([os.environ['B'],'run',q],capture_output=True,text=True)
 for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    out=[header.replace('Square','Timing')]
    for i in range(4):
        out.append(f'read x{i} = {[(x>>(3-i))&1 for x in range(16)]}')
    # The two possible length-two intervals. Hold the toggles at both endpoints.
    out.append('''read left = other(x0,x2)
read right = other(x1,x3)
read gap = other(left,right)''')
    out.append(f'read test = {[((x&10).bit_count()^(x&5).bit_count())&1 for x in range(16)]}')
    out.append('prove force(gap,1,test,1)')
    src='\n'.join(out)+'\n'
    path=Path(name+'.obl')
    path.write_text(src)
    r=run(path)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        bad=Path(tmp)/'bad.obl'
        bad.write_text(src.replace('force(gap','force(left'))
        r=run(bad)
        assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'phase separation and false isolation rejected on 16 histories')

 for n in [12,13]:
    d,g=max((2*prod(lcm(*range(1,i+2)) for i in v[:3]),v)
        for v in combinations_with_replacement(range(n+1),4) if sum(v)==n)
    print('Haar',n,g,d,d*2**(3*n-4))
    assert d==7200*(n-11)

 assert [row for row in arcs(0,4)[1] if 10 in row]==[(5,10)]
 assert [row for row in arcs(3,4)[1] if 10 in row]==[(10,)]
 assert close(0,4,set(range(16)))[1]=={5,10}
 assert not close(3,4,set(range(16)))[1]
 # Finite mixed derivative check. Evaluate Riesz rules at all pairs of nodes.
 def rot(phi,z):
    c,s=np.cos(phi),np.sin(phi)
    return np.array([[c,-s*z.conjugate()],[s*z,c]])
 def sample(r,h,a,b,c,d,z,l,g):
    n=len(r)
    nodes=(2*np.arange(2*n)+1)*np.pi/(2*n)
    weights=(-1.)**np.arange(2*n)/(4*n*np.sin(nodes/2)**2)
    out=0j
    for th,x in zip(nodes,weights):
        for ph,y in zip(nodes,weights):
            v=np.array([1,0],complex)
            for t,u in zip(r,h):
                D=np.diag([(-1)**(a[t]*u),z[t]*(-1)**(b[t]*u)])
                v=D@rot(ph,g[t]*(-1)**(d[t]*u))@rot(th,l[t]*(-1)**(c[t]*u))@v
            out+=x*y*v[0]
    return out
 def sign(r,h,k,v):return (-1)**(v[r[k]]*h[k])
 def direct(r,h,a,b,c,d,z,l,g):
    n=len(r);out=0j
    for i,j in product(range(n),repeat=2):
        low,high=sorted((i,j))
        q=prod(sign(r,h,k,b)*z[r[k]] if low<=k<high else sign(r,h,k,a) for k in range(n))
        x=l[r[i]]*sign(r,h,i,c)
        y=g[r[j]]*sign(r,h,j,d)
        out-=q*(x*y.conjugate() if i<=j else x.conjugate()*y)
    return out
 count=0
 for n in range(2,7):
    for j in range(6):
        r=[(i*i+i+j*i+j//2)%2 for i in range(n)]
        h=[((i+2)*7+j//3+i//3)%2 for i in range(n)]
        args=(r,h,(0,1),(1,0),(j%2,1),(0,j//3),
              np.exp(2j*np.pi*np.array([1,j+2])/n),
              np.exp(2j*np.pi*np.array([1,2])/3),np.exp(2j*np.pi*np.array([j+1,1])/3))
        assert abs(sample(*args)-direct(*args))<1e-10
        count+=1
 print('mixed derivative numerical regression',count,'tests at tolerance 1e-10')
 vals=[]
 for n in range(2,12):
    h=[close(r,n,set(range(1<<n))) for r in range(1<<(n-1))]
    x=[u/(1<<n) for u,w in h]
    y=[len(w)/(1<<n) for u,w in h]
    vals.append([n,min(x),np.mean(x),max(x),min(y),np.mean(y),max(y)])
    print('length, reports, residual min and max, empty residuals',n,len(h),
      min(len(w) for _,w in h),max(len(w) for _,w in h),sum(not w for _,w in h))
 assert sum(len(close(r,6,set(range(64)))[1])==0 for r in range(32))==16
 fig,(ax,bx)=plt.subplots(1,2,figsize=(10,4.1),layout='constrained',width_ratios=[1,1.35])
 for y,r in [(2,0),(1,3)]:
    for i in range(4):
        ax.scatter(i,y,c='#e7edf6',s=560,zorder=2)
        ax.text(i,y,str(r>>(3-i)&1),ha='center',va='center',zorder=3)
    for i in range(2):
        t=np.linspace(i,i+2,101)
        ax.plot(t,y+(.4 if i==0 else -.4)*np.sin((t-i)*np.pi/2),lw=2.5,
           color='#14645f' if not r or i==0 else '#a84f22')
 ax.text(1.5,2.53,'Same signature',ha='center')
 ax.text(1.5,.43,'Distinct signatures',ha='center')
 ax.axis('off');ax.set(xlim=(-.55,3.55),ylim=(.12,2.95),title='Two possible contact pairs')
 n,*cols=np.array(vals).T
 for i,label,color in [(0,'One change','#a84f22'),(3,'With interval sums','#14645f')]:
    bx.plot(n,cols[i+1],label=label,color=color,lw=2)
    bx.fill_between(n,cols[i],cols[i+2],color=color,alpha=.13)
 bx.set(xticks=n,ylim=(-.03,1.02),xlabel='Raw calls',ylabel='Unresolved fraction',title='Full phase cube by report')
 bx.legend(loc='upper left');bx.grid(axis='y',alpha=.2)
 bx.spines[['right','top']].set_visible(False)
 fig.savefig('interval.png',dpi=160)
