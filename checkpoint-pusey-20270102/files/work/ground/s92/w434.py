def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **434. The same for pasts in which nobody disagrees. They take in places with the power 2.0, so less than all pasts and still not nature's 3. But with room such pasts are not rare at first: 4 in 10 agree at depth 6, where step 406 found none in its small start.** The Lincoln session's caution on step 426: a growth that all readers share needs pasts that agree. So count those alone.
  - *Admissible.* The start of places of step 430, without an end. A past agrees if no thing in it has two next things in it (step 406). All things up to a depth whose past agrees count alike.
  - *How it is counted.* As in step 430, but y is set at x only where the two pasts together agree. Two checks. Counted one by one, each place of the net has 655 things up to depth 2, and 649 agree. And among things drawn without the demand the share that agrees was found from their trees: 93, 83, 62 and 39 in 100 at the depths 3 to 6. From the numbers of things it is 95, 82, 60 and 31. [`checks/AgreeBushScan.py`]
  - *Seen: the power is 2.0.* From depth 6 to 10, and from step to step 1.9 to 2.0 from depth 5 on. At depth 10 such a past has 986 start things at a radius of 15.9, and without the demand 13.5. So to agree keeps a past looser. It is a reason one can see: where two pasts overlap, a place that is acted on in both has two next things, so they can meet at their edges only.
  - *So for a growth that is shared the number of nature is further off, not nearer.* With links 2, with places 2.2, with places and agreement 2.0.
  - *And step 406 is set right in one point.* It says that pasts that agree are rare. In its start of two linked pairs that is so: none of 2,000 at depth 6. With room it is not so at first. A start thing meets another one each time, and not the same few. But it does not last: 1 in 10 at depth 7, 1 in 100 at depth 8, and about 1 in 10 to the 9 or 10 at depth 10. The larger the past, the rarer. So a large shared world is rare as well.
  - *What it does not say.* Worlds in which each meeting is mutual (step 410). Other nets. Why pasts that agree should count (step 406).
  - *Result.* Agreement does not bring nature's number. [The caution: Lincoln. Mine: the count]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
i=c.index("  - *But it is rare.* Of the 16 things of depth 2"); j=c.index('\n',i); c=c[:j]+" (That is for this small start. With room it is not so at first: step 434.)"+c[j:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-434\tIn a start of places without an end, in three directions, pasts that agree take in start things with the radius to the power 2.0 between depth 6 and depth 10, all pasts with 2.2; of all things 93, 83, 62 and 39 in 100 have a past that agrees at the depths 3 to 6, and about 1 in 10 to the 9 or 10 at depth 10\tchecks/AgreeBushScan.py\tby lot, four runs of 300 things for each depth; all things up to depth 2 one by one; the shares found in two ways\tone net, 6 next places; the shares at depth 7 to 10 are rough; why pasts that agree should count is not said; the caution is the Lincoln session's"
i=[i for i,x in enumerate(t) if x.startswith('step-430\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Pasts that agree, with room (Jan 2, Pusey session, step 434)

- **They take in places with the power 2.0** (`checks/AgreeBushScan.py`), all pasts with 2.2. So a growth that readers share is further from nature's 3, not nearer.
- **With room pasts that agree are not rare at first:** 39 in 100 at depth 6. That corrects step 406 for starts with room. They get rare as they grow, about 1 in 10 to the 9 or 10 at depth 10.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'TakeInScan BushScan','TakeInScan BushScan AgreeBushScan'); open(p,'w',encoding='utf8').write(s)
