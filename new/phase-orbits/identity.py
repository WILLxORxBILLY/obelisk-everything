from pathlib import Path
import json,os,subprocess,tempfile,itertools
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import sys

# Low-order index bits select the three generators in this order.
S=[0,20,520,540,1280,1300,1800,1820]
assert S==[20*a^520*b^1280*c for c,b,a in itertools.product(range(2),repeat=3)]
def history(x):
    return ''.join('ABCD'[2*((1948>>i)&1)+((x>>i)&1)] for i in range(11,-1,-1))
def char(j):return (-1)**j.bit_count()
for j,last in enumerate(('AA','BA')):
    for k,s in enumerate(S):
        l=('DDC','DCC','CDD','CCD')[(k>>1)]
        q=('DCC','CCD','DDC','CDD')[k&3]
        assert history(1552^2*j^s)=='A'+l+'CAA'+q+last
D={1024^528*i^2*j^s:(i,j,char(k)) for i,j in itertools.product(range(2),repeat=2) for k,s in enumerate(S)}
assert len(D)==32
for x in D:
    for e in (1408,96,540):
        assert char(x&e)==char(1024&e)
# Check the inverse Walsh support and signs by summing the 32 coefficients.
hits=0
for h in range(4096):
    row=np.zeros((2,2),int)
    for x,(i,j,a) in D.items():row[i,j]+=a*char(h&x)
    if all(char(h&t)==-1 for t in (20,520,1280)):
        hits+=1
        assert all(row[i,j]==8*char(h&(1024^528*i^2*j)) for i,j in itertools.product(range(2),repeat=2))
    else:assert not row.any()
assert hits==512

# Exact Gaussian integer pairs (real, imaginary). Each pair denotes a 2x2 matrix.
I=np.eye(2,dtype=np.int64)
Z=np.zeros_like(I)
R=np.array([[0,1],[-1,0]],dtype=np.int64)
C=(R+np.diag([1,0]),np.diag([0,1]))
F=(R-np.diag([1,0]),np.diag([0,-1]))
M=dict(A=(2*I,Z),B=(Z,Z),C=C,D=F)
def word(x):
    a,b=I,Z
    for letter in history(x):
        c,d=M[letter]
        a,b=a@c-b@d,a@d+b@c
    return np.stack([a,b])
K=[sum(char(k)*word(x^s) for k,s in enumerate(S)) for x in (1024,1026,1552,1554)]
assert all(not y.any() for y in K[1:])
assert K[0].tolist()==[[[-1024,-1024],[1024,0]],[[0,0],[0,1024]]]
assert (K[2]-2*word(1552)).any()
print('orbit size',len(S),'phase support',len(D),'history support',hits,'nonzero numerator',K[0].tolist())

lines=[Path('../oriented-contact/E8.obl').read_text().splitlines()[0].replace('SquareE8','Orbit')]
for name,v in [('one',[1]*8),('u',[k&1 for k in range(8)]),('v',[(k>>1)&1 for k in range(8)]),
               ('w',[k>>2 for k in range(8)]),('expected',[int(char(k)<0) for k in range(8)])]:
    lines.append(f'read {name} = {v}')
lines+=['read phase = other(other(u,v),w)','read wrong = other(phase,expected)','prove force(one,1,wrong,0)']
p=Path('Orbit.obl')
p.write_text('\n'.join(lines)+'\n')
def run(f):return subprocess.run([os.environ['B'],'run',f],capture_output=True,text=True)
a=run(p)
assert not a.returncode and json.loads(a.stdout)['payload']['result']['all_satisfied'],a.stderr
with tempfile.TemporaryDirectory() as tmp:
    q=Path(tmp)/'bad.obl'
    q.write_text(p.read_text().replace('other(other(u,v),w)','other(u,v)'))
    a=run(q)
    assert a.returncode and 'did not match' in (a.stderr+a.stdout).lower()
print('native orbit character and missing-bit control checked')

records=[line.split() for line in Path('tree.txt').read_text().splitlines()]
fig,(a,b)=plt.subplots(1,2,figsize=(11,5),layout='constrained',gridspec_kw={'width_ratios':[1.2,1]})
leaves=[]
def tree(n,r):
    m,*v=records.pop(0)
    if m=='end':
        y=-len(leaves)
        leaves.append(r)
        col='#146e63' if r==1948 else '#ad4c35'
        a.text(n+.25,y,str(r),color=col,va='center',weight='bold' if r==1948 else 'normal',size=9)
    else:
        children=[tree(n+1,2*r+t) for t in ([int(v[0])] if m=='force' else (0,1))]
        y=sum(children)/len(children)
        for j in children:a.plot([n,n+1],[y,j],color='#739096',lw=1)
        col={'force':'#739096','open':'#2c617e','raw':'#d89737'}[m]
    a.scatter(n,y,color=col,s=13 if m=='force' else 30,zorder=3)
    return y
tree(1,0)
assert not records and len(leaves)==15
a.set(yticks=[],xlim=(.6,13.8),xticks=[1,3,6,9,12],xlabel='Raw calls',title='Four phases per leaf · 14 exclusions')
a.spines[['top','right','left']].set_visible(False)
for i in range(8):
    for j,x in enumerate((1552,1554)):
        b.text(.33+j*.45,7-i,history(x^S[i]),family='monospace',ha='center',va='center',color='#146e63' if char(i)>0 else '#ad4c35')
    b.text(.01,7-i,'+' if char(i)>0 else '−',size=14,va='center')
b.set(title='Report 1948 · two vanishing sums',ylim=(-1,8),xlim=(-.02,1.02))
b.axis('off')
fig.savefig('orbits.png',dpi=175)
