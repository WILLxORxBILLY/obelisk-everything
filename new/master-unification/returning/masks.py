"""Synthesize one-, two- and three-change optimal private repairs."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import permutations, combinations
D=json.loads((dst/'routes.json').read_text())
w={int(s):v for s,v in D['words'].items()}
A=sorted(i for i in w if len(w[i])==1)
def signs(m):return [1-2*((m&t).bit_count()%2) for t in range(16)]
def spectrum(L):return [sum(signs(m)[x] for x in L) for m in range(1,16)]
def good(L):return all(len(w[x])<=1 for x in L) and max(map(abs,spectrum(L)))<=4
plans=[]
for n in (1,2):
    for a,b,c,d in permutations(A,4):
        L=[0,a,b,a^b^d,c,c^a,c^b,c^a^b^d] if n==1 else [0,a,b,a^b,0,a^c,b^d,a^b^c^d]
        if good(L) and L.count(0)==n:break
    else:raise AssertionError
    plans.append(L)
for tail in combinations(A,5):
    L=[0]*3+list(tail)
    if good(L):break
else:raise AssertionError
plans.append(L)
proofs=[]
for n,L in enumerate(plans,1):
    src=f'model Choice{n} {{ case 8 }}\n'
    for j in (1,2,4):src+=f'read f{j} = '+line(int(bool(i&j)) for i in range(8))+'\n'
    coeff=L.copy()
    for j in (1,2,4):
        for i in range(8):
            if i&j:coeff[i]^=coeff[i^j]
    assert coeff[0]==coeff[7]==0
    paid=0
    for j in (3,5,6):
        if coeff[j]:
            paid+=1
            src+=f'read f{j} = change(f{j&-j},f{j^(j&-j)})\n'
    assert paid==n
    for j in range(4):
        nodes=[f'f{i}' for i,a in enumerate(coeff) if a>>j&1]
        src+=f'read u{j} = '+functools.reduce(lambda a,b:f'other({a},{b})',nodes)+'\n'
        src+=f'read t{j} = '+line(i>>j&1 for i in L)+'\n'
        src+=f'prove covers(u{j},t{j})\n'
    for j in range(1,16):
        terms=[f'u{i}' for i in range(4) if j>>i&1]
        src+=f'read p{j} = '+functools.reduce(lambda a,b:f'other({a},{b})',terms)+'\n'
        src+=f'prove force(p{j},0,p{j},0)\nprove force(p{j},1,p{j},1)\n'
    out=test('Mask'+str(n),src)
    assert L==[sum(out[f'u{j}'][i]<<j for j in range(4)) for i in range(8)]
    walsh=[8-2*sum(out[f'p{j}']) for j in range(1,16)]
    assert walsh==spectrum(L) and max(map(abs,walsh))==4
    print(n,'products',L,'words',[w[x] for x in L],'Walsh',walsh)
    proofs.append(dict(change=n,coeff=coeff,rows=L,spectrum=walsh))
# Native obstruction for purely linear selection, even with 3 independent input bits.
src='model Linear { case 16 }\nread target = '+line([1]+[0]*15)+'\n'
for i in range(4):src+=f'read axis{i} = '+line((t>>i)&1 for t in range(16))+'\n'
src+='refute covers([axis0,axis1,axis2],target)\nread low = [0,1,2,3,4,5,6,7,0,1,2,3,4,5,6,7]\nprove force(low,0,target,"free")\nprove covers([axis0,axis1,axis2,axis3],target)\n'
test('Linear',src)
save('masks',proofs)
save('mask-receipts',receipts)
