def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **418. What does an empty place hold? If places are start things, just as much as a thing: one. If places are silent to things, any number, and the register does not say which. And nature speaks against the first.** Billy, Jan 2: "Push and keep going". Steps 382 and 386 tie the strength of gravity to what an empty cell holds, and that was left open. The Ellis session's forty-eighth run has that an empty cell can hold something by its content only, and that how much is free. There a new place costs nothing, so places are no things.
  - *Admissible.* No act adds weight and none takes it away: what y makes of x weighs as much as x. That is the count half of step 374, each thing counted by one. The law has no names.
  - *Forced, if places are start things* (`place_weighs_as_a_thing`). Let p and q be places next to each other, and k a kind that is silent to both, as in step 398. Then the empty place p weighs as much as a thing of the kind k at p, and as much as the link of p and q. So empty is not nothing. Each place weighs one, like each thing. [Lean: `checks/EmptyPlace.lean`]
  - *So there the cut of Ellis's run is not silent.* A new place is one more start thing, and it brings its weight.
  - *Free, if places are silent to things* (`free_number`). Then no act carries a place into a thing. A place can weigh any number c and a thing one, and all is kept. c = 0 is one of them, and it is not forced. [Lean] But then what a thing means does not say where it is, and that has to be told from outside (Ellis's `no_where`, step 414).
  - *So it is one choice and not two.* Either what a thing means says where it is, and then empty places weigh as much as things. Or empty places weigh what one likes, and then where things are is put in.
  - *When does growth speed up?* (`speeds_iff`, `power`) By the law of step 386 and Ellis's `friedmann`: if and only if what the world holds grows, in its parts, faster than its size. If it goes as a power of the size, the power must be above 1. If it stays, growth slows (`fixed_slows`). [Lean. For a store by content, the power 3, it is Ellis's `speeds_up`]
  - *So nature speaks against the first.* The places of a start are a fixed list, and nothing that is made is a new start thing. So with one for each place the world holds the same at all times, and growth slows. Nature's growth speeds up: with 0.315 of all in matter and 0.685 in empty space it has done so since the size was 0.61 of what it is now. [the two shares are Planck 2018 as in `related/ELLIS-expand.md`; 0.61 is worked out from them] And step 382 has that with one thing for each place a link would be 0.08 mm long, by a rough count.
  - *What that strikes.* The starts of places of steps 354, 398 and 414, if they are to be nature's, and if each thing counts by one. Their places are start things. What it leaves: places that are silent to things, so a start with two sorts that do not touch. Or places that go on coming in, and nothing in the register does that.
  - *What it does not say.* How much an empty place holds in nature, and why. With shares in place of whole counts (step 390) a place has a share too, and the same holds for it.
  - *Result.* An empty place holds one, or what one likes. [Mine: the tie to where things are, the two cases, `speeds_iff`. That an empty cell can hold something, by content, and that growth can speed up then: Ellis]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-418\tIf no act adds or takes weight and places are start things, an empty place weighs as much as a thing at it and as much as a link; if places are silent to things a place can weigh any number; growth speeds up if and only if what the world holds grows in its parts faster than its size, so with a fixed list of places it slows\tchecks/EmptyPlace.lean (place_weighs_as_a_thing, free_number, speeds_iff, fixed_slows, power)\tLean, Mathlib\tthe growth law is that of step 386 and of Ellis's friedmann, for even growth and fine cells; that nature's growth speeds up and the two shares are taken from outside; it strikes starts of places as nature's start only if each thing counts by one"
i=[i for i,x in enumerate(t) if x.startswith('step-414\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What does an empty place hold? (Jan 2, Pusey session, step 418)

For hard problem 3, the strength, and all who use a start of places.
- **If places are start things: one,** as much as a thing (`checks/EmptyPlace.lean`, `place_weighs_as_a_thing`).
- **If places are silent to things: any number** (`free_number`). Then where things are has to be put in.
- **So it is one choice:** meaning says where a thing is, and empty places weigh; or places weigh what one likes, and where is put in.
- **Growth speeds up** if and only if what the world holds grows faster, in its parts, than its size (`speeds_iff`). With a fixed list of places it slows.
- **Nature's speeds up.** So starts whose places are start things are not nature's, if each thing counts by one.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Branches Agree Tournament ','Branches Agree Tournament EmptyPlace '); open(p,'w',encoding='utf8').write(s)
