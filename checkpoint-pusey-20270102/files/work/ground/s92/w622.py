def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **622. Why not more than three? In four directions and more a weak light does not hold its charges. In one and two it never lets them go. Just in three, two charges can be held by each other and can come free, for each strength, however small.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 618 says three directions at least, and leaves open why not more.
  - *Admissible.* The net of step 490 in d directions. Two opposite charges and the light between them at rest: it costs -g K(x), with K from steps 522 and 530. The one charge stays, the other goes by steps, and for long waves that costs half the square of the wave number.
  - *Can they come free?* Counted: what it costs to take them apart, over g, for larger and larger boxes. In one direction it is 2, 4, 8, 16 and 32, and in two 0.48, 0.59, 0.70, 0.81 and 0.92: it grows without end. So there no charge comes free. In three it is 0.21, 0.23, 0.24 and 0.25, in four 0.15 and in five 0.11: it stays. [`checks/HoldAndPartScan.py`] (Step 498 has the same for a hole.)
  - *Can a weak light hold them?* Forced, as a rough count: a charge that is held in s links costs a/s^2, and light gives back g/s^(d-2). In three directions there is a size for each g, however small (`three`), and the best one is 2a/g: the weaker, the larger (`size`). In four the size drops out, and it holds only if g is more than a (`four`). With more directions it is no better (`more`). [Lean for the count]
  - *Counted on the net: the least g that holds.* In three directions 6.1, 3.5, 1.8 and 0.9, for boxes of 7, 15, 31 and 63 places each way. It halves as the box doubles, so it goes to nothing. In four directions it is 19.2, 18.7, 18.5 and 18.2 for 7 to 23 places, and in five 36.4, 36.2, 36.2 and 36.2. It stays. [Same program] So there light has to be stronger than that, and for a charge with a smaller mass M it is that number over M.
  - *And how strong is light?* By steps 578 and 590 e^2, seen from far, is below 1, and that is far below 18. So in four directions nothing would hold a charge to another.
  - *How large is what is held, in three?* For g = 2 the mean distance is 8.6 links, and for g = 3 it is 5.9. By hand it is 9.4 and 6.3 on a net without end. [Same program] So weak light makes large bodies, and there is no small number to choose.
  - *So three is the only number with both.* One and two: held for ever. Four and more: a weak light never holds. With step 618, where a place has room for a record from three on, there are two grounds from two sides. [Mine, a reading]
  - *What is put in.* That both should be: charges that are held and charges that come free, for each strength. That is a demand and no law of the net. A net with five directions is as good a net as one with three. One charge stays, and the light is at rest.
  - *What it does not say.* (1) That the world could not have four directions. It says what such a world would be like: no bodies held by weak light. (2) Where the net comes from. (3) Strong light in four directions: it holds, but then only in a few links.
  - *Known.* This ground for three directions is old: P. Ehrenfest, "In that way does it become manifest in the fundamental laws of physics that space has three dimensions?", 1917, and F. R. Tangherlini, 1963, [doi](https://doi.org/10.1007/bf02784569). That both exist is checked in OpenAlex; what they say is from memory. [Mine: that it holds on this net, with the light and the strength of this chain, and that it meets step 618 from the other side]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) Why not more than three. Four directions have room as well,","(1) Why not more than three. (Step 622 has a ground for that.) Four directions have room as well,")
c=r(c,"The net is the same. What tells the two apart is if its ties are silent.","The net is the same. (Later the same day it took its ground back: facts that are kept can be silent to each other even if they are of different moments, and only a fact that is written over is other to what it was. So both readings fit. \"Are facts kept, or written over?\" Kept gives two and one, written over gives three of space with time beside.) *And the framework session* has the same numbers from the patterns alone, with no net of places: four kinds, three against three, and two kinds.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-622\tTwo opposite charges can come free only from three directions on, and a weak light holds them only up to three; so just in three directions both are had for each strength, however small; on the net the least strength that holds goes to nothing in three directions and stays near 18 in four and 36 in five\tchecks/HoldAndPart.lean (three, size, four, more); checks/HoldAndPartScan.py\tLean, Mathlib, a rough count by size; boxes of up to 255 places each way in one and two directions, 63 in three, 23 in four, 11 in five\tthat both should be had is a demand; one charge stays and light is at rest; an old ground (Ehrenfest 1917); why the net is there is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-618\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Put in:** that a place keeps a record by itself. **Not said:** why not more than three.","- **Put in:** that a place keeps a record by itself. **Not said:** why not more than three (see step 622).")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Why not more than three: held and free (Jan 2, Pusey session, step 622)

For hard problem 3.
- **In one and two directions charges never come free, in four and more a weak light never holds them** (`checks/HoldAndPart.lean`; `checks/HoldAndPartScan.py`).
- **In three directions both are had, for each strength,** and weak light makes large bodies (`three`, `size`).
- **The least strength that holds** halves with each doubling of the box in three directions. It stays near 18 in four and 36 in five, and the light of this chain is below 1 (steps 578 and 590).
- **With step 618 there are grounds from both sides:** a record at a place from three on, bodies held by weak light up to three.
- **Put in:** that the world should have both. The ground is Ehrenfest's, 1917.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Weave PlaceKeeps ','Weave PlaceKeeps HoldAndPart '); s=r(s,'WeaveScan PlaceKeepsScan','WeaveScan PlaceKeepsScan HoldAndPartScan'); open(p,'w',encoding='utf8').write(s)
