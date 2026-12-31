"""Literal wire transport for the unmodified historical evaluator.
Push and pop run in separate processes. The only handoff per lane is code.
No routing, geometry, address calculation or decoding outside .obl.
"""
import hashlib
import json
from pathlib import Path
import subprocess as sp
import sys


def sha(blob):
    return hashlib.sha256(blob).hexdigest()


def invoke(engine, file, raw, rows):
    header, body = raw.split(b'read w', 1)
    body = b'read w' + body
    assert b'[' not in body
    fields = {'code': 56, 'actor': 6, 'undo': 1}
    names = [s.split()[1] for s in header.decode().splitlines()[1:]]
    pins = [(name, i) for name, width in fields.items() for i in range(width)]
    assert names == ['zero', 'unit'] + [k+str(i) for k, i in pins]
    for u in rows:
        assert u.keys() == fields.keys()
        for k, width in fields.items():
            assert type(u[k]) is int and 0 <= u[k] < 1 << width
    bind = ['model Joint { case [' + ','.join('z'+str(i) for i in range(len(rows))) + '] }']
    for i, name in enumerate(names):
        if i < 2:
            col = [i]*len(rows)
        else:
            k, b = pins[i-2]
            col = [u[k] >> b & 1 for u in rows]
        bind.append('read '+name+' = ['+','.join(map(str, col))+']')
    source = ('\n'.join(bind)+'\n').encode()+body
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
        item = {'code': get('outcode', 56), 'actor': get('outactor', 6),
                'depth': get('depth', 4), 'rank': get('rank', 3),
                'shift': get('shift', 6), 'mu': get('mu', 6)}
        for k, n, count in [('basis', 6, 6), ('side', 1, 10), ('digit', 6, 10),
                            ('letter', 6, 10), ('rest', 56, 10)]:
            item[k] = [get(k, n, j*n) for j in range(count)]
        out.append(item)
    return dict(inputs=rows, outputs=out, sha=sha(source), body=sha(body), receipt=receipt['sha256'])


def run(engine, work, src, op):
    assert op in ('pop', 'push')
    raw = (src/'Joint.obl').read_bytes()
    undo = int(op == 'pop')
    if undo:
        packet = sys.stdin.buffer.read()
        assert packet and len(packet) % 7 == 0
        code = [int.from_bytes(packet[j:j+7], "little") for j in range(0, len(packet), 7)]
        # Root, first unused code, maximum padding and wrong command shape.
        controls = [(0, 0), (70964974101017809, 0), (2**56-1, 0), (1, 1)]
    else:
        stimuli = json.loads((src/'stimuli.json').read_bytes())
        code = [0]*len(stimuli)
        # Null actor, padding, full ten calls, miss after [1,4] for actor 5.
        controls = [(0, 0), (70964974101017809, 1), (10, 1), (69353063684157, 5)]
    size = len(code)
    for step in range(10):
        # t labels the log only. There is no phase pin.
        t = 10-step if undo else step+1
        rows = [dict(code=z, actor=0 if undo else stimuli[i][1][step], undo=undo)
                for i, z in enumerate(code)]
        rows.extend(dict(code=z, actor=a, undo=undo) for z, a in controls)
        result = invoke(engine, work/f'{op}{t}.obl', raw, rows)
        outputs = result['outputs']
        assert all(outputs[:size]) and outputs[size:] == [None]*4, (op, t, outputs)
        print(json.dumps(dict(op=op, t=t, **result), separators=(',', ':')), flush=True)
        code = [v['code'] for v in outputs[:size]]
    if undo:
        assert code == [0]*size
    else:
        (work/'cut.bin').write_bytes(b''.join(z.to_bytes(7, 'little') for z in code))
        (work/'cut.json').write_text(json.dumps(code)+'\n')


if __name__ == '__main__':
    assert __debug__
    run(Path(sys.argv[1]).resolve(), Path(sys.argv[2]), Path(sys.argv[3]), sys.argv[4])
