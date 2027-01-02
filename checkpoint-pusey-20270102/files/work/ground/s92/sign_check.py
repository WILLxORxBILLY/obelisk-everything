# Own code, other route: multiply out words with a random order of the start items, and compare signs of things made from the same start items.
import random,itertools
R=random.Random(7)
def word(d,B,c,order):
    # normal form: start items sorted by `order`; sign counts swaps of others and squares
    if isinstance(d,int): return ({d},0)
    (a,s),(b,t)=word(d[0],B,c,order),word(d[1],B,c,order); s^=t; A=sorted(a,key=order.index); 
    for y in sorted(b,key=order.index):
        for x in reversed(A):
            if order.index(x)>order.index(y): s^=B[x][y]
        if y in A: s^=c[y]; A.remove(y)
        else: A=sorted(A+[y],key=order.index)
        # moving y left past everything after it was counted above; a square met there is c[y]
    return set(A),s
def thing(n,k):
    T=list(range(n))
    for _ in range(k): T.append((R.choice(T),R.choice(T)))
    return T
agree=dis=alone=0
for trial in range(400):
    n=R.choice([2,3,4,5]); B=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i): B[i][j]=B[j][i]=R.randint(0,1)
    c=[R.randint(0,1) for _ in range(n)]; T=thing(n,14); o1=list(range(n)); o2=o1[:]; R.shuffle(o2)
    W1=[word(d,B,c,o1) for d in T]; W2=[word(d,B,c,o2) for d in T]
    for i,j in itertools.combinations(range(len(T)),2):
        if W1[i][0]==W1[j][0]:
            if (W1[i][1]^W1[j][1])==(W2[i][1]^W2[j][1]): agree+=1
            else: dis+=1
    alone+=sum(W1[i][1]!=W2[i][1] for i in range(len(T)))
print('pairs from the same start items: same answer for both orders',agree,', different',dis,'| single things whose own sign changes with the order',alone)
