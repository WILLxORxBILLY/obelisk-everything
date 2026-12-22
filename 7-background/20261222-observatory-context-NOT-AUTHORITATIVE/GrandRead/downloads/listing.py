from pathlib import Path as P
import json,collections,os,re,zipfile
a=json.load(open('downloads/coverage.json'))['entries']
b=json.load(open('../house-29203/downloads/coverage.json'))['entries']
old={x['sha256']for x in b if 'sha256'in x}
d={};groups=collections.defaultdict(set)
for r in a:
 if 'sha256'in r:
  h=r['sha256'];d.setdefault(h,r['path']);groups[re.split('::|/',r['path'])[0]].add(h)
if __name__=='__main__':
 print(len(old),len(d),len(set(d)-old))
 print(collections.Counter(P(p).suffix for p in d.values()).most_common(20))
 for g,hashes in sorted(groups.items(),key=lambda kv:-len(kv[1]-old))[:24]:print(g[:65],len(hashes),len(hashes-old))
