"""Audit the emitted native capture circuit by symbolic binary vectors."""
from capture import graph,proof,Q
from rank import mul
import re
body,outputs,_,_,_=graph()
# At each site all eight difference bits are independently arbitrary.
zero=(0,)*8
w={f'e{1<<j}':tuple(int(i==j) for i in range(8)) for j in range(8)}
for i in range(1,64):
    w['t'+str(i)]=zero
    w['g'+str(2*i-1)]=tuple(1<<(8*(i-1)+j) for j in range(8))
for line in body.splitlines():
    if 'turn(' in line:continue
    if line.startswith('case '):
        _,k,_,v=line.split()
        w[k]=w[v[1:-1]]
        continue
    if '= [1]' in line:break
    _,key,op,x,y=re.fullmatch(r'(read )?(\w+) = (\w+)\((\w+),(\w+)\)',line).groups()
    if op=='other':w[key]=tuple(a^b for a,b in zip(w[x],w[y],strict=True))
    else:
        assert op=='compare' and not any(w[x][4:])
        w[key]=(0,)
        for j in range(4):
            if w[x][j]:w[key]=(w[key][0]^w[y][4+j],)
def result(site,a):
    p=a<<(8*(site-1))
    return sum(((w[o][0]&p).bit_count()%2)<<j for j,o in enumerate(outputs))
for i in range(1,64):
    for j in range(8):assert result(i,1<<j)==proof(i,1<<j)
    for a in range(256):
        z=result(i,a)
        if Q(a):assert z&15 and z>>4==mul(i,z&15)
print('Symbolic native kernel on 504 basis columns and all 7,560 legal single differences passed.')
