"""Read the same-formula fixtures and generate truth directly by clauses."""
from pathlib import Path
from itertools import product
import hashlib
def parse(a,b,c=0):
    f=Path('../shared28/historical')/f'cut{a}{b}{c}.cnf'
    body=f.read_bytes()
    head,*text=body.decode().splitlines()
    n=a+b+c
    assert head==f'p cnf {2*n} {a*b+2*n}'
    cls=[list(map(int,row.split()))for row in text]
    assert all(v[-1]==0 for v in cls)
    X=list(product(range(2),repeat=n))
    def sat(x):
        return int(all(any(x[abs(i)-1]==(i>0) for i in C[:-1]) for C in cls))
    Q=[[sat(x+y)for y in X]for x in X]
    assert all(sum(row)==int(not(any(x[:a]) and any(x[a:a+b])))==row[i] for i,(row,x)in enumerate(zip(Q,X)))
    return X,Q,dict(sha256=hashlib.sha256(body).hexdigest(),bits=len(body)*8,clauses=len(cls))
def menu(X,a,b):
    codes=[]
    for x in X:
        A=int(not any(x[a:a+b]));B=int(not any(x[:a]))
        codes.append([A]+[(x[i]^(x[a+i]if i<b else 0))&(A^B)for i in range(a)])
    return list(map(list,zip(*codes)))
pairs=[(2,2),(3,2),(3,3)]
