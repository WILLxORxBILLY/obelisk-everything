"""Post-score census on complete pooled fibres, kept apart from the frozen trial."""
from extension import *
result=[]
for obs in range(16):
 group=[x for x in range(1024) if pooled(x)==obs]
 item=solve(group)
 print(obs,item.get('bound'),item.get('depth'),item.get('search'),flush=True)
 result.append(item)
(D/'full.json').write_text(json.dumps(result,separators=(',',':'))+'\n')
