from downloads.primary import read
import tempfile,json,sys,subprocess,pathlib
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
a=[]
for x in json.load(open('downloads/native.json')):
 if x['receipt']:continue
 b=read(x['path']);assert kernel.sha(b)==x['digest']
 with tempfile.NamedTemporaryFile(dir='.',suffix='.obl') as f:
  f.write(b);f.flush()
  p=subprocess.run([kernel.EXE,'run',f.name],capture_output=True,timeout=12)
  assert p.returncode==2
  a.append(dict(**x,exit=p.returncode,why=p.stderr.decode().strip()))
pathlib.Path('downloads/rejected.json').write_text(json.dumps(a,indent=1))
