import Exchange

/-! Signed slides use the orientation of QuaternionDomainWall.slantQ. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul x y c3 cyc pair3 half δ2 one)
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
namespace TwistStudy
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000

abbrev Phase := Q → Q → Q → Rat
def beta : Phase := half c3
def Central (d : G) := ∀ g, gmul d g = gmul g d
theorem centers : ∀ d : G, (∀ g, gmul d g = gmul g d) ↔
    d = 0 ∨ d = z ∨ d = tt ∨ d = gmul z tt := by decide +kernel

theorem graphs : (∀ i p q, gmul (emb i p) (emb i q) = emb i (mul p q)) ∧
    (∀ i p, pq (emb i p) = p) := by decide +kernel

def slide (f : Bulk) (d : G) (i : Fin 4) (p q r : Q) : Rat :=
  let u := emb i p
  let v := emb i q
  let w := emb i r
  f d u v w - f u d v w + f u v d w - f u v w d

def wall (f : Bulk) (d : G) (i : Fin 4) := pair3 (slide f d i) cyc

theorem agrees (f : Bulk) : wall f tt 0 = QuaternionDomainWall.sp f := rfl

theorem response (d : G) (hd : Central d) (i : Fin 4) :
    slide twist d i = if aa d = 1 then (fun p q r => -beta p q r) else (fun _ _ _ => 0) := by
  have coord : ∀ g : G, (∀ h, gmul g h = gmul h g) → x (pq g) = 0 ∧ y (pq g) = 0 := by
    decide +kernel
  obtain ⟨hx, hy⟩ := coord d hd
  funext p q r
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (aa_le d) with e | e <;>
    simp [slide, twist, half4, om, beta, half, c3, graphs.2, hx, hy, e] <;> grind

theorem signed (d : G) (hd : Central d) (i : Fin 4) :
    wall twist d i = if aa d = 1 then 3/2 else 0 := by
  unfold wall
  rw [response d hd i]
  split <;> decide +kernel

theorem table (i : Fin 4) :
    wall twist 0 i = 0 ∧ wall twist z i = 0 ∧
    wall twist tt i = 1/2 + (1 : Int) ∧ wall twist (gmul z tt) i = 1/2 + (1 : Int) ∧
    wall twist (U tt) i = wall twist tt i := by
  have h : U tt = gmul z tt := by decide
  rw [h, signed 0 (by unfold Central; decide) i, signed z (by unfold Central; decide) i,
    signed tt QuaternionDomainWall.tt_central i, signed (gmul z tt) (by unfold Central; decide) i]
  decide +kernel

theorem local_global (A : G → Bool) (h0 : A 0 = true)
    (cl : ∀ g h, A g = true → A h = true → A (gmul g h) = true) (i : Fin 4) :
    (¬ TrivialOn gmul A twist ↔ A = univ) ∧
    (wall twist tt i = 1/2 + (1 : Int) ∧ wall twist (U tt) i = wall twist tt i) := by
  exact ⟨by rw [twist, RestrictionAudit.restriction A h0 cl]; exact Classical.not_not,
    (table i).2.2.1, (table i).2.2.2.2⟩

-- Pulling a bulk change of gauge through the four local moves gives a pair phase.
def correction (η : G → G → G → Rat) (d : G) (i : Fin 4) (p q : Q) : Rat :=
  -(η d (emb i p) (emb i q) - η (emb i p) d (emb i q) + η (emb i p) (emb i q) d)

theorem correction_law (η : G → G → G → Rat) (d : G) (hd : Central d)
    (i : Fin 4) (p q r : Q) :
    slide (cob3 gmul η) d i p q r = δ2 mul one (correction η d i) p q r := by
  unfold Central at hd
  simp only [slide, cob3, hd, graphs.1, δ2, one, correction]
  push_cast
  grind

#print axioms table
#print axioms local_global
#print axioms correction_law
end TwistStudy
