from fractions import Fraction
from itertools import combinations_with_replacement as tuples
from math import comb, lcm, log2, prod
from pathlib import Path
import os, json, subprocess, tempfile
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

def L(d):
    v=lcm(*range(1,d+2))
    for k in range(d+1):
        q=sum(Fraction((-1)**i*comb(d-k,i),k+i+1) for i in range(d-k+1))
        assert q==Fraction(1,(d+1)*comb(d,k)) and v%q.denominator==0
    return v

def census(n):
    den=[L(i) for i in range(n+1)]
    return max((2*prod(den[i] for i in v[:3]),v) for v in tuples(range(n+1),4) if sum(v)==n)

for n,expected in [(10,864),(11,1728),(12,7200)]:
    d,deg=census(n)
    assert d==expected
    print(n,deg,d,'conditional floor',Fraction(1,d*2**(3*n-1)))

# Two visits with identical report. The two histories 01 and 10
# carry opposite amplitudes. Compute their signed Walsh interference.
for name in ('E','U'):
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0].replace('Square'+name+'8','Interference')
    lines=[header,'read one = [1,1,1,1]','read x = [0,0,1,1]','read y = [0,1,0,1]',
           'read expected = [0,1,1,0]','read second = other(one,x)',
           'read live = other(one,other(y,second))','read error = other(live,expected)',
           'prove force(one,1,error,0)']
    f=Path(name+'.obl')
    f.write_text('\n'.join(lines)+'\n')
    def run(p):
        return subprocess.run([os.environ['B'],'run',p],capture_output=True,text=True)
    result=run(f)
    assert not result.returncode and json.loads(result.stdout)['payload']['result']['all_satisfied'],result.stderr
    with tempfile.TemporaryDirectory() as tmp:
        g=Path(tmp)/'bad.obl'
        g.write_text(f.read_text().replace('second = other(one,x)','second = x'))
        q=run(g)
        assert q.returncode and 'did not match' in (q.stderr+q.stdout).lower(),q.stdout
    print(name,'signed Walsh support and flipped coefficient control pass')

b=[0,1,-1,0]
w=[sum(x*(-1)**((h&t).bit_count()) for h,x in enumerate(b)) for t in range(4)]
assert w==[0,-2,2,0] and sum(x*x for x in w)==4*sum(x*x for x in b)
# For diagonal A, [A,B] has off-diagonal magnitudes
# |u-v| times |B01| and |B10|. Integrate (2-z-1/z)(1-(z+1/z)/2).
moment=Fraction(1,2)*sum(a*b for a,b in zip([-1,2,-1],[Fraction(-1,2),1,Fraction(-1,2)]))
assert moment==Fraction(3,2)
print('Walsh',w,'commutator Haar mean',moment)

fig,(ax,bx)=plt.subplots(1,2,figsize=(10,4),layout='constrained')
ns=list(range(1,13))
ax.plot(ns,[log2(census(n)[0]) for n in ns],marker='o',color='#056864',label='Haar denominator')
ax.plot(ns,[2*n+1 for n in ns],linestyle='--',color='#7e668b',label='Earlier circle estimate')
ax.set(xlabel='Contacts',ylabel='Bits lost in polynomial estimate',title='Pricing a nonzero word')
ax.legend(frameon=False)
for j,(n,d) in enumerate([(10,864),(11,1728)]):
    a=-6*n-2
    b=1-3*n-log2(d)
    bx.plot([a,b],[j,j],lw=4,color='#a7c8c8')
    for x,c in [(a,'#7e668b'),(b,'#056864')]:
        bx.scatter([x],[j],s=80,c=c)
        bx.text(x,j+.11,f'{x:.2f}',ha='center',color=c)
bx.set(yticks=[0,1],yticklabels=['10 calls','11 calls'],ylim=(-.4,1.5),xlim=(-72,-35),xlabel='log₂ of the error floor',title='Earlier worst case to Haar average')
for ax0 in (ax,bx):
    ax0.spines[['top','right']].set_visible(False)
    ax0.grid(alpha=.15)
fig.savefig('bounds.png',dpi=165)
