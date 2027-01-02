def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
s=open('checks/OneFrame.lean',encoding='utf8').read()
s=r(s,"import Mathlib.Tactic.Module\n","import Mathlib.Tactic.Module\nimport Mathlib.Data.ZMod.Basic\n")
s=r(s,"namespace OneFrame\n","""namespace OneFrame
/-! ## The short reason (the Ellis session's `turns_keep`, `cannot_part`, `not_all_three`, done again here)
V: meanings by odd and even, B: the one comparison, the same both ways, nothing other to itself. -/
section Part
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →+ V →+ ZMod 2)
def turn (w v : V) : V := v + B v w • w
theorem B_smul (a : ZMod 2) (v w : V) : B (a • v) w = a * B v w := by
  fin_cases a
  · show B ((0 : ZMod 2) • v) w = 0 * _; simp
  · show B ((1 : ZMod 2) • v) w = 1 * _; simp
variable {B} (sym : ∀ v w, B v w = B w v) (self : ∀ v, B v v = 0)
include sym self in
theorem turn_keeps (w u v : V) : B (turn B w u) (turn B w v) = B u v := by
  have h : B (turn B w u) w = B u w := by unfold turn; rw [map_add, AddMonoidHom.add_apply, B_smul, self, mul_zero, add_zero]
  have k : B (turn B w u) v = B u v + B u w * B v w := by unfold turn; rw [map_add, AddMonoidHom.add_apply, B_smul, sym w v]
  have l : B (turn B w u) (B v w • w) = B v w * B u w := by rw [sym, B_smul, sym w, h]
  conv_lhs => rw [show turn B w v = v + B v w • w from rfl, map_add, k, l, mul_comm (B v w), add_assoc]
  rw [CharTwo.add_self_eq_zero, add_zero]
/-- any number of turns by any items, one after the other -/
def along (B : V →+ V →+ ZMod 2) : List V → V → V
  | [], v => v
  | w :: l, v => along B l (turn B w v)
include sym self in
theorem turns_keep : ∀ (l : List V) (u v : V), B (along B l u) (along B l v) = B u v
  | [], _, _ => rfl
  | w :: l, u, v => (turns_keep l _ _).trans (turn_keeps sym self w u v)
/-- **Two things that are other can not part.** `at'` says at which place a meaning is. If things at different places are silent to each other, then two that are other are at one place after any turns. -/
theorem cannot_part (sym : ∀ v w, B v w = B w v) (self : ∀ v, B v v = 0) {P : Type*} (at' : V → P) (silent : ∀ u v, at' u ≠ at' v → B u v = 0) (l : List V) (x y : V) (o : B x y = 1) : at' (along B l x) = at' (along B l y) := by
  by_contra h
  have := silent _ _ h
  rw [turns_keep sym self, o] at this
  exact one_ne_zero this
/-- a link that is other to x and to y is silent to what they make -/
theorem not_all_three (x y w : V) (a : B x w = 1) (b : B y w = 1) : B (x + y) w = 0 := by
  rw [map_add, AddMonoidHom.add_apply, a, b]; rfl
end Part
""")
s=r(s,"# One comparison can not say both what a thing is and where it is.","# One comparison can not say both what a thing is and where it is.")
s=s.rstrip('\n')+"\n#print axioms OneFrame.turns_keep\n#print axioms OneFrame.cannot_part\n#print axioms OneFrame.not_all_three\n"
open('checks/OneFrame.lean','w',encoding='utf8').write(s)
p=open('checks/OneFrameScan.py',encoding='utf8').read().rstrip('\n')
p=r(p,"its rank %d'%(n,","its rank %d; but of the %d pairs of seats at two different places %d are other to each other'%(n,"); p=r(p,"for p in f.P)),best))","for p in f.P)),best,96*90//2,sum(B(St[i],St[j]) for i in range(96) for j in range(i) if i//6!=j//6)))")
open('checks/OneFrameScan.py','w',encoding='utf8').write(p)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
i=c.index("- **242. "); j=c.index("  - *Admissible.* One frame for all meanings",i)
c=c[:i]+'''- **242. One comparison can not say both what a thing is and where it is. A turn keeps what is other to what. So x and y, other at one place, are still other when they have gone two ways, and they would act on each other at any distance. And even if one lets them, at most 48 places can be told apart in one frame that is alike at every place, also on a net without end. So the crowd of step 238 is not in the bare register. It needs "at the same place" beside "other".** Billy, Dec 31: "Push and keep going". In step 238 only the register's turn is used, but in two roles. Links turn where a thing is. Things turn what it is. Is that one frame or two? (The question was put to the Ellis and framework sessions with step 238.) If one is enough, the round wave of crowding is a part of what the bare register makes anyway.
'''+c[j:]
rep("  - *Forced: places repeat.*","""  - *Forced: two that are other can not part* (`turns_keep`, `cannot_part`). (The Ellis session's, in its review, and the short reason. It is proved again here.) Turns by any items, in any order, keep what is other to what. If the comparison is to say who acts on whom, things at different places must be silent to each other. But x and y are other at one place. So after any turns they are still at one place. So x can not go one way and y another. No net and no names come into that. [Lean, Mathlib: `checks/OneFrame.lean`]
    - *Nor do the links of step 238 fit.* There one link joins the two seats of a place, for each of the three rows. In one frame a link that is other to x and to y is silent to what they make (`not_all_three`). So one link can not do it for all three.
  - *And if they may act at a distance, places repeat.* What follows asks less: only that the places can be told apart by what things mean, whatever is other to what.
  - *Forced: places repeat.*""")
