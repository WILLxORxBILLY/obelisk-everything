def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **474. Let all act, in every way. In a start without an even ring that is one motion and a turn, and it is quantum motion past the words. Nobody says who acts, in which order, or how often. In a start with an even ring it is no turn.** Found while answering the Lincoln session's questions on step 466, which also showed a mistake there.
  - *The mistake in step 466.* I wrote that a world with one start thing doubled leaves the words by itself. That does not follow. By the rule of that step each thing acts once, one after the other. Then two that are alike are (1 + w)(1 + w) = 2 w, and that only changes names. My program had 1 + 2 w there, one of the two or none, and that is another rule. So with step 466's rule a world moves by itself, but it stays with words, and S stays at 2 (step 450). Its other results stand.
  - *Admissible.* A round is every way in which each start thing acts at most once. Two ways are one if they differ only by silent acts that change places, for that makes no difference. Each way counts once, with its sign (step 454). There is nothing else to say: no order, no choice and no number.
  - *Forced: opposite ways go out* (`both_orders`). Where u and v are other, u v + v u = 0. So in a start without an even ring just the ways are left in which only silent things act, and each once. For two others: 1 + u + v. For a middle thing m with a and b: 1 + a + b + m + a b. [Lean for the two; counted for all 86 small starts without an even ring]
  - *Forced: it is a turn* (`all_ways_turn`). In a start without rounds the sum of all ways, times what undoes it, is a number: just how many ways are left. So no state gains on another. The one thing to see is that w goes past a branch and turns what undoes it into what does it. [Lean, every start without rounds, of any size]
  - *And where there are rings?* Of all 142 linked starts of 2 to 6 things 86 have no even ring, that is four, six or more things, each other to just the two beside it. In all 86 the round is a turn. In the other 56 it is none, in no case. [`checks/AllWaysScan.py`] On paper: take two sets of silent things, and what is in one of them only. If that holds no ring, each piece of it can change sides, and the two go out against each other. An even ring is the one thing that does not.
  - *Nor need one say "at most once".* Let each thing act as often as it likes, and take all ways of any length. Times the round with every sign turned, just the 1 is left. So if long ways are let fade, and the fading is taken away at the end, all ways of every length come to the round again, up to its number. [Counted to 7 acts for all 30 linked starts of 2 to 5 things; for all sizes known: Cartier and Foata, 1969] For one thing: 1 + w + w w + ... is 1/(1 - w), and that is (1 + w)/2.
  - *It is past the words by itself.* Two who share a start, and on the side of B two things that are other, and nothing else. They act by themselves, and nobody picks. In all 6 such small worlds S passes 2 after one round. The most is 8/3 after one and 224/81 within four. [`checks/AllWaysScan.py`] And E6 by itself is not back in 100,000 rounds.
  - *So what does a world do by itself?* This. It answers the question of step 458. The sum 1 + A, where one of all acts or none, left out the ways in which several silent things act, and that is why it was no turn (the Ellis session's attack). Here nothing is left out.
  - *And it costs no name.* The Lincoln session priced step 466 at one name for who begins, and some bits for how often. Here there is no order and no how often.
  - *What it asks of a start.* No even ring. Else what a world does is no quantum motion. A net of squares is full of even rings. So either the things of a start do not lie like that, or there is a reason not seen here. That is the next question, and it bears on places (steps 414 and 430).
  - *What is put in.* That each way counts once, and what step 454 puts in. That two ways are one when only silent acts change places. That the start has no even ring. That one round follows another: with all ways of every length there is only one round, and why there is a next one is not said. [Known: the sum of all ways, Cartier and Foata; sums over silent sets of this kind stand in the work on free fermions in disguise, P. Fendley, 2019, from memory and not checked. Mine: that both orders going out is what leaves just these ways, that it is a turn for the acts of the register, all 142 starts, and what it says of the pick]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"  - *With one start thing doubled it does not come back.*","  - *(Wrong as it stands, found Jan 2 after the Lincoln session's question, see step 474. By the rule of this step the two that are alike act one after the other, and that is 2 w, a change of names. The next lines hold for the act 1 + 2 w, one of the two or none, and that is another rule.)* *With one start thing doubled it does not come back.*")
c=r(c,"(Step 466: with each start thing acting once in a beat, one after the other, it does.)","(Step 466: with each start thing acting once in a beat, one after the other, it moves by turns, but stays with words. Step 474: if all act in every way, it does.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
i=[i for i,x in enumerate(t) if x.startswith('step-466\t')]; assert len(i)==1
t[i[0]]=r(t[i[0]],"each beat is a turn, also with a start thing doubled, and then it does not come back","each beat is a turn (corrected Jan 2: with a start thing doubled it does not leave the words by this rule, step 474)")
row="step-474\tIf all start things act in every way, each way once with its sign, a round is one turn in every start without an even ring, and no one says who acts, in which order or how often; two things that are other pass 2 by themselves; with an even ring it is no turn\tchecks/AllWays.lean (both_orders, good, all_ways_turn); checks/AllWaysScan.py\tLean, Mathlib, every start without rounds, of any size; all 142 linked starts of 2 to 6 things, 86 without and 56 with an even ring, no exception; all ways of up to 7 acts for 30 starts\tthat each way counts once, that ways which differ by silent acts changing places are one, that the start has no even ring, that one round follows another, and what step 454 puts in; for starts with odd rings it is counted and argued on paper"
i=[i for i,x in enumerate(t) if x.startswith('step-470\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **With one start thing doubled** it leaves the words by itself and is never just as it was.","- **Corrected (step 474):** by this rule a world stays with words, also with a start thing doubled.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Let all act, in every way (Jan 2, Pusey session, step 474)

For hard problem 1. What a world does by itself.
- **Every way counts once, and opposite ways go out.** Then just the ways are left in which silent things act.
- **That is a turn** in every start without an even ring (`checks/AllWays.lean` for starts without rounds, any size; 86 of 86 small starts). With an even ring never (56 of 56).
- **No order, no pick, no how often.** All ways of every length come to the same round (Cartier and Foata).
- **Past the words by itself:** two things that are other give S = 8/3 after one round.
- **Corrects step 466:** by its rule a doubled thing only changes names.
- **Open:** why no even ring. A net of squares is full of them. And why one round follows another.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'OneMotion RingOrder ','OneMotion RingOrder AllWays '); s=r(s,'OneMotionScan RingOrderScan','OneMotionScan RingOrderScan AllWaysScan'); open(p,'w',encoding='utf8').write(s)
