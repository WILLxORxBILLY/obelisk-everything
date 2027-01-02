import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s230/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
open('checks/OwnTurn.lean','w',encoding='utf8').write(open(S+'OwnTurn.lean',encoding='utf8').read())
src=open('checks/SixWaysScan.py',encoding='utf8').read(); w=src[src.index('def waves'):src.index("print('  six ways and a nothing")]
w=w[:w.index("def fuse")]+'six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)])\n' if False else w
h_line="h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)])\n"; w=w[:w.index("h=3**.5/2")]+h_line
t=open(S+'turn.py',encoding='utf8').read(); t=t[t.index("def refl"):]; t=t.replace("waves(six6,act,d)","waves(six,act,d)").replace("print('","print('  ")
c=open(S+'crowd.py',encoding='utf8').read(); c=c[c.index("rng="):]; c=r(c,"    t0=time.time(); X","    X"); c=r(c,",'| %.0fs'%(time.time()-t0),flush=True)",")"); c=c[:c.index("show('balanced');")]
c=r(c,"print('  %s, beat %d:'%(kind,t),","print('  %s, all seats taken within %d links, beat %d:'%({'balanced':'the turn in balance','any':'the turn whether in balance or not','none':'no act'}[kind],R,t),")
out='''"""The register's own turn, in balance, as the only act of a crowd (CHAIN step 230). Agent-written, Dec 31, 2026.
Seats at a place: one for each of the six things of one pair with signs, in the ring x, z = x + y, y, -x, -z, -y. Kinds: x, z, y by odd and even.
1. The turn by a thing w, v becomes v - (v|w) w, for all others of w at its place at one beat, on all 64 states: when are they in balance? The act is that turn, if just one kind can do it. 2. Small waves on an even crowd, in the mean. 3. Crowds: each seat taken by chance 1/2, all within a few links of the middle; act, then each thing goes on by its own meaning; mean of 320 or 640 runs."""
import numpy as np, itertools
'''+w+"print('1. and 2.')\n"+t.rstrip('\n')+"\nprint('3. crowds')\n"+c.rstrip('\n')+"\nshow('balanced'); show('balanced',R=4,rounds=10); show('any'); show('none')\n"
open('checks/OwnTurnScan.py','w',encoding='utf8').write(out)
b=open('checks/obl/README.md',encoding='utf8').read(); i=b.index("| `58a_sign_of_a_loop.obl`"); j=b.index("\n",i)+1
b=b[:j]+"| `59a_own_turn.obl` | Step 230 (added Dec 31): on one pair, with the register's own `turn`. y turns x into what the two make, and back; the same with x and with x + y as the turner; the turner stays. With x there twice, y turning both leaves the sum of the three as it was; with x there once it does not. 8 judgments; each one flipped is refused. |\n"+b[j:]
open('checks/obl/README.md','w',encoding='utf8').write(b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"That act is not the register's, for it makes a nothing and must be able to go back.","That act is not the register's, for it makes a nothing and must be able to go back. Step 230 does without it, with the register's own turn.")
c=r(c,"This is the dearest thing supplied here.","This is the dearest thing supplied here. Step 230 finds that it is not needed.")
new='''- **230. Let what is at a place change only so that its number stays and what it makes together stays, by meanings only and with no names. Then there is one act, and no other. It is the register's own turn, when a thing turns two of one meaning at once. With it alone a crowd of one pair carries a round wave.** Billy, Dec 31: "Push and keep going". Step 226 has a round wave from one pair with signs, but its act is not the register's: it makes a nothing, and it has a way back out of silence. Is that needed?
  - *Admissible.* The crowd of step 226, but with six seats at a place and no nothing: one seat for each of x, x + y, y and their opposites. What is there, by meanings only, is how often x is there, how often y and how often x + y: each 0, 1 or 2 times, for by odd and even x and −x are one meaning. A change of it is asked to keep two things, and to name none of the three:
    - the number of things at the place;
    - what they all make together, by odd and even.
  - *Forced: nothing ever happens, or just one act does* (`only_this`). It is this: if one meaning is there twice, one once and one not at all, then the first gives way to the third, and the one that is there once stays. In all other states nothing can happen: the two demands leave no other state, or they leave two that no rule without names can choose between (`choices`).
  - *It is the register's own turn* (`it_is_the_turn`). Let y be there once, and x and −x. y turns all its others at one beat, by F18 in the whole numbers of step 218 (`turn_is_the_turn`). Then x becomes x + y, and −x becomes −(x + y). y stays. The same once more is the way back (`own_way_back`). So no nothing is made, and nothing that is silent acts: y is other to both, before and after.
  - *Forced: the direction is kept, with signs, though nobody asked for it.* A turn by w keeps the signed sum of all that is there just when the others of w are in balance (`direction_kept_iff`): what one gets, the other gives. (The Ellis session's `give_and_take`, in its review of step 222, there for the other sign.) And the others are in balance and something changes just when the one other meaning is there twice and the other not at all (`balance_seen`). That is this act. So the number and the direction are both kept (`act_keeps`).
  - *The act reads no sign* (`no_sign_read`). Change x and −x at a place: it does not see it. It reads which meanings are there, and how often. So for the act the meanings of decision 4 are enough. The signs are needed for the going on only. [these: Lean, core, `checks/OwnTurn.lean`; the turn itself in `.obl`, with the register's own `turn`: `checks/obl/59a_own_turn.obl`, 8 judgments]
  - *The run.* Each seat is taken by chance one half, and all are taken within 8 links of the middle. At each beat the act, and then each thing goes on by its own signed meaning.
    - *With the act:* the top of the front is at 88 links after 120 beats, along a link and between two links. Its height is 0.237 and 0.241. In the middle the extra is gone. With all seats taken within 4 links only: 88 and 88, 0.08 and 0.08.
    - *The turn whether in balance or not:* the number is kept and the direction is not. No front. The heap stays in the middle and smears out.
    - *No act:* six beams along the links, and nothing between them.
    - *Small waves on an even crowd* go at 0.707 = 1/√2 of a link at each beat, and get lower by 0.104, both the same in every direction looked at. [all: `checks/OwnTurnScan.py`]
  - *What is kept at a place.* Four numbers, not three (`kept_iff`, `four_numbers`): the count, the direction, and one more, that is + at every second thing round the ring and − at the others. Its flow and its part in the push are nothing (`the_fourth`), so small waves do not touch it.
  - *What falls away from the supplied list of step 226.* The nothing that counts and stays. The act of two that are silent. That the rule reads signs. That two act only if nobody else is there: here what else is there follows from the two demands.
  - *What is still supplied.*
    - The going on: that there are places, each thing at one, one frame for all, and a common beat. That a thing goes on by its *signed* meaning, so that two of one meaning go opposite ways.
    - The two demands. And that the act is done where it can be.
    - That a thing that is turned gives way to what it becomes (F18). By decision 2 its makers would stay.
    - That three at a place count at once. "Only those two" (decision 3) is said of what decides between two. Here y looks whether x is there twice.
    - At most one of each of the six at a place. A crowd everywhere, by chance. And the wave is in the mean, for long waves, and gets lower as it goes.
  - *Each premise removed.*
    - *The number may change.* Then other acts are possible, that of step 226 among them if a nothing is not counted. Not examined.
    - *What all make together may change.* Then a turn out of balance is possible, and no front goes out (the run).
    - *Names, or chance.* Then where two meanings are there twice and the third not, one of two changes can be picked. Not tried.
    - *Signs in the going on.* By odd and even x and −x would go the same way. Then the direction is no longer kept by the act (step 226, `by_twos`).
  - *Beside step 222.* There "others do not keep a direction apart" is said of one act of two. Here one thing turns two at once, and that is the way out.
  - *Known before.* A meeting of two head on with a third that stands by is known in gases on a net of triangles, from memory. That kind of gas is that of U. Frisch, B. Hasslacher and Y. Pomeau (step 226). New here is that the two demands leave just this act, and that it is the register's turn.
  - *What it is not.* It is not in the bare register, for there nothing goes and makers stay. It is a wave of crowding, like sound, and not light. It does not say that nature is such a crowd.
  - *Result.* Of the round wave in a plane, the six directions come from the pair, and the act from "the number stays, the whole stays, no names". What has to be brought is that things go on, by a sign. [Mine: the question, the two demands, the proof that the act is forced. That all others at one beat in balance keep the sum is the Ellis session's. The Lean, the `.obl` and the runs are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row='step-230\tLet what is at a place, by meanings only (how often x, y and x + y are there, each at most twice), change only so that the number and the joint meaning by odd and even stay, and name none: then nothing ever happens or just one act does; it is the register\'s own turn in whole numbers, by a thing that is there once, of the two of one meaning at once; it keeps the signed sum though it reads no sign, and is its own way back; with it alone a crowd of one pair with signs that goes on by its signed meaning carries a front as far and as high all round; out of balance or with no act there is none\tchecks/OwnTurn.lean (only_this, it_is_the_turn, turn_is_the_turn, count_kept, direction_kept_iff, balance_seen, act_when, act_keeps, own_way_back, no_sign_read, kept_iff, four_numbers, the_fourth); checks/obl/59a_own_turn.obl; checks/OwnTurnScan.py\tLean, core, all 64 states at a place and all 27 by meanings; .obl, 8 judgments; crowds of 320 and 640 runs, computed\tplaces, going on by the signed meaning, a beat, the two demands, that what is turned gives way, three at once, seats and the chance crowd are supplied; the wave is in the mean and for long waves'
i=[i for i,l in enumerate(t) if l.startswith('step-226\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])SixWaysScan(?!\w)','SixWaysScan OwnTurnScan',s,count=1); s,m=re.subn(r'(?<![\w/])WhatPairsKeep(?!\w)','WhatPairsKeep OwnTurn',s,count=1); assert n==m==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
