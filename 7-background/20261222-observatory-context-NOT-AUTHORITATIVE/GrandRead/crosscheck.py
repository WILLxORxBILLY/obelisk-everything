from verify import *
results=[]
for name in ('Foundations2','Language2','Research2'):
 for key in ('weave','annex'):
  f=Path('pass/'+name+('-codes'if key=='weave'else'-annex'))
  if not f.exists():continue
  codes=[digest(p)for p in pages(key)]
  assert re.findall(r'[0-9a-f]{8}',f.read_text())==codes,(name,key)
  results.append(dict(chapter=name,input=key,pages=len(codes),result=hashlib.sha256(Path(name+'.md').read_bytes()).hexdigest(),source=hashlib.sha256(Path('history/'+key).read_bytes()).hexdigest(),codes=codes))
Path('integration.json').write_text(json.dumps(results,indent=1))
print([(r['chapter'],r['input'],r['pages'])for r in results])
