from world import *
def scan(f,s,word,t):
    for x in f:s&=~hits[x]
    if not t:
        count[s.bit_count()]+=1
        return
    for j,g in enumerate(moves(f)):scan(g,s,word+str(j),t-1)
for t in (4,5,6):
    count=Counter()
    scan(start,allS,'',t)
    print(t,min(count),count[0],len(count))
