"""Report 187. Compile one common frame and the independent projective truth table."""
from pathlib import Path
import os,sys,runpy,json,tempfile,subprocess
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
print('All 32 dictionary tokens match original order')
def run(name,src):
 p=Path(name+'.obl')
 if '--write' in sys.argv:p.write_text(src)
 assert p.read_text()==src
 with tempfile.TemporaryDirectory() as temp:return runpy.run_path('../../frames/native.py')['check'](p,Path(temp))
def row(a):return '['+','.join(map(str,a))+']'
def fold(L):
 a,*rest=L
 for b in rest:a='other('+a+','+b+')'
 return a
I=range(4)
P=list(combinations(I,2))
off=lambda i:[j for j in I if j!=i]
C=['0111','-01-','--01','-1-0']
src=Path('../../coherence27/balanced/Six.obl').read_text().split('read pty0 =')[0]
for i in I:
 for j in off(i):
    code=f'b0{j+1}' if C[i][j]=='1' else f'b{j+1}0'
    src+=f'read s{i}{j} = change(live,{code})\n'
for n,(i,j) in enumerate(P):
 src+=f'read p{n}a = '+fold([f's{k}{h}' for k in (i,j) for h in I if h not in (i,j)])+'\n'
 src+=f'prove force(live,1,p{n}a,1)\n'
bits=[]
for i in I:
 j,k,l=off(i)
 for h in [k,l]:
    bits.append(f'u{i}{h}')
    src+=f'read u{i}{h} = other(s{i}{j},s{i}{h})\n'
for j in [2,3,4]:src+=f'read a{j} = change(live,other(b01,b0{j}))\n'
src+='read allbits = '+row(['live']+bits)+'\nread key = [live,a2,a3,a4]\nprove covers(key,allbits)\nprove covers(allbits,key)\n'
for i in [2,3,4]:
 src+=f'read miss{i} = '+row(['live']+[f'a{j}' for j in [2,3,4] if i!=j])+f'\nrefute covers(miss{i},allbits)\n'
src+='read firstStar = [live,b01,b02,b03,b04,b05]\nrefute covers(key,firstStar)\n'
v=run('Common',src)
L=[i for i,x in enumerate(v['live']) if x]
assert len(L)==64
def vec(i,k):
 return tuple(0 if h==i else (-1)**v[f's{i}{h}'][k] for h in I)
def canon(x):
 return x if next(i for i in x if i)>0 else tuple(-i for i in x)
dot=lambda x,y:sum(i*j for i,j in zip(x,y))
S=Counter(tuple(canon(vec(i,k))for i in I) for k in L)
assert len(S)==8 and set(S.values())=={8}
assert all(not dot(u,w) for a in S for u,w in combinations(a,2))
print('Eight common frames at eight live grades each')
# Generate every independent input from the same native rows, stripping row signs.
R=[Counter(canon(vec(i,k))for k in L) for i in I]
assert all(len(z)==4 and set(z.values())=={16}for z in R)
T=list(product(*R))
def panel(L):return sum(1<<n for n,(i,j)in enumerate(P) if dot(L[i],L[j]))
def key(x):return row([int(i)for i in x])
assert len(T)==256 and set(S)=={s for s in T if not panel(s)}
hist=Counter(panel(u)for u in T)
assert hist=={i:8 for i in range(64) if i.bit_count()%2==0}
src='model Independent { case '+row(f'f{i}'for i in range(len(T)))+' }\n'
for i in I:
 for j in off(i):
    src+=f'read w{i}{j} = '+key(u[i][j]==-1 for u in T)+'\n'
for n,(i,j) in enumerate(P):
 src+=f'read r{n} = '+fold([f'w{k}{h}'for k in (i,j)for h in I if h not in (i,j)])+'\n'
src+='read target = '+key(not panel(u) for u in T)+'\n'
src+='read allchecks = '+row(f'r{i}'for i in range(6))+'\nrefute covers(target,allchecks)\n'
src+='read whole = '+row(f'w{i}{j}'for i in I for j in off(i))+'\nrefute covers(allchecks,whole)\n'
for d in [1,2]:
 for D in combinations(range(6),d):
    b='s'+''.join(map(str,D))
    src+=f'read {b} = '+row(f'r{i}'for i in range(6)if i not in D)+'\n'
    src+=('prove' if d==1 else 'refute')+f' covers({b},target)\n'
v=run('Independent',src)
for k,u in enumerate(T):
 assert panel(u)==sum((1-v[f'r{i}'][k])<<i for i in range(6))
def price(u):
 # Actual iid ten signed points, equal mass, common a=2. Include self and reversal.
 A=[tuple(s*x for x in q)+(0,)for q in u for s in (-1,1)]+[(0,0,0,0,1),(0,0,0,0,-1)]
 def cost(x,y):
    m=F(dot(x,y),dot(x,x)) if dot(x,y) else F(0)
    return F(7,50)+max(0,(1+2*m)**2-1)
 return sum(cost(x,y)for x in A for y in A)/100
for u in T:assert price(u)==F(47,50)+F(8,45)*panel(u).bit_count()
print('Independent price histogram',sorted(Counter(price(u)for u in T).items()))
print('All 32 even error syndromes eight times. Five sufficient, every four fail.')
