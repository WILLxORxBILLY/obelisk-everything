"""One bank containing four mutually silent specimens and their readers."""
from model import Q,B
from native import seq
from pathlib import Path
import sys,os,subprocess,json
f=Path(__file__).resolve().parent/'Stars.obl'
def build():
    pairs=[(1,2),(5,6),(9,10),(4,8),(4,9),(5,8)]
    shifts=[0,4,8,12]
    def tag(t,x):
        y=x^3 if B(t,x) else x
        return y+16*(1-Q(y))
    def label(t,x):
        return f'p{t}x{x}'
    xs=sorted({x for p in pairs for x in p}|{3,12})
    labels=[(label(t,x),tag(t,x)<<(j*6)) for j,t in enumerate(shifts) for x in xs]
    labels.append(('lens',sum(32<<(6*j) for j in range(4))))
    rows=['model Stars {',' port '+seq(a for a,b in labels),
          ' compare = '+seq(seq(B(x,y) for _,y in labels) for _,x in labels),'}']
    # A single reader restricts to the corresponding f in each orthogonal block.
    inputs=[]
    for i,(a,b) in enumerate(pairs):
        names=[]
        for t in shifts:
            n=f'z{i}q{t}'
            rows.append(f'{n} = produce({label(t,a)},{label(t,b)})')
            names.append(n)
        rows.append(f'case out{i} = '+seq(names))
        for x in (a,b):
            v=f'make{i}v{x}'
            rows.append(f'case {v} = '+seq(label(t,x) for t in shifts))
            inputs.append((v,x))
            rows.append(f'read seen{v} = compare(lens,{v})')
        witness=label(0,a)
        for t in shifts[1:]:
            witness=f'other({witness},{label(t,a)})'
        rows.append(f'read active{i} = compare({witness},out{i})')
    rows.extend(['read nil = [0,0,0,0]','read one = [1,1,1,1]'])
    for v,x in inputs:
        rows.append(f'prove force(nil,0,other(compare(lens,{v}),'+
                    seq(B(32,tag(t,x)) for t in shifts)+'),0)')
    for i,(a,b) in enumerate(pairs):
        rows.append(f'prove force(nil,0,other(active{i},'+seq(B(tag(t,a),tag(t,b)) for t in shifts)+'),0)')
        rows.append(f'read receipt{i} = compare(lens,out{i})')
        rows.append(f'prove force(nil,0,other(receipt{i},'+
                    seq(B(32,tag(t,a^b)) * B(tag(t,a),tag(t,b)) for t in shifts)+'),0)')
    return '\n'.join(rows)+'\n'

if __name__=='__main__':
    if sys.argv[1:]==['--write']:
        f.write_text(build())
    assert f.read_text()==build()
    v=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']['values']
    for i,(x,y) in enumerate([(1,2),(5,6),(9,10),(4,8),(4,9),(5,8)]):
        a,b=[v[f'seenmake{i}v{k}'] for k in (x,y)]
        active=v['active'+str(i)]
        choices=[j for j in range(4) if a[j] and b[j] and active[j]]
        assert choices==([[0,1,2,3]]*3+[[0],[0,1],[0,2]])[i]
        print(x,y,'roles',a,b,'hit',active,'compatible',choices)
