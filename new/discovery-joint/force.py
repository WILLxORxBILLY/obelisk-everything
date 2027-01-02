"""Turn both local limitations into native force obligations on surviving signed twins."""
from menu import *
from discover import native
# A distinct zero-history witness for each word, with opposite final sign labels.
head=[];pairs=[]
for w in product(E,repeat=3):
    s=blind(w);i=next(items(s))
    r=G[L[i]];x=min(L[i])
    u=r[0];v=next(j for j in r if A[x][j]!=A[x][u])
    f=start;seen=list(f)
    for a in w:
        f=tuple(T(a,b) for b in f)
        seen.extend(f)
    assert all(A[b][j]==1 for j in (u,v) for b in seen)
    for j in (u,v):
        head.append((len(pairs),int(A[x][j]==2),[A[b][j] for b in seen]))
    pairs.append([w,u,v,x])
save('prefixes.json',pairs)
txt='model Blind { case '+str(len(head))+' }\n'
txt+='read wordid = '+str([i for i,b,r in head])+'\n'
txt+='read demand = '+str([b for i,b,r in head])+'\n'
for j in range(40):txt+=f'read x{j} = '+str([r[j] for i,b,r in head])+'\n'
obs='[wordid,'+','.join('x'+str(j) for j in range(40))+']'
txt+=f'refute covers({obs},demand)\n'
for i in range(len(pairs)):txt+=f'prove force(wordid,{i},demand,"free")\n'
print('prefix tests',len(native('Blind',txt)['judgments']),flush=True)
# For each two-frame incidence compare actual sign bits of different bank members.
# Absent coordinates are identical by common support and can be dropped.
cert=[];bits=[]
for a in charged:
    f=set(start+reached(start,a))
    for i,g in enumerate(L):
        obs=sorted(g&f)
        assert len(obs)<=3
        r=G[g];u=r[0]
        v=next(j for j in r[1:] if all(A[x][j]==A[x][u] for x in obs))
        y=min(x for x in g if A[x][u]!=A[x][v])
        cert.append([u,v,y])
        bits.append([[(int(A[x][j]==2) if x else 0) for x in (obs+[0]*3)[:3]+[y]] for j in (u,v)])
save('twins.json',cert)
txt='model Remaining { case '+str(len(bits))+' }\nread zero = '+str([0]*len(bits))+'\n'
for i in range(4):
    for j in range(2):txt+=f'read x{i}y{j} = '+str([r[j][i] for r in bits])+'\n'
    txt+=f'prove force(zero,0,other(x{i}y0,x{i}y1),{int(i==3)})\n'
print('pairs',len(bits),'tests',len(native('Remaining',txt)['judgments']))
