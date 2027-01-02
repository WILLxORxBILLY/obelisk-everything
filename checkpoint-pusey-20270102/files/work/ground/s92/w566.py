import shutil
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
shutil.copyfile(G+'run566/WriterScan.py','checks/WriterScan.py') # every one tried, as the framework session's recount asked; the log stays as it is
c=open('CHAIN.md',encoding='utf8').read()
new='''- **566. Why does nobody see both? A thing at two places tells the charges near it, and who wants to see that it is at both has to reach all of them. Leave out one that was told all, and nothing is left to see. But no law of the round picks which of the two it is.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Steps 558 and 562 have who writes: the light between two charges. Now hard problem 1 can be asked on the net: which of the two places is told?
  - *Admissible.* A thing at two places, and charges near it that the light has turned, each by where the thing is (step 562). For each charge one number o: how much it is still the same in the two ways. It is 1 if it was told nothing, and 0 if it was told all. Somebody who looks acts on some of the charges, and leaves the others as they are.
  - *Forced: who leaves out one that was told all sees nothing of it* (`misses_one`). To see that the thing is at both is to compare the one way with the other (step 454). Each charge that is left out comes in with its o. [Lean, any number of charges]
  - *Forced: who leaves out many sees next to nothing* (`misses_some`). If each of those left out has at most r, what can be seen is at most r to the power of how many they are. [Lean]
  - *Counted.* Ten charges near a thing, after 400 rounds. Who reaches all ten can see it in full, 1. Who leaves out one sees 0.0107 at most, by the best act there is. Who leaves out two or more sees 0.0000. That is just the product over those left out. [`checks/SeesBothScan.py`]
  - *And there are soon very many.* Let a charge stand at each place of a box of 19 places each way. After 10 rounds 34 of them have lost more than half, after 100 rounds 434, and after 1000 rounds 2164. Who reaches none of them sees 1 part in 10 to the power of 55, 506 and 1855. [Same program] To reach m charges by acts that read two at a time takes m/2 acts at least (`how_many`) [Lean], and each has to be the right one. And what light has taken along can not be reached at all, for nothing goes faster (step 490). [Mine, a reading, not run]
  - *So each finds one place, and they agree.* Once the ways are told apart only each way with itself counts (`told_apart`, step 454). Then those who were told tell the same: of the ten charges three are surer than 0.95, and in 97 of 100 runs all three name one place. [Same program] Step 402 had one outcome for one reader and none in common for two who meet. Here the two who meet agree, for both were told by the same thing.
  - *Forced: but no law picks which* (`nothing_picks`). Let the two places be alike, in the start and in the law. Then no rule that the law allows says "this one". [Lean] The round of all ways is such a law. Step 46 has the same for acts. So the pick is not hidden somewhere in the net, to be found by looking longer.
  - *What this leaves of hard problem 1.* Three questions are in it. Who writes: the light between two charges (steps 558 and 562). Why one finds one place and not both: this step. Which one: not in the law. Either both are there and who reads has one of them in its past (step 402), or one is picked and that is put in. The net can not tell these two apart, by the first part of this step: to tell them one would have to see both. [Mine, a reading]
  - *What is put in.* What steps 454 and 562 put in. Charges at rest, each at one of two places as likely, that do not feel each other. The shares: how often it is the one place is step 454's, and not new here.
  - *What it does not say.* (1) Which one. (2) That "told" is for good: with few charges it comes undone (step 558). (3) Charges that go, and light that goes off.
  - *Known.* That what is around a thing takes the being at both out of reach, and holds the same news many times over: H. D. Zeh (1970), W. H. Zurek (1981 and 2003). That this alone does not say which one is known as well. From memory. [Mine: the bridge to who writes on this net, and to steps 46, 402 and 454]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) Which of the two places is told, in the end. That is hard problem 1 in full, and it is open.","(1) Which of the two places is told, in the end. That is hard problem 1 in full, and it is open. (Step 566: why one finds one and not both, and that no law of the round picks which.)")
c=r(c,"With one act more that reads two charges it can, from 7 points on.","With one act more that reads two charges it can, from 7 points on. (The framework session counted it again from scratch, over each thing and each three, and found the same. It also says why six are too few: there two that should be told apart differ by all six points, and that is silent to all that is even. The first version of the scan tried one thing of each size only, and now it tries all. Its log is as before.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-566\tWho wants to see a thing at two places has to reach each charge that was told where it is: one left out that was told all leaves nothing to see, and many left out leave next to nothing; those who were told agree; and no rule that the law allows picks which of two places that are alike\tchecks/SeesBoth.lean (misses_one, misses_some, how_many, nothing_picks); checks/SeesBothScan.py\tLean, Mathlib, any number of charges; ten charges in full by the best act, and 6855 charges by the product\tcharges at rest that do not feel each other; which one is not said, and is not in the law; the shares are those of step 454; with few charges it comes undone; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-562\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Why nobody sees both (Jan 2, Pusey session, step 566)

For hard problem 1.
- **Who wants to see a thing at both places has to reach all the charges that were told** (`checks/SeesBoth.lean`, `misses_one`, `misses_some`). With ten charges, leave out one and 0.0107 is left, leave out two and nothing (`checks/SeesBothScan.py`).
- **There are soon very many:** 34, 434 and 2164 of 6855 after 10, 100 and 1000 rounds.
- **So each finds one place, and those who were told agree.** Step 402 had no agreement for two who meet. Here they were told by the same thing.
- **No law of the round picks which** (`nothing_picks`; step 46 has it for acts).
- **Left of hard problem 1:** only which one. Both there and the reader has one in its past, or one picked and put in. The net can not tell these apart.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Writer BothAtOnce ','Writer BothAtOnce SeesBoth '); s=r(s,'WriterScan BothAtOnceScan','WriterScan BothAtOnceScan SeesBothScan'); open(p,'w',encoding='utf8').write(s)
