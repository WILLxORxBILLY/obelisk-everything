def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:100]); return s.replace(a,b)
s=open('checks/SixWays.lean',encoding='utf8').read()
s=r(s,"/-- s is the height of the even triangle","""/-- the other sign, the skew one of step 26a: om ((a, b), (c, d)) = a d - b c, and the turn by w sends v to v + om (v, w) w. By y again and again x goes on without end. So that sign does not give six things. -/
def om (v w : ℤ × ℤ) : ℤ := v.1 * w.2 - v.2 * w.1
def skewTurn (w v : ℤ × ℤ) : ℤ × ℤ := (v.1 + om v w * w.1, v.2 + om v w * w.2)
theorem skew_goes_on (n : ℕ) : (skewTurn (0, 1))^[n] (1, 0) = (1, (n : ℤ)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih]; simp [skewTurn, om]
/-- by odd and even the two signs are one: symmetric form 2 a c - a d - b c + 2 b d, skew form a d - b c -/
theorem one_by_twos (v w : ℤ × ℤ) : (2 * v.1 * w.1 - v.1 * w.2 - v.2 * w.1 + 2 * v.2 * w.2) % 2 = om v w % 2 := by unfold om; omega
/-- **The places.** What is reached from one place by going on along x and y, forth and back, is every whole sum of the two. -/
inductive Reached : ℤ × ℤ → Prop
  | start : Reached (0, 0)
  | x {p} : Reached p → Reached (p.1 + 1, p.2)
  | y {p} : Reached p → Reached (p.1, p.2 + 1)
  | backx {p} : Reached p → Reached (p.1 - 1, p.2)
  | backy {p} : Reached p → Reached (p.1, p.2 - 1)
theorem all_places (a b : ℤ) : Reached (a, b) := by
  have h : ∀ a : ℤ, Reached (a, 0) := fun a => by
    induction a using Int.induction_on with
    | hz => exact .start
    | hp i ih => exact .x ih
    | hn i ih => exact .backx ih
  induction b using Int.induction_on with
  | hz => exact h a
  | hp i ih => exact .y ih
  | hn i ih => exact .backy ih
/-- s is the height of the even triangle""")
s=s.rstrip('\n')+"\n#print axioms SixWays.skew_goes_on\n#print axioms SixWays.one_by_twos\n#print axioms SixWays.all_places\n"
s=r(s,"4. `made_by_turns`: the whole-number turn of step 218 makes just these six from x, one after the other, and comes back.","4. `made_by_turns`: the whole-number turn of step 218 makes just these six from x, one after the other, and comes back. With the skew sign of step 26a x goes on without end (`skew_goes_on`); by odd and even the two are one (`one_by_twos`). `all_places`.")
open('checks/SixWays.lean','w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("By odd and even these are the three of step 1.\n","By odd and even these are the three of step 1. (Known: they are the roots of A₂, and the turns are its reflections. The framework session.)\n")
rep("The places are the whole sums of x and y. So neither the directions nor the net is supplied. They come from the pair.","The places are what is reached from one place by going on: every whole sum of x and y (`all_places`). So the directions come from the pair, and with them the shape of the net. *Supplied* is that there are places at all, and that each thing is at one.")
rep("  - *The signs hang on which items one starts from.*","""  - *Which sign it is.* It is the one of step 218, with 2 for a thing with itself and −1 for x with y: the same both ways. The sign of step 26a, by which of two came first, is another. It turns over when the two change places, and it is what the signed total of step 222 needs. With it x goes on without end, to x + n y for every n (`skew_goes_on`), so it does not give six things. By odd and even the two are one, the bare comparison (`one_by_twos`). (The framework session's review.)
  - *The signs hang on which items one starts from.*""")
rep("On the square net of step 222 the heights were 0.15 and 0.24.","On the square net of step 222 the heights were 0.15 and 0.24. So the two heights differ by 0.01 here and by 0.09 there.")
rep("That a thing goes on by its own meaning at each beat, and that there is a common beat.","That there are places and each thing is at one. That a thing goes on by its own meaning at each beat, and that there is a common beat.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"six_second, six_fourth, four_fourth);","six_second, six_fourth, four_fourth, skew_goes_on, one_by_twos, all_places);"); t=r(t,"\tsigns, going on, that makers go,","\tsigns (the symmetric whole-number form of step 218, not the skew one of 26a), places, going on, that makers go,")
open('STATUS.tsv','w',encoding='utf8').write(t)
