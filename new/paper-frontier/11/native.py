"""Raw Origin two-bank contacts, one decomposable query, data and two checks."""
import sys
r=int(sys.argv[1])
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}[r]
E=[1<<j for j in range(r)]
U=[14,13,11,7]+E[4:]
def dual(a):return sum((v&a).bit_count()%2<<j for j,v in enumerate(J))
def probe(s,v):
    a=next(k for k in range(1<<r) if dual(k)==v)
    return add([s+str(i) for i in E if a&i])
def add(L):
    if not L:return 'zero'
    if len(L)==1:return L[0]
    h=len(L)//2
    return 'other('+add(L[:h])+','+add(L[h:])+')'
def pair(a,b):
    i,j=int(a[1:]),int(b[1:])
    if a[0]==b[0] and a[0] in 'ab':return (dual(i)&j).bit_count()%2
    return int(i==j and a[0]+b[0] in ['ef','fe'])
P=[s+str(i)for s in 'ab' for i in sorted(set(E+U))]+[s+str(i) for s in 'ef'for i in range(r+1)]
print('model Paid'+str(r)+' {\n port ['+','.join(P)+']')
print(' compare =',[[pair(a,b)for b in P]for a in P])
print('}\nzero = other(a1,a1)')
def term(F,mode):
    D=[]
    for i,v in enumerate(F):
        x=probe('a',3)
        first=add(['a'+str(v),'e'+str(i)])
        j=i
        if mode=='swap' and i<2:j=1-i
        tag=r if i==0 and mode in ('copy','stale') else j
        if mode=='stale' and i==0:x=add([x,'e'+str(r)])
        second=add(['b'+str(F[j]),'f'+str(tag)])
        if mode=='omit'+str(i):second='zero'
        D.append(f'turn({second},turn({first},{x}))')
    return add(D),add(['other(turn('+w+','+probe('b',1)+'),'+probe('b',1)+')'for w in D])
worlds=[(F,m) for F in (E,U)for m in ('ok','omit0','omit1','copy','swap','stale')]
s,y=zip(*(term(*a)for a in worlds))
print('case receipt = ['+','.join(s)+']')
print('case product = ['+','.join(y)+']')
for i in range(2):print('read h'+str(i)+' = compare('+probe('b',1<<i)+',receipt)')
print('read data = compare('+probe('b',4)+',product)')
print('read accept = change(h0,h1)')
print('read inside =',[int(m!='stale')for f,m in worlds])
print('read honest =',[int(m=='ok')for f,m in worlds])
print('read goal =',[int(f==U)for f,m in worlds])
print('prove force(inside,1,other(accept,honest),0)')
print('prove force(accept,1,other(data,goal),0)')
print('refute derive([h0,inside],honest)')
print('refute derive([h1,inside],honest)')
print('refute derive([accept,data],honest)')
