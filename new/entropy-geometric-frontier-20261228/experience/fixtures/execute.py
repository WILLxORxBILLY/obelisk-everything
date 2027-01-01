"""Recheck the actual pinned programs, all their reversed judgements and the phase-two cross tests."""
from pathlib import Path
from tempfile import TemporaryDirectory
import runpy,hashlib,subprocess,sys
if not __debug__:raise RuntimeError
def digest(b):return hashlib.sha256(b).hexdigest()
def matches(p):return p.endswith(('.obl','/obl_eval2.py','/native/native.py'))
root=Path(__file__).resolve().parent
with TemporaryDirectory()as td:
    td=Path(td)
    for line in (root/'pins.txt').read_text().splitlines():
        key,s=line.split()
        data=subprocess.check_output(['git','show',key])
        assert digest(data)==s
        if matches(key):(td/Path(key).name).write_bytes(data)
    run=runpy.run_path(str(td/'native.py'))['run']
    Prog=runpy.run_path(str(td/'obl_eval2.py'))['Prog']
    for i in (6,8):
        (td/('Roles%d.obl'%i)).write_bytes((root/('Roles%d.obl'%i)).read_bytes())
    (td/"Seed.obl").write_bytes((root/"Seed.obl").read_bytes())
    for f in sorted(td.glob('*.obl')):
        src=f.read_text();res=run(f,td);n=len(res['judgments'])
        prog=Prog(src);answers=prog.run()
        assert len(answers)==n and all(ok is True for _,_,ok,_ in answers),answers
        table={k:v for k,v in res['values'].items() if isinstance(v,list)}
        assert {k:v for k,(typ,v) in prog.env.items() if typ=='col'}==table
        if f.name=='Actual8.obl':
            # Replace one named actor by its equal-profile counterpart.
            assert src.count('t5 = turn(e5,left)')==1
            clone=td/'substitution.test'
            clone.write_text(src.replace('t5 = turn(e5,left)','t5 = turn(u5,left)'))
            substituted=run(clone,td)
            assert {k:v for k,v in substituted['values'].items() if isinstance(v,list)}==table
            print("Equal-profile substitution at preparation left all read columns unchanged")
            def unpack(name):
                return [sum(x<<i for i,x in enumerate(bits))for bits in zip(*(table[name+'b'+str(k)]for k in range(8)),strict=True)]
            assert unpack('cuts')==[103,39,39]*2
            assert unpack('outputbank')==([103,71,7,39]*3+[16]+[103,71,7,39]*3+[22]),unpack('outputbank')
            assert unpack('reversed')==[0]*len(unpack('reversed'))
        if f.name in ('Joint.obl','Twin.obl'):
            assert table['historic']==table['historicgoal']
            assert table['flag']==table['expected'] and all(table['undo'])
        if f.name.startswith('Roles'):
            assert all(len(table['b'+str(j)])==114 and not any(table['b'+str(j)])for j in range(n))
        changed=td/'FalseControl.test'
        k=0
        lines=src.splitlines()
        for i,L in enumerate(lines):
            if L.startswith(('prove ','refute ')):
                mod=lines.copy();mod[i]=('prove ' if L.startswith('refute')else 'refute ')+L.split(' ',1)[1]
                changed.write_text('\n'.join(mod)+'\n')
                bad=run(changed,td,k)
                assert bad['values']==res['values']
                k+=1
        assert k==n
        print(f.name,digest(f.read_bytes()),n,'judgments reversed individually,',len(table),'reads compared')
