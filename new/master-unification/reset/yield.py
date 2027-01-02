"""Exact Kraus support and separation when synthesizing private signs alongside reset."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
# Multiply the literal Pauli letters independently of the comparison geometry.
import numpy as np
letters=dict(I=np.eye(2,dtype=np.int64),X=np.array([[0,1],[1,0]]),Z=np.diag([1,-1]))
I=np.eye(16,dtype=np.int64)
eq=np.array_equal
cycle=json.loads(Path('data/plan.json').read_text())['cycle']
frames=[]
for label in 'EU':
    rows=Path('../reference/data/Words'+label+'.obl').read_text().splitlines()
    def literal(q):
        L=I
        for w in re.findall(r'word\("([IXZ]{4})"\)',rows[1+q]):
            L=L@functools.reduce(np.kron,[letters[i] for i in w])
        return L
    W=I
    for a in cycle[::-1]:W=(I+literal(a))@W
    assert eq(W.T@W,128*I)
    hs=[literal(6)]
    for n in range(11):
        H=W.T@hs[-1]@W
        assert not (H%128).any()
        hs.append(H//128)
    frames.append(hs)
# First four input labels, next four private signs, last four for the returned carrier.
# The native test seeks a collision between full live histories with equal three-part records.
src='model Yield { case 4096 }\n'
src+='read full = '+line(range(4096))+'\n'
src+='read start = '+line(i&15 for i in range(4096))+'\n'
src+='read endray = '+line(i>>8 for i in range(4096))+'\n'
columns=['start','endray']
for j in range(4):
    key='gift'+str(j)
    src+='read '+key+' = '+line((i>>(4+j))&1 for i in range(4096))+'\n'
    columns.append(key)
src+='prove covers('+line(columns)+',full)\n'
for col in columns:src+='refute covers('+line(z for z in columns if z!=col)+',full)\n'
test('Yield',src)
save('yield',receipts)
for label,hs in zip('EU',frames):
    paths=I[None,:,:]
    count=0
    for n in range(13):
        for m in range(5):
            if n>m+8:continue
            tag=(np.arange(2**n)>>4)&((1<<m)-1)
            for y in np.unique(tag):
                K=paths[tag==y].reshape(-1,256)
                gram=K@K.T
                # integer Kraus operators divided by 2**n, Choi normalization 16.
                assert eq(gram,(16*2**n)*np.eye(len(K),dtype=np.int64))
                count+=len(K)
        if n<12:
            hit=hs[n]@paths
            paths=np.concatenate((paths+hit,paths-hit))
    print(label,'exact orthogonal Kraus paths including partial budgets',count)
print('joint visible output, private label and entangled input support PASS')
