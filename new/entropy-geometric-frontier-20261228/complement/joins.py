"""Actual rim walks, exact cross products, no random sampling."""
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import json
assert __debug__
b=json.load(open("contacts.json"))["52"]
N=52
V=[(1,F(x),F(z))for x,z in b["points"]]
def K(A,B):
    d,x,z=A;e,u,v=B
    return 4*(z*u-x*v),4*(z*e-d*v),4*(d*u-x*e)
def gain(i,a,c):
    B=V[i]
    Z=K(K(V[(i-a)%N],B),K(B,V[(i+c)%N]))
    g=Z[0]
    assert Z==tuple(g*x for x in B)and g>0 and g*g<F(63,64)
    return g
J=range(N)
G=[[gain(i,a,c) for a in (1,2) for c in (1,2)]for i in J]
delta=[u-v-w+x for u,v,w,x in G]
levels=sorted(set(delta))
L=[levels.index(d) for d in delta]
print('Classes',Counter(L),[round(float(x),8)for x in levels])
print(L)
assert min(delta)>0
def weights(way):
    t=[0]*N
    if not way:return t
    for i in J:
        if L[i]:t[i]=way
    for i in J:
        if L[i]:t[(i+13)%N]=-way
    assert sum(t)==0 and all(t[(i+13)%N]==-t[i]for i in J)
    return t
def walk(t):
    adj={(i,a):[]for i in J for a in (1,2)}
    counts=Counter()
    for (i,a),w in adj.items():
        for c in (1,2):
            m=1+(1 if a==c else -1)*t[i]
            w+=[((i+c)%N,c)]*m
            counts[i,a,c]=m
    path=[];stack=[(0,1)]
    while stack:
        w=adj[stack[-1]]
        if w:stack.append(w.pop())
        else:path.append(stack.pop())
    path=path[::-1]
    print('Reached',len(path)-1)
    assert path[0]==path[-1] and len(path)==209
    rows=[];S=F(0)
    for (i,a),(j,c)in zip(path,path[1:]):
        assert (i+c)%N==j
        g=G[i][2*(a-1)+c-1]
        rows.append([i,a,c])
        S+=g
    assert Counter(map(tuple,rows))==counts and set(Counter((i,a)for i,a,c in rows).values())=={2}
    assert set(Counter((a,c)for i,a,c in rows).values())=={52}
    avg=S/208
    assert avg==(sum(map(sum,G))+sum(x*y for x,y in zip(t,delta)))/208
    print("Mean gain",float(avg))
    return dict(rows=rows,t=t,mean=str(avg))
runs=[walk(weights(j))for j in [-1,0,1]]
u=runs[-1]
base=runs[1]["mean"]
def move(h):
    rows=[[(i+h)%N,a,c]for i,a,c in u["rows"]]
    t=[u["t"][(i-h)%N]for i in J]
    avg=sum(G[i][2*(a-1)+c-1]for i,a,c in rows)/208
    assert avg==F(base)+sum(x*y for x,y in zip(t,delta))/208
    assert Counter(map(tuple,rows))==Counter((i,a,c)for i in J for a in (1,2)for c in (1,2)for _ in range(1+(1 if a==c else -1)*t[i]))
    return dict(rows=rows,t=t,mean=str(avg))
runs[0]=move(13)
A=[F(move(j)["mean"])for j in J]
assert A[0]==max(A)and A[13]==min(A)
assert A[:26]==A[26:]and A.count(A[0])==2
H=sorted(set(A));codes=[H.index(x)for x in A]
assert len({tuple(codes[j:]+codes[:j])for j in J})==26
assert len({tuple((G[(i+j)%N][2*(a-1)+c-1])for i,a,c in u['rows'])for j in J})==26
print("Distinct gains",len(H),codes[:26])
print("Distinct quadruples",len(set(map(tuple,G))))
print("Full cycle positions",u['rows'][0])
Path("joins.json").write_text(json.dumps(dict(gains=[[str(x)for x in r]for r in G],delta=list(map(str,delta)),classes=L,means=list(map(str,A)),codes=codes,runs=runs),separators=(',',':'))+'\n')
seq=[[G[(i+j)%N][2*(a-1)+c-1]for i,a,c in u["rows"]]for j in J]
def first(i):
    for length in range(1,209):
        if len({tuple((s+s)[i:i+length])for s in seq})==26:return length
cost=[first(i)for i in range(208)]
print('Gain trace lengths',min(cost),cost[0],max(cost))
d=json.load(open('joins.json'));d['lengths']=cost
Path("joins.json").write_text(json.dumps(d,separators=(',',':'))+'\n')
script=['model Align { case 52 }']
def word(key,x):
    script.append('read '+key+' = ['+','.join(map(str,x))+']')
def bits(key,a,N):
    for h in range(N):word(key+str(h),[(x>>h)&1 for x in a])
    return '['+','.join(key+str(h)for h in range(N))+']'
p=bits('p',[i%26 for i in J],5)
g=bits('g',codes,4)
word('same',[int(u['rows'][0][1]==u['rows'][0][2])for j in J])
word('peak',[int(a==max(A))for a in A])
word('anchor',[int(j%26==0)for j in J])
word('side',[int(j==26)for j in J])
script+=['refute covers([same],peak)','refute derive([same],peak)','prove force(same,1,peak,"free")',
    'prove force(same,0,peak,"infeasible")','prove covers('+p+',peak)','prove derive('+p+',peak)',
    'prove force(anchor,1,peak,1)','prove force(anchor,0,peak,0)','refute covers('+p+',side)']
for i in range(4):
    script+=['prove covers('+p+',g'+str(i)+')','prove derive('+p+',g'+str(i)+')']
Path('Align.obl').write_text('\n'.join(script)+'\n')
# Minimum period with both sharp values. Site intervals inclusive.
start=[1 if i<=10 or 15<=i<=22 or 24<=i<=28 or i>=50 else -1 for i in J]
assert sum(start)==0
R=[];i=0;a=1
for _ in range(104):
    c=a if start[i]==1 else 3-a
    R.append((i,a,c))
    i,a=(i+c)%N,c
assert (i,a)==(0,1) and len(set((i,a)for i,a,c in R))==104
assert set(Counter((a,c)for i,a,c in R).values())=={26}
traces=[[G[(i+h)%52][2*(a-1)+c-1]for i,a,c in R]for h in J]
values=[sum(r)/104 for r in traces]
assert values[0]==max(A) and values[13]==min(A)
assert len(set(map(tuple,traces)))==26
assert all(start[i]==1 and start[(i-13)%52]==-1 for i in J if L[i])
d['short']={'rows':R,'means':list(map(str,values)),'t':start}
print('Minimum closed pair length',len(R),'different means',len(set(values)))
Path('joins.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
