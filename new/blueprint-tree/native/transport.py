"""Bind literal inputs, invoke the archived evaluator and wire native outputs."""
import hashlib
import json
from pathlib import Path
import subprocess as sp
import sys


def sha(blob):
    return hashlib.sha256(blob).hexdigest()


INPUT = dict(Load=[('start',6),('actor',6)], Join=[('left',69),('right',69)],
             Split=[('code',69)], Open=[('code',69)])
OUTPUT = dict(Load=[('out',69)], Join=[('out',69)], Split=[('left',69),('right',69)],
              Open=[('start',6),('end',6),('length',4),('word',60)])


def bind(raw, op, rows):
    header, body = raw.split(b'read w', 1)
    body = b'read w' + body
    assert b'[' not in body
    fields = dict([('mode',1)]+INPUT[op])
    names = [s.split()[1] for s in header.decode().splitlines()[1:]]
    pins = [(name, i) for name, width in fields.items() for i in range(width)]
    assert names == ['zero', 'unit'] + [k+str(i) for k, i in pins]
    for u in rows:
        assert u.keys() == fields.keys()
        for k, width in fields.items():
            assert type(u[k]) is int and 0 <= u[k] < 1 << width
    bind = ['model Tree { case [' + ','.join('z'+str(i) for i in range(len(rows))) + '] }']
    for i, name in enumerate(names):
        if i < 2:
            col = [i]*len(rows)
        else:
            k, b = pins[i-2]
            col = [u[k] >> b & 1 for u in rows]
        bind.append('read '+name+' = ['+','.join(map(str, col))+']')
    source = ('\n'.join(bind)+'\n').encode()+body
    return source, body


def call(op,rows):
    source,body = bind((src/(op+'.obl')).read_bytes(),op,rows)
    file=work/(op+'.obl')
    file.write_bytes(source)
    receipt = json.loads(sp.check_output([engine, 'run', file]))
    assert receipt['payload']['input']['source_sha256'] == sha(source)
    values = receipt['payload']['result']['values']
    out = []
    for i in range(len(rows)):
        def get(k, n, start=0):
            return sum(values[k+str(b+start)][i] << b for b in range(n))
        if not get('valid', 1):
            out.append(None)
            continue
        out.append({k:get(k,n) for k,n in OUTPUT[op]})
    print(json.dumps(dict(stage=stage,op=op,inputs=rows,outputs=out,body=sha(body),
          source=sha(source),receipt=receipt['sha256']),separators=(',',':')),flush=True)
    return out


def forward():
    cases = json.loads((src/'fixtures.json').read_text())
    pins = [dict(mode=q['mode'],start=x,actor=a) for q in cases for x,a in q['leaves']]
    controls = [(0,0,0),(1,2,0),(1,1,1),(1,0,1),(0,2,1),(0,0,4),(0,0,5)]
    leaves = call('Load',pins+[dict(mode=m,start=x,actor=a) for m,x,a in controls])
    assert [bool(v) for v in leaves[len(pins):]]==[True,True,False,False,False,True,True]
    it = iter(leaves)
    bank = [[next(it)['out'] for _ in q['leaves']] for q in cases]
    for i in range(max(len(q['joins']) for q in cases)):
        ids = [j for j,q in enumerate(cases) if i<len(q['joins'])]
        pairs = []
        for j in ids:
            l,r = cases[j]['joins'][i]
            pairs.append(dict(mode=cases[j]['mode'],left=bank[j][l],right=bank[j][r]))
        for j,p in zip(ids,call('Join',pairs),strict=True):
            bank[j].append(p['out'])
    roots = [v[-1] for v in bank]
    for m in [0,1]:
        packet = roots[8*m:8*m+8]
        assert len(packet)==8 and packet[0]!=packet[1]
        blob = sum(z<<(i*69) for i,z in enumerate(packet)).to_bytes(69,'little')
        (work/f'roots{m}.bin').write_bytes(blob)
    a = bank[0][0]
    ab = call('Join',[dict(mode=0,left=a,right=leaves[-2]['out'])])[0]['out']
    bad = [(0,0,a),(0,a,0),(0,roots[2],a),(1,bank[8][0],bank[8][0]),
           (0,ab,leaves[-1]['out']),(0,a|(1<<55),a),(0,6919<<56,a)]
    assert call('Join',[dict(mode=m,left=l,right=r) for m,l,r in bad])==[None]*len(bad)
    malformed = [(1,0),(0,a|(1<<55)),(0,6919<<56),(1,1<<56),(0,bank[8][1])]
    assert call('Open',[dict(mode=m,code=z) for m,z in malformed])==[None]*len(malformed)


def cold():
    # Public sub-batches for the two contracts. No schedule, leaf data or
    # original operands enter here. Each code is sent directly to Split.
    data = sys.stdin.buffer.read()
    assert len(data)==138
    todo=[]
    for m in [0,1]:
        z=int.from_bytes(data[69*m:69*m+69],'little')
        todo.extend(dict(mode=m,code=z>>(69*i)&((1<<69)-1)) for i in range(8))
    while todo:
        children=call('Split',todo)
        readings=call('Open',todo)
        pairs,parents,next_layer=[],[],[]
        for row,p,v in zip(todo,children,readings,strict=True):
            if p is None:
                assert v['length']==1
                continue
            assert v['length']>1
            pairs.append(dict(mode=row['mode'],**p))
            parents.append(row['code'])
            next_layer.extend(dict(mode=row['mode'],code=p[k]) for k in ('left','right'))
        if pairs:
            assert [r['out'] for r in call('Join',pairs)]==parents
        todo=next_layer
    pads=[(0,0),(1,2),(1,0),(1,6919<<56),(0,(4<<56)|2|(1<<54))]
    assert call('Split',[dict(mode=m,code=z) for m,z in pads])==[None]*len(pads)


if __name__=='__main__':
    assert __debug__
    engine,src,work=map(lambda p:Path(p).resolve(),sys.argv[1:4])
    stage=sys.argv[4]
    {'forward':forward,'cold':cold}[stage]()
