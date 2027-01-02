def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **518. What is a length? One over what a link counts. And where things count less, everything falls, all masses alike, and light as well.** Billy, Jan 2: "Push and keep going". Hard problem 3 asks for a measure. Steps 350 to 378 take the lengths of links as given. Here they come out as the one number that the law of all ways leaves free.
  - *Admissible.* The round of all ways (step 474) with steps, and a mass m (steps 490 to 506). What one link counts when it acts, beside 1 for when it does not, is free. It is the one number in the law (the Lincoln session, step 474). Call it g.
  - *Forced: g is one over a length* (`weights`). Steps in different directions are other, so squares add with their numbers: the square of all steps is the sum of g^2 times the square of each. So a wave has E^2 = the sum of g^2 p^2, and m^2. That is Pythagoras for links that are 1/g long. [Lean, any number of steps; each wave on a closed net with links that count 1 and 1/2, `checks/FallScan.py`] And what the mass counts at a place is how fast the clocks go there (step 502).
  - *So the measure is not one thing more.* The law had one free number for each link and one for each place. They are the lengths of space and the beat of time. [Mine, a reading]
  - *Now let the numbers differ from place to place.* Let all that is at a place, links and mass, count N there. Then E is N times the root of p^2 + m^2 (`energy_falls`, `speed`).
  - *Forced: all fall alike* (`all_alike`). What goes square to the slope of N, or stands still, is pulled along it by N N', whatever its mass is and however fast it goes. In this the mass goes out, and light is no exception. [Lean] Counted in the round itself: with N = 1 - 0.0004 x masses of 0.1 and 0.2 fall 27.8 and 28.4 links in 100 rounds. A mass of 0.4 falls 23.4, for there the beat of the mass is no longer small beside a round, and the formula with that in it has 23.8. [`checks/FallScan.py`]
  - *And light falls twice as far if lengths are stretched as much as clocks are slowed* (`twice`). Then links count N^2 and the mass N. A mass at rest falls as before: 26.1, 27.8 and 23.2 links. A wave without a mass that goes past falls 8.93 links in place of 4.76, so 1.88 times as far. [Lean for where N is 1; counted] Step 362 finds from the law of lengths alone that near a mass space changes just as much as time. So the two meet: that law says how the numbers go, and the round says what things do there. Together that is Einstein's factor two.
  - *It falls to where things count less.* There clocks are slow. So a slope has to have a cause: by the symmetry law all links of one orbit count the same, and where they do not, something singles out a place.
  - *A guess of mine that is wrong.* I had thought that a link that acts only in a share of the rounds, by chance, goes as a longer one. It does not. With shares of 3/4 and 1/2, drawn anew for each link and round, at most 0.05 of a long wave is left after one whole turn. It is scattered. So g is what a link counts, and not how often it acts. [Same program]
  - *What is put in.* What steps 490 and 502 put in, and that numbers differ from place to place.
  - *What it does not say.* (1) What makes the numbers differ. Steps 362 to 378 have a law for lengths and what pulls on them, but not out of this round. (2) Why N is as it is at a mass, and how strong. (3) All is for long waves, slow changes and masses that are small beside a round. (4) Where the numbers differ steps are not quite other, and something is left over, as in step 510. It is small here, and not looked at. (5) There is no new `.obl`: a number that a link counts is no part of that language.
  - *Known.* That all masses fall alike in such a law, and light bends once by clocks and twice with lengths, is A. Einstein's (1911 and 1915). That waves on links that count differently go as in a bent space is known for many nets. From memory. [Mine: that the one free number of the round of all ways is the measure, and the bridge to step 362]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-518\tThe one free number of the round of all ways, what a link counts, is one over its length; where all that is at a place counts less everything is pulled there, whatever its mass and light as well, and light twice as far if lengths are stretched as much as clocks are slowed\tchecks/Fall.lean (weights, energy_falls, speed, all_alike, twice); checks/FallScan.py\tLean, Mathlib, any number of steps, any slope; three masses let go on a row of 700 places for 100 rounds, one wave without a mass on a flat net for 20\twhat makes the numbers differ from place to place is put in; long waves, slow changes and small masses only; that a link acting by chance is a longer one is wrong, counted; what is left over between steps where numbers differ is not looked at; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-514\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What a length is, and why all things fall alike (Jan 2, Pusey session, step 518)

For hard problem 3, and for all who have lengths, clocks or bodies.
- **The law of all ways has one free number, what a link counts** (Lincoln, step 474). **It is one over the length of the link** (`checks/Fall.lean`, `weights`), and what a mass counts at a place is the beat of the clocks there. So the measure is not one thing more.
- **Where all counts less, everything falls, and the mass goes out** (`all_alike`; `checks/FallScan.py`).
- **Light falls twice as far if lengths are stretched as much as clocks are slowed** (`twice`). Step 362 has from the law of lengths that they are.
- **Wrong guess, counted:** a link that acts by chance in a share of the rounds is not a longer one. The wave is scattered.
- **Open:** what makes the numbers differ from place to place, out of this same round.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'RingAngle TwoKinds ','RingAngle TwoKinds Fall '); s=r(s,'RingAngleScan TwoKindsScan','RingAngleScan TwoKindsScan FallScan'); open(p,'w',encoding='utf8').write(s)
