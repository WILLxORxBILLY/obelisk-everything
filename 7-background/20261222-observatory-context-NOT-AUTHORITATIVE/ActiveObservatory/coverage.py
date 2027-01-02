import json,csv,collections
A=json.load(open('scope.json'))['rows']
D={r['id']:r for r in A}
P=collections.defaultdict(list)
for k,s,l,o,e,t,u in csv.reader(open('positions.tsv'),delimiter='\t'):P[k].append(o)
def prefix(r):
 if 'parent' not in r:return 0
 return prefix(D[r['parent']])+sum(o!='export' and int(o)<r['stop'] for o in P[r['parent']])
print(sum(prefix(r)for r in A),sum('parent'in r for r in A))
with open('Roster.md','w') as f:
 print('# Sessions on 20 December 2026\n\n|Session|Study|Segments|Local|Inherited|\n|---|---|---:|---:|---:|',file=f)
 for r in A:
  k=r['id']
  print(f"|[{r['title']}](codex://threads/{k})|{r['prior'] or '—'}|{len(r['segments'])}|{len(P[k])}|{prefix(r)}|",file=f)
