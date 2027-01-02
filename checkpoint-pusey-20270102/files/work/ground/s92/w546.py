def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **546. One cube has it all. Along an edge a thing goes, or pairs off and has a mass. Across a face is its charge. Across the cube is its hand, left or right. And so the charge is kept by each round, for all waves.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 538 left open if the two alike are still two when waves are short, and step 542 counted six masses on a cell of eight points.
  - *Admissible.* The net of step 490 in three directions, with the signs that win. Take all ways in which each of the eight points of a cell goes to one other, with a sign by odd and even numbers, and that can be made of links. Ask of each what it does to the three steps, and to the mass of step 542 in the third direction.
  - *Counted: there are just ten that treat all three steps alike,* beside the steps. [`checks/OneCubeScan.py`]
    - *Along an edge:* three, other to all steps. These are masses (step 542). That is where points pair off.
    - *Across a face:* six. Three are other to all steps, and are masses too. Three pass all steps: one for each kind of face. They are each two other. They are the turns of which is which (steps 534 and 538).
    - *Across the cube, from corner to corner:* one. It passes all steps, and is other to the mass along an edge. It is the i of the place (step 506), what tells left from right.
  - *Forced: the charge passes the round, for all waves* (`charge_passes`). Let points pair off in the third direction. Then the way across the faces square to it passes all three steps and the mass. [Lean, all marks on a net without end, long waves or short] So what it counts is kept by each round. Counted on a closed net of 512 points: a lump with the charge 0.72 and one with -0.72. After 1, 3 and 12 rounds it is the same to the sixth place, while two thirds of it have gone elsewhere. [Same program]
  - *So step 538 gets better.* There the two alike were two for long waves only. The charge is kept for short ones as well. What changes is its size: for short waves it is less than 1.
  - *Forced: the hand is kept just if there is no mass* (`hand_passes`, `mass_turns_hand`). [Lean] The round passes it with m = 0, and not with m = 0.3. [Counted] So a thing without a mass is left or right for good, and a mass turns the one into the other. Step 506 has the same for its place.
  - *And it is a source that light can have.* By step 530 only what is kept can be a source. Here is something that is kept, in two signs, on the very net on which light goes (step 526).
  - *Why a turn of the net turns which is which* (step 538). The charges are ways across faces. Turn the cube, and one kind of face goes to another. So the names of the two turn with it.
  - *What this says.* Going, mass, charge and hand are not four things put on a net. They are the ways there are from one corner of a cube to another: to the next, to the one across a face, to the one farthest off. [Mine, a reading] And what goes on the edges and faces as numbers is light (step 526).
  - *What is put in.* What steps 490 and 542 put in.
  - *What it does not say.* (1) That light takes this charge for its source is not shown in one run: the numbers of step 526 and the things of this step are not yet joined. (2) That names of the two are free at each place is still put in (step 534). (3) Of the three charges the mass leaves one. What the two others do is not looked at. (4) The mass singles out a direction, and so a kind of face.
  - *Known.* That on such nets kinds and turns are ways across a cell of points is known from nets for particles. From memory. [Mine: the whole list by edge, face and cube in the signs that win, that it gives the charge of step 534 and the hand of step 506, and the proofs for all waves]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) For short waves the two are not quite alike: a step by one point mixes them up.","(1) For short waves the two are not quite alike: a step by one point mixes them up. (Step 546: the charge is kept for them as well.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-546\tOn the net of step 490 the ways from one corner of a cube to another that treat all steps alike are masses along an edge, charges and masses across a face, and the hand across the cube; the charge across the faces square to the mass passes each round for all waves, so it is kept, and the hand is kept just if there is no mass\tchecks/OneCube.lean (charge_passes, hand_passes, mass_turns_hand, charge_hand, charge_long, hand_long); checks/OneCubeScan.py\tLean, Mathlib, all marks on a net without end; all ways on a cell of eight points; a closed net of 512 points for twelve rounds\tthat light takes this charge for its source is not joined in one run; names free at each place are still put in; the mass singles out a direction; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-542\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## One cube has it all (Jan 2, Pusey session, step 546)

For hard problems 2 and 3, and for all who have charges, masses, turns or cells.
- **All ways from one corner of a cube to another that treat the three steps alike** (`checks/OneCubeScan.py`): **along an edge, a mass; across a face, a charge or a mass; across the cube, the hand.**
- **The charge is kept by each round, for all waves** (`checks/OneCube.lean`, `charge_passes`), and has two signs. So there is something on the net that can be a source of light (steps 526 and 530).
- **The hand, left or right, is kept just if there is no mass** (`hand_passes`, `mass_turns_hand`).
- **A turn of the cube takes one kind of face to another.** That is why it turns which is which (step 538).
- **Open:** light and this charge in one run, and names that are free at each place.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'WhyTwo PairOff ','WhyTwo PairOff OneCube '); s=r(s,'WhyTwoScan PairOffScan','WhyTwoScan PairOffScan OneCubeScan'); open(p,'w',encoding='utf8').write(s)
