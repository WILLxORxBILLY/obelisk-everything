from menu import *
data={'START':list(start),'ABSENT':[allS^hits.get(v,0) for v in V],
      'FORMS':[sum(B(a,v)<<v for v in V) for a in V],
      'SUPPORTS':[sum(1<<v for v in g) for g in L],'CHARGED':charged}
s=Path('Joint.in').read_text()
for k,v in data.items():s=s.replace('@'+k+'@',str(v))
(D/'Joint.lean').write_text(s)
