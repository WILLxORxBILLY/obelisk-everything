def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **522. The pull goes from link to link, and so it falls with the square of the distance. Which law the links pass it on by does not matter.** Billy, Jan 2: "Push and keep going". Step 518 has things fall where what links count differs from place to place, and puts that difference in. This step asks how one place can change what links count far away.
  - *What can not be* (the Lincoln session, Jan 2). Under P2 a link reads its own two ends only. So no link can read a mass that is somewhere else. What makes the numbers differ has to live on the links and go from one to the next. And without a place that is singled out there is no slope at all.
  - *A try that failed.* Let the round itself do it: take a hole, and see how often the links near it act. One and a half links from the hole it is 4 parts in 100 more, and from three links on about 1 in 1000 or less. So a hole by itself pulls on nothing far away. [Tried, not kept as a check]
  - *Admissible.* Each place has a number u, and what is there counts N = 1 + u, as in step 518. Over each link something is passed on, h(u_y - u_x), that hangs on the difference of its two ends and on nothing else. What the one gets the other gives, for a link has no first end: h(-d) = -h(d).
  - *Forced: with no source all is flat* (`flat`). If at each place as much comes as goes, and the net hangs together, u is the same everywhere. [Lean, any finite net, any h that has the sign of the difference]
  - *Forced: what goes into a region goes over its border* (`border`). What is passed on inside goes out. So round one source just as much goes over each border, near or far (`same_for_all_borders`). [Lean, any net, any h]
  - *So in three directions the pull falls with the square of the distance.* A border r links away has links in number as r^2. As much goes over each, so each link passes on 1 part in r^2, and far away differences are small and h is straight. Counted on a net that reaches 32 links each way: 4 pi r^2 times what one link passes on is 1.03, 1.02 and 1.01 at 6.5, 8.5 and 10.5 links. For a law h that is much steeper it is just the same there. [`checks/PassOnScan.py`] With step 518 each thing is pulled by that difference, whatever its mass. That is Newton's law.
  - *Two sources add,* if h is straight. [Counted] And it comes to rest by itself: from 0 everywhere, passed on round after round, 1 part in 100 is missing after 100 rounds on a net that reaches 8 links. [Same program]
  - *In one or two directions there is no end to it.* At the source u is 0.244, 0.248 and 0.251 deep in nets of three directions that reach 8, 16 and 32 links. In one direction it is 4, 16 and 64, and in two it grows like the logarithm. So a source can have a depth of its own only in three directions or more. That is Pólya's theorem again, as in step 498. And here it does not hang on a mass being 0.
  - *So "three" has its reason from below back,* if the pull is to end. Step 502 had taken it away for things with a mass. [Mine, a reading] A reason from above is still missing (step 506).
  - *What is put in.* That what links count can change at all, and is passed on. That a mass is a source, and how strong. What step 518 puts in.
  - *What it does not say.* (1) Why a mass takes from what is passed on. (2) The strength: one number. (3) How fast it goes. Passed on like this it spreads like heat, and not like a wave with the speed of light. (4) Here one number for each place is passed on. Light needs the lengths to go with the clocks (step 518, step 362), and nature has ten numbers and not one (step 366). (5) There is no new `.obl`: a number on a link is no part of that language.
  - *Known.* That what goes out of a region goes over its border, and gives the square of the distance in three directions, is C. F. Gauss's, and the rest state is P. S. Laplace's. From memory. [Mine: that P2 makes the pull go this way, that the law of passing on drops out, and the bridge to steps 498 and 518]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"  - *Links alone make no odd thing.* All that they make","  - *Links alone make no odd thing.* (The Lincoln session had this first: round 58, `ways_stay_ways`.) All that they make")
c=r(c,"and that links alone do not reach the odd kind]","and the counts. That links alone do not reach the odd kind is the Lincoln session's]")
c=r(c,"So an odd thing is never at one place only.","So an odd thing is never at one place only. (The Ellis session, run 107, takes this as the answer: an odd thing is also at the place from which one looks. So two who each ask an odd thing both use that place, and are not apart. Apart means that no place is shared, that one counted too.)")
c=r(c,"(1) What makes the numbers differ. Steps 362 to 378 have","(1) What makes the numbers differ. (Step 522: it goes from link to link.) Steps 362 to 378 have")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-522\tIf each link passes on something that hangs on the difference of its two ends only, and what the one end gets the other gives, then without a source all is flat, and round a source as much goes over each border, near or far; so in three directions the pull falls with the square of the distance, whatever the law of passing on, and only there or in more directions a source has a bounded depth\tchecks/PassOn.lean (flat, border, same_for_all_borders); checks/PassOnScan.py\tLean, Mathlib, any finite net, any law of passing on; nets of 1, 2 and 3 directions that reach up to 128 links; two laws, two sources\tthat what links count can change and is passed on, that a mass is a source and how strong are put in; it spreads like heat and not like a wave; one number for each place and not ten; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-518\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Links alone make even things only.** An odd one has to be put in, like an f with three points.","- **Links alone make even things only** (the Lincoln session's, round 58). An odd one has to be put in, like an f with three points.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## The pull goes from link to link (Jan 2, Pusey session, step 522)

For hard problem 3, after the Lincoln session's point on P2: no link can read a mass that is somewhere else.
- **If each link passes on what hangs on the difference of its two ends only, then without a source all is flat** (`checks/PassOn.lean`, `flat`), **and round a source as much goes over each border** (`border`, `same_for_all_borders`). Any net, any law of passing on.
- **So in three directions the pull falls with the square of the distance,** and the law of passing on drops out (`checks/PassOnScan.py`). With step 518 that is Newton's law.
- **Only in three directions or more has a source a bounded depth.** So "three" has its reason from below back, also for things with a mass.
- **Open:** why a mass is a source, how strong, why it goes like a wave and not like heat, and why ten numbers.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'TwoKinds Fall ','TwoKinds Fall PassOn '); s=r(s,'TwoKindsScan FallScan','TwoKindsScan FallScan PassOnScan'); open(p,'w',encoding='utf8').write(s)
