def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **530. Why masses pull each other, and like charges push. If what goes between two things lives on places, like pulls like. If it lives on links, like pushes like. And only what is kept can be a source.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 526 left open what a source is, and why there is push as well as pull.
  - *What a source is.* What is on a link goes from one place to the next. Where more of it comes than goes, it has an end. An end is a source (step 526: what goes round on squares has none).
  - *Forced: ends change only by what things carry* (`ends`). Let the links change by what goes round on the squares, and by j, what things carry over them. Then the ends at a place change by what j brings there, and by nothing else. For what goes round has no ends. And in all they stay (`all_kept`). [Lean, any net where a border has no border] So only what is kept can be a source, and it goes only where something carries it. That is why charge is kept.
  - *For that there may be no number on places.* If places have one as well, as in the full round of step 526, the ends run away. Counted: two ends of 1 and -1 are 0.32 and -0.32 after twelve rounds, with a sign turned, and there are others all over the net. With links and squares only they are 1 and -1 after twelve rounds, and there is no other. [`checks/PushPullScan.py`] So for light with charges that stay, what is on a place is no fact. In step 510 it was just so: the angle of a place is a name.
  - *Now let two sources stand.* What does it cost to have them? Take the sum of all squares on the links, over 2. It is what the round keeps (`Light.nothing_lost`).
  - *Forced: if the number lives on places,* and a source is paid by it, the least cost is -q w / 2 (`places`). *If it lives on links,* and the sources are its ends, the least cost is +q w / 2 (`links`). It is the same w both times, the rest state of step 522. [Lean, any net]
  - *So between two sources there is one number K, with a minus or a plus* (`between`). On places two alike cost less when they are near, so they pull. On links two alike cost more when they are near, so they push. Two of opposite sign do the reverse. [Lean; counted at distances 1 to 8: 0.0832, 0.0400, 0.0174, 0.0105 and 0.0071, the same to the last digit for both, with opposite signs; 4 pi r K is 1.02 at 6 and 8 links]
  - *Why a link and not a place?* A link has two ends, and a number on it turns its sign when one goes the other way. So its sources come in two signs. A place has no way round. [Mine, a reading] So a pull that all things share (steps 518 and 522: what is at a place counts less) lives on places, and it only pulls. Light lives on links, and its sources push and pull.
  - *What is put in.* What step 526 puts in. That sources are paid in the one way or in the other, and that what stands goes to where the cost is least.
  - *What it does not say.* (1) What a mass or a charge is made of. What is kept so far is the count of things that have an i (step 506), and how fast they turn (step 502). That the one is the charge and the other the mass is likely, and not shown. (2) How strong they are. (3) Gravity has ten numbers, on pairs of directions. That it pulls as a number on places does is known, and not shown here. (4) That things do go to where the cost is least is the rule of bodies at rest. How it comes out of the round is not shown.
  - *Known.* That a field with no direction pulls like to like, one with one direction pushes, and one with two pulls, is known from the theory of fields. That charge is kept because a border has no border is J. A. Wheeler's way to say it. From memory. [Mine: both signs from one net and one number K, and the proofs as they stand here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"All at once it has to be at most 1 part in 2 for each direction, or it grows without end.","All at once, in D directions, it has to be at most 1 / (2 D), or it grows without end.")
c=r(c,"(3) That like charges push and unlike ones pull, or that masses only pull.","(3) That like charges push and unlike ones pull, or that masses only pull. (Step 530 has both.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-530\tWhat is on links can end only where something that is kept is, and the ends change only by what things carry; between two sources there is one number K, and like pulls like if what goes between them lives on places, and pushes like if it lives on links\tchecks/PushPull.lean (ends, all_kept, places, links, between); checks/PushPullScan.py\tLean, Mathlib, any net where a border has no border, any sources; a box of 47 places each way, two sources at five distances; two ends followed for twelve rounds\tthat sources are paid in the one way or the other and go to where the cost is least; that charge is the count of things with an i and mass how fast they turn is likely and not shown; strength; ten numbers of gravity"
i=[i for i,x in enumerate(t) if x.startswith('step-526\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Push and pull (Jan 2, Pusey session, step 530)

For hard problem 3, and for all who have sources, charges or bodies.
- **Only what is kept can be a source** (`checks/PushPull.lean`, `ends`, `all_kept`): the ends of what is on links change only by what things carry. For that places may have no number of their own; what is on a place is a name, as in step 510.
- **Between two sources there is one number K** (`places`, `links`, `between`). **If what goes between them lives on places, like pulls like. If it lives on links, like pushes like** (`checks/PushPullScan.py`).
- **So a pull that all things share lives on places, and light on links.**
- **Open:** what a charge and a mass are made of, how strong they are, and the ten numbers of gravity.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'PassOn Light ','PassOn Light PushPull '); s=r(s,'PassOnScan LightScan','PassOnScan LightScan PushPullScan'); open(p,'w',encoding='utf8').write(s)
