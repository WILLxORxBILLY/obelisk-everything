S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
s=open('checks/AllOfIt.lean',encoding='utf8').read()
s=r(s,"include calm in\n/-- the things there make together what the odd ones do","/-- **What the whole becomes if all fire,** whatever the odd ones are to each other (the Ellis session's reading, all added up at one beat): it changes by the sum of the odd ones that are other to the whole. -/\ntheorem whole_changes {I : Type*} (s : Finset I) (x : I → V) : ∑ i ∈ s, phi B O (x i) = ∑ i ∈ s, x i + ∑ w ∈ O, B (∑ i ∈ s, x i) w • w := (phi_sum s x).symm\ninclude calm in\n/-- the things there make together what the odd ones do")
s=s.rstrip('\n')+"\n#print axioms AllOfIt.whole_changes\n"; open('checks/AllOfIt.lean','w',encoding='utf8').write(s)
q=open(S+'derive.py',encoding='utf8').read(); f=q[q.index("def added("):q.index("added('pair'")]; f=r(f,"    print(nm,3**m,'states | differs from the act in',bad,'|',dict(c))","    print('  %s: %d states; differs from the act in %d;'%(nm,3**m,bad),'; '.join('%s, %s: %d'%(b,a,k) for (a,b),k in sorted(c.items())))"); f=f.replace("; break","; break")
p=open('checks/ThreeWaysScan.py',encoding='utf8').read().rstrip('\n'); p=r(p,"import numpy as np, itertools\n","import numpy as np, itertools, collections\n"); p=r(p,"(7 and 8 after the Maldacena session, own programs)\"\"\"","(7 and 8 after the Maldacena session, own programs) 9. Is the stop an own demand? (after the Ellis session)\"\"\"")
p+="\nprint('9. all of it, added up at one beat, done where the number and the whole stay: by meanings, against the act above')\n"+f+"added('pair',2,[(0,1)]); added('row of three',3,[(0,1),(1,2)]); added('row of four',4,[(0,1),(1,2),(2,3)])\n"
open('checks/ThreeWaysScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
# 230
rep("What is supplied is a stop: where two meanings are there an odd number of times, nothing happens, though they are other. Without the stop the whole would not stay: x once and y once would both become x + y. For any start: step 234, `checks/AllOfIt.lean`.","It stops where two or three meanings are there an odd number of times. That is no new demand: there, if all fire and are added up, the two demands above would not be met. x once and y once would both become x + y, and the whole would not stay. All three once would each become nothing, and the number would not stay. So the act is \"all of it, where the number and the whole stay\". For any start: step 234, `checks/AllOfIt.lean`.")
rep("    - The stop: that nothing happens where two meanings are there an odd number of times. To know that, a pair must look at what else is there.\n","    - That the two demands go before \"all of it\". Where two things are other and all firing would lose the whole, nothing happens, and that is less than all of it. (The Ellis session's point. Which of the two Billy means is Billy's to say.) To know it, a pair must look at what else is there.\n")
# 234
rep("- **234. All of it, for any start: let everything at a place be turned at one beat by all that are other to it there, and let nothing happen where it would matter who goes first. That act keeps the whole,","- **234. All of it, for any start: let everything at a place be turned at one beat by all that are other to it there, wherever the number and the whole stay. That act")
rep("wherever the number and the whole stay. That act is its own way back and reads no sign.","wherever the number and the whole stay. That act is its own way back and reads no sign.")
i=c.index("  - *If two of the odd ones are other to each other,* then the order"); j=c.index("  - *In whole numbers the direction is kept too.*",i)
c=c[:i]+"""  - *If two of the odd ones are other to each other,* then the order of their turns does matter (`order_matters`, step 24), and nobody gives one. Three things could be done (the Ellis session). One after the other: that needs an order. All added up at one beat: that needs none, but the whole changes, by the odd ones that are other to it (`whole_changes`), or a thing becomes nothing. Or nothing happens.
    - *The stop is no demand of its own.* Ask what step 230 asks: the number and the whole stay. Let all fire, added up at one beat, wherever that is met. By meanings that is just the act above, on all 27 states of one pair and all 729 of a row of three. For a row of four it is another in 12 of 59,049 states. [same scan as below, part 9]
    - *What is still a choice:* that these two demands go before "all of it". Where all firing would lose the whole, nothing happens though things there are other. Which of the two Billy means is Billy's to say.
    For one pair the act is that of step 230. [the named theorems: Lean, Mathlib, any space of meanings, `checks/AllOfIt.lean`; the pair: all 64 states, `checks/ThreeWaysScan.py`]
"""+c[j:]
rep("So here the act comes from \"all of it\" and the stop, and not from those two demands alone.","So here the act comes from \"all of it\" with those two demands, and not from the two alone.")
rep("    - *The stop.* Let all fire also where two odd ones are other. Then the whole is not kept at those places (step 230). In a crowd","    - *The two demands before \"all of it\".* Let all fire also where two odd ones are other. Then the whole is not kept at those places. In a crowd")
rep("  - *Result.* \"All of it\", with one stop where an order would be needed, is act enough for any start.","  - *Result.* \"All of it\", wherever the number and the whole stay, is act enough for any start.")
rep("[Mine: the question, the act for any start, that the stop is where the order matters, the speed law","[Mine: the question, the act for any start, that it comes from \"all of it\" and the two demands on one pair and on a row of three, the speed law")
rep("The idea of \"all of it\" at a place is the Ellis session's;","The idea of \"all of it\" at a place, that it makes each state have one end, and that the price of the stop is the whole and not the order, are the Ellis session's;")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"if two of them are other the order would matter; with a row of three items, twelve ways, that act and that stop carry","if two of them are other, all firing would change the whole or make a thing nothing; so all of it wherever the number and the whole stay is that act, on one pair and on a row of three; with a row of three items, twelve ways, it carries")
t=r(t,"compare_stays, whole_stays, order_free, order_matters);","compare_stays, whole_stays, whole_changes, order_free, order_matters);"); t=r(t,"\tthe stop, the start of three,","\tthat the two demands go before all of it, the start of three,")
open('STATUS.tsv','w',encoding='utf8').write(t)
