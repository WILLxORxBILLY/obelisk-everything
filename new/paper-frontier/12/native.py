"""Execute common encounter, two pools, graph unit echo and inverse."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from source import B,D,A,dot,actors,frames
r=8 if sys.argv[1:]==['8'] else 6
from source import apply
P=['p'+str(i)for i in range(len(B[r]))]
print('model '+('Joint' if r==6 else 'Twin')+' {\n port ['+','.join(P)+']')
print(' compare =',[[dot(1<<i,b) for b in B[r]]for i in range(len(B[r]))])
print('}\nzero = other(p0,p0)')
def add(L):
    if not L:return 'zero'
    if len(L)==1:return L[0]
    k=len(L)//2
    return 'other('+add(L[:k])+','+add(L[k:])+')'
def c(u):return add([p for i,p in enumerate(P) if u>>i&1])
worlds=[(f,x,z)for f in frames(r)for x in (0,1,51)for z in (0,2)] if r==6 else [(f,x,0)for f in frames(r)for x in A[:3]]
assert all(any(u%2**r==x for u in A)for f,x,z in worlds)
def word(x,V):
    for a in V:x='turn('+c(a)+','+x+')'
    return x
print('unit = '+c(2**r-1)+'\nyy = '+word('unit',actors[r]))
print('before = '+c(7)+'\nafter = turn(p5,before)')
def cases(k,L):print('case '+k+' = ['+','.join(L)+']')
for j,V in enumerate(frames(r)):
    for i,v in enumerate(V):
        print(f'd{j}x{i} = other(before,turn({c(v)},before))')
        print(f'k{j}x{i} = other(after,turn(d{j}x{i},after))')
for n,h in [('pool','d'),('second','k')]:
    cases(n,[add([f'{h}{int(f[0]!=1)}x{i}' for i in range(r)])for f,x,z in worlds])
for j in range(2):
    for n,h in [('s','d'),('t','k')]:print(n+str(j)+' = '+add([f'{h}{j}x{i}' for i in range(r)]))
cases('receipt',[f'other(turn(s{j},t{j}),t{j})' for f,x,z in worlds for j in [int(f[0]!=1)]])
print('read flag = compare(before,receipt)')
for j,(V,x,z) in enumerate(worlds):
    dirty=c(x^(z<<r))
    print(f'xx{j} = '+word(dirty,actors[r]))
    for i,v in enumerate(V):
        print(f'm{j}x{i} = turn(xx{j},turn({c(v)},yy))')
        print(f'r{j}x{i} = other(m{j}x{i},turn({c(v)},m{j}x{i}))')
    print(f'ans{j} = other(turn({c(x)},unit),'+add([f'r{j}x{i}'for i in range(r)])+')')
    print(f'back{j} = other({dirty},'+word(f'xx{j}',actors[r][::-1])+')')
for k in ['ans','back']:cases(k,[k+str(i)for i in range(len(worlds))])
cases('tap',[c(x)for f,x,z in worlds])
for i in range(len(B[r])):print(f'read b{i} = compare(p{i},back)')
def both(L):
    if len(L)==1:return L[0]
    k=len(L)//2
    return 'change('+both(L[:k])+','+both(L[k:])+')'
print('read alive =',[1]*len(worlds))
print('read undo = '+both(['other(alive,b'+str(i)+')' for i in range(len(B[r]))]))
for n,x in [('historic',51),('old',1)]:
    print(f'read {n} = compare('+c(apply(D[r],x))+',ans)')
    print(f'read {n}goal = compare('+c(apply(D[r],x))+',tap)')
print('read expected =',[int(f[0]==1)for f,x,z in worlds])
print('prove force(alive,1,other(flag,expected),0)')
print('prove force(alive,1,other(historic,historicgoal),0)')
print('prove force(alive,1,undo,1)')
print('refute derive([historic,old],expected)')
print(('refute' if r==6 else 'prove')+' force(alive,1,other(old,oldgoal),0)')
