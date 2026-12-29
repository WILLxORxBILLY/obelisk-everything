"""Observe both the agreement of outcomes and the native type distinction."""
from pathlib import Path
import json,os,subprocess,sys


def run(path):
    return subprocess.run([os.environ['B'],'run',str(path)],text=True,capture_output=True)


source=Path('Interface.obl')
base=run(source)
assert base.returncode==0
v=json.loads(base.stdout)['payload']['result']['values']
assert v['u']['kind']=='port' and v['edge']['kind']=='line'
assert v['v']==v['w'] and v['v']['kind']=='profile'
assert v['v']['item_representatives']==['a'] and v['v']['answers']==[0,1]
print('native u',v['u']['kind'],'v and w',v['v'])
for which in ('v','w'):
    f=Path(sys.argv[1])/('bad-'+which+'.obl')
    f.write_text(source.read_text().replace('line(u,b)',f'line({which},b)'))
    r=run(f)
    assert r.returncode!=0 and 'generated profiles are not boundary ports' in r.stderr
    print(f'line({which},b) rejected as a profile endpoint')
