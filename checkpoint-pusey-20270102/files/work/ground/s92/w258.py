import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s258/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
l=open(S+'LinkTurns.lean').read()
l=r(l,"import Mathlib.Tactic\n","""import Mathlib.Tactic
/-! # A link turns what is at its two ends. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 258)
Ways and links are of square length 2, as in the whole numbers of step 218, in any number of directions. A link w joins the places p and p + w. `turn w a` is a - (a.w) w, the register's turn (F18) for a that is other to w.
1. `turn_turn`, `along`, `length_kept`: it is its own way back, changes over the part along the link, and keeps the length. 2. `sum_kept_iff`: if all at both ends are turned, the sum of the ways over the two places stays just when the parts along the link add up to nothing. After the turn they still do (`along`), so the act is its own way back. 3. `turning_kept`: then the turning about any point stays too. (For each thing the area that its place and its way span, added up.)
4. `only_the_turn`: forced, in the plane, one thing at each end: if sum, turning and each length stay, then nothing happens or both are turned by the link, and were in balance. 5. `pair_holds`: two things whose ways are 60 degrees apart, side by side along b - a, change ways by that link, meet at one place, and stand side by side again. 6. `never_gathers`: a law that can be undone leaves the mean over all states of any count as it was. -/
""")
l=r(l,"/-- **A law that can be run back never gathers.**","""/-- **A pair that holds.** a at p and b at p + w, with w = b - a. The link w turns a into b and b into a. Both go to p + b. From there they go on, and are again a at a place q and b at q + w -/
theorem pair_holds (a b p : E) (la : ‖a‖ ^ 2 = 2) (lb : ‖b‖ ^ 2 = 2) (ab : ⟪a, b⟫ = 1) :
    ‖b - a‖ ^ 2 = 2 ∧ turn (b - a) a = b ∧ turn (b - a) b = a ∧ p + b = p + (b - a) + a ∧ p + b + b = p + b + a + (b - a) := by
  have aa : ⟪a, a⟫ = 2 := by rw [real_inner_self_eq_norm_sq, la]
  have bb : ⟪b, b⟫ = 2 := by rw [real_inner_self_eq_norm_sq, lb]
  have ba : ⟪b, a⟫ = 1 := by rw [real_inner_comm, ab]
  refine ⟨by rw [norm_sub_sq_real, la, lb, ba]; norm_num, ?_, ?_, by abel, by abel⟩
  · unfold turn; rw [inner_sub_right, ab, aa]; module
  · unfold turn; rw [inner_sub_right, bb, ba]; module
/-- **A law that can be run back never gathers.**""")
l=r(l,"#print axioms LinkTurns.never_gathers\n","#print axioms LinkTurns.pair_holds\n#print axioms LinkTurns.never_gathers\n")
open('checks/LinkTurns.lean','w',encoding='utf8').write(l)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("      - *Open.* Does the register say \"next to each other\" as it says \"at the same place\" (step 242)? Which two act if a thing has more than one neighbour? Do such pairs live long in a crowd, and do larger bodies hold?","      - *Open.* Does the register say \"next to each other\" as it says \"at the same place\" (step 242)? Which two act if a thing has more than one neighbour? Do such pairs live long in a crowd, and do larger bodies hold? (Step 258 has an answer to each, for an act of a link.)")
rep("So this act gives round sound, and no round fluid.","So this act gives round sound, and no round fluid. (If links too turn what is at their ends, streams die: step 258.)")
new='''- **258. A link can turn what is at its two ends, as a thing at a place turns what is there. Let the number at each place stay, the sum over the two, the turning about a point, and each thing its length: then there is no other act between two neighbours. With it pairs hold together, and the crowd does not only sound but flows. But its bodies are fast, and they do not live long in a crowd.** Billy, Dec 31: "Push and keep going". Step 254 finds that for a body, places must act on each other. The Ellis session found one such act. Does the register have one, and does it say who is next to whom?
  - *Admissible.* The crowd of step 238 on the net of triangles. There a link is used for one thing only: it says where a thing goes. But a link also is something. It lies on a row, and the row has a meaning. So let it act by what it is too: it turns what is other to it, by F18 in the whole numbers of step 218. A link is at two places, so it turns what is at both.
  - *"Next to each other" is not a third thing to ask for.* Two places are next to each other if one link is at both. That a thing and the end of a link are at one place is what step 242 already asks for: "at the same place, and other". And that a link has the meaning of its row is the tie of step 238.
  - *Forced: which act.* Acts at one place keep the number there, the sum of the ways, and with these the turning about any point. (For each thing take the area that its place and its way span, seen from the point, and add up.) Ask the same of an act between two places, and that each thing keeps its length. Let one thing be at each end of a link. Then either nothing happens, or both are turned by the link. And that happens only if their parts along the link add up to nothing (`only_the_turn`). So one gets along the link what the other gives.
    - *For more things at the two ends:* turn all. The sum stays just when the parts along the link add up to nothing (`sum_kept_iff`), and then the turning stays as well (`turning_kept`). It is its own way back (`turn_turn`, `along`). [Lean, Mathlib: `checks/LinkTurns.lean`]
    - *One case is left over.* Two things that go along the link itself, one each way: the demands let the link turn them. But they are silent to it, and the register's turn leaves them.
    - *The act of the Ellis session* (step 254) keeps the number and the sum. The turning it keeps only if the two ways lie on one line. So for the other pairs it is another act than this. Its pair at rest is the case left over.
  - *Two things: pairs hold.* Take two things side by side or at one place, with two different ways: 195 starts. 18 hold together, and these are the pairs with ways 60 degrees apart. They stand side by side, change ways, meet at one place, go apart, and stand side by side again (`pair_holds`). After two beats all is as before, one step for each of the two ways further on. So a pair goes at 0.87 of the speed of its parts. It holds in whatever order the links act. [`checks/LinkTurnsScan.py`]
  - *Larger bodies.* Of all starts of three things on a place and its six neighbours, 27 are one body. It goes at 0.88 and is the same again after 6 beats. Of four things there is none. Of five there are 6, at 0.87, the same again after 10 beats. These hold only if the links act in the one order, and not in any order by chance. None of these bodies stands still, and none is slow. [same scan]
  - *In a crowd they do not live long.* With 0.06 things for each place, half of the pairs are parted after 8 beats, and with 0.6 after 2. [60 pairs each, same scan]
    - *And a crowd does not make more of them.* The law can be undone. So if all states are alike likely, any count is in the mean the same after a beat as before (`never_gathers`). So bodies are as many as chance makes them, always. No drops come out of an even crowd.
  - *The crowd flows.* In step 230 each line of the net keeps its own sum, and a stream along the lines never dies. On rings of 6, 8, 10 and 12 there are 41, 49, 61 and 77 sums over single things that last. With links that turn there are 4 on each: the number, the two of the direction, and the fourth of step 230. [in the mean, same scan]
    - *Streams die.* Of a stream with waves 28 links long 0.19 is left after 160 beats. With the act of step 230 it stops at 0.67. For waves 28, 42 and 48 links long, in three directions, a stream is lowered by exp(−g k² t) with g = 0.21, 0.20 and 0.20. [12 crowds of 96 by 96]
    - *Sound is still round,* at 1/√2 in every direction. It is lowered by 0.137 to 0.143, more than the 0.104 of step 230.
    - *And no act between things is needed for that.* With the act of step 230 at the places as well, nothing much changes. So links alone are enough: they carry, and they turn.
  - *What is supplied, beside step 238.*
    - *An order.* The links of three rows meet at a place and are other to each other, so the order in which they turn matters (step 24). In the runs one row goes after the other. If that order is always the same, sound is lowered by 0.127 to 0.151, not alike in all directions. If it turns round from beat to beat, 0.137 to 0.143. For pairs the order does not matter.
    - *Once in each beat.* A link that turns twice undoes it.
    - *Signs are read.* Whether the parts along the link add up to nothing can not be seen by odd and even. That is the price that step 230 names for a flow, and it is paid here.
    - *That the turning about a point stays.* It is a demand I add. It is what acts at one place keep anyway.
  - *Each premise removed.*
    - *The turning need not stay.* Then other acts are possible, the one of the Ellis session for one.
    - *The lengths need not stay.* Then the two can get any part along the link, if such a way is there. Not examined.
    - *Out of balance too.* Then the sum does not stay, and there is no sound (step 230, the run).
    - *The link turns also what goes along it.* Then the pair at rest holds. Not run in a crowd.
  - *Known before.* That a gas on a net of triangles flows round in the large if its acts keep only number and sum is known (Frisch, Hasslacher and Pomeau 1986, step 170). That things which give each other a push along the link between them can hold together, too (C. Appert and S. Zaleski 1990, step 254). (From memory.) New here is that the push is the register's turn by the link, and that it is the only one that keeps those four.
  - *What it is not.* These bodies are not matter as we know it. That can stand still, and lasts.
  - *Result.* One kind of actor is enough for sound, flow and bodies: the link, once by where it is and once by what it is. What is missing is a body that is slow and one that lasts in a crowd. [Mine: the question, the link as a thing, the proofs, the runs. That neighbours must act, and the first such act, are the Ellis session's. The Lean and the runs are checked here. No new `.obl`: the turn is that of `59a_own_turn.obl`]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-258\tA link w joins two places. If the sum of the ways over the two stays, the turning about a point, and the length of each way, then two things, one at each end, are either left as they are or both turned by the link, a to a - (a.w) w, and then their parts along it add up to nothing; so turned, more things keep the sum just when those parts add up to nothing, and then the turning stays too; two things with ways 60 degrees apart hold together so; a law that can be undone leaves the mean of every count over all states as it was; in runs there are bodies of 2, 3 and 5 things, none slow, that soon part in a crowd, streams die, and 4 sums last on every net in place of one for each line\tchecks/LinkTurns.lean (turn_turn, along, length_kept, sum_kept_iff, turning_kept, only_the_turn, pair_holds, never_gathers); checks/LinkTurnsScan.py\tLean, Mathlib, any number of directions, only_the_turn in the plane; all starts of 2 to 5 things on 7 places, 60 pairs at each filling, 12 crowds of 96 by 96, computed; speeds and lasting sums in the mean\twhat step 238 supplies; an order of the rows of links; that signs are read; that the turning stays is a demand; no slow body and none at rest was found, larger ones were not looked for"
i=[i for i,x in enumerate(t) if x.startswith('step-254\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])FliesApartScan(?!\w)','FliesApartScan LinkTurnsScan',s,count=1); s,m=re.subn(r'(?<![\w/])FliesApart(?!\w)','FliesApart LinkTurns',s,count=1); assert n==m==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
