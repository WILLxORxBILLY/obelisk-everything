"""What decides a8(g) mod 3 for a passing class?  Features: the kind of each block (sorted within equal blocks) and |free set|."""
import struct, sys, collections
from classify3 import Pattern
for name in sys.argv[1:]:
    blocks=name.split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks); P=Pattern(blocks,nf)
    with open(name+'.bin','rb') as f:
        dim,g1=struct.unpack('<ii',f.read(8)); n=1<<dim; adm=f.read(n); a8=struct.unpack('<%di'%n,f.read(4*n))
    tab=collections.defaultdict(collections.Counter)
    for g in range(n):
        if not adm[g]: continue
        ps,s=P.parts(g); feat=tuple(sorted((b,k) for b,k in ps))+(bin(s).count('1'),)
        tab[feat][a8[g]%3]+=1
    mixed=sum(1 for c in tab.values() if len(c)>1)
    print('%s: feature classes %d; with a8 mod 3 not constant: %d'%(name,len(tab),mixed))
    for k,c in list(tab.items())[:0]: print(k,dict(c))
