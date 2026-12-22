import re,collections,json,glob
for kw,reg in [('phantom','phantom codes?|phantomness'),('fermion','non[- ]?gaussianity|non[- ]?gaussian |fermionic convolution'),('wyner','common information|common entropy'),('reversible','quantum finite automata|one-way quantum automata|reversible finite automata'),('graph','Kneser|projective rank|orthogonal rank|zero-error')]:
 r=json.load(open('sources/'+kw+'.json'))['data']
 print(kw,r['total'])
 for a in r['results']:
  if re.search(reg,a['title'] if kw!='phantom' else a['abstract'],re.I):print(a['id'].split('/')[-1],a['title'][:89])
