c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c
    assert c.count(a)==1,(c.count(a),a[:90]); c=c.replace(a,b)
i=c.index('- **182. '); j=c.index('**How this fits steps',i); c=c[:i]+open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/step182.md',encoding='utf8').read()+c[j:]
rep("so a thing comes at its depth (steps 90 and 176). *Supplied:* the net. That all goes at each beat is step 176's result.",'so a thing comes at its depth (steps 90 and 176). *Supplied:* the net. By decision 3 as corrected, the things hold no shared moment. So "beat" stands here for depth, a count of the steps of making that each thing has in itself, and the results need no more than that.')
rep("and by step 176 all that is ready goes at each beat (Maldacena session).","and by step 176 nothing that is ready waits (Maldacena session). Said without a shared moment, which the things do not hold: among the things at most n deep neither sign is ahead, for every n.")
rep("All such things are made in rounds (step 176). Then the two colours","All such things are made (step 176). Then the two colours")
rep("It gives a minus for the beats: step 182.","That order has a cone, and a minus: step 182.")
p=open('checks/PartAndWholeScan.py',encoding='utf8').read()
i=p.index("def between(s,t,x)"); p=p[:i]+'''siz=[1]*n; parts=[frozenset([i]) for i in range(n)]      # sizes, and what went into each thing
for i,j in made: siz.append(siz[i]+siz[j]); parts.append(parts[i]|parts[j]|{len(parts)})
assert not any(max(ex[u][0]-ex[v][0],ex[v][1]-ex[u][1])>siz[v]-siz[u] for v in range(len(T)) for u in parts[v]); print('never more links than the change of size')
acc={}
for v in range(len(T)):
    if dep[v]==3:
        for u in parts[v]:
            if dep[u]==0: acc.setdefault(max(ex[u][0]-ex[v][0],ex[v][1]-ex[u][1]),[]).append(sum(1 for w in parts[v] if w not in (u,v) and u in parts[w]))
print('things between a start item and a whole 3 deep, mean for each distance:',{k:round(sum(a)/len(a),2) for k,a in sorted(acc.items())},'| flat measure 7^2 - k^2:',{k:49-k*k for k in sorted(acc)})
'''
for a,b in (("kids=[[] for _ in range(n)]; done=set()","kids=[[] for _ in range(n)]; done=set(); made=[]"),("done.add((i,j)); k=len(T);","done.add((i,j)); made.append((i,j)); k=len(T);"),("Then: the places that lie between two things, beat by beat.","Then: the change of size against the links, and how many things lie between a part and a whole."),("all that is ready goes at each beat; 3 beats; every thing","all things up to 3 deep; every thing"),("(s, t the beats of u and v)","(s, t the depths of u and v)"),("'part at beat'","'part of depth'"),("', whole at beat'","', whole of depth'")):
    assert p.count(a)==1,a; p=p.replace(a,b)
t=open('STATUS.tsv',encoding='utf8').read().rstrip('\n').split('\n'); n=[i for i,l in enumerate(t) if l.startswith('step-182\t')]; assert len(n)==1
t[n[0]]="step-182\tOn every start net, if u went into the making of v, no place of v is more than (size of v - size of u) links from the places of u, nor more than 2^t - 2^s for depths s and t; on a row all of it is reached; so the order of part and whole is a cone, with one link for each start item as greatest speed and a minus; no schedule and no shared moment is used\tchecks/PartAndWhole.lean (cone_by_size, cone, all_by_size, all_of_it, clock, with_a_minus); checks/PartAndWholeScan.py\tLean, Mathlib; a row of 8 items, all 86,740 pairs of a part and a whole up to 3 deep\tthe net is supplied; a cone only: the count of things between does not go as in flat space-time; on a square net the bound is a diamond, and that it is reached there is on paper"
open('CHAIN.md','w',encoding='utf8').write(c); open('checks/PartAndWholeScan.py','w',encoding='utf8').write(p); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t)+'\n'); print('applied')
