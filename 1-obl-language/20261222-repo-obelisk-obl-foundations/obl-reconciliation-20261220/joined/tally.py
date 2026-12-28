from inventory import *
stats=collections.defaultdict(collections.Counter);allRows=collections.defaultdict(set);groups={}
for x in csv.DictReader(open(D/'exports.tsv'),delimiter='\t'):
 p=x['file'];r=p.split('/');k=r[0] if r[0]=='Downloads' else r[1];a=stats[k]
 a[x['mode']]+=1
 if x['mode']=='directory':
  a[Path(p).suffix.lower()]+=1;continue
 if x['mode']=='page':groups.setdefault(k,set()).add(p);a['noText']+=int(x['sizeOrCount']=='0')
 allRows[k].add(x['digest'])
 for concept in ['obelisk','obl','owner','method','late']:
  a[concept]+=int(x[concept])
 if x['obl']=='1' and x['owner']=='1' and x['late']=='1' and k=='Downloads':print(p, (x['memberOrPage']or '')[:60])
for k,a in stats.items():
 a['uniqueBytes']=len(allRows[k]);a['pdfs']=len(groups.get(k,[]))
(D/'sizes.json').write_text(json.dumps(stats,indent=1))
print(stats)
