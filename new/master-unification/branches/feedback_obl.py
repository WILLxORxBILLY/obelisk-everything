"""Unroll the five-tooth placement using native profiles, including moving actors."""
from pathlib import Path
import argparse
import json
from collections import Counter
from itertools import combinations
import subprocess
import tempfile


def render():
    names = [f'{kind}{i}' for i in range(5) for kind in ('L','S')]
    edges = [f'[L{i},S{i}]' for i in range(5)]+[f'[S{i},S{i+1}]' for i in range(4)]
    src = ['# Five teeth in the historical interleaved order. All 32 five-leaf inputs.',
           'model Tag {','  port ['+','.join(names)+']','  case 32',
           '  compare(['+','.join(edges)+'])','}']
    local = [f'{kind}{i}' for kind in ('L','S') for i in (2,3,4)]
    U = ['X']+[local[j] for j in [3,5,2,4,1,3,4,5,2,4,1,3,4,5]]+['X']
    ops = U+['Y','S0']+U[::-1]
    contacts = [[] for _ in ops]
    errors = [[] for _ in range(20)]
    inputs = [[] for _ in range(5)]
    end = [[] for _ in range(5)]
    for x in range(32):
        start = 'other(L0,L0)'
        for i in range(5):
            if x >> i & 1:
                start = f'other(L{i},{start})'
        src.append(f'p{x} = {start}')
        state = {'X':f'p{x}','Y':'S0'}
        for j,op in enumerate(ops):
            t = 'X' if j in (16,17) else 'Y'
            a,b = state.get(op,op),state[t]
            contacts[j].append(f'compare({a},{b})')
            state[t] = f'r{x}t{j+1}'
            src.append(f'{state[t]} = turn({a},{b})')
        for i in range(5):
            inputs[i].append(f'compare(S{i},p{x})')
            end[i].append(f'compare(S{i},{state["X"]})')
        expected = 'other(other(L3,L4),p'+str(x)+')' if (x&5)==5 else f'p{x}'
        for k,n in enumerate(names):
            errors[k].append(f'compare({n},other({state["X"]},{expected}))')
            errors[10+k].append(f'compare({n},other({state["Y"]},S0))')
    def col(name, entries):
        src.append('read '+name+' = ['+','.join(entries)+']')
    col('one',['1']*32)
    for i,taps in enumerate(inputs): col(f'x{i}',taps)
    for i,taps in enumerate(end): col(f'z{i}',taps)
    for i,taps in enumerate(contacts): col(f'h{i+1}',taps)
    for i,taps in enumerate(errors):
        col(f'e{i}',taps)
        src.append(f'prove force(one,1,e{i},0)')
    # Search for the first prefix that covers the whole hit word.
    hitlog = '['+','.join(f'h{i}' for i in range(1,35))+']'
    for i in range(1,6):
        prefix='['+','.join(f'h{k}' for k in range(1,i+1))+']'
        src.append(('refute' if i<5 else 'prove')+f' covers({prefix},{hitlog})')
    src.extend([
        'prove force(h1,0,h5,0)', 'prove force(h1,1,h5,"free")',
        'refute covers([x0,x2],h5)', 'refute covers([h1,h2,h3],h5)',
        'prove force(one,1,other(h1,x0),0)',
        'prove force(one,1,other(h2,change(x0,x2)),0)',
        'prove force(one,1,other(h3,change(x0,x4)),0)',
        'read uc = other(h5,other(h2,h3))',
        'prove force(one,1,other(uc,change(x0,x3)),0)',
        'prove force(one,1,other(uc,other(h2,change(z0,z3))),0)',
        'prove force(one,1,other(h3,other(h2,change(z0,z4))),0)',
        f'prove covers([h1,h2,h3,h5],{hitlog})',
        f'prove covers([h1,h2,h3,uc],{hitlog})',
        f'refute covers({hitlog},x1)',
        f'refute covers({hitlog},x2)',
        f'prove covers([z0,z2,z3,z4],{hitlog})'])
    return '\n'.join(src)+'\n'


