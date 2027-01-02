S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
s=open('checks/ThreeWays.lean',encoding='utf8').read()
s=r(s,"end ThreeWays\n","""/-- **5. What reads no sign lets each line keep its own sum.** S: the states of a place. `flip` changes v and -v there, for one meaning; it leaves a state as it is just when v and -v are both there or both not. F is any act that does not see the flip and never sends two states to one, as any act that can be undone.
Then F never changes whether v is there without -v, or -v without v. -/
theorem lone_stays_lone {S : Type*} (flip F : S → S) (inj : Function.Injective F) (blind : ∀ s, F (flip s) = flip (F s)) (s : S) : flip (F s) = F s ↔ flip s = s := by
  rw [← blind]; exact inj.eq_iff
/-- d: how often v is there less how often -v is. The act can at most turn it over. If the lone one stays as it is, d is kept at each place, for each meaning by itself; and v and -v go on along one line. -/
theorem each_meaning_by_itself {S : Type*} (flip F : S → S) (inj : Function.Injective F) (blind : ∀ s, F (flip s) = flip (F s)) (d : S → ℤ) (small : ∀ s, |d s| ≤ 1) (none : ∀ s, d s = 0 ↔ flip s = s) (s : S) :
    d (F s) = d s ∨ d (F s) = -d s := by
  have h : d (F s) = 0 ↔ d s = 0 := by rw [none, none]; exact lone_stays_lone flip F inj blind s
  have a := abs_le.1 (small s)
  have b := abs_le.1 (small (F s))
  by_cases z : d s = 0
  · exact Or.inl ((h.2 z).trans z.symm)
  · have : d (F s) ≠ 0 := fun q => z (h.1 q)
    omega
end ThreeWays
""")
s=r(s,"small waves of the count and the direction do not touch it. -/","small waves of the count and the direction do not touch it.\n5. `lone_stays_lone`, `each_meaning_by_itself`: what an act that reads no sign and can be undone must keep, whatever the start. -/")
s=s.rstrip('\n')+"\n#print axioms ThreeWays.lone_stays_lone\n#print axioms ThreeWays.each_meaning_by_itself\n"; open('checks/ThreeWays.lean','w',encoding='utf8').write(s)
l=open(S+'lines.py',encoding='utf8').read(); f=l[l.index("def null("):l.index("G2,V2=")]; g=l[l.index("# step 226"):l.index("for L in (6,8")]; h=l[l.index("def slow("):l.index("print('pair, slow")]
p=open('checks/ThreeWaysScan.py',encoding='utf8').read().rstrip('\n'); p=r(p,"how many ends has a state? (step 230 has the pair)","how many ends has a state? (step 230 has the pair) 6. Sums over single things that are kept for ever on a ring net, and slow streams (after the Maldacena session's review of step 230)")
p+='''
print('6. sums over single things kept for ever, on ring nets L long each way')
'''+f+'''G2,V2=start(2,[(0,1)]); on2,s2,o2,*_=mutual2(G2,V2); a3=mutual2(G,V); b3=mutual(G,V)
'''+g.replace("V7=","V7=",1)+'''for L in (6,8,10,12): print('  L = %d: step 230 %d, step 226 %d, square net of step 222 %d'%(L,sums(kept(on2,o2,6),V2,L),sums(K7,V7,L),sums(K4,four,L)))
for L in (4,6): print('  three directions, L = %d: in twos %d, in balance %d'%(L,sums(kept(a3[0],a3[2],12),V,L),sums(kept(b3[0],b3[2],12),V,L)))
'''+h+'''print('  streams, damping, seats half taken: step 230, wave along a link',slow(G2,V2,on2,o2,.5,(1,0)),'between two links',slow(G2,V2,on2,o2,.5,(3**.5/2,.5)))
for nm,(on,s,out,*_) in (('in twos',a3),('in balance',b3)): print('  three directions, %s, four directions looked at:'%nm,[slow(G,V,on,out,.5,q)[:3] for q in ((1,0,0),(0,0,1),(1,1,1),(1,2,3))])
'''
p=p.replace("ring=[0,2,1,3,5,4]\n",""); open('checks/ThreeWaysScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
# 230
rep("Its flow and its part in the push are nothing (`the_fourth`), so small waves do not touch it.","""Its flow and its part in the push are nothing to first order (`the_fourth`), so small waves do not touch it.
  - *What this act can not do: a round flow.* (The Maldacena session's review.) The act changes x and −x together. So how often x is there less how often −x is, is kept at a place for each of the three meanings by itself, and the direction and the fourth number are just these three. x and −x go on along one line. So each line of the net keeps its own sum, for ever. On a net of rings 6, 8, 10 and 12 long, 41, 49, 61 and 77 such sums are kept, and for step 226 only 6. [the Maldacena session's numbers, and here: `checks/ThreeWaysScan.py`] A stream along the lines of one meaning, other from line to line, never dies. So this act gives round sound, and no round fluid. And a crowd by chance does not forget its start.
    - *That is the price of reading no sign.* Any act that reads no sign and can be undone never changes whether a thing is there without its opposite (`lone_stays_lone`, `each_meaning_by_itself`, `checks/ThreeWays.lean`). The act that would cure it, three every second way round the ring to the other three, changes nothing by meanings, so `only_this` shuts it out. It would have to read signs.""")
rep("    - the number of things at the place;\n","    - the number of things at the place. For an act made of turns that is free, since a turn sends each thing to one thing. It shuts out acts that make or end things, as with the nothing of step 226;\n")
rep("    - what they all make together, by odd and even.","    - what they all make together, by odd and even. This does the work. One thing turned by w changes the whole by w, and two change it by nothing. So w may turn an even number of its others at one beat. (The framework session's review, for this and the last.)")
rep("    - At most one of each of the six at a place. A crowd everywhere,","    - At most one of each of the six at a place. From that it comes that the act waits till the third meaning is not there. A crowd everywhere,")
rep("the top of the front is at 88 links after 120 beats, along a link and between two links.","the top of the front is at 88 links after 120 beats, along a link and between two links. (The speed gives 85. The top of a ring on a plane runs a little ahead, step 226.)")
rep("What has to be brought is that things go on, by a sign.","What has to be brought is that things go on, by a sign. And it is round for sound only.")
# 234
rep("So small waves do not touch them. [all 4,096 states, computed,","So small waves do not touch them.\n    - *In twos each line keeps its own sum again,* as in step 230, and for the same reason: no sign is read. On nets of rings 4 and 6 long 193 and 433 sums are kept, 12 L² + 1, and some streams never die.\n    - *In balance that fault is gone.* 11 sums are kept, for both lengths, and in the directions looked at every stream dies. So reading signs buys that a crowd forgets its lines, and that is more than decision 4 lets the law read. [all 4,096 states, computed,")
rep("The price is that of step 230, one more demand on who turns, and a start of three.","The price is that of step 230, one more demand on who turns, and a start of three. If no sign is read it is round for sound only.")
rep("the speed law in this form, the two forms of the act.","the speed law in this form, the two forms of the act, and that what reads no sign must keep each line's sum. That the lines keep their sums in step 230 is the Maldacena session's.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
def rt(a,b):
    global t; t=r(t,a,b)
rt("the wave is not lost alike all round, and the act is not the only one there can be\t","the wave is not lost alike all round, and the act is not the only one there can be; an act that reads no sign and can be undone never changes whether a thing is there without its opposite, so on the lines of the net sums are kept for ever and some streams never die\t")
rt("twelve_not_fourth, in_twos, no_push)","twelve_not_fourth, in_twos, no_push, lone_stays_lone, each_meaning_by_itself)")
rt("out of balance or with no act there is none\tchecks/OwnTurn.lean","out of balance or with no act there is none; each line of the net keeps its own sum, so the sound is round and the flow is not\tchecks/OwnTurn.lean")
open('STATUS.tsv','w',encoding='utf8').write(t)
