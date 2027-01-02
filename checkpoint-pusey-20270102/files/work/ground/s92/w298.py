def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **298. A closed product is a test only of what came after a fork. So the sign of the gate is read by a child that was made from the target before. And an axis can be that child: 22 actions, not 24, if the target may be chosen.** Billy, Jan 1: "Independently referee the entire original-eight→one silent dependency crossing→nine-role gate→genuine retained tenth-role target witness→signed return", and "under what minimal kind of actual relation does an invariant closed product become a genuine relative comparison, rather than a calculation of the predicted sign?" The whole text is `terminal-witness/README.md`. The page refereed is the joint frontier lane's, `236709c22`.
  - *Forced: what a closed product reads* (`reads`, `only_calculated`, `a_test`). Each thing has a past of acts. A product of held things that adds up to nothing reads the plain calculation, times the signs put in by stealth at just those acts that stand an odd number of times in the pasts of its things. If each stands there an even number of times, it is only a calculation. [Lean: `terminal-witness/Fork.lean`; all 25,714 histories of up to four acts on three residents]
  - *Forced: the start drops out, and there must be a fork* (`start_drops_out`, `no_fork`, `before_the_fork`, `a_fork_tests`). The eight are independent, so their own signs are in no closed product. A thing is in one only if another thing that is held comes from the same start thing. Acts before the two lines part are never read, those after it always. So the least relation is one thing with two lines from it, both there at the end. It needs no name for the source.
  - *The page holds.* All 44 histories, both rosters, all 512 choices of signs, last write true or false: the reading is right and all eight come back with their signs. [90,112 runs; `.obl`: `terminal-witness/obl/Apart.obl`]
  - *24 or 22.* For the target 128 no run is shorter than 24, in whatever way opening, witness and gate are mixed. But if the target may be one that the axes make, then one write of the opening can be a birth instead: 67 and 32 have the child 99, which is an axis, and 32 is the target. 7 + 8 + 7 = 22, and no opening is shorter. [all orders searched; 90,112 more runs; `.obl`: `terminal-witness/obl/Shared.obl`] If gate and opening may be mixed, for one history fixed beforehand, roster U has runs of 20.
  - *Two hits turn a minus back* (`two_hits_turn`): by a held thing of charge 1 that is other to the target. Six are needed only if the axes alone may hit.
  - *The price* (`hidden_iff`, `price`): to tell k independent patterns of signs, k more things must be held than the rank. The gate needs two births that stay open, so ten places. How many histories there are does not count.
  - *Not found out:* a stranger of the same meaning and sign, ever. The old target in the place of the new one is found out just when the word foretells a minus.
  - *Supplied:* products that keep their makers' order, two births, one silent write and its signed form, that the child comes from this very thing, a reading of three things.
  - *What it is not.* It makes no act happen, it does not say that a device reads a sign, and it does not bind what is shown to what was hit.
  - *Result.* To test what became of a thing, something must have come from it before. [Mine: the fork rule, the searches, the axis as child. The witness is the joint frontier lane's and Correspondences 12's. The Lean, the runs and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-298\tA product of held things that adds up to nothing reads the calculation times the signs put in at the acts that stand an odd number of times in their pasts; so it tests just the acts after a fork of the target's line, and the start things' own signs never enter; from the original eight to the gate and back with a whole signed test takes 24 actions for the target 128 in any mixing, 22 if the target may be one the axes make and the opening comes first; two hits by a held charged thing turn a minus back, six by axes alone; k independent patterns of signs need k more held things than the rank\tterminal-witness/Fork.lean (reads, only_calculated, a_test, start_drops_out, no_fork, before_the_fork, a_fork_tests, stale, hidden_iff, price, two_hits_turn); terminal-witness/entry.py; whole.py; mixed.py; signed.py; rest.py; terminal-witness/obl/Shared.obl, Apart.obl; terminal-witness/replay.sh\tLean, Mathlib, any history; all openings of up to 7 actions and all half runs of up to 11; 180,224 signed whole runs; 25,714 small histories; 87 .obl judgments, each flip refused\tthe births, the silent write and its signed form, the child's coming from this very thing and the reading of three are supplied; a stranger of equal meaning and sign is never found out; no next act is forced"
i=[i for i,x in enumerate(t) if x.startswith('step-286\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## The witness that was there before (Jan 1, Pusey session, step 298)

Referee of the joint frontier lane's `ORIGINAL-EIGHT-TERMINAL-WITNESS` at `236709c22`. Full text: `terminal-witness/README.md`; page `terminal-witness/ATLAS.html`; map `terminal-witness/PLATE-3-map.svg`; replay `terminal-witness/replay.sh`.
- **The fork rule.** A closed product reads the calculation, times the signs put in at the acts that stand an odd number of times in the pasts of its things (`Fork.lean`: `reads`). So it tests only acts after the target's line has forked. The start things' signs drop out by themselves. This is the line between a prediction and a test.
- **The page holds,** in all 44 histories with all signs on both rosters. Its 24 is sharp for the target 128, also if all is mixed.
- **22 if the target may be chosen.** An axis can be the target's own child (99 from 67 and 32), so the second birth costs nothing extra.
- **Turning a minus back takes two hits,** by a held thing of charge 1. Six is for axes only. So the worst case by hits is 26, not 30.
- **Price for any size:** k independent patterns of signs need k more held things than the rank. The number of histories does not count.
- **Strangers and old things:** a stranger of equal meaning and sign is never found out. An old thing is, just when the word foretells a minus.
- **Two looks by one reader** in nine places carry the other line of the fork in the reader.
- **Still supplied:** what binds the thing shown to the thing that was hit, and why a next act happens.
''')
s=open('tools/run_all.sh',encoding='utf8').read(); a='report "nine-roles/replay.sh (step 286'; i=s.index(a); j=s.index('\n',i)+1
s=s[:j]+'out=$(bash "$FW/terminal-witness/replay.sh" 2>&1); rc=$?\nreport "terminal-witness/replay.sh (step 298: the fork rule, 22 and 24 actions, all signed runs, .obl and Lean if set)" $rc "$(echo "$out" | grep -c \'^ok\') ok lines"\n'+s[j:]; open('tools/run_all.sh','w',encoding='utf8').write(s)