i=c.index("    - *A small net.* There it can be done."); j=c.index("    - *Two kinds only,*",i)
c=c[:i]+"""    - *A small net.* There all seats can be told apart: of all nets of up to 48 places that close in rings, named alike, on those of 1, 4 and 16 places. The largest is a ring net of 4 by 4, with 96 seats in one frame of 10 independent items, and a comparison that the going on keeps. [same scan] But that is no crowd, for things at different places are other there too, by `cannot_part`. (This step first said that it could be done there.)
    - *A link passes over what is elsewhere.* Then something beside the comparison says where a thing is. That is the second thing asked for.
"""+c[j:]
rep("whatever start one takes: with all seats told apart 16 places are the most that was found.","whatever start one takes: not on two places, if things at different places are to be silent.")
rep("[Mine: the question in this form, the argument. Why twelve,","[Mine: the question in this form, and that places repeat. That two that are other can not part is the Ellis session's. Why twelve,")
rep("on nets of 8 by 8, 12 by 12 and 24 by 24 alike.","on nets of 8 by 8, 12 by 12 and 24 by 24 alike. (By x alone and by all kinds together the counts differ: the Ellis session found one naming in stripes on 8 by 8 that tells 32 places apart by x, y and the seats together, and none that passes 48.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-242\tTurns by any items keep what is other to what; so if things at different places are silent to each other, two that are other at one place are at one place after any turns, and x and y can not go two ways; and in one frame of meanings, by odd and even and alike at every place of a net, that holds both what a thing is and where it is, with a going on that adds up and x + y as the third thing at each place, an x-thing four places on along x means the same as one four places on along y, and twelve places on everything repeats, also on a net without end, so at most 48 places can be told apart; so the crowd of step 238 needs \"at the same place\" beside \"other\"\tchecks/OneFrame.lean (turn_keeps, turns_keep, cannot_part, not_all_three, four_and_four, twelve_on); checks/OneFrameScan.py\tLean, Mathlib, any frame and any net; all meanings that are left, on ring nets of up to 36 by 36 places; 524 patterns of names and 670 by chance\tfor the 48 places: in the proof the places are alike and the third thing sits in the same seat everywhere; other patterns and the odd seat are computed, not proved"
i=[i for i,l in enumerate(t) if l.startswith('step-242\t')]; assert len(i)==1 and row.count('\t')==4; t[i[0]]=row; open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
