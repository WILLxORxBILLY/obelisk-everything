from works import *
import urllib.parse
r=read('Papers.csv');out=[]
for x in r:
 for k in ['source','companion']:
  s=x[k]
  if not s:continue
  if s.startswith('https://'):
   assert urllib.parse.urlsplit(s).hostname=='github.com'
   out.append([x['id'],k,s,'GitHub reference','']);continue
  f=Path(s);assert f.is_file(),f
  h=hashlib.sha256()
  with f.open('rb') as stream:
   for block in iter(lambda:stream.read(262144),b''):h.update(block)
  out.append([x['id'],k,s,f.stat().st_size,h.hexdigest()])
save('Locations.csv',out,'id role location bytes sha256')
print('All sources and companions:',len(out),'external',sum(1 for a in out if not a[-1]),'local',sum(1 for a in out if a[-1]))
m={a[0]:a[-1] for a in out if a[1]=='source'}
print('Changed MS files:',[x['id'] for x in read('manuscripts/comparison.csv') if m[x['id']]!=x['source_sha256']])
print('distinct primary local hashes',len(set(m.values())-{''}))
