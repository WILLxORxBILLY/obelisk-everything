# writes native/Size.obl: the 92 things at most three deep from one x and one y, each with what it is to x and to y, its depth, and if its size is even
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
def depth(a): return 0 if isinstance(a,str) else 1+max(map(depth,a))
def size(a): return 1 if isinstance(a,str) else sum(map(size,a))
T=['x','y']
for _ in range(3): T=T+[(a,b) for a in T for b in T if kind(a)!=kind(b) and (a,b) not in T]
B=lambda a,b:int(a!=b and a*b!=0)
L=['# The 92 things at most three deep that can be made from one x and one y, one world for each.','model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}','# what it is to x, and to y']
R=lambda n,f:L.append(f'read {n} = '+str([f(a) for a in T]))
R('to_x',lambda a:B(kind(a),1)); R('to_y',lambda a:B(kind(a),2)); L.append('# is the number of start items in it even?'); R('size_even',lambda a:1-size(a)%2)
L.append('# its depth, in two bits'); R('deep_1',lambda a:depth(a)&1); R('deep_2',lambda a:depth(a)>>1); L.append('# does it mean x + y?'); R('means_sum',lambda a:int(kind(a)==3))
L+=['# size tells if it means x + y','prove covers([size_even], means_sum)','prove force([size_even], 0, means_sum, 0)','prove force([size_even], 1, means_sum, 1)','# depth does not','refute covers([deep_1, deep_2], means_sum)','# nor does either tell the other','refute covers([deep_1, deep_2], size_even)','refute covers([size_even], deep_1)','# comparing with both start items tells it, and then also if the size is even','prove covers([to_x, to_y], means_sum)','prove covers([to_x, to_y], size_even)']
open('native/Size.obl','w').write('\n'.join(L)+'\n'); print(len(T),'things')
