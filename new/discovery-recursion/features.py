from guard import *
raw=struct.unpack('<8192Q',Path('../discovery-uniform/deploy/raw.bin').read_bytes())
A=[x for x in range(1024) if any(y!=(x<<48) for y in raw[x*8:x*8+8])]
counts=[sum(x%16==i for x in A) for i in range(16)]
nodes,T=threshold(A)
def feature(x):
 Z=[1]+[(x>>i)&1 for i in range(4)]
 for a,b in nodes: Z.append(parity(a&pack(Z)) & parity(b&pack(Z)))
 return x | 1<<10 | (pack(Z[5:])<<11) | sum(int(((x>>4)%(2**i))<(counts[x%16]%(2**i)))<<(15+i) for i in range(1,6))
for x in A:print(feature(x))
