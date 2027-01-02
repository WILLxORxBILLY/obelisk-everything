# print only user text turns (non tool results), drop system notifications
import re,sys,glob
for f in sys.argv[1:]:
    t=open(f).read()
    parts=re.split(r'\n(?=\[20\d\d-\d\d-\d\dT[\d:]+ (?:USER|ASSISTANT|SYSTEM)\])',t)
    print('#####',f)
    for p in parts:
        p=p.strip()
        if ' USER]' in p[:40] and 'SYSTEM NOTIFICATION' not in p and '[Image:' not in p[:60]:
            print(p[:3000]); print()
