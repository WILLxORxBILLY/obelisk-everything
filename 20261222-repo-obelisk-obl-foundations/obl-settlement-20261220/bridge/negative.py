from check import run,D,json,re
p=(D/'Bank00.lean').read_text()
q=re.search(r'^theorem j1 : build2 .* 0 = false := by decide \+kernel$',p,re.M)
assert q
s=p[:q.end()]+'\nend '+re.findall('namespace (S[0-9a-f]+)',p[:q.start()])[-1]+'\n'
results={}
for key,repl in [('control',' 0 = false'),('polarity',' 0 = true'),('budget',' 1 = false')]:
 r=run(['--stdin'],(s[:q.start()]+s[q.start():].replace(' 0 = false',repl)).encode())
 assert (r.returncode==0)==(key=='control')
 if key!='control':assert 'decide' in r.stdout.decode() and 'false' in r.stdout.decode()
 results[key]={'returncode':r.returncode,'output':r.stdout.decode()}
(D/'negative.json').write_text(json.dumps(results,indent=1)+'\n')
