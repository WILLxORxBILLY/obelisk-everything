S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s226/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
s=open('checks/SixWays.lean',encoding='utf8').read()
s=r(s,"/-- by odd and even the two signs are one:","""def six : List (ℤ × ℤ) := [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
/-- (after the Ellis session's `only_swap`) among the six, two that are other can do nothing that keeps how many there are and their sum, but change places. So the act needs a seventh thing, the nothing. -/
theorem only_swap : ∀ a ∈ six, ∀ b ∈ six, om a b % 2 = 1 → ∀ c ∈ six, ∀ d ∈ six, a + b = c + d → (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by decide
/-- (after the Ellis session's `never_nothing`) two that are other never make nothing, by odd and even; and nothing is silent to all, so the way back, a + b and a nothing to a and b, is an act of two that are silent. -/
theorem never_nothing (v w : ℤ × ℤ) (h : om v w % 2 = 1) : ¬ ((v.1 + w.1) % 2 = 0 ∧ (v.2 + w.2) % 2 = 0) := by
  rintro ⟨p, q⟩
  obtain ⟨m, hm⟩ : ∃ m, w.1 = 2 * m - v.1 := ⟨(v.1 + w.1) / 2, by omega⟩
  obtain ⟨n, hn⟩ : ∃ n, w.2 = 2 * n - v.2 := ⟨(v.2 + w.2) / 2, by omega⟩
  have e : om v w = 2 * (v.1 * n - v.2 * m) := by unfold om; rw [hm, hn]; ring
  rw [e] at h
  omega
theorem nothing_is_silent (v : ℤ × ℤ) : om v (0, 0) = 0 := by simp [om]
/-- by odd and even the two signs are one:""")
s=s.rstrip('\n')+"\n#print axioms SixWays.only_swap\n#print axioms SixWays.never_nothing\n#print axioms SixWays.nothing_is_silent\n"
s=r(s,"(`one_by_twos`). `all_places`.","(`one_by_twos`). `all_places`. The act is not the register's: `only_swap`, `never_nothing`, `nothing_is_silent`.")
open('checks/SixWays.lean','w',encoding='utf8').write(s)
q=open(S+'small.py',encoding='utf8').read(); q=q[q.index("def waves"):q.index("print('six:'")]
q=r(q,"            x=min(go,key=lambda x:abs(x.imag)) if go else None; g=[z for z in go if abs(abs(z.real)/k-.68)<.1]; z=min(g,key=lambda z:abs(z.imag)); out.append('%d deg: %.4f, %.3f'%(a,abs(z.real)/k,-z.imag/k**2))","            g=[z for z in go if abs(abs(z.real)/k-.68)<.1]; z=min(g,key=lambda z:abs(z.imag)); out.append('%d: %.4f, %.3f'%(a,abs(z.real)/k,abs(z.imag)/k**2))")
p=open('checks/SixWaysScan.py',encoding='utf8').read().rstrip('\n')
p=r(p,"def show(kind,times=(60,120),L=300,rounds=5):\n    X,Y,acc=gas(kind,times,L,rounds);","def show(kind,times=(60,120),L=300,rounds=5,R=8):\n    X,Y,acc=gas(kind,times,L,rounds,R);")
p+='''
print('4. all three once more, but all seats taken within 4 links of the middle only; mean of 640 runs')
show('all three',rounds=10,R=4)
print('5. small waves on an even crowd, in the mean (each seat by itself): speed in links for each beat, and damping, for a wave at 0, 15, 30, 45 degrees to a link (the Maldacena session\\'s numbers, own program)')
'''+q+'''print('  six ways and a nothing, seats 1/4 taken:',waves(six,fuse,.25)); print('  four ways of step 222, seats 1/4 taken:',waves(four,turn,.25))
'''
open('checks/SixWaysScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("Then a crowd carries a round wave in a plane. Take away the signs, the act or the going on, and it is gone.**","Then a crowd carries a round wave in a plane. Take away the signs, the act or the going on, and it is gone. The six directions are the pair's own. The act is not the register's.**")
rep("Such two are always other to each other, by odd and even. So here the act is between others, as in the register. (In the square gas of step 222 the two that act are opposite, and these are silent.)","""Such two are always other to each other, by odd and even. (In the square gas of step 222 the two that act are opposite, and these are silent.)
    - *But it is not an act of the register.* (The Ellis and Maldacena sessions' reviews; this corrects the step's first form, which said \"as in the register\".) Two that are other never make a nothing (`never_nothing`), and no turn puts one there. Without it the two can do nothing that keeps their number and their sum, but change places (`only_swap`). And the way back, a + b and a nothing to a and b, is an act of two that are silent, for a nothing is silent to all (`nothing_is_silent`). In the register silent things do nothing. Without the way back the things that go become things that stay, and the crowd sticks. This is the dearest thing supplied here.""")
i=c.index("  - *How fast.* √(3/7) of a link"); j=c.index("  - *Which other starts are round to the fourth power?*",i)
c=c[:i]+"""  - *How fast.* √(3/7) = 0.655 of a link at each beat for long waves: half the sum of the squares of the six steps, over the seven seats. [on paper] Small waves on an even crowd go at 0.656 in every direction. [computed in the mean, same scan; the Maldacena session's numbers] That gives 79 links after 120 beats. The front was seen at 88, for it starts from a heap 8 links wide and keeps a small lead. With a heap of 4 links it is at 86 and 88.
  - *Why it is rounder than the square.* The speed asks for the second power of the directions, and that is alike all round on both nets (`six_second`; step 210). What the fourth power makes round is how fast a wave gets lower. Here that is 0.378 in every direction. On the square net it is 0.208 along a row and nothing along the slant. [same scan; the Maldacena session's numbers] The six directions are alike all round in the fourth power (`six_fourth`), and the four of the square are not (`four_fourth`). So \"round\" is said here of the height and of the place. What was left of a difference in height, 0.19 against 0.18, is the strong heap: with a heap of 4 links it is gone, 0.06 and 0.06. [all named theorems: Lean, Mathlib, `checks/SixWays.lean`]
"""+c[j:]
rep("Among all these there is none with three directions.","Among all these there is none with three directions. Three linked items in a row give twelve ways, and these are round for the speed only. For three directions one takes the fork of four, with 24 ways in four directions, and looks at it in three: it stays round (`seen_in_three`, the Ellis session, which has the twelve and the 24 in Lean too; not run here). The fourth direction must then be left out by hand. So for this kind of gas three directions are dearer than two or four.")
rep("  - *What is supplied, in full.* Whole numbers in place of odd and even, and with more than one pair the items they are counted from.","  - *What is supplied, in full.* First the act: the nothing, and the way back out of silence (above). Whole numbers in place of odd and even, so that x and −x are two kinds, and with more than one pair the items they are counted from. One frame for all: x at one place is the same step as x at every other.")
rep("    - *Others may stand by when two act.* Not tried.","    - *Others may stand by when two act.* Not tried.\n    - *Only sums at a place.* Three more sums are kept over the whole net, which change sign from line to line and from beat to beat. This is a known fault of such gases (G. Zanetti, 1989), and small waves are not touched by it. [the Maldacena session; not run here]")
rep("By odd and even the two are one, the bare comparison (`one_by_twos`). (The framework session's review.)","By odd and even the two are one, the bare comparison (`one_by_twos`). (The framework session's review.) They are two halves of one table: write 1 for a thing with itself and −1 where the first of two others was made first, else 0. The table and the table turned over add up to the one sign, and their difference is the other. So the sign used here does not see the order at all. (The Maldacena session.)")
rep("its six directions are one pair with signs, and its act is what two others make.","its six directions are one pair with signs, and what two others make is one half of its act.")
rep("stands one thing about meanings, the sign, and a way for things to go on. Then one pair is enough.","stand the sign, places and a way for things to go on, and an act that the register does not have, with a nothing that counts and a way back out of silence. For the directions one pair is enough.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"skew_goes_on, one_by_twos, all_places);","skew_goes_on, one_by_twos, all_places, only_swap, never_nothing, nothing_is_silent);"); t=r(t,"that makers go, a counted nothing,","that makers go, a counted nothing (never made by the register) and the way back out of silence, one frame for all,")
open('STATUS.tsv','w',encoding='utf8').write(t)
