"""Evaluate the memory-heavy straight-line controller in native row batches."""
from pathlib import Path
import json, re, sys, tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import require, WORK, invert
from intake import git
from banks import BIN
import subprocess as sp

oid='b0b85fd11d0ed060ae7efc2b709f9c188efb4e78'
lines=git('cat-file','blob',oid).decode().splitlines()
header=lines[:4]
reads={}
expected={}
for i,line in enumerate(lines[4:-2]):
    m=re.fullmatch(r'read (r\d+) = (.*)',line)
    require(m and m[1]==f'r{i}','unexpected syntax')
    name,expr=m.groups()
    if expr.startswith('['):
        v=json.loads(expr)
        require(len(v)==8192 and set(v)<={0,1},name)
        reads[name]=v
        expected[name]=int(''.join(map(str,v)),2)
    else:
        op,x,y=re.fullmatch(r'(other|change)\((r\d+),(r\d+)\)',expr).groups()
        expected[name]=expected[x]^expected[y] if op=='other' else expected[x]&expected[y]
require(len(reads)==15 and len(expected)==2823,'columns')
require(lines[-1]=='refute covers(r0,r2542)','query')
with tempfile.TemporaryDirectory(dir=WORK) as tmp:
    bank=Path(tmp)/'Controller.obl'
    def native(program):
        bank.write_text('\n'.join(program)+'\n')
        r=sp.run([BIN,'run',bank],capture_output=True,timeout=60)
        require(r.returncode==0,r.stderr[:200])
        return json.loads(r.stdout)['payload']['result']
    # Each command is a pointwise Boolean operation. Preserve ordering and
    # concatenate the original columns before asking the cross-row question.
    reconstructed={name:0 for name in expected}
    for start in range(0,8192,256):
        data=native(header+[f'read {k} = {v[start:start+256]}' for k,v in reads.items()]+lines[19:-1])
        for name in expected:
            vals=data['values'][name]
            require(len(vals)==256,name)
            reconstructed[name]=(reconstructed[name]<<256)|int(''.join(map(str,vals)),2)
    require(reconstructed==expected,'independent circuit disagreement')
    def digits(name):
        return list(map(int,format(reconstructed[name],'08192b')))
    answer=native(header+[f'read {name} = {digits(name)}' for name in ('r0','r2542')]+[lines[-1]])
    require(answer['all_satisfied'] and invert(bank,answer)==1,'control')
    print('PASS 2823 columns on 8192 cases',answer['judgments'][0]['evidence'])
