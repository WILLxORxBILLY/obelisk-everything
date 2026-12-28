from pathlib import Path as P
import json,hashlib,sys,os,subprocess
def call(*a):subprocess.run([sys.executable,'-B',*a],check=True,env={**os.environ,'PYTHONPATH':'../Grand150'})
call('../Grand150/hermes.py')
for i in range(1,5):P('end-H'+str(i)).write_bytes(P('delta-H'+str(i)).read_bytes())
a=json.load(open('end.json'))
for r in a['rows']:
 p=P('end-'+str(r['i']));s=P('src/'+str(r['i'])).read_bytes()+(p.read_bytes()if p.exists()else b'')
 assert hashlib.sha256(s).hexdigest()==r['hash']
call('../Grand150/trace.py','end')
b=json.load(open('timeline.json'))
t={k:sum(x['cases']for x in b if str(x['n']).startswith(k))for k in ['L','H']}
print(a['cut'],sum(x['local']for x in a['rows']),sum(x['inherited']for x in a['rows']),sum(x['masked']for x in a['rows']),t)
