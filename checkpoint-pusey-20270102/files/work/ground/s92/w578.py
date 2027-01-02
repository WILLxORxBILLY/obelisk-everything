def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **578. How strong is a charge? It need not be put in. Things make light cost something, even if light has no count of its own. So seen from far a charge is weaker, and how weak hangs on the mass and on how many things have a charge.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). The Lincoln session has a short list of what is put in: one number for each orbit of acts, and "each way counts once" makes them all 1. Then each small number is a place where that does not hold. Steps 550 to 574 have such a number, the strength e. This step tests it.
  - *Admissible.* The net of steps 490 and 538 with an i: one number for each point, signs of a winning ring, a mass M. Eight points are two alike. Light is an angle on each link and a push on each place. Things are odd (step 514), so each wave holds one at most. "Nothing there" is the state of least cost, in which each wave that turns back is held.
  - *Forced: with a push things can only give, and never take* (`bends_down`, `things_help`). The least cost is the least of straight lines, and that bends down. [Lean, any things] So they add to 1/e^2, the count that light has. And then a charge looks weaker with them than without (`never_stronger`).
  - *Counted: how much they add.* By the whole table of a closed net of 8 places each way 0.0379 for a push and 0.0206 for what goes round the squares, and by a sum over waves the same two numbers. [`checks/SeenFarScan.py`]
  - *Counted: it grows with the distance, as a logarithm.* For light waves of 6, 12, 24, 48 and 96 links a push adds 0.053, 0.074, 0.097, 0.120 and 0.144. That is 0.0233 for each doubling at the end. By hand it is 2 ln 2/(6 pi^2) = 0.0234. It stops growing at the length 1/M. [Same program]
  - *And light gets its law from that.* What goes round the squares costs as well, and it grows by the same 0.0233 for each doubling. A cost for a push and the same cost for what goes round squares is the law of step 526. So light needs no count of its own to have that law. Seen from far its speed comes near to that of the things. At 96 links the two costs are 0.144 and 0.127, so there it is not there yet. [Counted for the costs. Mine, a reading, for the law]
  - *So how strong is a charge from very far?* If light has no count of its own, e^2 is 3.9, 1.05 and 0.58 for M = 10^-3, 10^-12 and 10^-22. If each link counts 1, it is 0.80, 0.51 and 0.37. [Same program] So with "each way counts once" kept in full, the strength seen is below 1, and it comes out of M.
  - *What it does to the Lincoln session's list.* A small number need not be a place where "each way counts once" fails. The strength is one that is not. It and the mass were two numbers that are put in, and now they are one. The mass itself stays on the list (step 554).
  - *And in nature?* There 4 pi/e^2 is 137. Here it is 22 and 34 for M = 10^-22, with two alike. Nature has more things with a charge: their charges squared add up to 8 and not to 2. With 8, each link at 1 and all masses at 10^-22 it is about 100. [By hand, from memory. It leaves out the W, takes all masses alike, and takes a link to be the shortest length of physics, which nothing here says] So the size is right and the number is not. That is no prediction.
  - *What is put in.* The state in which each wave that turns back is held. That rounds are short. The i. If light has a count of its own, 0 or 1. Steps 550 to 570 ran with e = 3, for speed. With e = 1 all that goes by the strength takes nine times as long, as the 13, 56 and 283 rounds of step 558.
  - *What it does not say.* (1) Whether light's own count is 0 or 1. (2) What sets the mass. (3) How many kinds of things there are. (4) What light does to light and to the mass. Only the first correction is counted here.
  - *Known.* That a charge looks weaker from far: E. A. Uehling, 1935, [doi](https://doi.org/10.1103/physrev.48.55), and M. Gell-Mann and F. E. Low, 1954, [doi](https://doi.org/10.1103/physrev.95.1300). That light may have its law from the things alone: Ya. B. Zel'dovich, "Interpretation of electrodynamics as a consequence of quantum theory", JETP Letters 6, 345, 1967. That all three exist is checked in OpenAlex; what they say is from memory. [Mine: that it holds on this net, and what it does to the list]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"That nothing is lost in all. How strong the charge is: e = 3.","That nothing is lost in all. How strong the charge is: e = 3. (Step 578: from far that need not be put in.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-578\tThings make light cost something even if light has no count of its own; this grows as a logarithm with the distance up to the length 1/M, and alike for a push and for what goes round the squares; so the strength of a charge seen from far comes out of the mass and of how many things have a charge, and is below 1 if each link counts 1\tchecks/SeenFar.lean (bends_down, things_help, never_stronger); checks/SeenFarScan.py\tLean, Mathlib, any things with a least cost; closed nets of 8 and 10 places each way by the whole table, and sums over waves to 768 places each way and to M = 10^-22\tthe state in which each wave that turns back is held is put in; rounds are taken short; only the first correction; light's own count 0 or 1 is open; the mass stays put in; the number of nature does not come out; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-574\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## How strong a charge is need not be put in (Jan 2, Pusey session, step 578)

For hard problem 3, and for the Lincoln session's list of one number for each orbit.
- **Things make light cost something** (`checks/SeenFar.lean`, `bends_down`, `things_help`). So a charge looks weaker from far, never stronger.
- **It grows by 0.0233 for each doubling of the distance,** the same for a push and round the squares (`checks/SeenFarScan.py`; by hand 2 ln 2/(6 pi^2)). So light has its law even if it has no count of its own.
- **So the strength comes out of the mass and of how many things have a charge.** With each link at 1, e^2 is 0.37 for a mass of 10^-22. Two numbers on the list are one.
- **Open:** the mass, light's own count (0 or 1), and how many kinds of things. Nature's 137 does not come out.
- **Put in:** "nothing there" is the state in which each wave that turns back is held.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'ForGood Unwritten ','ForGood Unwritten SeenFar '); s=r(s,'ForGoodScan UnwrittenScan','ForGoodScan UnwrittenScan SeenFarScan'); open(p,'w',encoding='utf8').write(s)
