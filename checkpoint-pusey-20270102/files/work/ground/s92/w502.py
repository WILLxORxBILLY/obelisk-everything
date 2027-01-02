def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **502. A partner on the other side of a mirror is a mass. Energy squared is momentum squared and mass squared, what has a mass is slower than light, and its clock runs slow when it moves, by Einstein's factor.** Billy, Jan 2: "Push and keep going". Step 490 has one speed for all long waves, and no mass.
  - *Admissible.* Two sheets of the same net, and each point linked to its partner on the other sheet. What the partner link counts beside the others is one number, m (step 474: what one act counts is the size of a step).
  - *Forced: the second sheet has all signs turned.* The partner links are cut links, and the two sheets are the halves. So by step 494 the sheet with its mirror is the best choice (`Mirror.mirror`). Counted: of all signs of the second sheet on nets of 1, 2 and 4 squares just one has the greatest number, the turned ones. With the same signs as the first sheet it is 64 for 256. [`checks/PartnerScan.py`]
  - *So going over to the partner is one more direction,* with just two places in it. Each square across, of a link, its mirror link and two partner links, is a square like the others. [`.obl`: `checks/obl/s502_partner.obl`, two sheets of a square, 12 judgments, each flipped is refused] Such a step is other to all steps along the sheet, and squares add (`one_more_direction`).
  - *Forced: E^2 = p^2 + m^2* (`sheets_twice`). All steps done twice are the straight steps along the sheet done twice, less m^2, and nothing goes across. [Lean, any net, any m] With p^2 = 4 (sin^2 k1 + sin^2 k2 + sin^2 k3), as in step 490, a wave is turned in each round by 2 arctan(E). [Counted: every wave on three closed nets, two values of m, off by less than 10^-12]
  - *If the second sheet has the same signs,* then E = p + m and p - m (`same_signs`). Some waves are then as slow in turning as one likes, and there is nothing like a mass. So the sign that wins makes the mass as well.
  - *Forced: slower than light* (`never_as_fast`). A long wave goes p / E of the 4 links of step 490. With m not 0 that is less than all of them, and at p = 0 it stays where it is.
  - *At rest it still turns.* By 2 arctan(m) in each round. With m = 1 that is 90 degrees: four rounds over to the partner and back. So what has a mass has a beat of its own.
  - *Forced: moving clocks run slow* (`moving_clock`). For one who goes along with it, it turns by E - p v in each unit of time, and that is m times the root of 1 - v^2. [Lean] In the round itself, with m = 0.01 in three directions: at 0.6 of the speed of light its beat is 0.800 of the beat at rest, at 0.8 it is 0.600, at 0.9 it is 0.437, where Einstein has 0.436. [Same program] No law of Einstein is put in.
  - *With a mass a hole holds its own in any number of directions* (`held`). The size of what rests at a hole is at most 1 / m^2, however large the net. [Lean; counted in 1, 2 and 3 directions] **That narrows step 498.** There one hole needs three directions or more. That holds for what has no mass. What has one can rest at a hole on a flat net and on a row as well. So the reason from below for "three" stands only for a world whose lasting things have no mass.
  - *What this says.* A mass is no new kind of thing. It is a step in a direction that goes nowhere: over to the partner and back. [Mine, a reading] It agrees with step 374, where the weight at rest is the root of N^2 - P^2.
  - *What is put in.* What step 490 puts in, the second sheet, and the number m.
  - *What it does not say.* (1) Why there is a second sheet, and how large m is. (2) With m = 1 the beat at rest is a quarter turn in each round. Then the form for clocks is not exact, for E is not small. It is exact only as E goes to 0. (3) If only a share of the points has a partner, thrown at random, the mass is not just that share. I had guessed so. Counted, with a half of the points: 0.465 in place of 0.622. (4) Different masses for different things. (5) How things with a mass act on each other.
  - *Known.* That a term other to all steps adds its square is Dirac's (1928). That a mass joins two sheets with opposite signs is known for particles, left-handed and right-handed. That a momentum in a small further direction looks like a mass is known from Kaluza and Klein. All from memory. [Mine: that the register's round has it, and that its own count picks the sign that makes it a mass]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"And one hole holds its own in one place only if there are three directions or more.** Billy, Jan 2:","And one hole holds its own in one place only if there are three directions or more.** (That last part is for things without a mass: step 502.) Billy, Jan 2:")
c=r(c,"  - *So \"three\" has a reason from below.* If a thing that lasts is to have a place of its own, space has three directions or more. [Mine, a reading] It bears on hard problem 3.","  - *So \"three\" has a reason from below.* If a thing that lasts is to have a place of its own, space has three directions or more. [Mine, a reading] It bears on hard problem 3. (Narrowed by step 502: that is so for things without a mass. With a mass one or two directions will do.)")
c=r(c,"(6) Nothing here has a mass.","(6) Nothing here has a mass. (Step 502 has one.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
i=[i for i,x in enumerate(t) if x.startswith('step-498\t')]; assert len(i)==1
t[i[0]]=r(t[i[0]],"one hole holds its own in one place only in three directions or more\t","one hole holds its own in one place only in three directions or more, if it has no mass (narrowed by step 502)\t")
row="step-502\tTwo sheets of a net, each point linked to its partner with weight m: the best signs of the second sheet are those of the first turned over, and then E^2 = p^2 + m^2; long waves are slower than without a mass, turn at rest, and their clock runs slow by the root of 1 - v^2; with a mass a hole holds its own in any number of directions\tchecks/Partner.lean (one_more_direction, sheets_twice, same_signs, never_as_fast, moving_clock, held); checks/Mirror.lean; checks/PartnerScan.py; checks/obl/s502_partner.obl\tLean, Mathlib, any net and any m; every wave on three closed nets; all signs of the second sheet on nets of up to 4 squares; .obl, 12 judgments, each flipped is refused\tthe second sheet and the number m are put in; the form for clocks is exact only for long waves and small m; a random share of partners does not give that share as mass"
assert row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"So \"three\" has a reason from below, and none from above.","So \"three\" has a reason from below, and none from above. (Narrowed by step 502: only for things without a mass.)")
open('SHARED.md','w',encoding='utf8').write(s+'''

## A partner on the other side of a mirror is a mass (Jan 2, Pusey session, step 502)

For hard problem 3, and for all who have bodies or clocks.
- **Two sheets of a net, each point linked to its partner with weight m.** By step 494 the best signs of the second sheet are those of the first turned over. Then going over is one more direction, and **E^2 = p^2 + m^2** (`checks/Partner.lean`, `sheets_twice`; every wave on three nets, `checks/PartnerScan.py`).
- **Slower than light, a beat at rest, and a moving clock runs slow by the root of 1 - v^2** (`never_as_fast`, `moving_clock`), for long waves.
- **Step 498 is narrowed:** with a mass one hole holds its own in any number of directions (`held`). The reason from below for "three" is for things without a mass.
- **Put in:** the second sheet and the number m. **Open:** why there is a second sheet, and how things with a mass act on each other.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s498_nothing_made_rests.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s502_partner.obl` | Step 502 (added Jan 2): two sheets of a square of links, each point linked to its partner. The squares across are like all others, and the two ways over to the partner of the next point make one meaning. 12 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Steps Mirror Lasting ','Steps Mirror Lasting Partner '); s=r(s,'MirrorScan LastingScan','MirrorScan LastingScan PartnerScan'); open(p,'w',encoding='utf8').write(s)
