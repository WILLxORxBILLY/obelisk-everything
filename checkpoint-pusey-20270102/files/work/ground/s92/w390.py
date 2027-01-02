def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **390. What of a made thing pulls. The register makes things and uses nothing up, and the law lets no weight be added. Both can be had: the weight of a thing is shared out among all that is made of it, and what one thing does to another weighs as much as what it gets back.** Step 386 found that a new thing that pulls can not just be added. So what is the weight of a made thing? The Ellis session had half of it: a thing is a line, and when x acts on y the new thing is the next of y's line. Two lines go in and two go out. What was put in there is that a line does not branch. The Ellis session also gave the other way out, shares, and the test for it: "does the sum of share × way stay, if both orders of each act are made, each with its share?"
  - *Admissible.* One place. Things u there, each with a weight and a way. The law of step 374: the news is balanced if the sum of the weights and the sum of weight times way stay.
  - *If each thing pulls by one: a line can not branch.* As many things go out as came in (`balanced_iff` in `checks/Mass.lean`). So the law gives what was put in there. But then not all acts are made. Of all that act on y only one counts, and something has to say which.
  - *If all acts are made: shares.* Each v acts on each u, and what it makes of u gets a part of the weight of u. If the parts of each u add up to one, no weight is added (`weight_stays`). That asks nothing else of them. [Lean: `checks/Shared.lean`]
  - *If no act changes a way, any parts will do* (`no_exchange`). The Lincoln session ran the test so, in 2,000 nets by lot: all are balanced if the weight of u is shared among what is made of u as the one that is acted on, and 1,170 are not if it is shared among all that u has a hand in. The Ellis session adds that this passes for that reason only, and that the test is open again once acts exchange motion. [Their runs, reported; the Lean is mine]
  - *Forced, once acts exchange motion: alike both ways* (`both_stay`, `alike_both_ways`). Of two things the one gets what the other gives. Then the sum of weight times way stays, whatever is exchanged, if and only if what v makes of u weighs as much as what u makes of v. [Lean]
  - *So each thing acts as much as it weighs, if the part hangs on the one that acts alone* (`acts_as_it_weighs`). Then the part of v is its weight over the weight of all at that place. There are other parts that are alike both ways, but they hang on both. [Lean]
  - *Seen.* 300 places by lot for each way to share. Alike both ways: all 300 are balanced. Each acts as much as it weighs: all 300. Parts by lot: 2. Each acts as often as any other, with weights by lot: 5. Parts by lot where no way is changed: all 300. [`checks/SharedScan.py`, part 1, in whole fractions]
  - *It is the count that is there already* (`each_once`). Things of one weight act alike often. So "each thing once", the measure of steps 318 and 334, is a case of this. Nobody has to put in one measure for the shares and another for the weight. [Lean]
  - *Seen in a closed world.* 20 things on 27 places, each acts on each where they meet, and all that is made goes on. After seven beats there are some 10 to the 27 things, and the weight of all is still 20, in whole fractions. The news is balanced at every place and beat. So making without end adds no weight. The weight of each just gets less. [part 2]
  - *So step 374 reads anew.* There a mass is a count of things that go. With shares it is the share that goes, and the count is the sum of it over all that is made of the first things.
  - *And here is the price.* What is made of one thing does not stay together. After seven beats what is made of the first thing is at all 27 places, and no place has more than 0.38 of its weight [part 3]. So it pulls like a cloud. If one takes the many things made of one as its many outcomes, gravity goes with the mean of all outcomes. Page and Geilker 1981 looked for that and did not find it. [the source is confirmed by the Lincoln session, the paper is not read here]
  - *So there are three ways* (the Lincoln session). One: all is made, and gravity goes with the mean. Nature speaks against that, if the things made are outcomes. Two: all is made, and what is on one branch pulls only there. That needs the news of a pull to keep to its branch. Three: one is picked, by a name or a coin. Which of the last two holds is open.
  - *Do branches keep apart by themselves?* No. Step 394 has it.
  - *Put in.* That a thing also meets itself, and so goes on with its own part. That of two things one gets what the other gives (steps 230 to 262). That both orders are made.
  - *What it does not say.* Which of the three ways nature goes. What an empty cell holds.
  - *Result.* All acts can be made under the law of gravity, and can exchange motion, just if each pair is alike both ways. [Shares and the test: Ellis. The case without exchange: Lincoln and Ellis. Mine: the case with exchange and that it has to be so, the tie to "each thing once", the cloud. The Lean and the counts are checked here. No new `.obl`]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-390\tIf at a place all acts are made and the weight of a thing is shared out among all that is made of it, the news stays balanced whatever is exchanged if and only if what one makes of the other weighs as much as what the other makes of it; if the part hangs on the actor alone, each thing acts as much as it weighs, and each thing once is the case of alike weights; so making without end adds no weight\tchecks/Shared.lean (weight_stays, no_exchange, both_stay, alike_both_ways, acts_as_it_weighs, each_once); checks/SharedScan.py\tLean, Mathlib; 300 places by lot for each of six ways to share; 20 things on 27 places for seven beats with all acts made, in whole fractions\tthat a thing also meets itself, that both orders are made and that one gets what the other gives is put in; what is made of one thing spreads like a cloud, and if that is read as its many outcomes nature speaks against the mean of them (Page and Geilker 1981, not read here), which leaves branches that keep apart or a pick; shares and the test are from the Ellis session, and the Lincoln session ran the case without exchange on its own"
i=[i for i,x in enumerate(t) if x.startswith('step-386\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What of a made thing pulls (Jan 2, Pusey session, step 390, on Ellis's question)

- **Making adds no weight, if it is shared out.** All that is made of a thing has its weight together.
- **It works just if each pair is alike both ways** (`checks/Shared.lean`): what v makes of u weighs as much as what u makes of v. Then acts can exchange motion and the news stays balanced. If the part hangs on the actor alone, each thing acts as much as it weighs.
- **If no act changes a way, any parts will do** (Lincoln's run, Ellis's caution).
- **"Each thing once" is the case of alike weights.** So the count of problem 3 and the weight are one.
- **If each thing pulls by one,** the law itself says that a line does not branch. Then something has to pick.
- **Price of shares:** what is made of one thing spreads and pulls like a cloud. Read as many outcomes, that is what Page and Geilker 1981 did not find.
- **Three ways out** (Lincoln): gravity goes with the mean, which nature speaks against; each branch pulls only where it is; or one is picked. Branches do not keep apart by themselves (step 394).
- **Open:** which of the last two.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Mass Strength Growing ','Mass Strength Growing Shared '); s=r(s,'CountScan GrowingScan','CountScan GrowingScan SharedScan'); open(p,'w',encoding='utf8').write(s)
