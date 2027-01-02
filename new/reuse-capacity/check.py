from pathlib import Path
import subprocess,os,tempfile,json
from capacity import game
from itertools import product
from collections import Counter

live = [(a,b,c,d) for a,b,c,d in product(range(2),repeat=4) if a*b+c*d==0]
counts = Counter(a^c for a,b,c,d in live)
assert counts=={0:5,1:4}
print('first split',sorted(counts.items()))
for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    out=[header.replace('Square','Capacity')]
    for i,var in enumerate(['va','vb','vc','vd']):
        out.append(f'read {var} = {[(k>>i)&1 for k in range(16)]}')
    out.append(f'read one = {[1]*16}')
    out.append('''read different = other(va,vc)
read first = other(one,change(va,vb))
read second = other(one,change(vc,vd))
read good = change(first,second)
read selected = change(good,different)
read chosen = other(vd,change(va,other(vb,vd)))
prove force(selected,1,chosen,0)''')
    src='\n'.join(out)+'\n'
    p=Path(name+'.obl')
    p.write_text(src)
    def run(p):return subprocess.run([os.environ['B'],'run',p],text=True,capture_output=True)
    r=run(p)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        q=Path(tmp)/'bad.obl'
        for bad in ('force(good','force(different'):
            q.write_text(src.replace('force(selected',bad))
            r=run(q)
            assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'16 inputs, two rejected mutations')

import matplotlib.pyplot as plt
fig,axes=plt.subplots(1,2,figsize=(10,4.2),layout='constrained',width_ratios=[1.55,1])
A,S=game()
for n,t,color in [(2,3,'#a44a18'),(3,7,'#00695c')]:
    vals=[A(n,b) for b in range(26)]
    axes[0].step(range(26),vals,where='post',color=color,lw=2.4,label='n = '+str(n))
    w=vals.index(t)
    axes[0].plot(w,t,'o',color=color)
    axes[0].text(w-0.6,t+0.15,f'first {t} at {w}',color=color,ha='right')
axes[0].set(xlabel='Remaining budget',ylabel='Live labels allowed',title='Ordinary capacity after a first purchase',xlim=(0,25),ylim=(1.8,7.5))
axes[0].legend(loc='upper left')
cs=range(6,11)
cost=[next(i for i in range(35) if game(c)[0](0,i)) for c in cs]
assert cost==[32,33,34,34,34]
axes[1].plot(cs,cost,'o-',color='#35466a',lw=2)
axes[1].set(xticks=list(cs),yticks=[32,33,34],ylim=(31.7,34.4),xlabel='Secondary price',ylabel='Minimum budget',title='Sensitivity of the abstract game')
for ax in axes:
    ax.spines[['right','top']].set_visible(False)
    ax.grid(axis='y',alpha=.2)
fig.savefig('capacity.png',dpi=160)
