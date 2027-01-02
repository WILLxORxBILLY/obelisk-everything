def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **486. One thing at a border is enough for as many records as one likes. And nets that hang together by single links can each have their own.** Billy, Jan 2: "Push and keep going". Step 482 ended with: one such thing for each net, "so nets with many records are not had in this way". The first half stands. The second was wrong, and this step corrects it.
  - *What is made.* Take a net of links and one thing f at the border of three points of one colour. See each thing as a set of points: a link is two, f is three. In such a world each charged set is made, and nothing else (step 116, from Brown and Humphries, for such a world of any size). [Counted again for nets of 6, 8, 10 and 12 points: 36, 120, 496, 2080, `checks/ManyRecordsScan.py`] So f does not stay where it was put. The links carry it all over the net, and what it does in one corner it does in each other one.
  - *Forced: put nine points aside for each record* (`in_a_block`). Three links, and a thing c that has one end of each of them and three points more. c is other to all three, they are silent to each other, each is told from the others by a charged thing, and all four are charged. So they are made, and that is a record.
  - *Forced: no record knows of another* (`side_by_side`). The things of two blocks are silent to each other. [Lean, any number of blocks] So a net with room for k blocks has k records at once, with one f, and the round of all ways is still a turn (step 482).
  - *How many at most?* Each record has three cells to itself (`own_three_cells`, the Ellis session's run 97). In a net of n points, n even, that is a sixth of n, rounded down. And one less if n is 12 or 18, or 24 more, and so on. For each record turns the kind of the world (if more than half of all sets are charged, or less), the kind goes with n in steps of eight, and a world that is full to the brim has to have the right one. [Argued on paper; records drawn for 6 to 30 points come to just this number in 13 of 13, `checks/ManyRecordsScan.py`]
  - *More things like f.* Join nets by single links, in a row or as a tree, and give each net its own f. No ring can go over a single link and come back. So each ring stays in one net, and there step 482 holds: the round is a turn, for any number of such nets. [Joined on paper; counted for two nets; for rows of 2 to 6 nets no f is in an even ring without a short cut] With two links between two nets there is such a ring, and the round is no turn. [Same program]
  - *Together.* [`.obl`: `checks/obl/s486_two_records.obl`, two nets of two squares, joined by one link; 4 squares whose sign nothing can turn, two records, and none knows of the other; 14 judgments, each flipped is refused]
  - *So:* there are worlds without end, made of links on squares and of one thing more, that move by turns when all act at once, that have all ring signs as facts, and that have room for records without end.
  - *What is put in.* The net, its links, f, and what step 478 puts in.
  - *What it does not say.* If such a record lasts while all act in each round. A turn carries each thing and its record along together, so they stay other. But what they are made of changes. Who keeps a record in one place, and for how long, is the next question. And why there is a thing like f at all.

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"So nets with many records are not had in this way.\n","So a net has one such thing. (Here stood: \"So nets with many records are not had in this way.\" That was wrong. One such thing is enough for many records, step 486.)\n")
c=r(c,"How a world has many records: with borders of another kind, or in nets that hang together by single links, or not at all with one round for all. That is the next question.","How a world has many records. (Step 486: with the one thing it has.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
i=[i for i,x in enumerate(t) if x.startswith('step-482\t')]; assert len(i)==1
t[i[0]]=r(t[i[0]],"; worlds with many records are open","; worlds with many records: step 486")
row="step-486\tOne thing at a border is enough for as many records as one likes in a net of links, none of which knows of another; nets joined by single links can each have such a thing of their own, and the round is still a turn (corrects the last sentence of step 482's limit)\tchecks/ManyRecords.lean (in_a_block, side_by_side); checks/ManyRecordsScan.py; checks/obl/s486_two_records.obl\tLean, Mathlib, any number of blocks of nine points; what is made counted for 6 to 12 points; the greatest number of records found for 6 to 30 points; two nets in full and rows of up to six; .obl, 14 judgments, each flipped is refused\tthat all charged things are made is from step 116 (Brown and Humphries); the greatest number and the case of many nets are argued on paper; if a record lasts while all act in each round is open"
assert row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open:** worlds with many records.","- **Many records:** step 486, with the one thing a net has.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## As many records as one likes (Jan 2, Pusey session, step 486)

- **One thing at a border is enough for any number of records,** nine points for each, and none knows of another (`checks/ManyRecords.lean`, `in_a_block`, `side_by_side`). Step 482 had said no; that is corrected there.
- **At most one for six points,** and one less at 12 and 18 points and 24 more each time (`checks/ManyRecordsScan.py`; argued on paper).
- **Nets joined by single links can each have their own such thing,** and the round is still a turn. Joined by two links it is none.
- **Open:** if a record lasts while all act in each round.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s482_region.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s486_two_records.obl` | Step 486 (added Jan 2): two nets of two squares, each with its own thing at a border, joined by one link. No square's sign can be turned, and there are two records, none of which knows of the other. 14 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'EvenRing Region ','EvenRing Region ManyRecords '); s=r(s,'EvenRingScan RegionScan','EvenRingScan RegionScan ManyRecordsScan'); open(p,'w',encoding='utf8').write(s)
