"""For a pattern: table of passing classes and the number of weight-8 words per class, written for enum.c."""
import sys, struct
from classify3 import Pattern
blocks=sys.argv[1].split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks)
P=Pattern(blocks,nf); n=1<<P.dim
adm=bytearray(n); a8=[0]*n
for v in range(n):
    ws=P.single(v); a8[v]=ws.get(8,0)
    adm[v]=1 if (v==0 or (all(w%4==0 for w in ws) and min(ws)>=8)) else 0
with open(sys.argv[2],'wb') as f:
    f.write(struct.pack('<ii',P.dim,P.g1())); f.write(bytes(adm)); f.write(struct.pack('<%di'%n,*a8))
print('pattern %s: glue dimension %d, passing classes %d'%(sys.argv[1],P.dim,sum(adm)-1))
