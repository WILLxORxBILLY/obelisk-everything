from pathlib import Path
import os,json,tempfile,subprocess,sys
from fractions import Fraction as F
import numpy as np
import matplotlib.pyplot as plt
sys.path.insert(0,'../reuse-capacity')
from capacity import game
for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    out=[header.replace('Square','Singleton')]
    for i,v in enumerate(['va','vb','vc','vd']):
        out.append(f'read {v} = {[(k>>i)&1 for k in range(16)]}')
    out.append('read one = '+str([1]*16))
    # Boolean deterministic losses on four rays. A pair of misses is necessary.
    out.append('''read someab = other(one,change(other(one,va),other(one,vb)))
read somecd = other(one,change(other(one,vc),other(one,vd)))
read cross = change(someab,somecd)
read inside = other(change(va,vb),change(vc,vd))
read enough = other(one,change(other(one,cross),other(one,inside)))
read hit = other(one,change(other(one,someab),other(one,vc)))
prove force(enough,1,hit,1)''')
    src='\n'.join(out)+'\n'
    p=Path(name+'.obl')
    p.write_text(src)
    def run(p):return subprocess.run([os.environ['B'],'run',p],text=True,capture_output=True)
    r=run(p)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        q=Path(tmp)/'bad.obl'
        q.write_text(src.replace('1,hit,1','1,someab,1'))
        r=run(q)
        assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'four rays, all deterministic loss patterns, two protected rays rejected')

# Exact character orthogonality and derivative coefficient check by path enumeration.
# A signed rotation has zero-derivative diagonal entries and +/-1 sine derivatives.
for n in range(1,13):
    slots=[(n-j+1)%n for j in range(1,n+1)]
    assert sorted(slots)==list(range(n))
    for h in range(1<<n):
        v=[1]+[0]*(n-1)
        w=[0]*n
        for j in range(n):
            w=[a+(-1)**(h>>j&1)*b for a,b in zip(w,v)]
            w=w[-1:]+w[:-1]
        assert all(w[x]==(-1)**(h>>j&1) for j,x in enumerate(slots))
print('exact signed derivatives for 8190 fine strings')
# Numerical audit of the physical rotation sample formula.
for n in range(1,65):
    i=np.arange(2*n)
    theta=(2*i+1)*np.pi/(2*n)
    weights=(-1.)**i/(4*n*np.sin(theta/2)**2)
    k=np.arange(-n,n+1)
    assert np.max(abs(np.exp(1j*np.outer(k,theta))@weights-1j*k))<1e-10
    assert abs(sum(abs(weights))-n)<1e-10
print('trigonometric test up to 64, tolerance 1e-10')

A,S=game()
sweep=[next(b for b in range(35) if A(n,b)==2**n) for n in range(10)]
assert sweep==[34,30,30,28,28,27,27,26,26,26]
u={k:F(0) for k in range(-14,0)}
for b in range(16):
    v=max(F(1,2),4*u[b-14]/3,8*u[b-10]/7,u[b-1],min(1,4*u[b-8]/3))
    u[b]=max(v,(v+min(1,4*u[b-6]/3))/2)
assert (u[11],u[15])==(F(2,3),F(31,36))
assert A(10,16)>=7*128
print('nonlinear padding',sweep,'density caps',u[11],u[15],'after T',A(10,16),'need',7*128)
fig,axes=plt.subplots(1,2,figsize=(10,4),layout='constrained')
x=np.arange(1,41)
axes[0].semilogy(x,1/(x*x+1),color='#165d7d',lw=2)
for k in [12,34]:
    axes[0].plot(k,1/(k*k+1),'o',color='#9f4026')
    axes[0].annotate(f'1/{k*k+1}',(k,1/(k*k+1)),xytext=(0,9),textcoords='offset points',ha='center')
axes[0].set(title='When every identity path stays narrow',xlabel='Raw contact cap N',ylabel='Lower bound on worst infidelity')
axes[1].step(range(10),sweep,where='post',lw=2,color='#16786b')
axes[1].scatter(range(10),sweep,color='#16786b')
axes[1].set(xticks=range(10),title='Abstract game with nonlinear permutations',xlabel='Extra bits at start',ylabel='Exact minimum budget')
for ax in axes:
    ax.spines[['right','top']].set_visible(False)
    ax.grid(axis='y',alpha=.2)
fig.savefig('tests.png',dpi=160)
