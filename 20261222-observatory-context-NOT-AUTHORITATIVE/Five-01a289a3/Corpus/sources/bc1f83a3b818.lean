import Ports

/-! Complete two-port readings. The uncorrected local update is arbitrary.
A sign-only completion can exist only for the eight truth tables of Ports.
The obstruction depends on the middle slot and the two context actions. -/
open ObeliskV6.Bridges ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Context
open Circuit Circuit.Routes
set_option maxHeartbeats 10000000

theorem sample_normal (X Y : Port) (hc : Complete X Y) (f : Rule) :
    ∃ i j, i ≠ j ∧ readThree X Y f = sampled i j (shifted X Y f) := by
  obtain ⟨i,j,h,hi,hj⟩ := ports X Y hc
  refine ⟨i,j,h,?_⟩
  funext p q r
  simp only [readThree,sampled,shifted,← hi,← hj,Origin,Bool.xor_assoc,Bool.xor_self,Bool.xor_false]

def ends (i j : I) (u v : Bool) : Pair :=
  fun p q => (u && sensor i p) ^^ (v && sensor j q)

theorem ends_change (i j : I) (u v w : Bool) (p q r : G) :
    (sampled i j (form u v w) p q r ^^ (if w then move i j j else empty) p q r)
    = bd (ends i j u v) p q r := by
  have law : ∀ a b c d e f g : Bool,
      (((a && d) ^^ (b && g) ^^ (c && d && f && g)) ^^ (if c then d && f && g else false)) =
      (((a && e) ^^ (b && g)) ^^ ((a && (d ^^ e)) ^^ (b && g)) ^^
        ((a && d) ^^ (b && (f ^^ g))) ^^ ((a && d) ^^ (b && f))) := by decide +kernel
  simp only [sampled,form,bd,ends,sensor_hom]
  have h := law u v w (sensor i p) (sensor i q) (sensor j q) (sensor j r)
  cases w <;> exact h

theorem reduction (L R : Side) (X Y : Port) (hc : Complete X Y) (f : Rule)
    (closed : Closed (readThree X Y f)) :
    ∃ i j, i ≠ j ∧ ∃ w : Bool, (Depends f ↔ w = true) ∧
      Matches (induced L R (readThree X Y f))
        (induced L R (if w then move i j j else empty)) := by
  obtain ⟨i,j,hij,e⟩ := sample_normal X Y hc f
  rw [e] at closed ⊢
  obtain ⟨u,v,w,h⟩ := (normal_form _).mp ((local_equation i j hij _).mp closed)
  refine ⟨i,j,hij,w,?_,?_⟩
  · rw [← shift_dep X Y f,h,middle]
  · rw [h]
    exact change_pair L R _ _ _ (ends_change i j u v w)

theorem decision (L R : Side) (X Y : Port) (hc : Complete X Y) (f : Rule)
    (closed : Closed (readThree X Y f)) :
    Blind (induced L R (readThree X Y f)) ∧
    (¬ TrivialOn gmul univ (induced L R (readThree X Y f)) ↔
        Depends f ∧ code L tt ≠ code R tt) := by
  obtain ⟨i,j,hij,w,dep,hm⟩ := reduction L R X Y hc f closed
  constructor
  · apply transfer _ _ hm
    split
    · exact admissible L R i j j
    · rw [empty_zero]; exact controls.1
  · rw [restricted_gauge _ _ hm univ,dep]
    have ht : two i j j = true := by simp [two,hij]
    cases w
    · change (¬ TrivialOn _ _ (induced L R empty)) ↔ _
      rw [empty_zero]
      simp [flat]
    · change (¬ TrivialOn _ _ (induced L R (move i j j))) ↔ _
      rw [nontrivial,ht]

theorem criterion (L R : Side) (X Y : Port) (hc : Complete X Y) (f : Rule)
    (K : Four) (h : Restores L R (readThree X Y f) K) :
    Blind (halves K) ∧
    (Matches (halves K) twist ↔ Depends f ∧ code L tt ≠ code R tt) := by
  obtain ⟨hc',rfl⟩ := (completion _ _ _ _).mp h
  obtain ⟨hb,he⟩ := decision L R X Y hc f hc'
  exact ⟨hb, (exact_failure _ hb).symm.trans
    ((not_congr (explanation _ univ)).trans he)⟩

-- Even arbitrary rational turns on the local regroupings cannot alter this result.
def Balances (L R : Side) (T : Triple) (J : Reassociate) (f : Bulk) :=
  Closed T ∧ ∀ a b c d, ∃ n : Int,
    f a b c d + shortPath J a b c d -
      (longPath J a b c d + induced L R T a b c d) = n

theorem frame_change (L R : Side) (T : Triple) (J : Reassociate) (f : Bulk)
    (h : Balances L R T J f) : Matches f (induced L R T) := by
  refine ⟨J, fun a b c d _ _ _ _ => ?_⟩
  obtain ⟨n,hn⟩ := h.2 a b c d
  refine ⟨n, ?_⟩
  rw [← path_formula]
  simp only [difference]
  grind

theorem rational_criterion (L R : Side) (X Y : Port) (hc : Complete X Y) (t : Rule)
    (J : Reassociate) (f : Bulk) (h : Balances L R (readThree X Y t) J f) :
    Blind f ∧ (Matches f twist ↔ Depends t ∧ code L tt ≠ code R tt) := by
  obtain ⟨hb,he⟩ := decision L R X Y hc t h.1
  have m := frame_change _ _ _ _ _ h
  have bf := transfer _ _ m hb
  refine ⟨bf,?_⟩
  rw [← exact_failure _ bf, explanation, restricted_gauge _ _ m univ, he]

#print axioms reduction
#print axioms criterion
#print axioms rational_criterion
end TwistStudy.Context
