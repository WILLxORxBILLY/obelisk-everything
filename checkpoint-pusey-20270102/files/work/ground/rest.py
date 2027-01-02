import re,os,subprocess
os.chdir('/home/user/obelisk-everything/framework-20261223')
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:100]); return s.replace(a,b)
git=lambda *a:subprocess.run(['git',*a],check=True)
# --- set aside what rests on physics premises
os.makedirs('related/not-obelisk',exist_ok=True)
for f in 'From-one-witness Physics-items Two-witnesses Ties What-is-left One-act-one-fact Question-and-answer Who-asks Rigour-pass Rigour-second-round Two-copies'.split(): git('mv',f'related/{f}.md',f'related/not-obelisk/{f}.md')
for f in 'BornFromPools.lean BornFromPools.log BornScan.py BornScan.log TwoCopies.lean TwoCopies.log TwoCopyScan.py TwoCopyScan.log'.split(): git('mv','checks/'+f,'related/not-obelisk/'+f)
for f in ('19a_two_copies_answers','19b_two_copies_tables'): git('mv',f'checks/obl/{f}.obl',f'related/not-obelisk/{f}.obl'); git('mv',f'checks/obl/receipts/{f}.json',f'related/not-obelisk/{f}.json')
save('related/not-obelisk/README.md','''# Set aside: not part of the Obelisk chain

Agent-written, Dec 26, 2026. These are my own earlier reports and checks. Billy asked that everything not grounded in Obelisk be changed. The mathematics in them passed its checks, but they use words or premises that the Obelisk sources do not have.

`../GROUNDING.md` says what was wrong with each and what replaced it. File names and theorem names in these reports are the old ones.

- **Words I made up:** witness (for a charge plane), fact, tie, couple, asker, helper, letting go.
- **Premises I brought in from physics:** shares and menus, answers that remove other answers, one witness started twice, pooled records as answers.
''')
# --- CHAIN small fixes
p='CHAIN.md'; s=load(p)
s=rep(s,"It is 0 exactly when all replies are at one port.","It is 0 exactly when all replies are at one port (step 9).")
i=s.index("    - **26a."); j=s.index("    - **26c."); t=s[i:j]
t=t.replace("menu_has_no_table","set_has_no_table"); t=re.sub(r"\bmenus\b","sets",t); t=re.sub(r"\bmenu\b","set",t); s=s[:i]+t+s[j:]; save(p,s)
q='checks/SignBit.lean'; t=load(q); t=t.replace("menu_has_no_table","set_has_no_table"); t=re.sub(r"\bmenus\b","sets",t); t=re.sub(r"\bmenu\b","set",t); t=t.replace("section Menus","section Sets").replace("end Menus","end Sets"); save(q,t)
# --- FRAMEWORK
p='FRAMEWORK.md'; s=load(p)
s=rep(s,"it is decision 3, no priority, applied to readings. A turn done twice sends w to −w, so a reading that no actor changes is 0 on w. [Lean, every size: `unchanged_reading_is_zero`, `checks/OnlyReading.lean`; `CHAIN.md` step 64]","it is decision 3, no priority, applied to readings. A turn done twice sends w to −w, so a reading that no turn changes is 0 on w. [Lean, every size: `unchanged_reading_is_zero`, `checks/UnchangedReading.lean`; `CHAIN.md` step 64]")
s=rep(s,"In a world grown from one witness by one disclosure, keep any one made item J. Exactly three readable words stay silent to J,","In a frame grown from one charge plane by one disclosure, keep any one made item J. Exactly three uncharged words stay silent to J,")
s=rep(s,"There, exactly one of m and m ⊕ J acts, and the i is J itself. [Lean, every size: `kept_item_pairs_acting_with_reading`, `kept_item_makes_readable`, `checks/OneWitness.lean`; `CHAIN.md` steps 61 and 62, `related/From-one-witness.md`]","There, exactly one of m and m ⊕ J is charged, and the i is J itself. [Lean, every size: `kept_item_pairs_charged_with_uncharged`, `kept_item_gives_square_one`, `checks/Disclosures.lean`; `CHAIN.md` steps 61 and 62]")
s=rep(s,"In the dihedral case two of the three words could not act. [Lean, every size: `acting_word_squares_to_the_sign`, `checks/OnlyReading.lean`; `CHAIN.md` step 64]","In the dihedral case two of the three words could not act. [Lean, every size: `charged_word_squares_to_the_sign`, `checks/UnchangedReading.lean`; `CHAIN.md` step 64]")
i=s.index("*Added later on Dec 26:* one premise, asked of pools with real weights, settles the weights in between:"); j=s.index("`CHAIN.md` step 78]",i)+len("`CHAIN.md` step 78]")
s=s[:i]+"*Added later on Dec 26:* for a pool of replies against a port the weights in between are counts. Add up the squared brackets [q, w]² over the replies w. The result is never below 0, reads only the record A, B, D of step 9, and adds up to the whole with the count for the opposite port. With t for the cosine, that is (1 + t)/2, so the rival (1 + t³)/2 of part (c) is not a count. The pool stays supplied. [Lean, every size: `checks/Ports.lean`; `CHAIN.md` step 78] For the words alone, see `CHAIN.md` step 67."+s[j:]
s=rep(s,"the counts settle them once pooled records can be answers and the same record always has the same share (`CHAIN.md` step 78);","for a pool of replies against a port they are counts (`CHAIN.md` step 78);")
s=rep(s," In a start with several witnesses, disclosures and kept items are facts held between witnesses (`CHAIN.md` step 68)."," In a start with several charge planes, a silent set can give both a kept item and a disclosure (`CHAIN.md` step 68).")
save(p,s)
p='README.md'; s=load(p)
s=rep(s,"two witnesses make a fact (66);","charge across several charge planes (66);")
s=rep(s,"with several witnesses it is forced by the facts they hold, step 68);","with several charge planes a silent set can force it, step 68);")
s=rep(s,"the selection criterion; the weights between the forced points; and the real completion.","the selection criterion; the weights between the forced points (for a pool against a port they are counts, step 78); and the real completion.")
s=rep(s,"its four items reduce to no priority, the criterion, a kept item, and acting (step 64).","its four items reduce to no priority, the criterion, a kept item, and the charge of what fires (step 64).")
save(p,s)
# --- STATUS
p='STATUS.tsv'; L=load(p).rstrip('\n').split('\n')
N={'62':("What disclosures add to one charge plane: only their number matters; charged meanings always lead; a kept made item serves as the i, and with one disclosure carries the light-cone form","checks/Disclosures.lean; checks/EveryChargedIsMade.lean; checks/SameFrame.lean; checks/GrowScan.py; checks/obl/11_one_plane.obl"),
'64':("A reading that no turn changes is 0 on every word some turn moves; leaving alone is reciprocal (F2); no separate sign reference on a pair that fires; k disclosures allow exactly k independent silent uncharged meanings","checks/UnchangedReading.lean; checks/ReadingScan.py; checks/obl/12_only_reading.obl"),
'66':("Charge across several charge planes (F8): charged = not neither on an odd number of planes; nine uncharged profiles between two planes, no table of fixed signs; full silent sets have disclosures + 2 per pair of planes members","checks/SeveralPlanes.lean; checks/FullSilentSets.lean; checks/SeveralPlanesScan.py; checks/obl/13a to 13c"),
'68':("Uncharged profiles on exactly two planes: one meaning where two meet; the shape of every full silent set of them; a kept item can be forced; two planes with one member between them are a disclosure","checks/TwoPlaneProfiles.lean; checks/SameFrame.lean; checks/TwoPlaneScan.py; checks/obl/14a, 14b"),
'70':("A full silent set leaves over at most one charge plane: none for an even number of started planes, one for an odd number; the exact number of members","checks/LeftOverPlane.lean; checks/FullSilentSets.lean; checks/LeftOverScan.py; checks/obl/15a, 15b"),
'72':("One turn changes one member of a full silent set, or none; least number of turns = members that differ; one replacement when nothing is left over, four when a plane is; four turns return","checks/OneTurnOneMember.lean; checks/FullSilentSets.lean; checks/OneTurnScan.py; checks/obl/16a, 16b"),
'74':("Bringing one profile into a full silent set takes one turn: it says which member goes; its sign is the sign of the order; the plane left over moves it and no member","checks/BringingOneIn.lean; checks/AnyPattern.lean; checks/BringingInScan.py; checks/obl/17a, 17b"),
'76':("The comparison and the set cannot pick the next profile: any pattern is carried to any other; one turn across two silent sets","checks/NoRulePicksIt.lean; checks/AnyPattern.lean; checks/TwoSetsScan.py; checks/obl/18_two_sets_one_turn.obl"),
'78':("How much a pool of replies is other to a port, by the squared bracket: never below 0, reads only the record A, B, D, adds up to the whole","checks/Ports.lean; checks/PortScan.py","Lean core, all sizes + whole-number scan","n/a"),
'80':("The cone counts the other inside the pool: A D - B^2 is the sum of squared brackets between replies; no pool outside, every record inside is a pool up to a factor","checks/Ports.lean; checks/PortScan.py; checks/obl/19a_pool_of_replies.obl","Lean core, all sizes + scan + 5 .obl judgments","n/a")}
out=[]
for l in L:
    c=l.split('\t')
    if c[0] in N:
        n=N[c[0]]; c[1],c[2]=n[0],n[1]
        if len(n)==4: c[3],c[4]=n[2],n[3]
        c[3]=c[3].replace("; Born between the forced points: step 78",""); c[3]=re.sub(r"any number of witnesses \(odd/even\) \+ two-witness results","any number of planes + two-plane results",c[3]).replace('witnesses','planes'); c[4]=c[4].replace('witnesses','planes')
    out.append('\t'.join(c))
