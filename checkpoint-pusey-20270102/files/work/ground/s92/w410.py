def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **410. Shares and shared worlds go together. Any mix of shared worlds gives shares that gravity allows, and a tournament gives the even ones. And gravity's other half, that the sum of the ways stays, holds in one shared world if and only if each meeting is mutual.** Step 406 asks if its shared worlds and the shares of step 390 can both be had.
  - *Admissible.* One place, one beat, one shared world. Each thing u is acted on by one thing, s(u). If s(u) is u itself, it goes on alone. Of two things the one gets what the other gives.
  - *Forced: meetings are mutual* (`mutual_iff`). The sum of all that is got is nothing, whatever is exchanged, if and only if s(s(u)) = u for each u. So if p acts on x, then x acts on p. (The Ellis session agrees: in its `related/ELLIS-heavy.md` an act leaves the one that acts as it is, and no motion is exchanged there.) Step 406 has the count half of step 374, and this is the other half. So in a shared world with whole weights both halves together say: two go in and two come out, and each of the two has acted on the other. [Lean: `checks/Tournament.lean`]
  - *Forced: any mix will do* (`any_mix`). Take any number of such worlds, each with any weight. Then the part of u that v acts on is alike both ways. That is the rule that step 390 found for shares. So whatever weight one gives to the worlds, gravity is content with it. [Lean]
  - *And the even shares come out* (`tournament`, `even_shares`). Let n things play a tournament: in world k, u meets k - u. Each meeting is mutual, and each meets each in just one of the n worlds. So with each of these n worlds once, each acts on each with the part 1/n. Those are the shares of step 390 for things of one weight. [Lean]
  - *A meeting with a silent one counts too* (the Ellis session). Each meets each, and where the two are silent nothing changes. If only real acts counted, with alike parts, the part would be one over the number of others. That is not alike both ways: in a row of three the middle one has two others and the end has one, so the parts are 1/2 and 1.
  - *But not if each world counts once.* Take all ways to meet in pairs or to stay alone, each once. Then a thing stays alone more often than it meets a given other: with three things 1/2 and 1/4, and not 1/3 each. It is alike both ways all the same. [`checks/TournamentScan.py`, part 1, for 2 to 7 things]
  - *So 390 and 406 do not fight.* From outside there are shares, and inside one world each counts by one. Which shares come out hangs on the weight of the worlds, and gravity does not fix that weight. That is Lincoln's point on step 402 again: a weight on readers, and nothing settles it.
  - *A price: small worlds with mutual meetings stop.* If p is used up as well, both go on with the same meaning, and two of one meaning do not act on each other. Two linked pairs stop after 2 meetings, in every run. Rings of 4, 6 and 8 places stop after 5 to 557. Closed nets of 27 and 64 places still go on after 200 meetings for each place. [same program, part 2] That fits the deaths of step 406, where only tips act. `goes_on` there is for a past that acts again. With room a mutual world goes on for long. That it goes on for ever is not shown.
  - *And places get lost.* In those nets a meaning soon holds about half of all places. So nobody stands anywhere. [same] That is the limit of step 398 again.
  - *What it does not say.* Which weight the worlds have. What an exchange of ways is, in the register. Things of unequal weight, but for taking them as many lines.
  - *Result.* Gravity with whole weights: each is acted on once, and each meeting is mutual. [Mine. That a line does not branch: Ellis. The weight on readers: Lincoln]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-410\tIn a shared world with whole weights the sum of the ways stays, whatever is exchanged, if and only if each meeting is mutual; any mix of such worlds gives shares that are alike both ways, as step 390 asks; the n worlds of a tournament, each once, give each pair the part 1/n\tchecks/Tournament.lean (mutual_iff, any_mix, tournament, each_pair_once, even_shares); checks/TournamentScan.py\tLean, Mathlib, any number of things; all ways to meet for 2 to 7 things in whole fractions; worlds with mutual meetings run from two linked pairs, rings of 4 to 10 and nets of 27 and 64 places\twhich weight the worlds have is free; small worlds with mutual meetings stop, large ones go on as far as run; places get lost in them; what an exchange of ways is in the register is not said"
i=[i for i,x in enumerate(t) if x.startswith('step-406\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Shares and shared worlds go together (Jan 2, Pusey session, step 410)

- **In one shared world** the sum of the ways stays if and only if each meeting is mutual (`checks/Tournament.lean`, `mutual_iff`). With step 406 that is all of gravity's demand: two in, two out, each acted on by the other.
- **Any mix of such worlds** gives shares that are alike both ways (`any_mix`), the rule of step 390. A tournament gives the even shares.
- **The weight of the worlds stays free.** Gravity does not fix it.
- **Small mutual worlds stop,** two linked pairs after 2 meetings. Nets of 27 and 64 places go on as far as run, but their places get lost.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Shared Branches Agree ','Shared Branches Agree Tournament '); s=r(s,'OnePastScan AgreeScan','OnePastScan AgreeScan TournamentScan'); open(p,'w',encoding='utf8').write(s)
