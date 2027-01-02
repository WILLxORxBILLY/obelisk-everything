from scans import *
from collections import defaultdict
import glob
terms={
 'Code':'phantom code|permutation.*CNOT|transversal.*Clifford|permutation.*CSS|self.dual CSS|stabilizer code.*automorph|CSS.*check weight',
 'Operator':'quadrics?.*Pauli|Pauli.*quadric|Pauli.*(realiz|shell|contextual|constraint|commut|uniqueness)|unitar.*(anticommut|routing)|commutat.*(spin|Clifford)|contextual.*(degree|cell|Pauli)|Bell sampl|Clifford.*(entropy|contract)|fermioni.*(Gaussian|convol|entropy|magic|hypercontract|contrast)|Jordan.Wigner.*entropy|commutation index',
 'Channel':'resolvability|Wyner|common information|Sibson|channel simulat|informationally degrad|majorana.*(stor|compress|memory)|reversible predict|conditional R[eé]nyi|R[eé]nyi.*(conditional|marginal|information|nonadditiv)|genuine multi.entropy|Kramers.Wannier|noninvertible.*MPO|minimum (output|rank).*channel|quantum.*(side information|domination)',
 'Other':'symplectic.*(block|quadric)|blocked.*(simplex|quadric)|Hadamard.*(simplex|memory)|parity.*(margin|measurement|Wyner|common information)|hypercontractivity.*(quantum|fermion)|GHZ.*simulat|directed.*cycle.*(parity|complexity)|multiplicative complexity|binary.*(adaptiv|feedback).*channel|Fisher.*(commut|contrast|threshold)|reversible.*(transduction|automata|transducer)|phase retrieval.*(quadratic|stability)|pure.state.*(identif|tomograph|discrimina)|non.?Gaussianity|marginal.*entangle|anisotropic.*(information|metrology)'}
pats={k:re.compile(v,re.I) for k,v in terms.items()}
a={}
for n in ['2','3','']:
 for r in table('Cited'+n+'.csv'):
  if r['OpenAlex'] or r['arxiv'] not in a:a[r['arxiv']]=r
print('oa',len(a),sum(bool(r['OpenAlex']) for r in a.values()),[k for k,r in a.items() if not r['OpenAlex']])
for i,r in a.items():
 if r['OpenAlex']:continue
 u='https://api.openalex.org/works/https://doi.org/10.48550/arXiv.'+i
 try:
  j=json.loads(subprocess.check_output(['curl','-sSL','--max-time','12',u]));r.update({'OpenAlex':j['id'],'source':j['title'],'cited':j['cited_by_count']})
 except:continue
with open('CitedWorks.csv','w') as f:
 w=csv.DictWriter(f,fieldnames=list(next(iter(a.values()))));w.writeheader();w.writerows(a.values())
f,w=rows('Neighbors','channel url date title seed_or_category topic')
g,v=rows('Watch','channel url date title seed_or_category topic')
seen=set();count=Counter();hit=Counter()
def add(n,u,date,t,q):
 if not t or not u or (n,u) in seen or excluded.search(t):return
 seen.add((n,u));count[n]+=1;match=' '.join(k for k,p in pats.items() if p.search(t))
 d=[n,u,date,t,q,match];w.writerow(d)
 if match:hit[n]+=1;v.writerow(d)
for n in ['2','3','']:
 for r in table('Citing'+n+'.csv'):add('OpenAlex',r['doi'] or r['OpenAlex'],r['date'],r['title'],r['seeds'])
for r in table('Deposits.csv'):add('DataCite',r['doi'],r['registered'][:10],r['title'],r['route'])
for p in sorted(glob.glob('work/arxiv-*/titles.json')):
 for k,(t,c) in json.loads(P(p).read_text()).items():add('arXiv','https://arxiv.org/abs/'+k,'2026-12',t,' '.join(c))
for r in table(sorted(glob.glob('work/arxiv-*/updates.csv'))[-1]):add('Revisions',r['url'],r['updated'],r['title'],r['posted'])
print(count,hit)