def plate(path, rows):
    """Publish the 34 comparison columns after grouping equal input histories."""
    svg=['<svg xmlns="http://www.w3.org/2000/svg" width="1210" height="720" viewBox="0 0 1210 720">',
         '<title>Thirty-four native hit columns partition the 32 local inputs into nine classes</title>',
         '<desc>Four highlighted comparison positions distinguish all nine histories. A logarithmic plot compares repeated and independent uses with retained external records.</desc>',
         '<rect width="1210" height="720" fill="#f7f5ef"/>']
    ink='#192c3a'
    accent='#a03d16'
    hit='#06766f'
    def rect(x,y,w,h,c):
        svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}"/>')
    def label(x,y,s,size=15,c=ink,bold=400,mono=False):
        face="DejaVu Sans Mono" if mono else "DejaVu Sans"
        svg.append(f'<text x="{x}" y="{y}" font-size="{size}" fill="{c}" font-weight="{bold}" font-family="{face}">{s}</text>')
    label(42,39,'OBELISK    /    CORRESPONDENCES 18    +    FULL HIT RECORD',14,hit,700)
    label(42,86,'Four hit bits identify each of nine histories',36,ink,700)
    label(42,120,'Each row groups inputs with identical observations across all 34 turns. Filled cells mark hits.',18)
    label(43,166,'LEAF MASKS',12,ink,700)
    label(230,166,'SIZE',12,ink,700)
    label(312,166,'PANEL',12,ink,700)
    label(437,166,'CALLS',12,ink,700)
    selected={0,1,2,4}
    for j in range(34):
        if j in selected: rect(434+j*21,174,20,285,'#f5dfcb')
        if j in (16,18): rect(432+j*21,174,1,285,ink)
        label(437+j*21,191,str(j+1),11,accent if j in selected else ink,700,True)
    channels={}
    for x,row in enumerate(rows):
        channels.setdefault(row,[]).append(x)
    for i,(r,words) in enumerate(channels.items()):
        y=218+29*i
        names='even, 0–30' if i==0 else ', '.join(map(str,words))
        label(43,y,names,16,ink,400,True)
        label(231,y,str(len(words)),16,ink,400,True)
        tag=[r[0],r[1],r[2],r[4]^r[1]^r[2]]
        label(312,y,''.join(map(str,tag)),16,accent,700,True)
        for j,v in enumerate(r):
            rect(437+j*21,y-13,14,14,(accent if j in selected else hit) if v else '#d6dcd9')
    rect(43,479,1119,1,ink)
    label(42,510,'What survives after m gates?',21,ink,700)
    label(42,546,'Residual 1 − error on a log₉ scale',16)
    label(42,577,'Same placement, repeated',16,hit,700)
    label(42,612,'Independent local inputs',16,accent,700)
    label(331,577,'1/9',16,hit,400,True)
    label(331,612,'9⁻ᵐ',16,accent,400,True)
    label(42,674,'Error is the optimal worst-case half diamond distance after discarding orthogonal hit tags.',15)
    for m in range(1,6):
        x=649+(m-1)*117
        y=530+(m-1)*24
        rect(600,y,538,1,'#cad1cf')
        label(537,y+5,'−'+str(m),14)
        label(x-5,514,str(m),14)
    label(537,514,'m',14,ink,700)
    for c,slope in ((hit,0),(accent,24)):
        svg.append(f'<path d="M649 530 L1117 {530+4*slope}" stroke="{c}" stroke-width="3" fill="none"/>')
        for j in range(5):
            svg.append(f'<circle cx="{649+117*j}" cy="{530+slope*j}" r="5" fill="{c}"/>')
    svg.append('</svg>')
    path.write_text('\n'.join(svg)+'\n')


def replay(binary, source, diagram):
    with tempfile.TemporaryDirectory() as folder:
        for name,body,rc in [('Gate',source,0),
                             ('FalseClean',source.replace('refute covers([h1,h2,h3],h5)',
                                                         'prove covers([h1,h2,h3],h5)'),2),
                             ('FalseLeak',source.replace('refute covers([h1,h2,h3,h4,h5,h6,',
                                                        'prove covers([h1,h2,h3,h4,h5,h6,'),2)]:
            if rc: assert body != source
            script = Path(folder)/(name+'.obl')
            script.write_text(body)
            proc = subprocess.run([str(binary),'run',str(script)],cwd=folder,
                                  stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            if proc.returncode != rc:
                raise RuntimeError(proc.stdout[-2000:])
            payload=json.loads(proc.stdout.splitlines()[0])
            out=payload['payload']['result']
            tests=out['judgments']
            failed=[j['index'] for j in tests if not j['satisfied']]
            assert failed=={'Gate':[],'FalseClean':[28],'FalseLeak':[37,38]}[name]
            print(name, 'exit', proc.returncode,'judgments',len(tests),'failed',failed)
            print('receipt sha256',payload['sha256'])
            if rc: continue
            # Search the width directly in native data with no prior choice of columns.
            rows=list(zip(*(out['values'][f'h{i}'] for i in range(1,35))))
            if diagram: plate(diagram,rows)
            cells=Counter(rows)
            assert sorted(cells.values())==[2]*8+[16]
            assert sum(sum(r) for r in rows)==320
            best=next(c for c in combinations(range(34),4)
                      if len({tuple(r[j] for j in c) for r in rows})==len(cells))
            print('first 4-column minimum', [j+1 for j in best])
            assert best==(0,1,2,4)
            print('first prefix collisions, native row indices',
                  [tests[i]['evidence']['collision'] for i in range(20,24)])
            print('first sufficient prefix classes',tests[24]['evidence']['attained_classes'])
            print('log sizes',sorted(cells.values()),'active contacts',sum(sum(r) for r in rows))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('binary',type=Path)
    parser.add_argument('--emit',type=Path)
    parser.add_argument('--plate',type=Path)
    args=parser.parse_args()
    body=render()
    if args.emit: args.emit.write_text(body)
    replay(args.binary.resolve(),body,args.plate)
