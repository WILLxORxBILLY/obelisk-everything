def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **430. And if the places are the start things? Then a past takes them in a little faster, with the power 2.2 and not 2. It is not nature's 3.** The Lincoln session's lead on step 426: with links a past is a way, and the Ellis session's run 89 has that with places it is a bush, which fills more. Perhaps it fills as the volume does, with the power 3. The Ellis session had the same guess, and the bound: not more than 3, if each start thing counts once.
  - *Admissible.* As in step 426, with one start thing for each place of a net of three directions, each other to its 6 next ones, without an end. All things up to a depth count alike, each once, wherever they stand.
  - *How it is counted.* A thing means a set of places now, and there are too many sets to go through. So things are drawn, depth by depth. Two drawn before are put together at a shift drawn evenly from all shifts at which they are other. [`checks/BushScan.py`] The check is the start of links: there the same program gives 244 start things at depth 8, as step 426 has it without lot, and powers of 1.9 to 2.0 from depth 5 on, where step 426 has 2.0.
  - *Seen.* At depth 7 a past has some 123 start things and a radius of 5.2, at depth 11 some 1,970 and 18.7. The power from depth 7 to 11 is 2.2. From step to step it is 2.0 at depth 5, and 2.1 or 2.2 from depth 6 on, with no clear way up or down. About 9 in 10 of the start things are different ones. So a past in a start of places is a loose bush: it fills more than a way, and much less than the volume.
  - *So nature's number does not come out here either.* With the power 2.2 a store pushes with 0.7 of its weight, and nature's is near 1. What step 426 says of the large "if" holds here too.
  - *What it does not say.* Other nets and other numbers of next places. Pasts that agree: that is step 434. What the power is in the end. A run to depth 11 does not show that.
  - *Result.* The lead gives a little, and not the 3. [The lead: Lincoln, and Ellis. Bush and way: Ellis. Mine: the count]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"  - *What it does not say.* A start of places in place of links. Pasts that agree (step 406)","  - *What it does not say.* A start of places in place of links: that is step 430. Pasts that agree (step 406)"); open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-430\tIn a start with one start thing for each place, without an end, in three directions, the number of start things in a past goes as the radius to the power 2.2 between depth 7 and depth 11, a little faster than the 2 of a start of links and well below the 3 of nature\tchecks/BushScan.py\tby lot: four runs of 300 things for each depth; the same program gives the numbers of step 426 for links\tone net, 6 next places; to depth 11 only; that the growth law may be read for a past is not shown; the lead is the Lincoln session's"
i=[i for i,x in enumerate(t) if x.startswith('step-426\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## A past in a start of places is a loose bush (Jan 2, Pusey session, step 430, on Lincoln's lead)

- **Power 2.2** between depth 7 and 11 (`checks/BushScan.py`), where links give 2 and nature has 3. Some 1,970 start things at a radius of 18.7.
- **So the speed-up of nature does not come out with places either.**
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'KeptScan TakeInScan','KeptScan TakeInScan BushScan'); open(p,'w',encoding='utf8').write(s)
