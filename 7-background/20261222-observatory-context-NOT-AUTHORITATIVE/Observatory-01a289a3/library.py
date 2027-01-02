from pathlib import Path as P
import json,ast
H=P('../house-29203');s=(H/'server.py').read_text().splitlines()
def pairs(n):return ast.literal_eval(s[n-1].split(' in ',1)[1].split(' if ')[0].rstrip('}):'))
books=[('Grand Plan',H/'Grand-Plan.md'),('Otherness and charge',H/'Otherness.md'),('Concordance',H/'Concordance.md'),('Codex register',H/'continuation/codex/Inventory.md'),('Open problems',H/'Open.md'),('Study index',H/'Studies.md'),('Fusion and gauging',H/'open-fusion/Report.md'),('Quantum information',H/'open-info/Report.md'),('Revisions',H/'open-ledger/Report.md')]
books+=[(k,H/d/'Report.md')for k,d in pairs(79) if (H/d/'Report.md').is_file()]
books+=[(k,P('../convergence-29203')/(k+'.md')) for k in pairs(80)]
books+=[('Compiled results',H/'Assembly.md')]
for n in (83,85):books.extend((k,H/'continuation'/(d+'.md'))for k,d in pairs(n))
for name in ('concord','convergence'):
 q=H/'continuation'/name
 books.extend((k,q/(d+'.md'))for k,d in json.load(open(q/'books.json')))
books.extend((k,H/'network'/d) for k,d in [('One permission bit','Network.md'),('Latest','Latest.md'),('Proof network','formal/Argument.md'),('Query concordance','concord/Concordance.md')]+pairs(96))
books.extend((k,H/'network/meaning'/d/'Read.md') for d,k in pairs(98) if (H/'network/meaning'/d/'Read.md').exists())
if __name__=='__main__':
 print(len(books),sum(p.stat().st_size for _,p in books if p.exists()),[(i,n) for i,(n,p)in enumerate(books)if not p.exists() or i in [110,119,131]])
 print([k for k,p in books[57:76]])
