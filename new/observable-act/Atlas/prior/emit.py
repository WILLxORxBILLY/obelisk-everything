"""Derive schedules and emit a native .obl test on the 44 contract histories."""
from check import *
from pathlib import Path
import json, csv
here=Path(__file__).resolve().parent
contract=json.loads((here/'contract.json').read_text())
assert contract['form']==rows and contract['cases']==names
def expr(x):
    parts=['p'+str(i) for i in range(8) if x>>i&1]
    ans=parts[0]
    for p in parts[1:]:ans=f'other({ans},{p})'
    return ans
def vec(items):return '['+','.join(map(str,items))+']'
def generate():
    sign4=optimal(mixed,'sign')[0]
    hist7=optimal(mixed,'history')[0]
    assert sign4==((2,'AB'),(3,'AC'),(6,'AC'),(7,'AB'))
    assert len(hist7)==7
    readings=list(dict.fromkeys(sign4+hist7))
    def label(t):return 'r'+str(t[0])+t[1]
    def col(w):return vec(map(label,w))
    source=['# Ordered as in Blueprint 25 contract.json. Each vector is aligned by history.',
            '# Stages and grade snapshots supplied. No permission or occurrence claim.',
            'model ReturnSign {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = '+vec(rows),'}']
    for t in [1,2,3,6,7,9]:
        source.append('case after'+str(t)+' = '+vec(expr(bank[h][t-1]) for h in names))
    for t,p in readings:
        source.append('read '+label((t,p))+' = compare('+expr(mixed[p])+',after'+str(t)+')')
    source.extend(['read terminal = compare(p0,after9)','read neg = '+vec(map(sign,names)),
                   'read ends = other(r2AB,r7AB)','read mid = other(r3AC,r6AC)',
                   'read joint = change(r3AC,r6AC)','read correction = change(ends,joint)',
                   'read linear = other(ends,mid)','read predicted = other(linear,correction)',
                   'read wrong = other(predicted,neg)','read zero = other(neg,neg)',
                   'refute covers(terminal,neg)','prove force(zero,0,neg,"free")',
                   'prove covers('+col(sign4)+',neg)','prove derive('+col(sign4)+',neg)',
                   'prove force(zero,0,wrong,0)','refute force(zero,0,wrong,1)',
                   'refute perp('+col(sign4)+')','prove perp('+col(hist7)+')',
                   'refute build('+col(sign4)+',[neg],1)','prove build('+col(sign4)+',[neg],2)'])
    for w in [sign4,hist7]:
        for sub in combinations(w,len(w)-1):
            source.append('refute '+('covers('+col(sub)+',neg)' if w==sign4 else 'perp('+col(sub)+')'))
    (here/'ReturnSign.obl').write_text('\n'.join(source)+'\n')
    with (here/'bank.csv').open('w') as f:
        out=csv.writer(f)
        out.writerow(['word','negative',*['grade'+str(t) for t in range(1,10)],*map(label,readings)])
        for h in names:
            out.writerow([h,sign(h),*bank[h],*[B(bank[h][t-1],mixed[p]) for t,p in readings]])
if __name__=='__main__':generate()
