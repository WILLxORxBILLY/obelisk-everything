"""Polarity checks and a reference reversal on real packet codes."""
import os,json,subprocess,re,hashlib,runpy,tempfile,sys
from pathlib import Path
assert __debug__
for name,n,old,new in [
    ('Bundle',112,'compare(k45,here)','compare(k4,here)'),
    ('Pairs',84,'compare(k7,here)','compare(k4,here)'),
    ('Flex',190,'compare(k2,here)','compare(k4,here)'),
    ('Future',8,'other(one,r1)','other(one,r2)'),
    ('Latch',11,'compare(p1,y)','compare(p1,x)')]:
    print(name)
    src=Path(name+'.obl').read_text();receipt=Path(name+'.json');expected=n
    h=lambda x:hashlib.sha256(x).hexdigest()
    neg=re.sub('^(prove|refute) ',lambda m:'refute 'if m[1]=='prove'else 'prove ',src,flags=re.M)
    bad=src.replace(old,new)
    cases=[src,neg,bad]
    def verify(text,r):
        d=r['payload'];assert d['input']['source_sha256']==h(text.encode())
        assert r['sha256']==h(json.dumps(d,sort_keys=True,separators=(',',':')).encode())
        js=d['result']['judgments']
        assert len(js)==expected
        misses=[j['index']for j in js if not j['satisfied']]
        if text==bad:assert misses
        else:assert misses==([]if text==src else list(range(expected)))
        return js,misses
    if '--full' in sys.argv or '--build'in sys.argv:
        with tempfile.TemporaryDirectory(dir=os.environ['WORKDIR'])as t:
            t=Path(t);e=t/'peer.py'
            e.write_bytes(subprocess.check_output(['git','show','1475e4a11c57b94db32cf903e258cd79c440ddac:algorithm-20261223/checks/obl_eval2.py']))
            assert h(e.read_bytes())=='4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0'
            Prog=runpy.run_path(str(e))['Prog'];actual=[]
            for text in cases:
                f=t/'input.obl';f.write_text(text)
                cmd=[Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang','run',f]
                a,b=[subprocess.run(cmd,capture_output=True) for _ in range(2)]
                assert a.stdout==b.stdout and a.returncode==b.returncode==2*(text!=src)
                actual.append(json.loads(a.stdout));js,misses=verify(text,actual[-1])
                assert [r[:3]for r in Prog(text).run()]==[(j['head'],j['mode'],j['satisfied'])for j in js]
            if '--build'in sys.argv:receipt.write_text(json.dumps(actual,separators=(',',':'))+'\n')
            assert json.load(open(receipt))==actual
    for text,r in zip(cases,json.load(open(receipt)),strict=True):
        js,misses=verify(text,r)
        print(h(text.encode()),len(js),'failed',misses if len(misses)<expected else 'all')
