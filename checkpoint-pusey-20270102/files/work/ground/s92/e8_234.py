S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
q=open(S+'stag.py',encoding='utf8').read(); q2=open(S+'stag2.py',encoding='utf8').read()
A=q[q.index("row=lambda n"):q.index("t0=time.time()\nfor nm")]; T=q2[q2.index("# rare acts of two"):]
T=T.replace("round(abs(z.real)/k,4),round(-z.imag/k**2,4),np.round(fl[:2],3).tolist()","float(round(abs(z.real)/k,4)),float(round(-z.imag/k**2,3)),(np.round(fl[:2],2)+0.).tolist()"); T=T[:T.index("print('head on .02")].replace("print(nm,'rates of the five push sorts',np.round(np.linalg.eigvalsh(X.T@sum(x*m for x,m in zip(r,M))@X),3))","print('  acts of two %s: rates of the five sorts of push'%nm,(np.round(np.linalg.eigvalsh(X.T@sum(x*m for x,m in zip(r,M))@X),2)+0.).tolist())")
p=open('checks/ThreeWaysScan.py',encoding='utf8').read().rstrip('\n')
p=r(p,"(after the Maldacena session's review of step 230)\"\"\"","(after the Maldacena session's review of step 230) 7. Sums that change sign from place to place and beat to beat, for each start of step 218's list. 8. Acts of two by chance, signs read: how a wave gets lower can be made alike all round (7 and 8 after the Maldacena session, own programs)\"\"\"")
p+='''
print('7. sums that change sign: a sign for each way by a class of places; classes that give one. All sums over single things, where only the number and the directions are kept at a place, on a ring net 2 long')
'''+A+'''for nm,(n,e) in [('pair',row(2)),('row of 3',row(3)),('row of 4',row(4)),('row of 5',row(5)),('fork of 4',fork(4)),('fork of 5',fork(5)),('arms 1 2 2',arms(1,2,2)),('arms 1 2 3',arms(1,2,3)),('arms 1 2 4',arms(1,2,4))]:
    G,V=start(n,e); a,b,c=stag(G,V); print('  %s, %d ways: %d of %d classes, %d such sums; number, directions and these %d; all sums %d'%(nm,len(V),a,c,b,1+n+b,sums(np.column_stack([np.ones(len(V)),V]).astype(float),V,2)))
print('8. three directions, rare acts of two by chance; two ways to two others with the same sum, head on only as a turn does it')
'''+T+'''for nm,r in (('head on 0.02, at 120 degrees 0.0336',(.02,.0336,0)),('the three kinds 0.01 each',(.01,.01,.01)),('head on 0.01 only',(.01,0,0))): print('  %s: speed, damping, two slowest streams, in four directions'%nm,damp(r,D))
'''
open('checks/ThreeWaysScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("They are not in the fourth (`twelve_not_fourth`). So how a wave gets lower can not be alike all round with these ways, whatever the act is. What step 226 says of three directions is about that, and not about the speed.","They are not in the fourth (`twelve_not_fourth`). What that spoils, and no act mends, is how a flow is carried along by a flow. How a small wave gets lower hangs on the act too (below). (The Maldacena session. Before its review this step said that no act could make that alike all round.)")
rep("the damping is 0.42 to 0.58, not alike all round. For longer waves","the damping is 0.42 to 0.58, not alike all round. With this act that can not be mended: it wears down the two sorts of push there are, 12 to 8, however often it is done. For longer waves")
rep("in four directions looked at every stream dies. That is more than decision 4 lets the law read.","in four directions looked at every stream dies. Even how a wave gets lower can be made alike all round then: let two at a time act by chance, head on, or at 120 degrees with the same sum, the second kind 1.68 times as often. The damping is 0.305 in four directions looked at, and that of streams 0.46. (Found by the Maldacena session; same scan.) That number is one more thing supplied. And all this reads signs, which is more than decision 4 lets the law do.")
rep("  - *What is lost from step 230: that nothing else could happen.*","""  - *Sums that change sign, and one start that has none.* (The Maldacena session.) If only the number and the directions are kept at a place, a crowd still keeps some sums that change sign from place to place and from beat to beat. There is one for a class of places by odd and even, if the ways that keep the sign leave a direction free. For rows that is every class: 3 for a pair, 7 for a row of three, 15 and 31 for four and five. (So the 11 above are 1 + 3 + 7.) For the fork of four, with 24 ways, 12 of 15, for arms 1, 2, 2 and 1, 2, 3 it is 27 of 63 and 28 of 127. For arms of 1, 2 and 4, the start E₈ with its 240 ways, which is also the cube of step 192, it is 0 of 255. So of the starts looked at it is the only one whose crowd would keep the number and the directions and nothing else. [own program, same scan; for E₈ all sums were counted on a ring net 2 long only, and no crowd was run]
  - *What is lost from step 230: that nothing else could happen.*""")
rep("the wave is not lost alike","the wave is not lost alike") if False else None
rep("and that what reads no sign must keep each line's sum. The idea","and that what reads no sign must keep each line's sum. The sums that change sign, and the act with the damping alike all round, are the Maldacena session's. The idea")
rep("if the wave is to get lower alike all round too. For the speed three linked items are enough (step 234).","if the wave is to get lower alike all round by itself. For the speed three linked items are enough, and with signs and a tuned act for the rest too (step 234).")
rep("What the fourth power makes round is how fast a wave gets lower. Here","What the fourth power makes round is how fast a wave gets lower. (It does so for any act. Without it a tuned act may do it, step 234, but not on the square net.) Here")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"so the lines of the net keep sums for ever and some streams never die\tchecks/AllOfIt.lean","so the lines of the net keep sums for ever and some streams never die; where only the number and the directions are kept at a place, sums that change sign from place to place remain for every start of step 218's list looked at but the one with arms 1, 2 and 4\tchecks/AllOfIt.lean")
open('STATUS.tsv','w',encoding='utf8').write(t)
