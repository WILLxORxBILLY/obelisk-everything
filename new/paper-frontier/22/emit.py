from stock import *
c=fixed()
def arr(x):return '['+','.join(map(str,x))+']'
def name(x):return 'p'+str(x)
def comp(a,b):return 'compare('+a+','+b+')'
def turn(a,b):return 'turn('+name(a)+','+b+')'
def fold(v):
    a,*s=map(name,[1<<i for i in bits(v)])
    for x in s:a='other('+a+','+x+')'
    return a
H=[x|(((4>>i)&1)<<11)for i,x in enumerate(G)]+[4]
print('# Positive stock, an extra source at axisRead eleven, and no supplied r actor.')
print('model Carrier {\n port '+arr(name(1<<i)for i in range(12)))
print(' compare = '+arr(arr((g>>i)&1 for i in range(12))for g in H)+'\n}')
for a,b,z in c['dag']:print(name(z)+' = produce('+name(a)+','+name(b)+')')
print('central = '+fold(r))
print('mate = other(p2048,central)')
print('case sheet = [p2048,mate]')
print('read flat = [0,0]')
keys=[]
for i in range(11):
    key='a'+str(i);keys.append(key)
    print('read '+key+' = compare('+name(1<<i)+',sheet)')
print('read axisRead = compare(p2048,sheet)')
print('refute derive('+arr(keys)+',axisRead)')
print('prove force('+arr(keys)+',0,axisRead,"free")')
print('prove derive('+arr(keys+['axisRead'])+',axisRead)')
print('prove force(flat,0,compare(central,sheet),1)')
def move(t,V):
    for a in V:t=turn(a,t)
    return t
V=c['roots']
print('case moved = ['+move('p2048',V)+','+move('mate',V)+']')
print('prove force(flat,0,other(axisRead,compare(p2048,moved)),1)')
print('prove force(flat,0,other(axisRead,compare(p2048,sheet)),0)')
for i in range(11):
    print('prove force(flat,0,other('+keys[i]+',compare('+name(1<<i)+',moved)),0)')
print('case full = '+arr(name(1<<i)for i in range(12)))
print('case paid = '+arr(move(name(1<<i),V)for i in range(12)))
print('case target = '+arr(turn(r,name(1<<i)).replace(name(r),'central')for i in range(12)))
print('read zero = '+arr([0]*12))
for i in range(12):
    print('prove force(zero,0,other('+comp(name(1<<i),'paid')+','+comp(name(1<<i),'target')+'),0)')
for j,a in enumerate(V):
    y=next(i for i in range(12) if dot(H,a,1<<i))
    t=name(1<<y)
    print('refute force([0],0,[other('+comp(t,move(t,V))+','+comp(t,move(t,V[:j]+V[j+1:]))+')],0)')
