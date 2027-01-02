# tracker #83 review probe (starscream): block-by-block comparison of the contract at HEAD^ and HEAD.
import json, subprocess, sys
W = sys.argv[1]
g = lambda r: subprocess.run(['git','-C',W,'show',f'{r}:.github/scripts/research_contract.current-edition.json'],capture_output=True,text=True,check=True).stdout
a, b = json.loads(g('HEAD^')), json.loads(g('HEAD'))
print('keys before', len(a), list(a)); print('keys after', len(b), list(b))
for k in b:
    if k not in a: print('NEW', k); continue
    print('same' if json.dumps(a[k],sort_keys=False)==json.dumps(b[k],sort_keys=False) else 'CHANGED', k)
ca, cb = a['checkedDocuments'], b['checkedDocuments']
print('checkedDocuments changed fields:', [f for f in set(ca)|set(cb) if ca.get(f)!=cb.get(f)])
print('byTopFolder diff:', {k:(ca['byTopFolder'].get(k),cb['byTopFolder'].get(k)) for k in set(ca['byTopFolder'])|set(cb['byTopFolder']) if ca['byTopFolder'].get(k)!=cb['byTopFolder'].get(k)})
print('roundtrip bytes equal:', json.dumps(b, indent=2, ensure_ascii=False)+'\n' == g('HEAD'))
print('frozen contract unchanged:', subprocess.run(['git','-C',W,'diff','--quiet','HEAD^','HEAD','--','.github/scripts/research_contract.json']).returncode==0)
print('tc023 vs tc025 key sets:', sorted(b['tc023Refresh']), sorted(b['tc025Refresh']))
