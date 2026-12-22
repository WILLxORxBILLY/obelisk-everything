import subprocess,json,sys
p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=b'x=1.25\ny=true\nz=1979-05-27T07:32:00z',capture_output=True)
assert p.returncode==0,p.stderr
v=json.loads(p.stdout)
assert v['x']=={'type':'float','value':'1.25'}
assert v['z']=={'type':'datetime','value':'1979-05-27T07:32:00Z'}
for data in [b'x=01',b'x=\xff']:
 p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=data,capture_output=True)
 assert p.returncode!=0 and not p.stdout
print('Passed 3 CLI integration checks')
