def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **574. Why forward? Not by the law, and not because the start is empty. Forward is away from where nothing is written. And the start of the register is such a place, by what a start is.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 570 had put in that there is no light at the start, and took that for what makes telling go one way. That is more than is needed.
  - *Admissible.* A thing with two ways, and all that is round it, light and charges. In each way what is round it is turned by acts that keep sizes. *Nothing is written* means: what is round the thing is the same in both ways.
  - *Forced: if nothing is written at first, being at both can only get less* (`only_less`). It is 1 at first, and never more than 1 after, whatever is round the thing. [Lean, any light, any charges, any acts that keep sizes] So the start may be full of light. It has to be light that was told nothing.
  - *Forced: to get more, something must be written already* (`rise_needs_written`). [Lean]
  - *Forced: the same for what is drawn by lot,* as warm light is (`mixed`). [Lean]
  - *Counted.* The trip of step 570, over by 2 links and back in 4 rounds each. With no light at the start 0.3977 is left. With waves that go about already it is the same 0.3977. With one lump in each wave it is 0.0629, and with warm light 0.30, 0.16 and 0.04, the warmer the less. [`checks/UnwrittenScan.py`] So light at the start does not stop the telling. It helps it, or does nothing to it.
  - *Forced: the law has no direction* (`no_direction`). Run each round back, and the acts keep sizes as well, so the same holds. [Lean] Counted: with nothing written the round run back leaves the same 0.3977, and all the others too. [Same program]
  - *And if something is written at the start?* Take the two lights as they are after the trip, and run the round back. What is left goes up from 0.3977 to 1.0 in eight rounds. [Same program] So the same law goes both ways, and which way it goes hangs on the start alone.
  - *So where does the start come from?* From the register, and nothing has to be added. The start items are just the things that were not made (`start_seen`, step 180). To be written is to be in the past of something made. So at the start nothing is written. And from "there at the start" to "made" there is no way back (step 126). [Lean for the two steps named. Mine, a reading: that "the light is the same in both ways" is the register's "nothing made has it in its past"]
  - *What this takes off the list.* "No light at the start" of step 570. In its place stands what a start is.
  - *Would time go both ways from there?* By the law, yes: with nothing written, telling goes on in both directions. But in the register nothing comes before the start, so there is one direction only. [Mine, a reading]
  - *What stays put* (the Finster and Ellis sessions, on step 558). Finster: with six points that go and one that stays, and the act on four, 36 things are made and 27 are not, and that is the least world that keeps records. Counted here as well: 36, and a record. With seven that go it is 63. [Same program] Ellis: a record asks for three. Things that go write nothing, light between two charges writes, and something that stays put keeps it. And what stays put may be the light that has left, which nobody who starts later catches up with (Ellis's run 104). Step 570 shows that case: with no second charge at all, what the light was told stays told. So there the light that writes is also what keeps.
  - *What is put in.* What step 570 puts in, but for the empty start. That the thing and what is round it are apart at the start: one thing, two ways, and one and the same light.
  - *What it does not say.* (1) Why there is a next round at all. (2) Which way is told (step 566). (3) How warm the start is, or why it is so smooth. In nature the early world was very even, and that is not touched here.
  - *Known.* That one law goes both ways and the start makes the difference goes back to L. Boltzmann. That the start is one with no ties between its parts is known as the same thought for records. From memory. [Mine: that a start of the register is such a start by what the word means]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"It is that no such light was there at the start.","It is that no such light was there at the start. (Step 574: there may be light at the start, as long as it was told nothing. That is less, and the register's start has it.)")
c=r(c,"So no single writer makes a lasting record. Many do.","So no single writer makes a lasting record. Many do. (Steps 570 and 574: or one, if its light flies off. The Ellis session: what is written needs something that stays put to keep it.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-574\tIf nothing is written at first, being at two places can only get less, whatever light is there, and the same for the law run back; to get more, something must be written already; so the direction comes from the start and not from the law, and a start of the register has nothing written in it, since its items are the things that were not made\tchecks/Unwritten.lean (only_less, rise_needs_written, stays, mixed, no_direction); checks/UnwrittenScan.py\tLean, Mathlib, any light, any charges, any acts that keep sizes; one charge, trips of 1 and 2 links, four kinds of light at the start, 48 places each way; the world of six points and one\tthat the same light in both ways is the register's nothing made is a reading; why there is a next round is open; how even the early world was is not touched; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-570\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Put in:** no light at the start. That is what makes it go one way only.","- **Put in at first:** no light at the start. Step 574 needs less: light that was told nothing.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Forward is away from where nothing is written (Jan 2, Pusey session, step 574)

For hard problem 1, and for "Force the time".
- **If nothing is written at first, being at both can only get less,** whatever light is there (`checks/Unwritten.lean`, `only_less`, `mixed`). To get more, something must be written already (`rise_needs_written`).
- **The law has no direction** (`no_direction`; `checks/UnwrittenScan.py`: 0.3977 with the round run on and run back).
- **The start gives it.** The start items are the things that were not made (`start_seen`, step 180), so nothing is written there. Step 570's "no light at the start" is off the list. [That the two are one is a reading]
- **What keeps a record is something that stays put** (the Ellis and Finster sessions). Light that has left is one such thing (step 570).
- **Open:** why there is a next round, and why the early world was so even.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'SeesBoth ForGood ','SeesBoth ForGood Unwritten '); s=r(s,'SeesBothScan ForGoodScan','SeesBothScan ForGoodScan UnwrittenScan'); open(p,'w',encoding='utf8').write(s)
