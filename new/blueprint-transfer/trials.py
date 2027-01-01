"""Replay and audit all closed requests. Every native judgment is inverted separately."""
import json, re, sys, io, tempfile, argparse, zipfile, subprocess as sp
from concurrent.futures import ThreadPoolExecutor
from collections import Counter,defaultdict
from pathlib import Path
import hashlib
BASE=Path(__file__).resolve().parent
def digest(b):return hashlib.sha256(b).hexdigest()
if not __debug__:raise RuntimeError('Assertions must be enabled')
def dump(x):
    return json.dumps(x,sort_keys=True,separators=(',',':')).encode()
def record(path,data,write):
    if write:(BASE/path).write_bytes(data)
    assert (BASE/path).read_bytes()==data,path
def run(exe,path,src,bad=()):
    path.write_bytes(src)
    proc=sp.run([exe,'run',path],capture_output=True)
    assert proc.returncode==(2 if bad else 0),(path,proc.returncode,proc.stderr[:300],proc.stdout[:200])
    data=json.loads(proc.stdout)['payload']
    assert data['input']['source_sha256']==digest(src)
    result=data['result']
    assert tuple(j['index'] for j in result['judgments'] if not j['satisfied'])==tuple(bad),(path,bad)
    return result
def trial(exe,src,label,fail=()):
    with tempfile.TemporaryDirectory() as tmp:
        path=BASE.__class__(tmp)/(label+'.obl')
        res=run(exe,path,src,fail)
        flips=[]
        js=list(re.finditer(rb'^(prove|refute)\b',src,re.M))
        assert len(js)==len(res['judgments'])>0
        for i,m in enumerate(js):
            inv=src[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+src[m.end():]
            bad=sorted(set(fail)^{i})
            other=run(exe,path,inv,bad)
            assert other['values']==res['values']
            flips.append(digest(inv))
        return res,dict(label=label,bytes=len(src),src=digest(src),values=digest(dump(res['values'])),
                        failed=list(fail),flips=flips)
def rank(v):
    basis={}
    for x in v:
        while x:
            i=x.bit_length()-1
            if i not in basis:
                basis[i]=x
                break
            x^=basis[i]
    return len(basis)
