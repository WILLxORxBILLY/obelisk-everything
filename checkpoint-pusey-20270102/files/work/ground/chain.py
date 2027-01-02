import re,os
os.chdir('/home/user/obelisk-everything/framework-20261223')
p='CHAIN.md'; s=open(p,encoding='utf8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a[:100]); s=s.replace(a,b)
def step(n,new):
    global s
    i=s.index(f"- **{n}. "); j=min(k for k in (s.find("\n- **",i+5),s.find("\n**How this fits",i+5)) if k>0)
    tail='\n' if s[i:j].endswith('\n') else ''
    s=s[:i]+new.strip('\n')+tail+s[j:]
rep("That Obelisk's rule is this bracket is my reading. Report: `related/What-firing-makes.md`.","The rule is `.obl` word 14, `produce`: F(x, y) = B(x, y)·(x ⊕ y), which `DICTIONARY.md` calls \"Jacobi-unique positive production\". Report: `related/What-firing-makes.md`.")
step(62,'''- **62. What disclosures add to one charge plane.** *Steps 62, 64, 66, 68, 70, 72, 74, 76, 78 and 80 were rewritten later on Dec 26, and step 82 added, after Billy asked that everything not grounded in Obelisk be changed. What was removed, and why, is in `related/GROUNDING.md`.* This step is about formulations that disclose traces (step 59). I found no source that admits one (A1), so it is supplied.
  - *Only the number of disclosures matters.* Which trace is disclosed, and how its reader reads it, drop out. After k disclosures, with n = 2^k, firing makes 2n² + n meanings (3, 10, 36, 136): every charged meaning, and nothing else. [all sizes: `disclosure_counts`, `count_formula`, `charged_always_lead`, `Disclosures.lean`; `every_charged_is_made`, `EveryChargedIsMade.lean`; the frames are the same up to renaming: `only_the_number_matters`, `SameFrame.lean`; finite: `GrowScan.py`]
  - *Keep one made item J.* Among the items silent to J, exactly one of m and m + J is charged. J commutes with their words and squares to the sign, so it does the work of the i of step 28. [all sizes: `kept_item_pairs_charged_with_uncharged`, `kept_item_gives_square_one`; `.obl`: `checks/obl/11_one_plane.obl`] In a start with several planes the kept item can be forced (step 68).
  - *With one disclosure* and any kept J, exactly three uncharged words stay silent to J, and they carry step 27's form, with J as its complex scalar. [finite, all 10 choices of J: `GrowScan.py`]
''')
step(64,'''- **64. What a reading is when no turn changes it.** Steps 22 to 28 list four physics items as supplied. In a formulation, three of them follow from what is already on the list, and the fourth is the criterion.
  - *No priority gives reading 0.* A turn done twice sends a word w to −w (step 26c). So a reading that no turn changes (decision 3) is 0 on w. When some items are kept, only the turns that leave them alone still fire. The words that none of these change are exactly the sums of what is kept, and every other word reads 0. [all sizes: `unchanged_reading_is_zero`; with a charged item kept: `an_actor_exists`, `UnchangedReading.lean`; finite: `ReadingScan.py`; `.obl`: `checks/obl/12_only_reading.obl`] This is what step 26 calls the trace rule.
  - *Leaving alone is reciprocal.* With a kept J, the turn by x + J leaves y alone exactly when the turn by y + J leaves x alone, because otherness is mutual (F2). [all sizes: `leaving_alone_is_reciprocal`, `the_turn_leaves_it_alone`] Which turn fires is the criterion of step 11.
  - *No separate sign reference on a pair that fires.* If the turn by t carries x to t·x and keeps the square of x, then t squares to the sign. [all sizes: `charged_word_squares_to_the_sign`]
  - *The complex scalar is a kept item* (step 62).
  - *As many as disclosures.* After k disclosures, exactly k independent uncharged meanings can be silent to each other. [at least k, all sizes: `disclosed_differences_are_silent`; exactly: `number_of_members_exact`, `FullSilentSets.lean`; finite, k up to 3: `ReadingScan.py`]
''')
step(66,'''- **66. Charge across several charge planes.** F8: "The four-charge plane is its `r = 2` building block", and by F4 the rank is even and at least 2. So a start may have several planes, silent to each other. How many is a fact of the start (step 56).
  - *Charge counts planes by twos.* A profile is charged (step 23) exactly when it is not neither on an odd number of planes. [any number of planes: `odd_planes_is_the_charge`, `one_plane_alone_is_charged`, `SeveralPlanes.lean`; `.obl`: `checks/obl/13a_charged_is_odd.obl`]
  - *Between two planes* there are nine uncharged profiles, each on both. With the sign bit on (step 26a), no table of fixed signs fits all nine. [`uncharged_needs_both_planes`, `no_table_for_the_nine`; `.obl`: `13b`, `13c`]
  - *Silent sets.* Call a set of uncharged profiles that are all silent to each other a silent set, and full when no other can be added. Its turns commute (step 24), so no order among them has to be recorded. For two planes a full silent set matches the three charges of one plane with the three of the other and keeps every product. With signs there are 24. [`full_set_is_a_matching`, `twenty_four`; `SeveralPlanesScan.py`]
  - *How many.* Independent members of a full silent set = disclosures + 2 for each pair of planes. [all sizes: `number_of_members_exact`, `FullSilentSets.lean`; finite: `SeveralPlanesScan.py`]
''')
step(68,'''- **68. Uncharged profiles on exactly two planes.** For a start with several charge planes, as in step 66. Such a profile is "meaning x at plane i, meaning y at plane j".
  - *One meaning where two meet.* Two of them that meet at one plane are silent to each other exactly when they use the same meaning there. So in a silent set, a plane joined to two others uses one meaning throughout, and so does every plane joined to it. [any number of planes, no axioms: `one_meaning_where_two_meet`, `one_meaning_at_every_plane_joined`, `two_meanings_join_one_plane_only`, `TwoPlaneProfiles.lean`; `.obl`: `checks/obl/14a_where_two_meet.obl`]
  - *The shape of a full silent set of them.* Each plane is joined to one other by all three meanings, or is one of three or more joined by one meaning each, or is not joined; at most one is not joined. [all sizes: `shape_of_a_full_set`, `at_most_one_plane_unjoined`, `unjoined_only_beside_doubles`; finite, 3, 4 and 5 planes: `TwoPlaneScan.py`]
  - *A kept item can be forced.* The one meaning of a plane joined to two others is charged and silent to every member, so it serves as step 62's J. Two planes joined by all three meanings have none. [`one_meaning_where_two_meet`; finite: `TwoPlaneScan.py`]
  - *A disclosure is two planes with one member between them.* With that member divided out, they have the fusion, comparison and charge of step 59's trace with its reader, in any frame. [all sizes: `two_planes_and_a_member_is_a_disclosure`, `SameFrame.lean`; `member_can_be_divided_out`; finite: `TwoPlaneScan.py`]
  - *Two planes give uncharged profiles, three give charged ones.* One charged profile on all three planes is enough for firing to make every charged profile. [`two_planes_are_uncharged`, `three_planes_are_charged`; `.obl`: `checks/obl/14b_three_planes.obl`; finite, all 27: `TwoPlaneScan.py`]
''')
step(70,'''- **70. A full silent set leaves at most one charge plane.** For any frame with the charge of step 23 in which nothing but neither is silent to everything (F8): any number of started planes and disclosures.
  - *At most one.* Every profile that is silent to a full silent set and is not a sum of its members is charged. Two of them that were silent to each other would sum to one more member (step 61). So they are all other to each other, and what is left over is nothing, or the three charges of one plane. [all sizes: `all_left_are_other`, `at_most_one_plane_is_left`, `if_anything_a_whole_plane`, `LeftOverPlane.lean`; `.obl`: `checks/obl/15a`, `15b`]
  - *Odd leaves one, even leaves none.* Count uncharged profiles as +1 and charged ones as −1. A plane multiplies the sum by −2, a disclosure by 2, and a member halves it. So the number of planes, by twos, decides. [all sizes, from the start to the exact number: `odd_frame_leaves_one_plane`, `even_frame_leaves_nothing`, `sum_exact`, `number_of_members_exact`, `FullSilentSets.lean`; finite: `LeftOverScan.py`]
  - *From one plane there is always one left over,* after any disclosures and for any silent set. [all sizes: `odd_frame_keeps_a_charged_profile`]
  - *The plane left over can be spread out.* With five started planes and members on four of them each (2,592 sets), no profile on one or two of the five is in it. [finite: `LeftOverScan.py`]
''')
step(72,'''- **72. One turn changes one member of a full silent set.** By F18, for the sets of step 70.
  - *One, or none.* The turn by a changes exactly the members other to a. They share one independent member f, which becomes a + f, again uncharged and silent to the rest. [all sizes, no axioms: `two_changed_members_share_one`, `replaced_by_a_member`, `OneTurnOneMember.lean`]
  - *The least number of turns.* Between two full silent sets it is the number of independent members in which they differ. If f is in one and g in the other, and they are other, the turn by f + g sends f to g and leaves alone what the two share. [all sizes: that many are enough, no axioms, `a_turn_settles_one_difference`; fewer never are, `least_number_of_turns`, `FullSilentSets.lean`; finite: `OneTurnScan.py`]
  - *What can take a member's place.* With an even number of planes, one profile and one turn. With an odd number, four, all other to each other. [all sizes: `always_a_replacement`, `closed_one_replacement`, `open_four_replacements`, `open_no_fifth`, `replacements_are_other`; finite: `OneTurnScan.py`; `.obl`: `checks/obl/16a` forced, `16b` free]
  - *Four turns return.* On signed words the same turn takes f → a·f → −f → −a·f → f, the quarter turn of step 26c. [`four_turns_return`]
  - Which member changes, and whether the turn fires once or three times, stay supplied (D7: A1 and A2).
''')
step(74,'''- **74. Bringing one profile into a full silent set takes one turn.** g is an uncharged profile that is not a sum of members.
  - *g says which member goes.* The members other to g share one independent member f. The turn by f + g sends f to g, and everything silent to g stays. [all sizes, no axioms: `it_says_which_member_goes`, `member_and_g_make_a_turn`, `BringingOneIn.lean`; `.obl`: `checks/obl/17a_which_member_goes.obl`]
  - *The sign comes from the order.* On signed words the turn by g·f sends f to g, and the turn by f·g sends it to −g (step 26a). With no priority between the two (decision 3) they weigh the same, and the reading is 0 (step 64). Going back to f does not recover its old sign unless the order was kept. [all sizes, no axioms: `two_orders_two_signs`, `no_priority_cancels`, `going_back_forgets_the_order`; finite: `BringingInScan.py`]
  - *The plane left over* moves g among the four profiles that can take the same place, and changes no member. [all sizes, no axioms: `left_over_turns_keep_the_set`, `same_pattern_is_one_turn_apart`, `AnyPattern.lean`; `.obl`: `checks/obl/17b_left_over_plane.obl`]
  - *Removed:* an earlier version called g a question that is asked, and its sign the answer. That a comparison removes a kept reading is a premise about measurement. The register does not have it, and `obl-unified/Read.md` says that "State preparation, compatible access and disturbance each require evidence."
''')
step(76,'''- **76. The comparison and the set cannot pick the next profile.** For a full silent set with s independent members, as in step 74.
  - *Every pattern looks alike.* Sort the profiles g by which members are other to them: 2^s − 1 patterns. Some relabelling keeps every comparison and charge, brings the set back, and carries any pattern to any other. So by step 19 a rule that reads only the comparison, the charge and the set cannot pick one. [all sizes: `relabelling_keeps_everything`, `relabelling_moves_a_member`, `NoRulePicksIt.lean`; `relabelling_toggles_the_pattern`, `any_pattern_to_any_other`, `AnyPattern.lean`; `double_silence`, `FullSilentSets.lean`; by firings, finite: `TwoSetsScan.py`] This is step 46 one level up.
  - *One turn across two sets.* Take a second silent set on other planes, with β in it and α other to β. The turn by f + g + α sends f to g + α and leaves f + β in place, and three more firings bring everything back. [all sizes, no axioms: `one_turn_across_two_sets`; `TwoSetsScan.py`; `.obl`: `checks/obl/18_two_sets_one_turn.obl`]
  - Which g comes next stays supplied: D7's A2, "which permitted interaction is enacted".
''')
step(78,'''- **78. How much a pool is other to a port.** A port is a direction (u, v), and two ports are one when their bracket is 0 (`.obl` word 02). A pool of replies keeps A = Σa², B = Σab, D = Σb² (step 9). Where two lines meet at a port q, the boundary form at w is a multiple of [q, w]² (`cross_shared`, `SharedPorts.lean`). So count the pool against q by Σ [q, w]², over its replies w.
  - *It is never below 0,* because each reply adds a square. [all sizes: `other_nonneg`, `Ports.lean`]
  - *It reads only the record.* It is a function of A, B and D, so how the replies were pooled does not matter. [`other_reads_the_record`]
  - *It adds up.* The count for q and the count for its opposite, J q, add up to the whole, for every pool. J = XZ is v6's interior duality. [`adds_to_the_whole`]
  - In the letters of step 9, twice the count is t t′ − x x′ − z z′. With the kept i it is t t′ − x x′ − y y′ − z z′, the form of step 27. [`in_the_letters_of_step_9`, `with_the_kept_i`; `PortScan.py`]
  - So for ports the weights between the forced points of step 41 are counts. What stays supplied is the pool, a fact of the start (step 58), and counting by the boundary form. *Physics reading:* this is Born's rule for one pair. The earlier version assumed its three properties as premises; here they are proved.
''')
step(80,'''- **80. The cone counts the "other" inside the pool.** Compare every reply of a pool once with every other: the squared brackets add up to AD − B². [all sizes: `cone_is_self_comparison`, `Ports.lean`; `PortScan.py`; `.obl`: `checks/obl/19a_pool_of_replies.obl`]
  - So step 9's cone, AD − B² ≥ 0, is not a condition put on records. It is 0 exactly when all replies are at one port.
  - *No pool lies outside, and every record inside is one,* up to a common factor. [`no_pool_outside`, `every_record_is_a_pool`]
  - So nothing has to refuse a table outside the cone: it is not the record of anything built. The earlier version refused such tables by starting one witness twice. That premise is not needed and not in the sources.
''')
s82='''- **82. Three ports reach every port; the words alone do not.** A line acts on ports by harmonic conjugation in its two ports (v6 C8).
  - *Words stay.* The lines of the words Z and X only move their own four ports among themselves: (1, 0), (0, 1), (1, 1), (1, −1). [`word_lines_keep_words`, `Ports.lean`; `.obl`: `checks/obl/19b_ports_beyond_words.obl`]
  - *A line that joins a port of X to a port of Z leaves at once.* The line through (1, 1) and (0, 1) sends (1, 0) to (1, 2). [`out_of_the_words`]
  - *Then every port is reached.* The three lines through (1, 0), (0, 1) and (1, 1) reach every whole-number port. [all sizes: `every_port_is_reached`; `PortScan.py`]
  - *The bare register cannot see it.* By twos, (1, 2) and (1, 0) are the same, and the only ports are F5's three charges. [`by_twos`] So the difference between the words and all ports is whether counts are kept or only taken by twos.
  - `.obl` keeps the conjugation out of its core, in an explicit `ProjectivePort` import, "so finite models remain decidable" (`DICTIONARY.md`). So the import is what is supplied. For more than one pair I have not done this in ports.

'''
rep("**How this fits steps 46–48.**",s82+"**How this fits steps 46–48.**")
# other steps where my words had got in
m=re.search(r"steps 51–\d+ \(Dec 26\)",s); rep(m.group(0),"steps 51–82 (Dec 26)")
rep("When held facts are the whole state of knowledge, the criterion comes down to which fact is let go: with an even number of witnesses the act then follows (step 72). In every case it is which question is asked (step 74). What is known cannot supply it (step 76).","For a full silent set, the criterion comes down to which profile comes in next (step 74). The comparison and the set cannot supply it (step 76).")
rep("The answer to a question about held facts is also a sign that order leaves (step 74); that it is the same kind of record is a reading.","The sign of a profile brought into a silent set is also a sign that order leaves (step 74).")
rep("For two copies of one record, the form is the share of \"other on every question\" (step 80).","For a pool of replies the form counts the \"other\" inside the pool (step 80), and between a pool and a port it is twice the count of \"other\" (step 78).")
rep("The premise that settles the weights in between is that an answer has the same share in every menu, asked of pooled records. Whole-number counts and one pair are enough (step 78, which corrects this line; steps 64 and 67).","For a pool of replies against a port, the weights in between are counts (step 78). For the words alone, see step 67.")
rep("The same holds one level up: what is known cannot pick a question (step 76).","The same holds one level up: the comparison and a silent set cannot pick the next profile (step 76).")
rep("In a start with more pairs, a couple of witnesses that holds one fact has the same words, comparisons and charge as a disclosed trace with its reader (step 68).","In a start with more pairs, two planes with one member between them have the same words, comparisons and charge as a disclosed trace with its reader (step 68).")
rep("In a start with several witnesses, held facts are such a record: a witness tied to two others has a kept item, and a couple that holds one fact is a disclosure (step 68);","In a start with several charge planes, a silent set is such a record: a plane joined to two others has a kept item, and two planes with one member between them are a disclosure (step 68);")
i=s.index("For held facts it is one thing, which question is asked: the question says which fact is let go and which act fires (steps 72 and 74)"); j=s.index("(step 76);",i)+len("(step 76);")
s=s[:i]+"For a full silent set it is one thing, which profile comes in next (steps 72 and 74), and the comparison and the set cannot pick it (step 76);"+s[j:]
rep("and for answers the counts settle them once pooled records can be answers and the same record always has the same share (step 78); for one pair, a witness that can be started twice is enough (step 80);","and for a pool of replies against a port they are counts (step 78);")
rep("The one-cell sign reference follows from acting.","The one-cell sign reference follows from the charge of what fires.")
rep("Lean proof: `checks/BornFromPools.lean`, step 78)","Lean proof: `related/not-obelisk/BornFromPools.lean`; step 78 now gets the weights from ports instead)")
open(p,'w',encoding='utf8').write(s)
B=re.compile(r"\b(two|several|one|started|each|the|left-over) witness(es)?\b|held facts|let go|helper|asker|two copies|menu",re.I)
for n,l in enumerate(s.split('\n'),1):
    if B.search(l): print(n,[m.group(0) for m in B.finditer(l)][:6],l[:90])
