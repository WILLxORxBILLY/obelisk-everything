import shutil
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
for x in ('EachOnceScan.py','EachOnceScan.log'): shutil.copyfile(G+'keep666/'+x,'checks/'+x)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **674. Why does anything fall? Because how fast a place beats is a name. Then the sum at each place is nothing, mass spreads over the lengths as a charge over light, and clocks are slow by just as much as lengths are longer.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Item 8 on the list of step 662 is: "What a link counts can change, is passed on, and a mass is its source; and how strong." This step takes it apart as step 670 did with item 4. There, names that are free at each place made light.
  - *Admissible.* Step 518: if all that is at a place counts N times as much, that place beats N times as fast. And its lengths are one over what its links count. Write 1 + u for the beat and 1 + w for the length at each place, with u and w small.
  - *A try that failed.* Step 578 has that things make a difference of angles cost something, and so give light its law. Do they do the same for a difference of beats? *Forced: no* (`bends_down`). Whatever there is, the least cost is the least of sums that are straight in the beats, and that bends down. So things never hold a difference of beats back. [Lean] Counted on the net of step 578: the second difference is below 0, and for waves of 6, 8 and 10 links it goes to nothing: -0.009, -0.005 and -0.004 over the square of the wave number. [`checks/BeatIsANameScan.py`] So things do not pay for the pull. If they did, like would push like.
  - *So what is a beat?* Nothing tells a place how fast it beats, but for what other places do. So how fast it beats is a name, like the names of step 582. Then nothing that is a fact may hang on it.
  - *Forced: then the sum at each place is nothing* (`no_pay`). What there is in all is the sum over places of the beat times what is there. If that does not change with the beats, whatever they are, then each place has 0: things, light and lengths together. [Lean]
  - *What can lengths have, then?* By steps 358 to 366 the only thing that lengths have at a place, with no name in it, is how they bend. To second order that is 2 (dw)^2 + 4 du dw over the links, times one number k (T. Regge's form of Einstein's law, step 362). This is taken from there.
  - *Forced: so mass is the source of lengths* (`sources`): k times what w lacks to the mean of its neighbours is the mass at the place. [Lean, any net] That is the law of step 522, and here nobody put in that it is passed on, or that a mass is the source. What is there is the source, of whatever kind. So light is one too.
  - *Forced: and clocks follow* (`rests`, `follow`). Lengths rest just if the same law holds for u + w with no source at all. With nothing at the border that is u = -w. [Lean] So near a mass lengths are longer and clocks slower by the same, both as one over the distance. That is what step 518 needs for light to fall twice as far (`twice`). Counted in a box of 63 places each way: u = -w, and light is pulled 2.0 times as much as a mass. [Same program]
  - *And like pulls like,* since a mass has less where clocks are slow, and clocks are slow near a mass.
  - *So two kinds of names make the two kinds of far pull:* which of two alike a thing is called at each place makes light, and how fast each place beats makes things fall. [Mine, a reading]
  - *What is left of item 8?* One number, k: how strong. And the form of what lengths have, from steps 358 to 366. That links can count differently, that it is passed on, and that mass is the source are off.
  - *What is put in.* That the beat of a place is a name. That is P2 said of time: a place reads nothing of how fast another goes but over links. [Mine, a reading] The form above. u and w small, and all at rest.
  - *What it does not say.* (1) How large k is. (2) Waves of it. Only what rests is looked at, and with one number for the lengths at each place, where there are six. (3) How this goes with a round that all places do together (step 490). If beats are names, there is no such round for all, only one for each choice of names. That was not worked out. (4) The cost of nothing: by `no_pay` the cost of the state in which nothing is there should bend space as well. In nature it nearly does not, and nobody knows why.
  - *Known.* That the energy at each place has to be nothing, and that this is Einstein's law in the form for one time, is from R. Arnowitt, S. Deser and C. W. Misner (about 1960). That it follows from a free choice of clocks is known as well. From memory. [Mine: the bridge to free names, and that things can not pay for the pull, by the rule of step 578]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"    | 8 | What a link counts can change, is passed on, and a mass is its source; and how strong | 518, 522 | nothing falls |","    | 8 | What a link counts can change, is passed on, and a mass is its source; and how strong (step 674: only how strong is left, if how fast a place beats is a name) | 518, 522 | nothing falls |")
c=r(c,"There what links count changes, and that is not in this table.","There what links count changes, and that is not in this table. (Step 674 has another ground for it.)")
c=r(c,"That light lets its charges go is no longer a near thing that hangs on things (steps 590 and 594). It is so for light alone.","That light lets its charges go no longer hangs on things (steps 590 and 594). It is so for light alone. *Is it near?* (The framework session asks if the zero of B at half a turn does it.) Let going round once count b beside being left alone, and nothing else: 1 + 2b cos F. For b = 0.42 and 0.45 charges are held, and for 0.48 they are free, and there the weight has no zero. [Same program] So the edge is near 0.46, and B has 0.5. That is near. A and C have 0.67, and there it is far off.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-674\tIf how fast each place beats is a name, the sum of what is there is nothing at each place; with what lengths have by step 362 the mass at a place is then the source of the lengths, by the law of step 522, and lengths rest just if clocks are slow by as much as lengths are longer, which is what light needs to fall twice; things themselves do not pay for a difference of beats, since the least cost bends down\tchecks/BeatIsAName.lean (no_pay, bends_down, parts, sources, rests, follow); checks/BeatIsANameScan.py\tLean, Mathlib, any net and any masses; closed nets of 6 to 10 places each way for the cost of beats; a box of 63 places each way\tthat the beat of a place is a name is a reading; the form of what lengths have is taken from steps 358 to 366; small changes at rest, one length for each place; how strong is open; how it goes with one round for all is not worked out; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-670\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"8. What a link counts can change and is passed on, with a mass as the source, and how strong.\n","8. What a link counts can change and is passed on, with a mass as the source, and how strong. (By step 674 only how strong is left.)\n")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Why anything falls: the beat of a place is a name (Jan 2, Pusey session, step 674)

For hard problem 3, and for steps 362 to 366, 518 and 522.
- **If how fast a place beats is a name, the sum of what is there is nothing at each place** (`checks/BeatIsAName.lean`, `no_pay`).
- **Then mass is the source of lengths** (`sources`), and **clocks are slow by as much as lengths are longer** (`rests`, `follow`). So all masses fall, and light twice as far.
- **Things do not pay for the pull** (`bends_down`, `checks/BeatIsANameScan.py`), as they do for light (step 578). If they did, like would push like.
- **Free names make light, free beats make things fall.** [A reading]
- **Open:** how strong, waves, and how free beats go with one round for all places.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'GetsHeavy NothingLost ','GetsHeavy NothingLost BeatIsAName '); s=r(s,'GetsHeavyScan EachOnceScan','GetsHeavyScan EachOnceScan BeatIsANameScan'); open(p,'w',encoding='utf8').write(s)
