import json,re,csv,collections
from pathlib import Path
topics={
'01':r'common information|channel synthesis|Sibson|Wyner|common randomness|distributed simulation|Rényi mutual',
'02':r'linear constraint system|magic square|non.?local games?|pauli (operator|representation|strategy)|Clifford (group|analysis|synthesis)',
'03':r'phase retrieval|symmetric bilinear maps|phase.?less measurement|Veronese embedding',
'04':r'Fisher information|Lya[p]+unov equation|commutator resolvent|optimal Gaussian (readout|measurement)|quantum metrology|Fisher loss',
'05,14':r'Pauli geometr|quadratic space|polar space|triality|erasure pattern|stopping sets?|Pauli product|Clifford generator|symplectic polar|Pauli tomograph',
'06':r'almost commut|anticommut|anti-commut|overlapping qubit|binary shift|Pauli test|dimension witness|self.testing',
'07':r'controlled sensing|noisy quer|feedback cod|channel with feedback|BSC with|binary symmetric channel|noisy (binary )?search|adaptive hypothesis|20 questions',
'08':r'Hadamard matri|cross.polytope|nested polytop|nonnegative rank|non-negative rank|simplex embedding',
'09':r'quadrics?|supersaturation|cut enumerator|maximum cuts?|Hamming (sphere|layer)|Krawtchouk',
'10,11':r'Koopman|lumpab|lumping|closure of (moment|observ)|exact closure|finite.time prediction|Markov parameter|reversible autom|reversible computing|reversible simulation|measure.once quantum',
'12,15':r'transfer function|inverse heat|identifiab.*interaction|hypergraph reconstruction|moment problem|hemispher|homodyne|Gaussian graphical|binary tomography|active sensing',
'13':r'GHZ|Greenberger|sequential (Bell|nonlocal)|nondemolition measurement',
'16':r'hypercontract|multiplicative complexity|XOR.AND|Hamiltonian cycle|Fermi.*entropy|Boolean circuit lower|matrix Clifford|fermionic semigroup',
'other':r'Borromean|Dijkgraaf|multi.entrop|multi.?infor|zesting|gauging|Bell sampling|Pauli measure|uniquely determin|pure state tomograph|stabilizer (rank|extent)|contextuali|binding entangle|additivity violation|PPT entangl|optimal reference|Rényi divergence|G.crossed|positive partial transpose|braided fusion|twisted double|quantum memor'}
a=json.load(open('work/titles.json'))
b={};hits=collections.Counter()
for l in open('work/new.jsonl'):
 cat,k,t,ab=json.loads(l);b[k]=(t,ab)
print('monthly/recent union',len(a),'new union',len(b),'abstracts',sum(bool(ab) for t,ab in b.values()),'total',len(set(a)|set(b)))
with open('Recency.csv','w') as f:
 w=csv.writer(f);w.writerow(['arXiv','title','listing','text screened','possible topic'])
 for k in sorted(set(a)|set(b)):
  t,cats=a.get(k,['',[]]);t,ab=b.get(k,(t,''));z=[c for c,p in topics.items() if re.search(p,t+' '+ab,re.I)]
  depth='Title and abstract' if ab else 'Title'
  w.writerow(['https://arxiv.org/abs/'+k,t,' '.join(cats)+(' Dec18' if k in b else ''),depth,' '.join(z)])
  if z:hits.update([depth])
  if z and k in b:print(k,' '.join(z),t[:93])
print(hits)
