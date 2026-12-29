"""Generate literal F18 trajectories. Verify all judgments and their negations."""
from itertools import product
import hashlib, json, os, subprocess, sys
from pathlib import Path
from tempfile import TemporaryDirectory

def source():
    # A,C,D have one row. B has the other. Pulses AC, AD and
    # their B conjugates have independent inputs dual to AB and A.
    out = ['''model Matrix {
  port [A,B,C,D]
  compare = [[0,1,0,0],[1,0,1,1],[0,1,0,0],[0,1,0,0]]
}
I = other(A,A)
AB = produce(A,B)''']
    zeros = '[' + ','.join('0'*16) + ']'
    out.append('read zero = ' + zeros)
    words = [''.join(w if b else '' for w,b in zip(('AC','AD','BACB','BADB'),bits))
             for bits in product(range(2),repeat=4)]
    for j,start in enumerate(('AB','A','B','I')):
        ends, cols = [], {a:[] for a in 'ABCD'}
        for i,w in enumerate(words):
            v = start
            totals = {a:'compare(I,I)' for a in cols}
            for k,a in enumerate(w):
                name = f'x{j}w{i}v{k}'
                totals[a] = f'other({totals[a]},compare({a},{v}))'
                out.append(f'{name} = turn({a},{v})')
                v = name
            ends.append(v)
            for a in cols:
                cols[a].append(totals[a])
        out.append(f'case ends{j} = [' + ','.join(ends)+']')
        for a in 'ABCD':
            out.append(f'read {a}{j} = [' + ','.join(cols[a])+']')
            out.append(f'prove force(zero,0,compare({a},ends{j}),{int((a=="B" and j in (0,1)) or (a!="B" and j in (0,2)))})')
        out.append(f'prove force(zero,0,B{j},0)')
        out.append(f'prove force(zero,0,other(A{j},other(C{j},D{j})),0)')
    for a in 'CD':
        out.extend([f'prove force(zero,0,other({a}2,other({a}0,{a}1)),0)',
                    f'prove force(zero,0,{a}3,0)'])
    out.extend(['prove perp([C0,D0,C1,D1])','refute covers([C0,D0],C1)',
                'read missing = other(C0,D1)'])
    for j in range(3):
        for a in 'ACD':
            out.append(f'refute covers({a}{j},missing)')
    out.append('prove covers([C0,D1],missing)')
    return ('\n'.join(out)+'\n').encode()

def replay(path):
    src = path.read_bytes()
    def run(file,code):
        r = subprocess.run([os.environ['B'],'run',str(file)],capture_output=True)
        assert r.returncode == code,(file, r.returncode,r.stderr[-500:],r.stdout[-400:])
        payload = json.loads(r.stdout)['payload']
        assert payload['input']['source_sha256']==hashlib.sha256(file.read_bytes()).hexdigest()
        return payload['result']['judgments']
    lines = src.splitlines(keepends=True)
    tests = [i for i,z in enumerate(lines) if z.startswith((b'prove ',b'refute '))]
    rows = run(path,0)
    assert len(rows)==len(tests)>0 and all(z['satisfied'] for z in rows)
    print(path,hashlib.sha256(src).hexdigest(),len(rows),'judgments exit 0')
    with TemporaryDirectory() as folder:
        control=Path(folder)/'Control.obl'
        for k,i in enumerate(tests):
            trial=lines.copy()
            op,tail=lines[i].split(b' ',1)
            trial[i]=(b'prove ' if op==b'refute' else b'refute ')+tail
            control.write_bytes(b''.join(trial))
            result=run(control,2)
            assert len(result)==len(rows) and [x['index'] for x in result if not x['satisfied']]==[k]
            print('reverse line',i+1,'exit 2, sole rejection',k)
if __name__=='__main__':
    path=Path('Matrix.obl')
    if '--write' in sys.argv:
        path.write_bytes(source())
    assert path.read_bytes()==source()
    replay(path)
