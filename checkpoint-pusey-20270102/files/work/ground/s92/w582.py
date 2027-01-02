def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **582. How a small mass can come with no small number. Two alike have names that do not agree with each other. Light that carries such names gets stronger with the distance, and not weaker. Start with a count of 1 on each link, and it has no end only after a hundred thousand links or more.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 554 tried three ways to keep a mass small, and none did. It left open that something else holds the counts.
  - *Forced: no mass stays no mass* (`none_from_none`). Turn the hand round, and the mass turns its sign and light does not change (steps 490 and 546). So what light adds to a mass turns its sign with the mass, and for none it adds none. [Lean for the last step] So light does not make a mass of one thing out of nothing.
  - *Admissible.* Two alike at each place, with no mass: eight points (steps 506, 534 and 538). Names are free at each place.
  - *Forced: a turn among the alike goes past all steps* (`names_fit`), *and two such turns need not go past each other* (`do_not_agree`). [Lean] Counted: one, two and three alike have 1, 4 and 9 free names without a mass, and 0, 1 and 3 with one, as in step 534. For two alike without a mass the 4 do not agree with each other. With a mass the one that is left is the charge of step 534. [`checks/GrowsFarScan.py`]
  - *So that light has names itself.* The light of step 578 goes through light. This does not: what goes over one link is turned by what goes over the next. Take the turn that sets the two alike apart as what is there. Then the light of the other two turns goes along it as two waves, each with a turn of its own, plus or minus.
  - *Counted: two things pull in two ways.* The going of the two waves adds to 1/g^2, as the things of step 578 do: 0.0055 for each doubling of the distance. The turn of their own takes away: 0.0704 for each doubling. By hand the two are 0.0059 and 0.0702. By the whole table of closed nets of 8 and 10 places each way, and by a sum over waves, the numbers are the same. [Same program] So in all it goes down, and the strength g goes up with the distance.
  - *And things?* They add, as in step 578, and make it slower. What is taken away in all is 11 parts. One place of eight points adds half a part, and eight of them, as on the net of step 506, add 4. [By hand, from step 578] So it still goes up.
  - *Forced: then the length at which it has no end is exp(k/b)* (`full_at`), for a count k on each link and the change b with the logarithm of the distance. Twice the count makes that length its own square (`twice`). With k = 1 and b at most 1/16 it is more than 60000 links (`long`). [Lean] Counted: for k = 1 it is 10^4.9 links with one place of eight, and 10^7.3 with eight of them. [Same program]
  - *So a small number comes out of a count of 1.* A mass is one over a length. If there is a mass that belongs to that length, then it is 10^-5 to 10^-7, and nobody chose it to 1 part in 20000 as in step 554. And 10^-22 needs a count of about 3 to 4.5, and no small number.
  - *What is not shown: that there is a mass at that length.* Where the strength has no end this way of counting stops. It is known for the strong force, where nearly all of the mass of a proton is of that kind. [From memory] And such a mass is that of bodies which that light holds together. The mass of step 534 does not go past the three turns. So the mass of one thing alone, as an electron, does not come from this as it stands.
  - *What is put in.* That a place holds two alike, and that their names are free at each place. On the net of step 490 that is not so for short waves (step 538). That the waves feel what goes round a square twice: that is from the known law for such light, and not derived here. The state in which nothing more than needed is there. That a count of 1 means 1 for the turn that is half for each of the two alike: if it means a quarter, the two lengths are 10^1.2 and 10^1.8 in place of 10^4.9 and 10^7.3.
  - *What it does not say.* (1) The mass of an electron. (2) How many are alike, and what the count is. (3) What holds at that length. (4) Only the first correction is counted.
  - *Known.* That such light gets stronger with the distance: D. J. Gross and F. Wilczek, 1973, [doi](https://doi.org/10.1103/physrevlett.30.1343), and H. D. Politzer, 1973, [doi](https://doi.org/10.1103/physrevlett.30.1346). That it is going against a turn of its own, 12 to 1: N. K. Nielsen, 1981, [doi](https://doi.org/10.1119/1.12565). That all three exist is checked in OpenAlex; what they say is from memory. [Mine: that the two alike of this net have such names, and what it does to step 554]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"A small mass is one number that has to be put in, and that has to be chosen well.","A small mass is one number that has to be put in, and that has to be chosen well. (Step 582 has a way round that, for bodies and not for one thing alone.)")
c=r(c,"(2) What sets the mass. (3) How many","(2) What sets the mass. (Step 582 has a lead.) (3) How many")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-582\tTwo alike with no mass have free names that do not agree with each other, and light that carries them gets stronger with the distance; with a count of 1 on each link it has no end only after 10^5 to 10^7 links, so a small mass could belong to that length with no small number put in\tchecks/GrowsFar.lean (none_from_none, names_fit, do_not_agree, full_at, twice, long); checks/GrowsFarScan.py\tLean, Mathlib; places of 4, 8 and 12 points; closed nets of 8 and 10 places each way by the whole table, and sums over waves to 384 places each way\tthat there is a mass at that length is not shown; it would be one of bodies and not of one thing alone; free names of two alike at each place are put in; that the waves feel a square twice is from the known law; only the first correction; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-578\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## A small mass with no small number (Jan 2, Pusey session, step 582)

For hard problem 3, and for the Ellis and Lincoln sessions, on step 554.
- **No mass stays no mass** (`checks/GrowsFar.lean`, `none_from_none`): light does not make one for a thing alone.
- **Two alike with no mass have four free names, and they do not agree** (`names_fit`, `do_not_agree`). So light that carries them has names itself.
- **That light gets stronger with the distance** (`checks/GrowsFarScan.py`): going adds 0.0055 for each doubling, the turn of its own takes 0.0704.
- **With a count of 1 on each link it has no end only after 10^4.9 to 10^7.3 links** (`full_at`). So a small mass can come out of a count of 1. Lincoln's rule holds on each link, and the small number comes from the distance.
- **Not shown:** that there is a mass at that length. It would be one of bodies. The mass of one thing alone stays put in.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Unwritten SeenFar ','Unwritten SeenFar GrowsFar '); s=r(s,'UnwrittenScan SeenFarScan','UnwrittenScan SeenFarScan GrowsFarScan'); open(p,'w',encoding='utf8').write(s)
