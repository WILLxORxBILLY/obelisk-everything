import json,re
from pathlib import Path
def rows(k):return json.loads(next(Path('sessions').glob(k+'*.js')).read_text()[5:-1])
if __name__=='__main__':
 for x in json.load(open('manifest.json'))['records']:
  a=rows(x['id']);f=[v[-1] for v in a if v[1]=='A']
  print(x['id'][:8],x['name'][:17],re.sub(r'\s+',' ',(f or [a[-1][-1]])[-1])[:220])
