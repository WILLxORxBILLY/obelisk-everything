import Limits

/-!
Given right carrying, a single comparison decides left carrying on
the generated part. More generally any collision between the two
possible first leaves forces the same result.
-/
namespace RightTable
open TwoIsForced TwoIsForced.Reading Tag BareReturn
set_option autoImplicit false

variable {R : Reading}

/-- The inner and outer product orientations match. Their sign terms
cancel, so exchanging the outside arguments preserves the output sign. -/
private theorem nest (h : Closed R) (a b : Tag) (j : M) (r : Bool)
    (same : color a = color b) (ne : j ≠ color a) :
    R.op (point R a) (R.op (point R (pack j r false)) (point R b)) =
      point R (pack j (phase a ^^ phase b ^^ r) (head a)) := by
  have x := h (pack j r false) b (by rw [(unpack _ _ _).1,← same]; exact ne)
  unfold Cell mul at x
  rw [(unpack _ _ _).1,(unpack _ _ _).2.1,← same] at x
  rw [x]
  have y := h a (pack (third j (color a)) (r ^^ phase b ^^ sign j (color a))
    (head (pack j r false))) (by rw [(unpack _ _ _).1]; exact (third_ne ne).2.2.1)
  unfold Cell mul at y
  have turn : sign (color a) (third j (color a)) = sign j (color a) := by
    revert ne
    cases j <;> cases color a <;> decide
  rw [(unpack _ _ _).1,(unpack _ _ _).2.1,(third_ne ne).2.2.2.2.1,turn] at y
  have core : ∀ x y z s : Bool, (x ^^ (z ^^ y ^^ s) ^^ s) = (x ^^ y ^^ z) := by decide
  rw [core] at y
  exact y

/-- Push an arbitrary collision to both signs of any other meaning. -/
private theorem push (h : Closed R) (a b : Tag) (eq : point R a = point R b)
    (diff : head a ≠ head b) (j : M) (ne : j ≠ color a) (r : Bool) :
    point R (pack j r false) = point R (pack j r true) := by
  have same := (type_of R a).symm.trans ((congrArg R.m eq).trans (type_of R b))
  let t := phase a ^^ phase b ^^ r
  have p := nest h a b j t same ne
  have q := nest h b a j t same.symm (by rw [← same]; exact ne)
  have bits : ∀ x y z : Bool, (x ^^ y ^^ (x ^^ y ^^ z)) = z ∧
      (y ^^ x ^^ (x ^^ y ^^ z)) = z := by decide
  have e : (phase a ^^ phase b ^^ t) = r := (bits _ _ _).1
  have d : (phase b ^^ phase a ^^ t) = r := (bits (phase a) (phase b) r).2
  rw [e,eq] at p
  rw [d,eq] at q
  have pair := p.symm.trans q
  revert pair diff
  cases head a <;> cases head b
  · exact fun n _ => (n rfl).elim
  · exact fun _ e => e
  · exact fun _ e => e.symm
  · exact fun n _ => (n rfl).elim

/-- The distinction of the first leaf disappears at every made tag. -/
theorem forget_head (h : R.Carries) (a b : Tag) (eq : point R a = point R b)
    (diff : head a ≠ head b) (j : M) (r : Bool) :
    point R (pack j r false) = point R (pack j r true) := by
  have c := complete h
  by_cases ne : j = color a
  · have other : nx j ≠ j := by cases j <;> decide
    have p := push c a b eq diff (nx j) (by rw [← ne]; exact other) false
    apply push c _ _ p
    · rw [(unpack _ _ _).2.2,(unpack _ _ _).2.2]
      decide
    · rw [(unpack _ _ _).1]
      exact Ne.symm other
  exact push c a b eq diff j ne r

theorem collapse (h : R.Carries) (a b : Tag) (eq : point R a = point R b)
    (diff : head a ≠ head b) : Factors R (Same signAndMade) := by
  intro s t hs ht p
  unfold Same at p
  rw [normal_form (complete h) s hs,normal_form (complete h) t ht,
    ← decode_tag s,← decode_tag t,p]
  unfold decode
  split
  · have e := forget_head h a b eq diff (signAndMade.say t).1 (signAndMade.say t).2.1
    cases (firstOfAll.say s).2 <;> cases (firstOfAll.say t).2 <;> first | rfl | exact e | exact e.symm
  rfl

