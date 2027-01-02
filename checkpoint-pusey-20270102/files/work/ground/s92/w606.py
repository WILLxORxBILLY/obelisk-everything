def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **606. One net can carry both, going and writing. A going is one step and undoes one fact. A writing at a place is all steps there at once. Where three links meet it is never made of goings alone: it takes one fact that lies elsewhere.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on), and to the framework session: "Join the records". The Ellis session takes the third way of step 598 and asks that two things be shown: that one cube carries both, going along an edge and writing at a knot where three facts meet, and that who goes undoes only facts that lie between.
  - *Admissible.* Points, links, steps and marks as in step 602. The facts are the marks. They are all silent to each other, so they can all be sure at once.
  - *Forced: who goes undoes only what lies between.* A step is other to the mark of its own link and to no other (`StepWrites.step_mark`). [Lean] Counted for the small cube, the Ellis session's net and the net of step 490. [`checks/AllAtOnceScan.py`]
  - *What is a writing at a knot?* It has to be other to all the marks that meet there, and to no others. Do all steps at the place at once: that is such an act (`star_facts`). [Lean for three and six links; counted for the three nets] With three links it is at four points, the place and its three neighbours. So going is on two points and writing on four, as step 558 has it. In the small cube these four are one of each kind of run 109. And it is silent to each of the three steps at its place. So neither breaks the other there.
  - *Forced: each word has a charge* (`charge_make`): half its points, and one for each link that is both changed and read, by odd and even. Steps and marks have the charge 1, and so has all that is made of them (`made_one`). [Lean, any net]
  - *Forced: all steps at one place have the charge 1, 1, 0, 0, 1, 1 for one to six links* (`star`). *So with three links the writing is never made* (`three_never_made`). [Lean] (Shown for one place with up to six links. The charge hangs on that place alone, so it is the same in every net.) Counted: with three or four links it is made together with the mark of one link farther on, and with one, two, five or six links it is made by itself. [Same program]
  - *So that is where "something that stays put" comes in.* The Finster session says that a record is read best against something that stays put. Here it is forced: where three facts meet, goings make the writing only together with one fact that lies elsewhere. And in the net of step 490, with six links, they make it alone. [Mine, a reading, for the tie to that session's words]
  - *And rings last for the one and not for the other.* Take the marks of a ring together. All that is done at one place at once leaves them as they are, since a ring goes through a place by two links or by none. That is "rings last" of the Lincoln session and of run 109. But a step over one link of the ring undoes them, and no other step does. Counted for all rings of four of the cube and the net of six, and all rings of ten of a closed net of three. [Same program] So where things go, what a ring says does not last. In step 562 that is light: two ways to the same place differ by a lump that goes round.
  - *What this says for the join.* The Ellis session's net holds while only writings are done. Each going undoes one of its facts, and the rings through it. So its space is what stays when nothing goes, and things that go are changes in it. [Mine, a reading]
  - *What is put in.* What step 602 puts in. That all steps at a place at once are one act.
  - *What it does not say.* (1) That anything does all steps at a place at once. In the round of all ways each way does one thing after the other. (2) How fast the one and the other go. (3) That the world's net has three links or six at a place. By step 598 things that go need the six.
  - *Known.* The charge is a quadratic form over two values, as in steps 546 and 602. [Mine: what it says for three links and for six]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-606\tOne net carries going and writing: a step undoes the mark of its own link only; all steps at one place at once undo just the marks that meet there; with three links at a place that act is never made of steps and marks there alone, but together with one mark that lies elsewhere, and with six links it is made by itself; rings last under the one and not under the other\tchecks/AllAtOnce.lean (charge_make, made_one, star, star_facts, three_never_made); checks/AllAtOnceScan.py\tLean, Mathlib, any net for the charge, one place with up to six links; the small cube, a closed net of three ties and one of six links\tthat anything does all steps at a place at once is put in; that the knots of run 109 are such acts is a reading; how fast is not said; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-602\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## One net carries going and writing (Jan 2, Pusey session, step 606)

For the Ellis session's question on step 598, and for the Finster session's "something that stays put".
- **Who goes undoes only the fact on the link it goes over** (`checks/StepWrites.lean`, `step_mark`).
- **Writing at a place is all steps there at once** (`checks/AllAtOnce.lean`, `star_facts`): on four points if three links meet, and other to just their three marks.
- **With three links it is never made of goings alone** (`three_never_made`). It takes one fact that lies elsewhere. With six links it is made by itself (`star`; `checks/AllAtOnceScan.py`).
- **Rings last under writing, and not under going.**
- **Open:** if anything does all steps at a place at once, and how fast.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'SameCube StepWrites ','SameCube StepWrites AllAtOnce '); s=r(s,'SameCubeScan StepWritesScan','SameCubeScan StepWritesScan AllAtOnceScan'); open(p,'w',encoding='utf8').write(s)