out.append("82\tThree ports reach every whole-number port by harmonic conjugation in their lines; the word lines keep their four; by twos the difference is lost\tchecks/Ports.lean; checks/PortScan.py; checks/obl/19b_ports_beyond_words.obl\tLean core, all sizes + scan + 3 .obl judgments\tn/a")
save(p,'\n'.join(out)+'\n')
# --- run_all
p='tools/run_all.sh'; s=load(p)
for a,b in {'OneWitness':'Disclosures','OnlyReading':'UnchangedReading','TwoWitnesses':'SeveralPlanes','Ties':'TwoPlaneProfiles','WhatIsLeft':'LeftOverPlane','OneActOneFact':'OneTurnOneMember','QuestionAndAnswer':'BringingOneIn','WhoAsks':'NoRulePicksIt','NeverKnownAway':'FullSilentSets','AnyQuestion':'AnyPattern','SameWorld':'SameFrame','BornFromPools TwoCopies':'Ports','TwoWitnessScan':'SeveralPlanesScan','TieScan':'TwoPlaneScan','LeftScan':'LeftOverScan','ChangeScan':'OneTurnScan','AskScan':'BringingInScan','AskerScan':'TwoSetsScan','BornScan TwoCopyScan':'PortScan'}.items():
    n=len(re.findall(r'\b'+a+r'\b',s)); assert n==1,(a,n); s=re.sub(r'\b'+a+r'\b',b,s)
