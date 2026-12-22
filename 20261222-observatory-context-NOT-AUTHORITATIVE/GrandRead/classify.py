from inventory import *
for i,q in pull():
 if i not in red:continue
 terms=['crypto','cryptanaly','rsa|factoring','discrete log|elliptic curve|ECDLP','P\\s*(?:versus|[=!≠]|vs\\.?)\\s*NP','SAT |3SAT|hardness|NP-hard|NP.complet|circuit lower','attack|sha-?256|security|key recovery','observatory|otherness|scope|claim|repo','evolution|biology|quantum|life|geometry|axiom|physics|wave|phase|ontolog|memory|econom|truth|history|machine learning']
 for term in terms:
  ns=[str(k)for k,(o,t,l,r,s)in enumerate(q,1) if l.startswith(str(i)+'.') and re.search(r'\b(?:'+term+')',s,re.I)]
  if ns:print(i,term[:10],len(ns),','.join(ns)[:165],ns[-1])
