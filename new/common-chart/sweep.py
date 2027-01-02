"""A fixed, unlabelled test on every chart. Status inferred by Rust before any oracle checks."""
from test import *
import os,subprocess,hashlib
guard=Path('native/Preserved.obl').read_text().splitlines()
assert guard[6]=='read nil = other(va,va)'
def verify(C):
    joint=hashlib.sha256();counts=Counter()
    for t in C:
        decl=['read v'+n+' = '+str([par(a&x)for x in t])for n,a in zip('abcde',P+[8])]
        program=('\n'.join([guard[0],*decl,*guard[6:-1]])+'\n').encode()
        res=subprocess.run([os.environ['B'],'run','/dev/stdin'],input=program,capture_output=True)
        assert res.returncode in (0,2),res.stderr
        p=json.loads(res.stdout)['payload'];v=p['result']
        assert p['input']['source_sha256']==hashlib.sha256(program).hexdigest()
        label=all(move(t,a)==t for a in P)
        assert (res.returncode==0)==label==v['all_satisfied']
        assert [u['satisfied']for u in v['judgments']]==[label,label]
        for k,f in [('bad',cheap),('alarm',strong)]:
            u=bytes(v['values'][k])
            assert u==bytes(f(read(x,P+[8])) for x in t)
            joint.update(u)
        counts[label]+=1
    print('Rust atlas sweep, fixed zero assertions',counts[True],'accept',counts[False],'reject, row digest',joint.hexdigest())
if __name__=='__main__':verify(charts())