i=s.index('  out=$(python3 -I "$FW/checks/$f.py" 2>&1); rc=$?\n'); j=s.index('done',i)
s=s[:i]+'''  out=$(python3 -I "$FW/checks/$f.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  # some scans print numbers that the chain uses, so the output must also match the saved log
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/$f.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/$f.py" $rc "$msg"
'''+s[j:]
save(p,s)
# --- obl README
p='checks/obl/README.md'; s=load(p); L=s.split('\n'); R={}
R['`11_one_witness.obl`']="| `11_one_plane.obl` | Step 62 (rewritten Dec 26): in step 59's frame, keep one made item J; among meanings silent to J exactly one of m and m + J is charged | {n} |"
R['`13a_acting_is_odd.obl`']="| `13a_charged_is_odd.obl`, `13b_nine_no_table.obl`, `13c_uncharged_needs_both.obl` | Step 66 (rewritten Dec 26): charged means not neither on an odd number of planes; the nine uncharged profiles of two planes have no table of fixed signs (infeasible), and one fewer rule leaves it free; every uncharged profile that is not neither is on both planes | {n} |"
R['`14a_ties_that_meet.obl`']="| `14a_where_two_meet.obl`, `14b_three_planes.obl` | Step 68 (rewritten Dec 26): two profiles that meet at one plane are silent exactly when they use the same meaning there; on two planes uncharged, on three charged; a member can be divided out | {n} |"
R['`15a_two_witnesses']="| `15a_two_planes_nothing_left.obl`, `15b_three_planes_one_left.obl` | Step 70 (rewritten Dec 26): two planes, nothing is silent to a full silent set except its members (infeasible); three planes, everything left over is charged (forced) | {n} |"
R['`16a_closed']="| `16a_two_planes_one_turn.obl`, `16b_three_planes_free.obl` | Step 72 (rewritten Dec 26): take one member out; with two planes the turn that changes it is forced, with three it is free | {n} |"
R['`17a_question']="| `17a_which_member_goes.obl`, `17b_left_over_plane.obl` | Step 74 (rewritten Dec 26): an uncharged g that comes in says which member goes (forced); turns by the plane left over change no comparison with a member and move some g | {n} |"
R['`18_asker']="| `18_two_sets_one_turn.obl` | Step 76 (rewritten Dec 26): one turn across two silent sets on four planes, 12 cases | {n} |"
R['`19a_two_copies']="| `19a_pool_of_replies.obl`, `19b_ports_beyond_words.obl` | Steps 80 and 82 (added Dec 26): for all 576 pools of two replies, the cone of step 9 is the squared bracket and is 0 exactly at one port, and by twos ports cannot be told apart; the word lines keep the word ports, and a line from a port of X to a port of Z does not | 8 |"
used=set()
for k,l in enumerate(L):
    for a,b in R.items():
        if l.startswith('| '+a): n=l.rstrip(' |').split('|')[-1].strip(); L[k]=b.replace('{n}',n); used.add(a)
assert len(used)==len(R),set(R)-used
save(p,'\n'.join(L))
