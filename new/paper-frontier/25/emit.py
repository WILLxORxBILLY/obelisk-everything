from rotate import *
from functools import reduce
Y=json.loads(Path('../21/rotations.json').read_text())['guard']
def vec(a):return '['+','.join(map(str,a))+']'
def xor(a):return reduce(lambda a,b:f'other({a},{b})',a)
def B(v):return sum(((g&v).bit_count()%2)<<i for i,g in enumerate(G))
def prof(y):
 v=next(v for v in range(2048) if B(v)==y)
 return xor([f'p{i}' for i in range(11) if v>>i&1])
print(Path('Trial.obl').read_text().split('read zero')[0].replace('model Trace','model Contact'))
print('case live = '+vec(map(prof,Y)))
print('read zero = '+vec([0]*len(Y)))
print('bond = produce(p0,p5)')
print('prove force(zero,0,other(compare(bond,live),other(compare(p0,live),compare(p5,live))),0)')
a=['zero']*11;n=c='zero'
for k,i in enumerate(w):
 j=[a[m] for m in range(11) if G[i]>>m&1]
 print('read h%d = '%k+xor([f'compare(p{i},live)']+j))
 h=f'h{k}'
 upper=xor(['zero']+[a[m] for m in range(i+1,11) if G[i]>>m&1])
 print(f'read n{k} = other({n},change({h},{upper}))')
 print(f'read c{k} = other({c},change({h},{a[i]}))')
 print(f'read a{k} = other({a[i]},{h})')
 a[i]=f'a{k}';n=f'n{k}';c=f'c{k}'
for x in a:print(f'prove force(zero,0,{x},0)')
print(f'read exact = other({n},{c})')
for x,V in zip([n,c,'exact'],zip(*(run(y,w) for y in Y))):
 print(f'prove force(zero,0,other({x},{vec(V)}),0)')
print(f'prove derive([{n},{c}],exact)')
print(f'refute derive([{n}],exact)')
print(f'refute derive([exact],{n})')
