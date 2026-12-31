"""Byte-preserving literal binding and archived evaluator transport.

Run python3 -B native/transport.py /path/to/obelisk-lang [--record].
Use --saved instead of the binary for receipt checks plus Lean only.
"""
from pathlib import Path
import hashlib
import json
import subprocess as sp
import sys
import tempfile


def sha(blob):
    return hashlib.sha256(blob).hexdigest()


def fields(name):
    n = 69 if name.startswith('Wide') else 68
    op = name.removeprefix('Wide').removeprefix('Stride')
    ins = dict(Load=[('start',6),('actor',6)], Join=[('left',n),('right',n)],
               Split=[('code',n)], Open=[('code',n)])
    outs = dict(Load=[('out',n)], Join=[('out',n)], Split=[('left',n),('right',n)],
                Open=[('start',6),('end',6),('length',4),('actor',6)])
    return ins[op], [('valid',1)]+outs[op]


def bind(raw, name, rows):
    ins,_ = fields(name)
    head,tail = raw.split(b'read w',1)
    tail = b'read w'+tail
    assert b'[' not in tail and rows
    for row in rows:
        assert set(row)=={k for k,_ in ins}
        for k,width in ins:
            assert type(row[k]) is int and 0<=row[k]<(1<<width)
    hdr = ['model Literal { case ['+','.join(f'z{i}' for i in range(len(rows)))+'] }']
    def add(key,col):
        hdr.append(f'read {key} = ['+','.join(map(str,col))+']')
    add('zero',[0]*len(rows))
    add('unit',[1]*len(rows))
    for k,width in ins:
        for bit in range(width):
            add(k+str(bit),[row[k]>>bit&1 for row in rows])
    assert [s.split()[1] for s in head.decode().splitlines()[1:]]==[s.split()[1] for s in hdr[1:]]
    return ('\n'.join(hdr)+'\n').encode()+tail,sha(tail)


class Runner:
    def __init__(self,engine,src,work,saved=None):
        self.engine,self.src,self.work = engine,src,work
        self.saved,self.log = saved,[]

    def call(self,name,rows,stage):
        raw = (self.src/(name+'.obl')).read_bytes()
        source,body = bind(raw,name,rows)
        if stage=='singleton':
            assert raw==source
        entry = dict(name=name,stage=stage,inputs=rows,body=body,source=sha(source))
        if self.saved is not None:
            old = next(self.saved)
            assert all(old[k]==v for k,v in entry.items())
            out = old['outputs']
            assert len(out)==len(rows) and len(bytes.fromhex(old['receipt']))==32
            self.log.append(old)
            return out
        path = self.work/(name+'.obl')
        path.write_bytes(source)
        cert = json.loads(sp.check_output([self.engine,'run',path]))
        assert cert['payload']['input']['source_sha256']==entry['source']
        result = cert['payload']['result']
        assert result['all_satisfied']
        vals = result['values']
        out = [{k:sum(vals[k+str(b)][i]<<b for b in range(width))
                for k,width in fields(name)[1]} for i in range(len(rows))]
        self.log.append(dict(entry,outputs=out,receipt=cert['sha256']))
        return out


def cold(run,blob):
    # Public batch of eight tightly packed roots. No shape, mode, cut,
    # duration, start, actor or saved forward result accompanies them.
    assert len(blob)==68
    word = int.from_bytes(blob,'little')
    todo = [word>>(i*68) & ((1<<68)-1) for i in range(8)]
    while todo:
        got = run.call('Split',[dict(code=x) for x in todo],'cold')
        todo = [p[key] for p in got if p['valid'] for key in ('left','right')]


if __name__=='__main__':
    if not __debug__:
        sys.exit('assertions required')
    if sys.argv[1:2]==['--cold']:
        with tempfile.TemporaryDirectory() as tmp:
            run = Runner(Path(sys.argv[2]),Path.cwd(),Path(tmp))
            cold(run,sys.stdin.buffer.read())
            print(json.dumps(run.log))
    else:
        from controls import main
        main(sys.argv[1:])
