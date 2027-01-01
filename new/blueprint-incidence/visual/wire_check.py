"""Cross-check the explorer's exact bit strings against the sibling compiler."""
from pathlib import Path
import json
import os
import subprocess
import sys

root=Path(__file__).resolve().parent
code="""
const E=require('./engine.js'), D=require('../evidence/local.json')
const cases=[]
for(let m=1;m<=8;m++){
 for(let name of ['mixed','cuts','terminal','all']){
  const cfg=E.fixture(name,m)
  cases.push(E.wire(cfg,E.solve(D,cfg,1)))
 }
 for(let i=0;i<16;i++){
  const cfg=E.range(m).map(j=>{
    const v=((i+3)*(j+7)*3917+111*j)%131072
    return {t:v&127,s:v>>7}
  })
  cases.push(E.wire(cfg,E.solve(D,cfg,1)))
 }
}
console.log(JSON.stringify(cases))
"""
pairs=json.loads(subprocess.check_output(['node','-e',code],cwd=root))
data=''.join(v['input']+'\n' for v in pairs)
output=subprocess.check_output([sys.executable,'-B','../compiler/path.py'],cwd=root,
        input=data,text=True,env={**os.environ,'DEST':str(root.parent)})
assert output.splitlines()==[v['output'] for v in pairs]
print(len(pairs),'explorer packets agree bit-for-bit with compiler/path.py')

