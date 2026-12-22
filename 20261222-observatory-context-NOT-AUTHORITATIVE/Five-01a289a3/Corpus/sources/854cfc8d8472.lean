import LocalMove

/-! The fourth input enters through the two ways to extend a local move.
The wall value and the bulk class are conclusions. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul c3 cyc pair3)
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
namespace TwistStudy.Context
open Circuit.Routes
set_option maxHeartbeats 10000000
set_option maxRecDepth 6000

def induced (L R : Side) (T : Triple) : Bulk := halves (gap L R T)

theorem standard_blind (L R : Side) : Blind (induced L R standard) := by
  have aux (A : G → Bool)
      (h : ∀ a b c, A a = true → A b = true → A c = true → standard a b c = false) :
      TrivialOn gmul A (induced L R standard) := by
    apply lift _ _ empty
    intro a b c d ha hb hc hd
    simp [gap, h a b c ha hb hc, h b c d hb hc hd,delta,empty]
  exact ⟨gap_closed _ _ _ (move_closed 1 1 0), aux Mi (by decide +kernel), aux Mj (by decide +kernel)⟩

def wallTerm (l r : Bool) (p q s : Q) : Rat :=
  (if l then beta p q s else 0) - (if r then beta p q s else 0)

theorem direct_slide (L R : Side) (i : Fin 4) :
    slide (induced L R standard) tt i = wallTerm (code L tt) (code R tt) := by
  have e : ∀ a b : G, standard tt a b = false ∧ standard a tt b = false ∧
      standard a b tt = false := by decide +kernel
  have h : ∀ p q r : Q, (standard (emb i p) (emb i q) (emb i r)).toNat = c3 p q r := by
    intro p q r
    rw [standard,value,graphs.2,graphs.2,graphs.2]
    rfl
  funext p q r
  cases hl : code L tt <;> cases hr : code R tt <;>
    simp [slide,induced,halves,half4,gap,hl,hr,(e _ _).1,(e _ _).2.1,(e _ _).2.2,
      h,wallTerm,beta,QuaternionClass.half] <;> grind

theorem computed_wall (L R : Side) (i : Fin 4) :
    wall (induced L R standard) tt i =
    (if code L tt then -3/2 else 0) - (if code R tt then -3/2 else 0) := by
  unfold wall
  rw [direct_slide]
  exact (by decide +kernel : ∀ l r : Bool, pair3 (wallTerm l r) cyc =
     (if l then -3/2 else 0) - (if r then -3/2 else 0)) _ _

theorem mismatch (L R : Side) :
    ¬ TrivialOn gmul univ (induced L R standard) ↔ code L tt ≠ code R tt := by
  have b := standard_blind L R
  have h := computed_wall L R 0
  rw [agrees] at h
  constructor
  · intro hn he
    rw [he] at h
    exact hn (ComparisonTheorem.forced_zero _ b.1 b.2.1 b.2.2 ⟨0,by push_cast; grind⟩)
  · intro ne
    have hm : Matches (induced L R standard) twist := by
      apply ComparisonTheorem.forced_twist _ b.1 b.2.1 b.2.2
      intro m hm
      cases hl : code L tt <;> cases hr : code R tt <;> simp only [hl,hr,↓reduceIte] at h ne
      · exact (ne rfl).elim
      · exact QuaternionDomainWall.not_int_of_three_halves _ m 3 (by push_cast; grind) hm
      · exact QuaternionDomainWall.not_int_of_three_halves _ m 0 (by push_cast; grind) hm
      · exact (ne rfl).elim
    exact fun h₀ => controls.2.2 ((restricted_gauge _ _ hm univ).mp h₀)

theorem empty_zero (L R : Side) : induced L R empty = zero := by
  funext a b c d
  simp [induced,halves,half4,gap,empty,zero]
  grind

theorem admissible (L R : Side) (i j k : I) : Blind (induced L R (move i j k)) := by
  apply transfer _ _ (reduce_gap L R i j k)
  change Blind (induced L R _)
  split
  · exact standard_blind L R
  · rw [empty_zero]; exact controls.1

theorem nontrivial (L R : Side) (i j k : I) :
    ¬ TrivialOn gmul univ (induced L R (move i j k)) ↔
    two i j k = true ∧ code L tt ≠ code R tt := by
  unfold induced
  rw [restricted_gauge _ _ (reduce_gap L R i j k) univ]
  change (¬ TrivialOn _ _ (induced L R _)) ↔ _
  split
  · rw [mismatch, and_iff_right (by assumption)]
  · rw [empty_zero]
    exact iff_of_false (fun h => h (flat _)) (fun h => by grind)

theorem selection (L R : Side) (i j k : I) (K : Four) (hk : Restores L R (move i j k) K) :
    Blind (halves K) ∧ (Matches (halves K) twist ↔
      two i j k = true ∧ code L tt ≠ code R tt) := by
  rw [((completion _ _ _ _).mp hk).2]
  have h := admissible L R i j k
  refine ⟨h, ?_⟩
  change Matches (induced L R (move i j k)) twist ↔ _
  rw [← exact_failure _ h, explanation]
  exact nontrivial _ _ _ _ _

-- No incoming context action and ordinary outgoing event transport.
theorem from_paths (i j k : I) :
    induced quiet parity (move i j k) = route i j k := by
  funext p q r s
  rw [Circuit.Routes.eval]
  have hq : code quiet p = false := by rfl
  have ht (u : Bool) : (u && (aa s == 1)).toNat = u.toNat * aa s := by
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (aa_le s) with h|h <;> simp [h]
  simp only [induced,halves,half4,gap,hq,sides.2.2,Bool.false_and,Bool.false_xor,ht,value]

theorem canonical (K : Four) :
    Restores quiet parity standard K ↔ halves K = Circuit.measured := by
  have e : induced quiet parity standard = Circuit.measured := by
    rw [standard,from_paths]
    rfl
  rw [completion,and_iff_right (show Closed standard from move_closed 1 1 0),← e]
  constructor
  · intro h; rw [h]; rfl
  · intro h
    funext p q r s
    have k := congrFun (congrFun (congrFun (congrFun h p) q) r) s
    exact (by decide +kernel : ∀ a b : Bool, (a.toNat : Rat)/2 = (b.toNat : Rat)/2 → a = b) _ _ k

#print axioms computed_wall
#print axioms mismatch
#print axioms admissible
#print axioms selection
#print axioms from_paths
#print axioms canonical
end TwistStudy.Context
