"""Polarity checks and a reference reversal on real packet codes."""
import os,json,subprocess,re,hashlib,runpy,tempfile,sys
from pathlib import Path
assert __debug__
src=Path('ReturnContrast.obl').read_text()
h=lambda x:hashlib.sha256(x).hexdigest()
neg=re.sub('^(prove|refute) ',lambda m:'refute 'if m[1]=='prove'else 'prove ',src,flags=re.M)
bad=src.replace('read h1 = other(answer,d1)','read h1 = other(answer,c1)')
cases=[src,neg,bad]
def verify(text,r):
    d=r['payload'];assert d['input']['source_sha256']==h(text.encode())
    assert r['sha256']==h(json.dumps(d,sort_keys=True,separators=(',',':')).encode())
    js=d['result']['judgments']
    assert len(js)==68
    misses=[j['index']for j in js if not j['satisfied']]
    if text==bad:assert len(misses) in range(1,8) and 23 in misses
    else:assert misses==([]if text==src else list(range(68)))
    return js,misses
if '--full' in sys.argv or '--build'in sys.argv:
    with tempfile.TemporaryDirectory()as t:
        t=Path(t);e=t/'peer.py'
        e.write_bytes(subprocess.check_output(['git','show','5916a44cee81ec9ebc35de7abfbc3126b5c01e90:algorithm-20261223/checks/obl_eval2.py']))
        assert h(e.read_bytes())=='4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0'
        Prog=runpy.run_path(str(e))['Prog'];actual=[]
        for text in cases:
            f=t/'input.obl';f.write_text(text)
            cmd=[Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang','run',f]
            a,b=[subprocess.run(cmd,capture_output=True) for _ in range(2)]
            assert a.stdout==b.stdout and a.returncode==b.returncode==2*(text!=src)
            actual.append(json.loads(a.stdout));js,misses=verify(text,actual[-1])
            assert [r[:3]for r in Prog(text).run()]==[(j['head'],j['mode'],j['satisfied'])for j in js]
        if '--build'in sys.argv:Path('contrast.json').write_text(json.dumps(actual,separators=(',',':'))+'\n')
        assert json.load(open('contrast.json'))==actual
for text,r in zip(cases,json.load(open('contrast.json')),strict=True):
    js,misses=verify(text,r)
    print(h(text.encode()),len(js),'failed',misses if len(misses)<68 else 'all')
