"""Pressure test of the split at prefix length ten."""
from pathlib import Path
from collections import Counter
import subprocess,json,os,tempfile
from math import isqrt
P=65521
assert all(P%d for d in range(2,isqrt(P)+1))
R=[list(map(int,l.split())) for l in Path('table.txt').read_text().splitlines()]
assert all(row[0]==i and len(row)==2051 for i,row in enumerate(R))
A=list(range(0,512,64))
U,V=[64,128,320,384],[0,192,256,448]
E=[2*e for e in range(1024) if all((x&e).bit_count()%2==int(x in U) for x in A)]
assert len(E)==128

def test(report,final):
    labels=R[report][3:]
    H={x:[i for i,y in enumerate(labels) if y==labels[x]] for x in final if labels[x]}
    return [sum(all(((x^j)&e).bit_count()%2==0 for j in S) for x,S in H.items()) for e in E],H
left,H=test(682,[128,129,256,257,640,641,768,769])
right,J=test(683,[0,1,384,385,512,513,896,897])
print(len(E),Counter(left),Counter(right))
print('left classes',H,'right classes',J)
assert len(H)==len(J)==4 and sum(a==b==4 for a,b in zip(left,right))==0
if __name__=='__main__':
    header=Path('../oriented-contact/E8.obl').read_text().splitlines()[0].replace('SquareE8','Split')
    # A class survives the constraint iff every within-class difference is orthogonal.
    lines=[header,f'read one = {[1]*len(E)}']
    args=[]
    for x,L in (H|J).items():
        for y in L:
            if x==y:continue
            args.append((x,y))
    # Check all candidates using a native GF(2) inner product of the eleven columns.
    for i in range(11):
        lines.append(f'read e{i} = {[(e>>i)&1 for e in E]}')
    for x,y in args:
        w=[f'e{i}' for i in range(11) if ((x^y)>>i)&1]
        v=w[0]
        for a in w[1:]:v=f'other({v},{a})'
        lines.append(f'read d{x}y{y} = {v}')
    v='one'
    for x,y in args:v=f'change({v},other(one,d{x}y{y}))'
    lines += [f'read survives = {v}','prove force(one,1,survives,0)']
    path=Path('Split.obl')
    path.write_text('\n'.join(lines)+'\n')
    def run(p):return subprocess.run([os.environ['B'],'run',p],capture_output=True,text=True)
    p=run(path)
    assert not p.returncode and json.loads(p.stdout)['payload']['result']['all_satisfied'],p.stderr[:200]
    with tempfile.TemporaryDirectory()as tmp:
        f=Path(tmp)/'bad.obl'
        f.write_text(path.read_text().replace('survives,0','survives,1'))
        r=run(f)
        assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print('native elimination and altered verdict checked')
