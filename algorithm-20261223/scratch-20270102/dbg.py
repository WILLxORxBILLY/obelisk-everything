import itertools
n=33
def cover(S): s=set(S); return len(s|{(t+1)%n for t in s})
crit=lambda S: cover(S)>=32
for u,v in itertools.combinations(range(n),2):
    omit={(u-1)%n,u,(v-1)%n,v}; S=tuple(t for t in range(n) if t not in omit)
    bad=[x for x in sorted(omit) if not crit(tuple(sorted(set(S)|{x})))]
    if crit(S) or bad: print(u,v,sorted(omit),"crit",crit(S),"adding keeps failing:",bad); break