theorem upgrade (g : Generated R) (h : R.Carries) :
    R.say (rep t2) = R.say (rep t11) ↔ R.CarriesFirst := by
  exact ⟨fun eq => ((eight_iff g).mpr (collapse h t2 t11 eq (by decide))).2,
    fun k => (eight_iff g).mp ⟨h,k⟩ _ _ (legal t2) (legal t11) rfl⟩

/-- The first leaf is the bit of the framework's firstOfAll reading. -/
def firstBit (w : Th) : Bool := (firstOfAll.say w).2

def Mixed (R : Reading) := ∃ s t : Th,
  Made s ∧ Made t ∧ R.say s = R.say t ∧ firstBit s ≠ firstBit t

theorem mixed_iff (g : Generated R) (h : R.Carries) : Mixed R ↔ R.CarriesFirst := by
  constructor
  · rintro ⟨s,t,hs,ht,eq,diff⟩
    rw [normal_form (complete h) s hs,normal_form (complete h) t ht] at eq
    unfold firstBit at diff
    rw [(fields s).2,(fields t).2] at diff
    exact ((eight_iff g).mpr (collapse h (tag s) (tag t) eq diff)).2
  · intro k
    exact ⟨rep t2,rep t11,legal t2,legal t11,(upgrade g h).mpr k,by decide⟩

/-- Failure on the left is exactly recoverability of the first leaf
from one current reading. No history is an argument of the decoder. -/
theorem recover_first (g : Generated R) (h : R.Carries) :
    ¬ R.CarriesFirst ↔ ∃ d : R.S → Bool, ∀ w, Made w → d (R.say w) = firstBit w := by
  rw [← mixed_iff g h]
  constructor
  · intro no
    let w (s : R.S) := Classical.choose (g s)
    have repw (s : R.S) : Made (w s) ∧ R.say (w s) = s := Classical.choose_spec (g s)
    refine ⟨fun s => firstBit (w s),?_⟩
    intro t legal_t
    apply Classical.byContradiction
    intro ne
    exact no ⟨_,t,(repw (R.say t)).1,legal_t,(repw _).2,ne⟩
  · rintro ⟨d,e⟩ ⟨s,t,hs,ht,eq,ne⟩
    exact ne ((e s hs).symm.trans ((congrArg d eq).trans (e t ht)))

/-- Equivalently the framework's firstOfAll factors through the current
reading. This version needs no choice of a decoder. -/
theorem factors_first (g : Generated R) (h : R.Carries) :
    ¬ R.CarriesFirst ↔ Factors firstOfAll (Same R) := by
  rw [← mixed_iff g h]
  constructor
  · intro no s t hs ht eq
    unfold Same at eq
    have a := congrArg R.m eq
    rw [R.say_mean s hs,R.say_mean t ht] at a
    have bit : firstBit s = firstBit t := by
      by_cases e : firstBit s = firstBit t
      · exact e
      exact (no ⟨s,t,hs,ht,eq,e⟩).elim
    apply Prod.ext _ bit
    exact (firstOfAll.say_mean s hs).trans (a.trans (firstOfAll.say_mean t ht).symm)
  · rintro f ⟨s,t,hs,ht,e,d⟩
    exact d (congrArg Prod.snd (f s t hs ht e))

/-- One actual left carrying equation on the two seeds and their
reversed product is already the full test. -/
theorem seed_upgrade (g : Generated R) (h : R.Carries) :
    Origin.first R (R.op R.Y R.X) R.X R.Y ↔ R.CarriesFirst := by
  constructor
  · intro test
    apply (upgrade g h).mp
    have z : R.m (R.op R.Y R.X) = .z := type_of R t3
    have w : R.m (R.op R.X R.Y) = .z := type_of R t2
    unfold Origin.first turnFirst at test
    rw [w,z,R.mX,R.mY,if_pos rfl,if_neg (by decide),if_neg (by decide)] at test
    have e : R.op (R.op R.Y R.X) R.Y = point R t6 := complete h t3 t1 (by decide)
    rw [e] at test
    exact test.trans (complete h t9 t6 (by decide))
  · intro first
    exact first _ _ _ (by rw [R.mX,R.mY]; decide)

#print axioms forget_head
#print axioms collapse
#print axioms upgrade
#print axioms mixed_iff
#print axioms recover_first
#print axioms factors_first
#print axioms seed_upgrade
end RightTable
