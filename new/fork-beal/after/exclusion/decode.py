"""Independently parse the two wire formats. Check wrong prefix, unit and gate reversals."""
import itertools
import json
from pathlib import Path

def stream(word):
    cursor=iter(word)
    def read(n):
        return int(''.join(next(cursor) for _ in range(n)),2)
    def pos():
        k=0
        while not read(1):
            k+=1
        return 2**k+(read(k) if k else 0)
    return cursor,read,pos

def accepts(cnf,w):
    return all(any(w[i]==b for i,b in cl) for cl in cnf)

for t in json.loads(Path(__file__).with_name('atlas.json').read_bytes())['recodes']:
    v,read,pos=stream(t['serial'])
    m,a,b,k=[pos()-1 for _ in range(4)]
    u=(m+2+a+b-1).bit_length()
    nodes=[[read(u) for _ in range(1+read(1))] for i in range(a+b)]
    outs=[read(u) for _ in range(k+1)]
    assert not list(v)
    v,read,pos=stream(t['bits'])
    n,pre,c=pos(),pos(),pos()-1
    assert pre==k and n==t['V'] and c==t['clauses']
    cnf=[[(read((n-1).bit_length()),read(1)) for i in range(pos()-1)] for j in range(c)]
    assert not list(v)
    count=flips=0
    for w in itertools.product([0,1],repeat=m):
        z=list(w)+[0,1]
        for node in nodes:
            z.append(1-z[node[0]] if len(node)==1 else z[node[0]]&z[node[1]])
        word=int(''.join(str(i & (1-w[0])) for i in w),2)
        assert z[outs[0]]==w[0]
        assert int(''.join(str(z[i]) for i in outs[1:]),2)==word%(m+1)
        for tag in itertools.product([0,1],repeat=k):
            f=list(tag)+z
            actual=accepts(cnf,f)
            assert actual==bool(w[0] and sum(tag)==0)
            if actual:
                count+=1
                assert ''.join(map(str,f)) in t['witnesses']
                for i in [*range(k),*range(k+m,n)]:
                    f[i]^=1
                    assert not accepts(cnf,f)
                    f[i]^=1
                    flips+=1
    assert count==len(t['witnesses'])
    print(m, len(t['serial']),'circuit bits',len(t['bits']),'CNF bits',count,'models',flips,'flips rejected')
print('PASS serialized inputs exhausted. All isolated non-seed flips rejected.')
