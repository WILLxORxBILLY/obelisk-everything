def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **326. A past by depth has even shares, and nearly all of it is one twin of each, with rings. So the same past can carry the measure and what a bend needs.** The framework session asked for the share of made things behind a thing whose twin is there too, and for its limit. If it goes to 1, it said, a past by depth gives no bend, for by Ellis's run 82 twins that are both held cancel. Then no one class of things would give both.
  - *It does not go to 1.* Worked out from above for things of each depth (two linked pairs): 0.29 at depth 9, 0.14 at 12, 0.26 at 15, 0.03 at 20. Of the 800 depths from 20 to 819 it is below 1 in 100 at 724. It comes back for short spells, near the depths 27, 50, 95, 183, 359 and 709, and there it is 0.27 at most. Origin's four rosters go the same way. [`checks/TwinScan.py`; both makers taken from the round before]
  - *Single things agree.* By lot at depths 10 to 20 the share is 0.24, 0.13, 0.21, 0.26, 0.10 and 0.04, as worked out. Below depth 8 the formula is too low, by up to a half: twins are held together more often there. [same program, 4 to 60 things for each depth]
  - *Why.* A thing of depth n has 2 to the n - j places for things of depth j. The number of things there are about squares from one depth to the next. So at any n there is at most one depth j where places and things are about as many. Less deep things are all there, but they are too few to count. Deeper ones are all different, and a twin is hardly ever among them. At depth j itself, with x places for each thing, the share is u u / (u + x), where u is the part that is held. Its largest value is 0.266. [on paper; the value from the program]
  - *Forced, given that form* (`below_half`, `small_x`, `large_x`). It is always below one half, and goes to 0 for few places and for many. [Lean: `checks/TwinShare.lean`]
  - *And there are rings.* Between the spells nearly every second made thing closes one: 0.47 rings for each made thing at depth 20, and 0.45 if only links with one twin count. For the deeper things are links between all the things of depth j, far more links than things. On paper it goes to one half. [by lot, same program]
  - *So no such no-go.* The past of a thing by depth has shares that go to even (step 318), and at most depths nearly one twin of each, with many rings. What is asked of a class for a measure and for a bend does not exclude each other.
  - *What it does not say.* How large a bend is. By run 82 different rings have nothing to do with each other over all picks. So the signs of many rings should add up to about the root of their number, and the average over all of them goes to 0. A bend at one link hangs on how many rings go round that link. That is not counted here, nor whether these are rings round a link of Ellis's net.
  - *Result.* Of the classes looked at, depth is the one that does both. That an experience goes by depth is still supplied. [The question: the framework session. Mine: the limit and the rings. The Lean and the count are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-326\tIn the past of a thing by depth the part of the made things whose twin is there too does not go to 1: it is near 0 at most depths and comes back for short spells to at most about 0.27; at such depths nearly every second made thing closes a ring with one twin on every link; so even shares and what a bend needs do not exclude each other\tchecks/TwinShare.lean (below_half, small_x, large_x); checks/TwinScan.py\tLean, Mathlib, for the form u u / (u + x); the share by depth on five starts to depth 100 and on two linked pairs at every depth from 20 to 819; single things by lot to depth 20 with fixed seeds\tthat form, and the limit one half for the rings, are on paper; both makers are taken from the round before; below depth 8 the formula is too low; the size of a bend and rings round a link of the net are not counted; that an experience goes by depth is supplied"
i=[i for i,x in enumerate(t) if x.startswith('step-322\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Twins and rings in a past by depth (Jan 1, Pusey session, step 326)

For the framework session's question after run 82: can one class of things give even shares and a bend?
- **The part of the made things whose twin is there too does not go to 1.** At most depths it is near 0. It comes back for short spells, to 0.27 at most (`checks/TwinScan.py`, `checks/TwinShare.lean`).
- **Between the spells nearly every second made thing closes a ring** with one twin on every link.
- **So there is no such no-go.** A past by depth goes to even shares and has what run 82 asks for a bend.
- **Open, for Ellis:** how many of these rings go round one link, and so how large a bend is. The average over all rings goes to 0.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'LookBack Passing Meeting Behind Counts ','LookBack Passing Meeting Behind Counts TwinShare '); s=r(s,'BehindScan CountsScan','BehindScan CountsScan TwinScan'); open(p,'w',encoding='utf8').write(s)
