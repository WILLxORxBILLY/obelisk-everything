"""Derive reset depth and counterexamples from actual reader results."""
import tempfile
from pathlib import Path
import sys
assert __debug__
assert len(sys.argv)==2
with tempfile.TemporaryDirectory(dir='.') as scratch:
    sys.argv.append(scratch)
    exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
    for chart in 'EU':
        old=Path('../../reset/data/Cycle'+chart+'.obl').read_text()
        source=old.split('prove force(')[0]
        source+='read blind = compare(p0,bank)\n'
        t='s7p64'
        for a in [1,4,8,32,16,128,64]:
            n='s8p'+str(a)
            source+=f'{n} = turn(p{a},{t})\n'
            t=n
        source+='read d8 = compare(s8p64,bank)\n'
        # All prefixes up through 9 erased bits. Delete any single mask as well.
        bank=[list(range(n)) for n in range(10)]
        bank+=[[j for j in range(8) if j!=i] for i in range(8)]
        questions=['covers('+line(['d'+str(i) for i in q] or ['blind'])+',zero)' for q in bank]
        path=dst/('Probe'+chart+'.obl')
        path.write_text(source+''.join('prove '+q+'\n' for q in questions))
        out=sp.run([exe,'run',path],capture_output=True)
        assert out.returncode==2
        js=json.loads(out.stdout)['payload']['result']['judgments']
        assert len(js)==len(questions) and all(j['satisfied'] or j['verdict']=='refuted' for j in js)
        commands=''.join(('prove ' if j['satisfied'] else 'refute ')+q+'\n' for q,j in zip(questions,js))
        v=test('Returned'+chart,source+commands)
        assert Path('Returned'+chart+'.obl').read_bytes()==(source+commands).encode()
        print('program',sha((source+commands).encode()))
        silent=[[a for a in range(256) if all(v['d'+str(i)][a]==0 for i in q)] for q in bank]
        assert all((s==[0])==j['satisfied'] for s,j in zip(silent,js))
        assert all(len(s)==2 for s in silent[10:])
        print('lost-mask witnesses', [s[1] for s in silent[10:]])
        for m in range(1,5):
            k=next(1+n//m for n in range(0,10,m) if js[n]['satisfied'])
            assert k==1+(8+m-1)//m
            p=[len(silent[m*j]) for j in range(k)]
            assert p==[2**max(0,8-j*m) for j in range(k)]
            print('m',m,'contacts',k,'post-contact hidden grade counts',p,'last twin',silent[m*(k-2)][1])
