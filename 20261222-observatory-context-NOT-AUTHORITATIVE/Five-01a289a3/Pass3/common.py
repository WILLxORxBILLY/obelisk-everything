from origins import q,b,p,masks
from native import run
from itertools import combinations
from math import ceil,log2
A=[1<<i for i in range(8)]
B=[p[x] for x in A]
def trans(x,z):return x^(z if b(x,z) else 0)
# a third seed obtained from A by one internal exchange
for z in range(256):
 if not q(z):continue
 C=[trans(x,z) for x in A]
 S=list(map(set,[A,B,C]))
 uniq=[sorted(S[i]-(S[i-1]|S[i-2])) for i in range(3)]
 if all(uniq):break
assert all(uniq)
tests=[u[0] for u in uniq]
table=[[int(x in s) for x in tests] for s in S]
assert table==[[int(i==j) for i in range(3)] for j in range(3)]
print('transvection',z,'third seed',C,'membership questions',tests,'answers',table)
K=789626880
print('origins',K,'bits',(K-1).bit_length(),'two windows',(K**2-1).bit_length(),'seven',(K**7-1).bit_length(),'log',log2(K))
# two incoming seeds and one additional isometric copy. suffix words of length two
words=[(i,j) for i in range(3) for j in range(3)]
actions=[[words.index((j,a)) for i,j in words] for a in range(3)]
r=run('windows',[('finite',dict(records=[table[i] for i,j in words],actions=actions,targets=list(range(9))))])[0]
assert r['memory']['states']==9
print('visible profiles 3 reusable',r['memory']['states'])
