import json
D=json.load(open('build.json'))
for plan in ['fixed','adaptive']:
 for j,ids in D['plans'][plan]:
  t=D['templates'][j]
  print(j,len(ids),len(t['code']))
  for i,g in enumerate(ids):print(g,t['actors'][i]if j!=2 else 0)
  for m,x in t['code']:print(m,x)
