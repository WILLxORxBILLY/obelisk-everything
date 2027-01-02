def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **550. Light and charge in one run. Things say what they carry, light takes it up, and like pushes like, because nothing may be lost. No law of force is put in.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 546 left open if light and charge go together in one run, and step 530 has push and pull from a cost, and not from the round.
  - *Admissible.* A closed net. Things with a mass and a charge q on its places (steps 502, 506 and 534). A number on each link and each square for light (step 526), and the angle on each link that turns the i of a thing (step 510). Things go by the round of all ways, with the angles as they are. Light goes by the round of step 526.
  - *Forced: the round says what things carry* (`carried`). How much is at a point changes only by what comes over its links, and what the one end gets the other gives. So there is no choice in it. [Lean, any table with a minus across]
  - *Forced: what ends at a place stays the charge there* (`ends_stay`). Let the links change by what goes round on the squares, less what things carry. If at first the ends are the charges, they are so after each round. [Lean, any net where a border has no border; counted in four runs of eight rounds, off by less than 10^-6, `checks/JoinedScan.py`]
  - *Forced: what light gives is what is carried times what is on the links* (`work`). [Lean] So if nothing is to be lost in all, the angles have to change by what is on the links, with just one number: minus the charge e. What a thing has is half of how far one round turns it.
  - *Counted: then the sum stays.* Two lumps of one charge, 8 links from each other. After eight rounds things have 0.051 more and light has 0.051 less. With opposite charges it is 0.042 and 0.043. With the number turned round both go up, by 0.028 each, and the sum is off by 0.057. [Same program]
  - *And like pushes like.* By itself each lump gets broad. Less what the two do with no charge, like charges are 0.65 links farther from each other after eight rounds, and opposite ones 0.99 nearer. With the number turned round like charges come nearer, by 0.85. [Same program] So that like pushes like is not one more law. It is the one sign with which nothing is lost.
  - *What it closes.* Step 530 had put in that what stands goes to where the cost is least. Here that comes out of the rounds, for these two lumps. And step 526 had put in a source by hand. Here the source is what things carry.
  - *What is put in.* That links have both a number and an angle, and that the one changes the other. That nothing is lost in all. How strong the charge is: e = 3. Steps of things count 1/2, so that things and light have one speed on this net.
  - *What it does not say.* (1) How strong the charge is. (2) The things here are single waves, and light is numbers. So a lump pushes itself too, and gets broad by it. Nature does not do that. (3) The net is that of step 506, with the i of the two alike written as the i of numbers. On the net of step 490 the charge lies across faces (step 546), and light with it is not yet run there. (4) That light comes in lumps. (5) The pull of step 522 in one run with things.
  - *Known.* Light and charged waves that go on a net together, with the charge kept to the last digit, are known from nets for particles and from programs for plasma. From memory. [Mine: that the register's round fixes what is carried and the sign of the push]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"How it comes out of the round is not shown.","How it comes out of the round is not shown. (Step 550 shows it for two lumps with light between them.)")
c=r(c,"(1) That light takes this charge for its source is not shown in one run: the numbers of step 526 and the things of this step are not yet joined.","(1) That light takes this charge for its source is not shown in one run: the numbers of step 526 and the things of this step are not yet joined. (Step 550 joins them on the net of step 506.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-550\tThings that go by the round of all ways and light that goes by its own round, joined on one net: the round fixes what things carry, what ends at a place stays the charge there, and if nothing is lost in all the angles change with one sign only, and with it like charges push each other and opposite ones pull\tchecks/Joined.lean (carried, ends_stay, work); checks/JoinedScan.py\tLean, Mathlib, any table with a minus across, any net where a border has no border; four runs of two lumps on a closed net of 24 places each way for eight rounds\tthat links have a number and an angle and the one changes the other; the strength is put in; single waves that push themselves; on the net of step 506 and not on that of step 490; no lumps of light; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-546\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Light and charge in one run (Jan 2, Pusey session, step 550)

For hard problems 2 and 3, and for all who have news, charges or work.
- **The round itself says what things carry** (`checks/Joined.lean`, `carried`), **and what ends at a place stays the charge there** (`ends_stay`).
- **What light gives is what is carried times what is on the links** (`work`). So nothing is lost in all with one sign only.
- **With that sign like charges push each other and opposite ones pull** (`checks/JoinedScan.py`): 0.65 links farther and 0.99 nearer after eight rounds, beside two lumps with no charge. With the other sign like would pull like, and the sum would not stay.
- **Open:** how strong a charge is, light in lumps, and the same on the net of step 490.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'PairOff OneCube ','PairOff OneCube Joined '); s=r(s,'PairOffScan OneCubeScan','PairOffScan OneCubeScan JoinedScan'); open(p,'w',encoding='utf8').write(s)
