def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **534. What a charge is: which of two alike. Two things that are alike have names and no fact that tells them apart, and names are free at each place. What that leaves over is a force. One thing with a mass, alone of its kind, feels none.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 530 left open what a charge is made of.
  - *Admissible.* The place of four points with its three steps (step 506) and a mass (step 502). Now let each place hold n things that are alike: each has its own four points, and steps and mass do the same to each. Which is which is a name. Names may be changed from place to place. So who goes round a square comes back with the names changed by a table M, and steps and mass shall look as before (step 510).
  - *Forced: with a mass M can only mix up which is which* (`with_mass`, `keeps_sizes`). It is a turn of the n names, and does nothing else. [Lean, any number of alike things, all real tables]
  - *Forced: without a mass it can turn the i of the place as well* (`without_mass`). [Lean]
  - *Counted,* how many angles that is, for 1, 2 and 3 alike: 0, 1 and 3 with a mass, and 1, 4 and 9 without. So n (n - 1) / 2 and n^2. These are two of the three rows of step 458. [`checks/WhichIsWhichScan.py`]
  - *One alone with a mass feels nothing* (`one_alone`): only a sign is left. *Two alike feel one angle,* that is one force, of the kind of step 510. So what has a mass and feels light is never one of its kind: there are two alike. That is what step 510 had to leave as "needs two such places for one".
  - *So a charge is a way to turn.* Two alike make an i of their own: the one goes to the other, and the other to minus the one. A thing turns with this i or against it. That is its charge, and it has two signs.
  - *And each has its opposite, with the same mass* (`opposite`). Give the one of the two a minus: that changes names only, steps and mass do not see it, and it turns the i round. Counted on a flat net: two waves of one mass and of both signs, in one F on all squares. With F = 0.006 the one is turned by 25.7 degrees in 14 rounds, and the other by 26.8 to the other side. With F = 0.012 it is 47.0 and 51.0. Without F they go straight. [Same program] The small difference is not one of mass. On a flat net a thing with a mass has one handedness only, and F sees that too: it is the rest of step 510. If the mass is turned round as well, the other is turned by just 25.7 and 47.0. In nature each charged thing has such an opposite.
  - *The force is as free as the names.* Turns on all links of a closed net, drawn at random, and new names at each place, drawn at random: the number of ways is the same. And it is always below that with no turns. [Same program] So by steps 494 and 510 a world left to itself comes to no force, and to have some costs.
  - *From three alike on a force acts on itself* (`two_alike`, `three_alike`). Two turns of two names are the same in both orders. Turns of three names are not. So the one force of two alike does not change itself, and light goes through light. With three or more, what goes round one square changes what comes back from the next. [Lean for the orders]
  - *What this says.* That alike things can not be told apart is the core's own rule: nothing is singled out. Taken place by place it is the reason for forces. [Mine, a reading]
  - *What is put in.* That a place can hold more than one of a kind, and how many. What steps 502, 506 and 510 put in.
  - *What it does not say.* (1) Why there are two alike, or three. A lead: the core makes things in twos, [u, v] and [v, u]. (2) How strong a force is. (3) Nature has forces with 1, 3 and 8 angles. Three alike without a mass have 9, which is 8 and 1. I do not say that it is that. (4) That what goes over the links as light (step 526) is this angle is a reading there. (5) What a mass is made of beyond step 502, and how large it is.
  - *Known.* That names that are free at each place give forces is H. Weyl's (1929) for one angle, and C. N. Yang's and R. Mills's (1954) for more. From memory. [Mine: that in the place with a thing and its record a single thing with a mass is left with no force, and that a charge needs two alike]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) What a mass or a charge is made of.","(1) What a mass or a charge is made of. (Step 534: a charge is which of two alike.)")
c=r(c,"What has a mass and feels it needs two such places for one.","What has a mass and feels it needs two such places for one. (Step 534: two that are alike.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-534\tIf a place holds n things that are alike, each with four points, steps and mass, names brought round a square can differ with a mass only by a turn of the n names, and without one by a turn of the i as well; so one alone with a mass feels no force, two alike feel one, with two opposite charges of one mass, and from three on a force acts on itself\tchecks/WhichIsWhich.lean (without_mass, with_mass, keeps_sizes, one_alone, two_alike, opposite, three_alike); checks/WhichIsWhichScan.py\tLean, Mathlib, any number of alike things, all real tables; the count of angles for 1 to 3 alike; random turns and names on closed nets; two waves of opposite charge followed for 14 rounds\thow many alike things a place holds is put in; the strength; that nature's 1, 3 and 8 come from this is not claimed; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-530\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What a charge is: which of two alike (Jan 2, Pusey session, step 534)

For hard problem 2, and for all who have names, twins or forces.
- **Which of n alike things is which is a name, and names are free at each place.** What that leaves over round a square is a force (`checks/WhichIsWhich.lean`).
- **With a mass it can only mix up the names** (`with_mass`): 0, 1 and 3 angles for 1, 2 and 3 alike. Without a mass it can turn the i as well (`without_mass`): 1, 4 and 9.
- **So one thing with a mass, alone of its kind, feels no force. Two alike feel one, and come with two opposite charges and one mass** (`opposite`; `checks/WhichIsWhichScan.py`).
- **From three alike on a force acts on itself** (`three_alike`). Light goes through light.
- **Put in:** how many alike things a place holds. **Open:** why two or three, and the strength.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Light PushPull ','Light PushPull WhichIsWhich '); s=r(s,'LightScan PushPullScan','LightScan PushPullScan WhichIsWhichScan'); open(p,'w',encoding='utf8').write(s)
