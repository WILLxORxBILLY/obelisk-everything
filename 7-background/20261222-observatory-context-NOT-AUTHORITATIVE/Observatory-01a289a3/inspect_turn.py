from review import *
import sys
for arg in sys.argv[1:]:
 k,start,n=arg.split(':');s=[r[-1]for r in rows(k) if r[1]=='A'][-1]
 s=re.sub(r'\]\(.*?\)',']',s);i=s.find(start);print(k,s[i:i+int(n)])
