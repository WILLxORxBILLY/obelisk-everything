import re,subprocess,os
os.chdir('/home/user/obelisk-everything/framework-20261223/checks')
FILES={'OneWitness':'Disclosures','OnlyReading':'UnchangedReading','TwoWitnesses':'SeveralPlanes','Ties':'TwoPlaneProfiles','WhatIsLeft':'LeftOverPlane','OneActOneFact':'OneTurnOneMember','QuestionAndAnswer':'BringingOneIn','WhoAsks':'NoRulePicksIt','NeverKnownAway':'FullSilentSets','AnyQuestion':'AnyPattern','SameWorld':'SameFrame','EveryChargedIsMade':'EveryChargedIsMade'}
ID={ # theorem and definition names
'kept_item_pairs_acting_with_reading':'kept_item_pairs_charged_with_uncharged','kept_item_makes_readable':'kept_item_gives_square_one','acting_is_not_reading':'square_minus_one_is_not_square_one',
'fair_coin':'plus_and_minus_are_equal','noether_is_reciprocity':'leaving_alone_is_reciprocal','driver_is_kept':'the_turn_leaves_it_alone','disclosed_facts_are_compatible':'disclosed_differences_are_silent','no_more_facts_than_disclosures':'no_more_members_than_disclosures','acting_word_squares_to_the_sign':'charged_word_squares_to_the_sign',
'odd_touched_is_the_charge':'odd_planes_is_the_charge','no_fact_about_one_alone':'one_plane_alone_is_charged','two_witnesses_read_relations':'uncharged_needs_both_planes','each_pair_gives_two_facts':'two_planes_hold_two','complete_knowledge_is_translation':'full_set_is_a_matching','oddTouched':'oddPlanes',
'hub_uses_one_meaning':'one_meaning_where_two_meet','group_of_three_shares_one_meaning':'one_meaning_at_every_plane_joined','sharing_more_excludes_others':'two_meanings_join_one_plane_only','held_are_silent':'members_are_silent','ties_pass_on':'joining_passes_on','no_tie_touches':'no_member_touches','at_most_one_alone':'at_most_one_plane_unjoined','two_meanings_make_a_couple':'two_meanings_make_a_double','shape_of_full_ties':'shape_of_a_full_set','alone_only_beside_couples':'unjoined_only_beside_doubles','two_cannot_act_together':'two_planes_are_uncharged','with_a_third_they_can':'three_planes_are_charged','fact_can_be_divided_out':'member_can_be_divided_out','couple_is_a_ledger':'two_planes_and_a_member_are_a_ledger','Held':'Mem','Together':'Silent','Alone':'Unjoined','Couple':'Double','Group':'OneMeaning',
'at_most_one_witness_is_left':'at_most_one_plane_is_left','if_anything_a_whole_witness':'if_anything_a_whole_plane','number_of_facts':'number_of_members','NoMoreFacts':'NoneCanBeAdded',
'two_changed_facts_share_one':'two_changed_members_share_one','replaced_by_a_fact':'replaced_by_a_member','an_act_settles_one_difference':'a_turn_settles_one_difference','fillers_are_other':'replacements_are_other','fillers':'fits','oneGap':'oneOnly','closed_gap':'closed_count','open_gap':'open_count','four_step_clock':'four_turns_return',
'question_says_which_fact_goes':'it_says_which_member_goes','fact_and_question_make_an_act':'member_and_g_make_a_turn','leftover_changes_only_the_question':'left_over_turns_keep_the_set','two_orders_two_answers':'two_orders_two_signs','asking_back_forgets':'going_back_forgets_the_order','no_priority_is_a_fair_coin':'no_priority_cancels',
'asking_is_one_act':'one_turn_across_two_sets','relabelling_moves_the_facts':'relabelling_moves_a_member','a_fact_survives_less_than_half':'a_member_stays_in_less_than_half',
'odd_world_keeps_a_witness':'odd_frame_keeps_a_charged_profile','even_world_leaves_nothing':'even_frame_leaves_nothing','odd_world_leaves_one_witness':'odd_frame_leaves_one_plane','closed_gap_has_one_new_fact':'closed_one_replacement','gap_always_has_a_new_fact':'always_a_replacement','open_gap_has_four':'open_four_replacements','open_gap_has_no_fifth':'open_no_fifth','number_of_facts_exact':'number_of_members_exact','one_act_at_most_doubles':'one_turn_at_most_doubles','least_number_of_acts':'least_number_of_turns','span_can_be_read':'span_is_uncharged',
'any_kind_to_any_other':'any_pattern_to_any_other','relabelling_toggles_the_kind':'relabelling_toggles_the_pattern','picker_can_be_read':'picker_can_be_uncharged','same_kind_is_one_act_apart':'same_pattern_is_one_turn_apart','Kinds':'Patterns','held':'inSet',
'couple_with_one_fact_is_a_disclosure':'two_planes_and_a_member_is_a_disclosure','facts':'members','World':'Frame','Facts':'Members','fact':'member','witness':'plane','acts':'turns'}
NOTE='\nWords used: a *charge plane* is one started other pair with is, isn\'t, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent\nset* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added.'
H={ # module comments, by file and index
('Disclosures',0):' # What disclosures add to one charge plane (step 62). Lean 4.15.0 core, no Mathlib.\n`q` is the charge of step 23. A charged item turns others and can be made; its word squares to the sign (step 61). A disclosure adds a\ntrace t, the profile twin of a made meaning m, and a reader W that tells t from m (step 59). That a formulation discloses is supplied. ',
('UnchangedReading',0):' # A reading that no turn changes, and turns that leave each other alone (step 64). Lean 4.15.0 core, no Mathlib.\nWords multiply by `mul`; `e` is the central order sign (step 26a). A reading gives a whole number to each word and changes sign with it. ',
('UnchangedReading','Actors'):' ## 3. There is always a turn that does it, once one charged item J is kept. `q` is the charge (steps 23, 61). ',
('UnchangedReading','as disclosures'):' ## 4. As many independent silent differences as disclosures. ',
('SeveralPlanes',0):' # Several charge planes (step 66). Lean 4.15.0 core, no Mathlib.\nF8: "The four-charge plane is its r = 2 building block." A profile on several planes is a list of meanings, one for each plane: neither 00,\nu 10, v 01, u+v 11 (F5). Different planes are silent to each other. ',
('SeveralPlanes','translation'):' ## 4. Full silent sets of two planes. Words of one plane: a sign and one of 1, u, v, c = u·v. ',
('TwoPlaneProfiles',0):' # Profiles on exactly two charge planes (step 68). Lean 4.15.0 core, no Mathlib.\nMeanings of a plane are pairs of bits, neither = 00 (F5). A profile on two planes is "meaning x at plane i, meaning y at plane j". Planes are\nsilent to each other, so the comparison of two such profiles is the sum of the comparisons at the planes they share (F8). ',
('TwoPlaneProfiles','Full sets'):' ### Full silent sets, any number of planes. ',
('TwoPlaneProfiles','takes three'):' ## 4. Two planes give uncharged profiles, three give charged ones. ',
('TwoPlaneProfiles','reader (step 59)'):' ## 5. Two planes with one member between them are a disclosed trace with its reader (step 59). ',
('LeftOverPlane',0):' # What is silent to a full silent set (step 70). Lean 4.15.0 core, no Mathlib.'+NOTE+'\nHere x is silent to every member and is not one of them; profiles that differ by a member count as one. `z` is neither. ',
('LeftOverPlane','Which of the two'):' **4. Which of the two, and how many members.** Count each profile as +1 if it is uncharged and −1 if it is charged, and add up.\nOne plane gives 1 − 3 = −2, each further plane multiplies the sum by −2, and a disclosure multiplies it by 2 (step 62). A member f halves\nthe sum exactly: profiles other to f cancel in pairs x, x + f, and profiles silent to f are counted twice. What is left at the end gives +1\n(nothing) or −2 (one plane). So with n planes and k disclosures, (−2)^n · 2^k = 2^(members) · (+1 or −2). ',
('OneTurnOneMember',0):' # One turn changes one member of a silent set (step 72). Lean 4.15.0 core, no Mathlib.'+NOTE+'\nThe turn by a charged a sends x to a + x when they are other, and leaves x alone when they are silent (F18). ',
('BringingOneIn',0):' # Bringing one profile into a full silent set (step 74). Lean 4.15.0 core, no Mathlib.'+NOTE+'\ng is an uncharged profile that is not in the set. `q`: true = charged, false = uncharged. ',
('NoRulePicksIt',0):' # No rule that reads only the comparison and the set picks the next profile (step 76). Lean 4.15.0 core, no Mathlib.'+NOTE+'\n`B` true = other, `q` true = charged. ',
('NoRulePicksIt','counted in'):' ## 1. Two silent sets on planes that are silent to each other. f is in the first set, β in the second; g belongs to the first planes and\nα to the second, with α other to β. The turn is by f + (g + α). ',
('NoRulePicksIt','look alike'):' ## 2. Let f and k be members, and let h be an uncharged profile that is other to k and silent to f. The relabelling below keeps every\ncomparison and every charge, keeps f, and sends k to k + f. ',
('EveryChargedIsMade',0):' # Step 62 for every size: firing makes every charged meaning, after any number of disclosures.\nLean 4.15.0 core, no Mathlib. A frame is a set of meanings with fusion `add`, comparison `B` and charge `q` (F7, F8, step 23). ',
('FullSilentSets',0):' # Full silent sets, for every size (steps 70 and 72). Lean 4.15.0 core, no Mathlib. A frame is built from one charge plane by\ndisclosures and by further started planes, in any order.'+NOTE+' ',
('FullSilentSets','No hand counts'):' ## Replacements, and a profile that picks out one member. ',
('FullSilentSets','exact number'):' ### The exact number of members. ',
('SameFrame',0):' # Which disclosure does not matter, and two planes with one member between them are a disclosure (steps 62, 68).\nLean 4.15.0 core, no Mathlib. The matches are written down, so no classification of charges is cited. ',
('SameFrame','couple'):' ## Two further planes, x and y, with one member between them: "u with u", x = y = u (step 68). ',
('AnyPattern',0):' # Any pattern of comparisons with a silent set can be carried to any other (steps 74, 76). Lean 4.15.0 core, no Mathlib.'+NOTE+' ',
('AnyPattern','Kinds of'):' ## 1. Patterns. The members are f i, for i in a finite list. The pattern of a profile says which members are other to it.\nA relabelling f i ↦ f i + f j changes the pattern only at i, where it adds the bit at j. ',
('AnyPattern','same kind'):' ## 3. Two profiles with the same pattern (step 74). ',
}
D={ # explanations, by NEW name
'charged_always_lead':'**Charged always lead, by exactly 2·2^k.** The sign of the lead never changes.',
'unchanged_reading_is_zero':'**1.** A turn done twice sends w to −w (step 26c). So a reading that this turn cannot change is 0 on w: as many +1 as −1.',
'plus_and_minus_are_equal':'With p times +1 and m times −1, a reading of 0 says p = m.',
'an_actor_exists':'Let m be silent to J and to the kept set, and other to w. Then m or m + J is charged, and is still silent to the kept set and other to w.\nIf w is other to J, J itself does it. So every word outside the span of what is kept reads 0.',
'leaving_alone_is_reciprocal':'**4. Leaving alone is reciprocal, by F2.** Let x and y be silent to J. The turn by x + J leaves y alone exactly when the turn by y + J\nleaves x alone.',
'the_turn_leaves_it_alone':'And the turn by x + J leaves x itself alone.',
'disclosed_differences_are_silent':'Let the difference r i of the i-th disclosure be silent to every item before it (`trace_minus_meaning`), and let r j lie before disclosure i\nwhenever j < i. Then the differences are silent to each other. So k disclosures give at least k independent members of a silent set.',
'no_more_members_than_disclosures':'No more than k. k + 1 independent members would span L = 2^(k+1) uncharged words, and every other block of L words is half charged. So\ncharged words would be fewer than uncharged ones by L. But charged words always lead (`charged_always_lead`). c and d count charged and\nuncharged.',
'oddPlanes':'the profile is not neither on an odd number of planes',
'odd_planes_is_the_charge':'**1. Charge counts planes by twos.** "Not neither on an odd number of planes" is a charge of step 23, for any number of planes: it obeys\nq(x + y) = q x + q y + B x y, and it is 1 on every started item.',
'one_plane_alone_is_charged':'**2.** A profile on exactly one plane is charged.',
'uncharged_needs_both_planes':'With two planes, every uncharged profile except neither is on both.',
'two_planes_hold_two':'Two planes give two independent profiles for a silent set.',
'no_table_for_the_nine':'**3. No table of fixed signs fits the nine uncharged profiles of two planes.** `a i j` is the sign (true = −1) of "meaning i at one, meaning j\nat the other". The three even matchings must multiply to +1 and the three odd ones to −1 (step 26a). No table does it.',
'signRule':'"u with f u", "v with f v" and "c with f c" are together in a full silent set, with consistent signs, exactly when f keeps every product.',
'silent_is_same':'On one plane, silent means same (F5: is, isn\'t and both are all other to each other).',
'Silent':'A silent set of two-plane profiles: each names two meanings that are not neither, it can be written from either end, and any two are silent to\neach other. Two of them that meet at one plane compare there only; two between the same two planes compare at both.',
'one_meaning_where_two_meet':'**1. One meaning where two meet.** If plane h is joined to two different planes a and b, then every member at h uses the same meaning m.\nAny number of planes.',
'one_meaning_at_every_plane_joined':'**2.** With h joined to a and b, every member at a uses one meaning too.',
'two_meanings_join_one_plane_only':'**3.** If a is joined to h by two different meanings, a is joined to no other plane.',
'cmp':'The comparison of two such profiles: the sum of the comparisons at the planes they share (F8).',
'Full':'None can be added: a two-plane profile that is silent to every member is a member.',
'joining_passes_on':'In a full set, joining passes on: if i is joined to j and j to k, then i is joined to k, with the same meanings.',
'Double':'Two planes joined by all three meanings, and joined to no other.',
'OneMeaning':'One of three or more planes that are joined by one meaning each.',
'at_most_one_plane_unjoined':'At most one plane is not joined.',
'two_meanings_make_a_double':'Two different meanings at j join j to one other plane by all three.',
'shape_of_a_full_set':'**The shape of every full silent set of two-plane profiles, for any number of planes.** Each plane is not joined, or joined to one other by\nall three meanings, or one of three or more joined by one meaning each.',
'unjoined_only_beside_doubles':'If one plane is not joined, every other plane is joined to one other by all three meanings.',
'two_planes_are_uncharged':'A profile on exactly two planes is uncharged.',
'three_planes_are_charged':'A profile on exactly three planes is charged.',
'member_can_be_divided_out':'Plane 1, and planes 2 and 3 with the member "u with u". Among profiles silent to that member, adding it never changes the charge. So it can\nbe divided out.',
'two_planes_and_a_member_are_a_ledger':'W = u at plane 2 is charged; r = "v with v" is uncharged, and W is other to it; t = (u+v at plane 1) with r is charged, has the comparisons of\nu+v at plane 1, and is other to W. That is step 59: a trace, its meaning and its reader.',
'NoneCanBeAdded':'**None can be added** means: every profile left over is charged.',
'all_left_are_other':'**1.** Two different profiles left over are other. If they were silent, their sum would be uncharged and silent to every member.',
'at_most_one_plane_is_left':'**2. At most one plane is left.** If a and b are two different profiles left over, the only other one is a + b. So what is left is nothing, or\nthe three charges of one plane. Any size.',
'if_anything_a_whole_plane':'**3.** If one profile is left, then in a frame where nothing is silent to everything there is one other to it, so a whole plane is left.',
'others_cancel':'Profiles other to a member cancel in pairs.',
'number_of_members':'Every full silent set has the same number of independent members. If 2^(n+k) = 2^members · 2^(what is left: 0 or 1), then members = n + k or\nn + k − 1.',
'two_changed_members_share_one':'**1. One turn changes at most one independent member.** If the turn by a changes both f and g, it leaves f + g alone.',
'replaced_by_a_member':'The changed member f is replaced by a + f, which is uncharged and silent to every member that stays.',
'a_turn_settles_one_difference':'**2.** Let f be in one full set and g in another, and let them be other. Then a = f + g is charged, its turn sends f to g, and it leaves alone\nevery member that the two sets share.',
'replacements_are_other':'**3.** Take one member out of a full set. Two different profiles that could each make it full again are other to each other.',
'closed_count':'**4.** After one member is taken out, count the profiles silent to the rest: r uncharged (neither included) and a charged. The signed count of\nstep 70 doubles: from 1 to 2 when nothing was left over, from −2 to −4 when a plane was. So there are 4 profiles, or 16.',
'it_says_which_member_goes':'**1.** Every member that is other to g has to go if g comes in. If f and x are both other to g, then x + f is silent to g and stays. So exactly\none independent member goes, and g says which.',
'member_and_g_make_a_turn':'f + g is charged, and its turn is the one of step 72.',
'left_over_turns_keep_the_set':'**4.** Let l be charged and silent to every member. Its turn leaves the set alone. If l is other to g, it sends g to l + g, which is uncharged\nand takes the place of the same member.',
'two_orders_two_signs':'**2. The two orders give the two signs.** The turn by the word g·f sends the word f to g; the turn by f·g sends it to −g; and g·f = −(f·g).',
'going_back_forgets_the_order':'**3.** Bring f back in afterwards. The two orders now send g to f and to −f. So the sign that f had is not recovered unless the order was kept.',
'no_priority_cancels':'With no priority between the two orders (decision 3), p = p\'. Then +1 and −1 have equal weight, and the reading is 0.',
'one_turn_across_two_sets':'The turn by f + (g + α): f becomes g + α; f + β stays; and every member silent to it stays.',
'relabelling_moves_a_member':'The relabelling keeps f and sends k to k + f.',
'a_member_stays_in_less_than_half':'**3.** With s independent members there are 2^s − 1 patterns. A given member stays in 2^(s−1) − 1 of them, always fewer than half.',
'ext':'One disclosure (steps 59, 62). The new meanings are v + a·r + b·ρ: r is the difference between the trace and its meaning, uncharged and silent\nto the old frame; ρ is silent to the old frame, other to r, with any charge c.',
'pair':'The first charge plane: u, v, u + v, all charged.','fresh':'A further started plane: silent to everything before it.',
'Grown':'**Frames grown from one plane.** Each step picks any charged meaning m to disclose and any old meaning w for what else the reader reads.',
'Good':'The three statements that carry the induction.',
'Built':'Frames with an odd (`true`) or even (`false`) number of started planes, and any disclosures.','Sum':'Adding up over all profiles of a frame.','silentTo':'x is silent to every member in the list.',
'sum_over_what_is_left':'**A member cancels every profile that is other to it.** So the sum over the profiles silent to all members is the whole sum.',
'odd_frame_keeps_a_charged_profile':'**With an odd number of planes, no silent set reaches everything.** Take any silent set. There is a charged profile silent to all of it.',
'Span':'Profiles that are sums of members.',
'twice_the_sum':'The profiles silent to all members add up to the sum of the frame, and adding a silent profile a only reorders them.',
'even_frame_leaves_nothing':'**With an even number of planes, a full silent set leaves nothing.** No charged profile is silent to all of it.',
'odd_frame_leaves_one_plane':'**With an odd number of planes, a full silent set leaves exactly one plane.** There are charged a and b, other to each other and silent to every\nmember, and every profile silent to all members is neither, a, b or a + b, up to sums of members.',
'closed_one_replacement':'**Step 72, even number of planes.** Take f out of a full set. Any two uncharged g and h that are silent to the rest and other to f are the same up\nto sums of members. So at most one new profile fits.',
'built_nothing_hidden':'In a built frame only neither is silent to everything.','double_silence':'**Double silence.** If every profile that is silent to all members is silent to x too, then x is a sum of members (F17 for silent sets).',
'always_a_replacement':'**Every independent member has a profile that picks it out**: other to it, silent to the rest, and uncharged. So something new always fits in\nits place.',
'open_four_replacements':'**Step 72, odd number of planes: four fit.** Let g fit in the place of f, and let a and b span the plane left over, chosen other to g. Then g, g + a,\ng + b and g + a + b + f all fit, and they are other to each other.',
'representative':'Such a choice always exists: if a is silent to g, then a + f is other to g, and it is the same profile up to a member.',
'open_no_fifth':'**Step 72, odd number of planes: no fifth fits**, up to sums of members.',
'BuiltN':'As `Built`, and counting: m = started planes + disclosures.','sum_exact':'The sum over any frame, exactly: −2^m for an odd number of planes, 2^m for an even number. And one profile counts as one.',
'Indep':'Independent members: none is a sum of the ones after it.','size_of_span':'s independent members have 2^s sums.',
'number_of_members_exact':'**The number of members, exactly.** With m started planes and disclosures in all, every full silent set has m independent members when the number of\nplanes is even, and m − 1 when it is odd.',
'one_turn_at_most_doubles':'**One turn at most doubles what two silent sets have in common.**',
'least_number_of_turns':'**The least number of turns.** If k turns carry L to M, where M has 2^s profiles and the two have 2^c in common, then s ≤ c + k. So k is at least the\nnumber of independent members in which they differ, and by `a_turn_settles_one_difference` that many are enough.',
'Same':'Two frames are the same up to renaming: a one-to-one renaming that keeps fusion, comparison and charge.',
'reader_does_not_matter':'**What the reader reads does not matter.** The disclosed meaning m does not enter the frame `ext W c` at all, and the reader\'s row w enters only\nthrough the bit c. The renaming ρ ↦ ρ + r turns one value of c into the other.',
'disclosures_agree':'Disclosing in the same frame, or in one that is the same up to renaming, gives the same frame.','after':'The frame after a list of disclosures, given by their bits.',
'readOff':'What is read off a profile that is silent to the member.',
'two_planes_and_a_member_is_a_disclosure':'**Two planes with one member between them are a disclosure, in any frame.** On profiles silent to the member, `readOff` keeps fusion, comparison and\ncharge, reaches every profile of the disclosed frame, and forgets exactly the member.',
'set_the_others':'With one member j other to the profile, every other bit can be set as wanted.',
'any_pattern_to_any_other':'**Any pattern can be carried to any other**, for any number of members. (A pattern is not all silent.)',
'relabelling_toggles_the_pattern':'It adds "is f other to g" at the member k that h picks out, and changes nothing at members silent to h.',
'picker_can_be_uncharged':'A profile h that picks out one member k can always be chosen uncharged: if h is charged, h + k is uncharged and picks out the same member.',
'same_pattern_is_one_turn_apart':'Let g and g\' be uncharged, other to each other, with the same comparisons with every member. Then g + g\' is charged, its turn leaves every member\nalone, and it sends g to g\'.',
}
BAN=re.compile(r"\b(witness\w*|facts?|ties?|tied|couples?|hub|helpers?|asker|asks?|asked|asking|questions?|answers?|know\w*|menus?|gaps?|worlds?)\b",re.I)
left=[]
for old,new in FILES.items():
    s=open(old+'.lean').read()
    if old=='TwoWitnesses':
        i=s.index('/-- **5. Bell'); j=s.index('end TwoWitnesses'); s=s[:i]+s[j:]; s=re.sub(r'#print axioms TwoWitnesses\.(carried_answers_at_most_two|forced_reading_is_more)\n','',s)
    if old=='OnlyReading':
        i=s.index("/-- **2. Born's rule for sums."); j=s.index('end Reading'); s=s[:i]+s[j:]; s=re.sub(r'#print axioms OnlyReading\.(pool_reads_only_the_kept_word|three_four_five)\n','',s)
    # split comments from code; rename identifiers in code only
    out=[];pos=0;h=0
    for m in re.finditer(r"/-[-!](.*?)-/",s,re.S):
        code=s[pos:m.start()]; out.append(('c',code)); out.append(('d',m.group(0))); pos=m.end()
    out.append(('c',s[pos:]))
    def ren(c):
        c=re.sub(r"\b"+old+r"\b",new,c)
        return re.sub(r"[A-Za-z_][A-Za-z0-9_']*",lambda k:ID.get(k.group(0),k.group(0)),c)
    res=[]
    for k,(t,x) in enumerate(out):
        if t=='c':
            y=ren(x); y=re.sub(r"--[^\n]*",lambda q:q.group(0) if not BAN.search(q.group(0)) else '-- ',y) if BAN.search(' '.join(re.findall(r"--[^\n]*",y))) else y
            res.append(y); continue
        body=x[3:-2]
        if x.startswith('/-!'):
            key=(new,0) if h==0 else next(((f,i) for (f,i) in H if f==new and isinstance(i,str) and i in body),None); h+=1
            if key in H: body=H[key]
            res.append('/-!'+body+'-/')
        else:
            nx=ren(out[k+1][1]); q=re.match(r"\s*(?:@\[[^\]]*\]\s*)?(?:set_option[^\n]*\n)?(?:open Classical in\s*)?(?:include[^\n]*\n)?(?:noncomputable )?(theorem|def|inductive|structure|abbrev) ([A-Za-z0-9_'.]+)",nx)
            name=q.group(2) if q else None
            if name in D and BAN.search(body) or name in D and name in('charged_always_lead','an_actor_exists','cmp','others_cancel','Full','Double','OneMeaning','two_changed_members_share_one'): body=' '+D[name]+' '
            res.append('/--'+body+'-/')
        if BAN.search(res[-1]): left.append((new,' '.join(res[-1].split())[:260]))
    t=''.join(res); subprocess.run(['git','mv',old+'.lean',new+'.lean'],check=True) if old!=new else None
    subprocess.run(['git','mv',old+'.log',new+'.log'],check=True) if old!=new else None
    open(new+'.lean','w').write(t)
print(len(left)); [print(*x) for x in left]
