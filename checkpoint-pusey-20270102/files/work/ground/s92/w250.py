import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s250/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
l=open(S+'AlwaysLost.lean').read(); l=r(l,"theorem lone_stays (F","omit [DecidableEq V] in\ntheorem lone_stays (F"); open('checks/AlwaysLost.lean','w',encoding='utf8').write(l)
b=open(S+'best.py').read(); f=b[b.index("def push("):b.index("t=time.time(); r=rate(six,vec,1)")]; o=b[b.index("# own turn (\"all of it\""):b.index("for b in (1,2,4,16)")]
src=open('checks/ThreeWaysScan.py',encoding='utf8').read(); st=src[src.index("def start("):src.index("def rules(")]
out='''"""How little can a wave in a crowd of whole things get lower? (CHAIN step 250). Agent-written, Dec 31, 2026.
What is at a place, all seats half taken, so that all states are alike likely. An act keeps how many things there are and the sum of their ways, and sends no two states to one. Its rate: 1 less the mean of (push before x push after) / (push squared). The damping is a number of the net x (1/rate - 1/2), for six ways 1/8 (step 230: rate 3/4, damping 0.104). At rate 2 nothing would be lost.
1. The greatest rate any such act can have: in each class of states with the same number and sum, the pairing with the least sum of push x push, by changing two over till nothing helps, from several starts. (So the number found is a rate that is reached. That none is greater is shown for six ways and one seat each by trying all pairings, class by class.)
2. The register's own turn, "all of it", when there are b seats for each way. 3. Twelve ways in three directions."""
import numpy as np, itertools, collections
rng=np.random.default_rng(250); h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); vec=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
'''+f+'''P=push(six); cl=collections.defaultdict(list)
for s in itertools.product((0,1),repeat=6): cl[(sum(s),)+tuple(np.array(s)@vec)].append(np.array(s)@P)
big=max(map(len,cl.values())); num=sum(min(sum(float(g[i]@g[p[i]]) for i in range(len(g))) for p in itertools.permutations(range(len(g)))) for g in cl.values()); den=sum(float(q@q) for g in cl.values() for q in g); r=1-num/den
print('1. six ways, one seat each, all pairings tried (at most %d states in a class): greatest rate %.4f, damping %.4f; by changing two over: %.4f; the register\\'s own turn: 0.7500, %.4f'%(big,r,(1/r-.5)/8,rate(six,vec,1),(1/.75-.5)/8))
r=rate(six,vec,2,2); print('1. six ways, two seats each: a rate of %.4f is reached, damping %.4f'%(r,(1/r-.5)/8))
'''+o+'''for b in (1,2,4,16): print('2. own turn, %d seats for each way: rate %.3f; the direction is not kept at %.3f of the places'%((b,)+own(b)))
'''+st+'''G3,V3=start(3,[(0,1),(1,2)]); print('3. twelve ways, one seat each: a rate of %.4f is reached, in the mean over the sorts of push'%rate(V3@np.linalg.cholesky(G3/2.),V3,1,2))
'''
open('checks/AlwaysLostScan.py','w',encoding='utf8').write(out)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"Or an act for which the damping is nothing. On the square net it is nothing along the slant (step 226), so that is not shut out at once. For all directions I do not know one.","Or an act for which the damping is nothing. On the square net it is nothing along the slant (step 226). But for all directions there is no such act (step 250).")
new='''- **250. A wave in a crowd of whole things always gets lower, whatever the act at a place is and whatever the ways are. The reason: a thing that is alone at a place can only go on as it is.** Billy, Dec 31: "Push and keep going". Step 246 finds that the waves of the crowd get lower, and that light does not. It leaves open whether some other act could do without that loss.
  - *Admissible.* Any ways to go, finitely many, in two directions or more. At a place at most one thing on each way. Any act that changes what is at a place, keeps how many things there are and the sum of their ways (without both there is no wave, step 222), and sends no two states to one. It may read signs, seats, anything. The crowd is even: how likely a state is hangs only on how many things are in it.
  - *What a wave needs in order not to get lower.* A wave that goes along a direction pushes. The push of a thing is the square of its way along that direction, less what that is in the mean. Where the act lets the push stand, the wave is smeared out by things that just go on. Where it wears the push down slowly, too. The damping is a number of the net times (1/rate − 1/2), where the rate says how fast the act wears the push down. It is nothing only at rate 2, that is, if the act turns the push over at every place. [the usual argument, on paper, each seat by itself in the mean; it gives the dampings of steps 230 and 234]
  - *Forced: that can not be.* Let one thing be alone at a place. The number and the sum stay, so it is the same thing after the act (`lone_stays`). So its push is not turned over but stands. In the mean over all states the push after the act falls short of being turned over by at least 2 × (how likely one lone state is) × (its push)², for each way (`not_turned_over`). So the rate is below 2 (`rate_below_two`). And along a link a lone thing on that link does push, in two directions or more (`has_push`). So along every link every such wave gets lower. [Lean, Mathlib, any ways and any act: `checks/AlwaysLost.lean`]
    - *It fits what was seen.* On the square net a wave along the slant loses nothing (step 226). There every way has the same square along the slant, so a lone thing has no push. On a row it is the same: one direction, and nothing to lose.
  - *How little can it be?* For six ways and one seat for each, all acts were tried, by classes of states with the same number and sum. The greatest rate is 1.125, and the damping then is 0.049. The register's own turn has 0.75 and 0.104. So no act at all does more than halve the loss. For twelve ways a rate of 1.55 is reached, in the mean over the sorts of push. [`checks/AlwaysLostScan.py`]
  - *More things at a place help, but not with the register's turn.* Let there be two seats for each way. Then a rate of 1.50 can be reached for six ways, and the damping is 0.021. A lone thing is rarer there. With ever more seats the loss falls towards nothing [on paper], and in the end the crowd is run 43's act with nothing lost. But "all of it" does worse there: with two seats or more for each way it no longer keeps the direction, at 15 to 30 of 100 places, for what is there twice need no longer be v and −v. [same scan]
  - *So the count against light stands* (step 246). With one seat for each way the best act lets a wave come about twice as far as the register's turn. What is missing for light is a factor of 10²⁹.
  - *What is left for a wave that lasts.*
    - Amounts that can be shared out at each place, as in run 43. Then nothing is alone.
    - So many things at each place that a lone one never comes up.
    - A crowd in which no thing is ever alone at a place, by the start or by the law. Not looked at.
    - Acts that take in more than one place at once. Not looked at.
  - *Each premise removed.*
    - *The number or the sum need not stay.* Then the lone thing may be changed, but there is no wave (step 222).
    - *Two states may go to one.* Then an even crowd does not stay even. Not examined.
    - *The act is by chance.* If each outcome keeps the number and the sum, the lone thing still stays, and the same holds in the mean. [plain, not in Lean]
    - *One direction.* Then there is no loss (step 170).
  - *Known before.* That the loss goes with 1/rate − 1/2, and that gases on a net can not get below some loss, is known. (From memory.) I have not looked for the reason by the lone thing in print.
  - *What it is not.* It is about small waves in the mean, with each seat by itself. It does not say that no whole-number law at all has a wave that lasts.
  - *Result.* Whole things can carry a round wave, but not a lasting one. What lasts must be shared out, and a lone whole thing can not be. That is step 218's "a whole amount can not thin out", seen once more, from the side of the loss. [Mine: the question, the reason, the proof. The Lean and the counts are checked here. No `.obl`: the language has no word for "in the mean"]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-250\tLet an act at a place keep how many things there are and the sum of their ways and send no two states to one, in a crowd where how likely a state is hangs only on the number; then a thing that is alone stays as it is, so in the mean the push is never turned over and the rate at which it is worn down is below 2, for any finite set of ways and any such act; so a wave along a link always gets lower, in two directions or more; for six ways with one seat each no act has a damping below 0.049, and the register's own turn has 0.104\tchecks/AlwaysLost.lean (lone_stays, not_turned_over, rate_below_two, has_push); checks/AlwaysLostScan.py\tLean, Mathlib, any ways and any act; all pairings of the 64 states of six ways, two seats for each way and twelve ways by search\tthat the damping goes with 1/rate - 1/2 is the usual argument in the mean, on paper; acts over more than one place, and crowds in which no thing is ever alone, are not looked at"
i=[i for i,x in enumerate(t) if x.startswith('step-246\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])LongWavesScan(?!\w)','LongWavesScan AlwaysLostScan',s,count=1); s,m=re.subn(r'(?<![\w/])LongWaves(?!\w)','LongWaves AlwaysLost',s,count=1); assert n==m==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
