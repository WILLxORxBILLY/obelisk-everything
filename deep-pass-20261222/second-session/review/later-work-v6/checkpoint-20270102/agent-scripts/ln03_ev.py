import json
H='scratch/lw/files/02ae5b282fce67e0e5ae2aa4e7092cf28ee832fb/framework-20261223/'
P='later/02ae5b282f/framework-20261223/'
R=[]
def ev(f,line,claim,kind,frm=None,to=None,nl=1,speaker=None,date=None,study=None):
    L=open(H+f,encoding='utf-8').read().split('\n')
    t='\n'.join(L[line-1:line-1+nl])
    if frm:
        i=t.index(frm); t=t[i:]
    if to:
        j=t.index(to); t=t[:j+len(to)]
    assert t.strip()
    if speaker is None:
        speaker='Lean file' if f.endswith('.lean') else 'program file' if f.endswith('.obl') else 'report of a study'
    if date is None:
        date='not stated in the file' if f.endswith('.obl') else '2027-01-02'
    if study is None:
        study='framework-20261223/'+('/'.join(f.split('/')[:-1]) if '/' in f else '')
    R.append(dict(id='LN-03-%03d'%(len(R)+1),quote=t,file=P+f,line=line,date=date,speaker=speaker,claim=claim,study=study,kind=kind))

f='closure/first/README.md'
ev(f,19,"Run 91: the first silence is forced; the two orders of the first act mean the same and nothing is other to itself. By the report: Lean twins, G18.",'forced')
ev(f,48,"From one pair only x, y and the two together are ever told by comparing; silent made things then mean the same (Lean stands_still, by the report).",'result',frm='From one pair only',to='[Lean: `stands_still`]')
ev(f,58,"In a world of links, a link answering all links between five points as i-j does is i-j, so nobody inside reads how it was made (Lean is_its_meaning, no_reading, by the report).",'result')
ev(f,72,"By program, from one pair one reading leaves links (12 of 12 ways); any second made thing read gives a start joining three sides (1,920 of 1,920).",'result',frm='**I tried every way.**',to='[Program: `orders.log`]')
ev(f,93,"Limit: that anything is read is not shown, nor that the world began with one pair.",'status-or-limit',nl=2)
ev(f,15,"Run 92 withdraws run 91's word: nothing is read for how it was made; a double comes in with a start thing that tells it. The trade of a branch for two readings is off.",'correction')
f='closure/first/First.lean'
ev(f,19,"Lean stands_still, with B zero on self and symmetric, x and y other, and every start thing meaning x or y: all things mean x, y or x+y, and silent ones are equal. Lean file present, not rerun.",'result',to='∨ mean B m t = x + y)')
f='closure/who/README.md'
ev(f,17,"Run 92: nobody reads how a thing was made; what looked like reading is a meeting in which one past takes for its own what another knows better.",'result')
ev(f,43,"If anything tells a double apart from what it looks like, a start thing unknown to that past is behind it (Lean knows_more, first_reader, by the report).",'result')
ev(f,54,"Theorem: a past knowing four or more points in a world of links has no newcomer link that passes for one of its own (Lean shows_itself; with is_its_meaning for five).",'result')
ev(f,75,"Supplied after run 92: a start with room (no past knows all of it) and a start that branches.",'supplied',nl=5,frm='| Before (run 91) | Now |')
ev(f,83,"Open: where the branch comes from; it is put back into the start.",'open')
ev(f,85,"Open: which past one is and with what weight.",'open')
f='closure/minus/README.md'
ev(f,21,"Run 93: the sign of one finished thing is a name and no fact; nobody sees it.",'result')
ev(f,22,"Whether y x is the opposite of x y is one bit for the world and a fact, seen by anyone who can ask and gets answers; five rounds suffice (Lean star_is_order; G20).",'result')
ev(f,24,"What stays supplied after run 93: that an asking gives an answer at all.",'supplied')
ev(f,34,"Theorem: a rule that says plus round each closed set of rounds has a table of answers; beyond names only closed-set signs are facts (Lean, by the report).",'result')
ev(f,58,"Minus is forced only if [x, y] and [y, x] are two acts; if a pair is one comparing no minus is forced, and nothing there decides.",'open')
ev(f,87,"The attempt to force the branch from the minus fails: with five points and two goes it can be told without a branch.",'countermodel')
ev(f,99,"Open: why an asking gives an answer, one of two, and which; comparisons alone never give it.",'open')
f='closure/answer/README.md'
ev(f,19,"Sharing theorem, any world, any number of made things silent to each other: they can share an open answer just when one made thing is other to all of them (Lean as_many_as_sides).",'result')
ev(f,25,"A record that can be read and is still there needs a thing with three sides (Lean a_record_needs_three_sides, by the report).",'result')
ev(f,26,"A world of links has no such record, whatever is made (Lean links_keep_no_record).",'countermodel')
ev(f,32,"The report holds that branch, room, answers and readers are all asked for by one demand: something open can be written down, read, and still be there. The demand is put in.",'supplied')
ev(f,57,"Which answer came is no fact: going round with c leaves all sure things and turns the sharers' answers together (Lean which_is_no_fact).",'result')
ev(f,62,"Whoever leaves one sharer out finds all as if one answer had come (Lean as_if_answered); only whoever reaches all can tell none did.",'result')
ev(f,67,"If x is open, plus and minus weigh alike (invariance under exchange); that there is a weight at all stays supplied.",'supplied')
ev(f,88,"Strictly, among links no act makes an agreement that was not there; but for comparing, closed worlds with an even number of points (six, eight) are exceptions. Correction of the first form of run 94.",'correction',frm='*And as far as comparing tells?*',to='With an odd number never.')
ev(f,116,"What is left supplied after run 94: the comparing, the order's minus, a weight on the ways, and the demand.",'supplied')
ev(f,124,"Limit: that D7's recover is asked inside the world is the author's step and the weakest place.",'status-or-limit')
ev(f,154,"Open: odds between half and sure; here an open answer is half and half.",'open')
ev(f,152,"The report says all that is made is kept, so [x, p] and [x, q] are two things and no two outcomes (rests on Pusey step 438, told to it).",'result',frm='The Pusey session settles')
ev(f,137,"The report's own reading: nothing falls; for one who reaches all sharers no answer came.",'result')
f='closure/answer/Answer.lean'
ev(f,33,"Lean docstring of as_many_as_sides: equivalence between sharing an open answer and one made thing other to all, for silent made things. Lean file present, not rerun.",'definition')
ev(f,115,"Definition of Shared: some made things, silent to each other, make all the a i surely agree while a k is open.",'definition',nl=3)
f='closure/answer/Write.lean'
ev(f,42,"Lean three_sides_ask: one made thing other to q, h, r (silent to each other), with a made t telling them apart, suffices to set up an asking in every world.",'result')
f='closure/judge/README.md'
ev(f,17,"Run 95: the judge is outside the place and inside the world.",'definition')
ev(f,21,"Theorem: a complete place with room for thing and record and not the judge has two cells, at most five things each two other, and four ways (Lean record_in_judge_out, four_ways).",'result')
ev(f,30,"The report calls this a ground for four and not a proof from nothing; three lines are put in.",'status-or-limit')
ev(f,70,"Put in: that a record is self-contained (open items O7.2, O4.1) and differs from what it records.",'supplied',to='This gives the lower side.')
ev(f,72,"Put in: that a place is complete; the register does not make it so.",'supplied')
ev(f,62,"Correction of run 95's first form: something can be written at a two-cell place (Lean writes, writes_from_two).",'correction',to='That is wrong.')
f='closure/onei/README.md'
ev(f,17,"Run 96: if each place keeps its i whatever acts, there is one i for the world (Lean one_i).",'result')
ev(f,48,"With a third place, a link odd at both ends breaks agreement with the third (Lean third_place; G24); 325 three-place rows counted.",'result',frm='**With a third place',to='[Lean: `third_place`; .obl: G24, 7 to 11]')
ev(f,83,"Correction of run 95: the world can not be one place, but may be complete with many cells.",'correction')
ev(f,84,"Withdrawal of the author's lead: facts do not force a shared i; 308 of 325 worlds keep records without one.",'countermodel')
ev(f,88,"Open in run 96: why the world should have an i.",'open',to='nothing here sets it.')
f='closure/keep/README.md'
ev(f,15,"Run 97 withdraws the need for a world i: the i belongs to whoever keeps something.",'correction')
ev(f,23,"Each record brings three cells: thing, record, judge. In Lean (own_three_cells) this needs c other to three silent, told-apart things.",'result')
ev(f,73,"Two of the three cells being left after keeping the judge's thing is by hand (the quotient) and counted, not the Lean theorem.",'status-or-limit')
ev(f,40,"Whoever reaches all sure things and is sure of something has an i (Lean sure_has_one).",'result')
ev(f,45,"One sure only of agreements either can take an i on for nothing or can ask nothing more and has none (Lean can_take_one).",'result',nl=2)
ev(f,49,"Nobody who keeps J can tell whether something far away is other to J: a bigger world with the same data beside J exists (Lean nobody_can_tell).",'result')
ev(f,91,"Read into 'four' after run 97: the judge keeps one thing only; the judge looks at the record's own part; ways are directions.",'supplied',nl=3)
ev(f,99,"Open: which of the four is time.",'open',to='turns of the place carry each into each other.')
f='closure/keep/Keep.lean'
ev(f,108,"Lean own_three_cells hypotheses: a thing, its record and the judge's thing, silent to each other and told apart, and c other to all three. Lean file present, not rerun.",'definition')
f='closure/attacks/README.md'
ev(f,129,"",'open') if False else None
ev(f,12,"Attack program on a lead that all things act each round: that is a turn only if each two start things are other; why the needed limit holds is not shown.",'countermodel',frm='| `energy.mjs`')
f='closure/four/README.md'
ev(f,99,"Earlier 'mine, not tried' is replaced: by a reported, unchecked step of another session, 10 = 10 marks four and does not force it.",'correction',frm='**That is so, by Pusey')
f='SHARED.md'
ev(f,401,"Ledger entry for run 91 marked corrected by run 92.",'correction',study='framework-20261223 (shared ledger)') if False else None
f='closure/answer/README.md'
ev(f,128,"Limit: when acts bring a sharing about, and in what order, is not shown in general.",'open')
ev(f,118,"The demand of run 94: something open can be written down and read by any number and is still there.",'supplied')
ev(f,147,"A report quotes a request it attributes to Billy (cited to a collected file), not a transcript message read here.",'typed-message',frm='**Billy asked for this before:**',to='or an equivalent assumption."')
ev(f,3,"The report states the prompt it attributes to Billy for run 94.",'typed-message',frm='Billy: "Force the answer"')
f='closure/keep/README.md'
ev(f,79,"Two keepers sure of both things have one i (Lean two_keepers); if the two things are other nobody is sure of both.",'result',to='[Lean: `two_keepers`]')
json_out='scratch/lw/cards/LN-03.evidence.jsonl'
open(json_out,'w',encoding='utf-8').write(''.join(json.dumps(r,ensure_ascii=False)+'\n' for r in R))
for r in R: print(r['id'],r['kind'],r['quote'][:70].replace('\n',' '))
