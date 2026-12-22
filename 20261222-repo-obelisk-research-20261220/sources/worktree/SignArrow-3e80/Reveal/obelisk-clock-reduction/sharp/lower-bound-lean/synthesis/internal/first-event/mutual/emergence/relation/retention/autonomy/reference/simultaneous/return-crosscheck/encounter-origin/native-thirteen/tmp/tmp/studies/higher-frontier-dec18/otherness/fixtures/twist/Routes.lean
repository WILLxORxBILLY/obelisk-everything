import Response

/-! All three order probes against each of three marked histories.
No nonlinear solver or binary inconsistency test is trusted for classification. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul x y c3)
namespace TwistStudy.Circuit.Routes
set_option maxHeartbeats 60000000
set_option maxRecDepth 8000

abbrev I := Fin 3
def against (i : I) : G := if i = 0 then a else if i = 1 then b else c
def readBit (i : I) (g : G) := mark (test g (against i))
def probe (i : I) (q : Q) : Nat :=
  if i = 0 then y q else if i = 1 then x q else (x q + y q) % 2

theorem probes : ∀ i p, (readBit i p).val = probe i (pq p) ∧ (readBit i p).val ≤ 1 := by
  decide +kernel

def two (i j k : I) : Bool :=
  (i == j || i == k || j == k) && !(i == j && j == k)
def triple (i j k : I) (p q r : Q) := probe i p * probe j q * probe k r
def route (i j k : I) : Bulk := fun p q r s =>
  ((F (F (F (readBit i p) (readBit j q)) (readBit k r)) (event s)).val : Rat) / 2

theorem eval (i j k : I) (p q r s : G) :
    route i j k p q r s = ((triple i j k (pq p) (pq q) (pq r) * aa s : Nat) : Rat) / 2 := by
  have e := (extracted s).2.2.2.2.2.2.2.2
  have h := bitF _ _ (probes i p).2 (probes j q).2
  have l := bitF _ _ h.2 (probes k r).2
  have m := bitF _ (event s) l.2 (by rw [e]; exact aa_le s)
  rw [route, m.1, l.1, h.1, (probes i p).1, (probes j q).1, (probes k r).1, e]
  rfl

def masks : List Nat :=
  [12001805968273350656, 16341933829504671744, 4919281871831433216, 7656741950394507264, 13021257601201471488, 16066304633187901440, 14757395255531667456, 6232694844820070400, 11147031660814966784, 11980197591529332736, 2212618497022230528, 13328116058169581568, 0, 18218274741891407872, 18218274741891407872, 11980197591529332736, 16312210021491449856, 4909674194910314496, 57646075216920576, 18194255456558948352, 18208675874954846208, 7656741950394507264, 5215340536865529856, 2459715995909488640, 7678350324856823808, 12978923767932125184, 16037490443346288640]
def maskAt (i j k : I) := masks[9*i.val + 3*j.val + k.val]!
def bit (M : Nat) (p q : Q) := (M >>> (8*p.val + q.val)) % 2
def reference (i j k : I) (p q r : Q) := if two i j k then c3 p q r else 0

theorem certificates : ∀ i j k : I, ∀ p q r : Q,
    let E := bit (maskAt i j k)
    (triple i j k p q r + reference i j k p q r +
     E q r + E (mul p q) r + E p (mul q r) + E p q) % 2 = 0 := by decide +kernel

def lift (M : Nat) (p q r : G) : Rat := ((bit M (pq p) (pq q) * aa r : Nat) : Rat) / 2

theorem arithmetic (u v e f g h r s : Nat) (hr : r ≤ 1) (hs : s ≤ 1)
    (hc : (u+v+e+f+g+h)%2 = 0) :
    ∃ n : Int, ((u*s : Nat) : Rat)/2 - ((v*s : Nat) : Rat)/2 -
      (((e*s : Nat) : Rat)/2 - ((f*s : Nat) : Rat)/2 + ((g*s : Nat) : Rat)/2 -
       ((h*((r+s)%2) : Nat) : Rat)/2 + ((h*r : Nat) : Rat)/2) = n := by
  obtain ⟨n,hn⟩ := lift_half (u*s+v*s) (e*s) (f*s) (g*s) (h*((r+s)%2)) (h*r) (by
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hr with rfl|rfl <;>
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hs with rfl|rfl <;> simp <;> omega)
  refine ⟨n - (v*s : Nat), ?_⟩
  push_cast at hn ⊢
  grind

theorem classified (i j k : I) :
    Matches (route i j k) (if two i j k then twist else zero) := by
  refine ⟨lift (maskAt i j k), fun p q r s _ _ _ _ => ?_⟩
  have e : (if two i j k then twist else zero) p q r s =
      ((reference i j k (pq p) (pq q) (pq r) * aa s : Nat) : Rat)/2 := by
    unfold reference
    split
    · rfl
    · simp [zero]; grind
  simp only [eval,e]
  simp only [cob3, lift, pq_hom, aa_hom]
  exact arithmetic _ _ _ _ _ _ _ _ (aa_le r) (aa_le s) (certificates i j k (pq p) (pq q) (pq r))

theorem nonzero_iff (i j k : I) :
    ¬ TrivialOn gmul univ (route i j k) ↔ two i j k = true := by
  rw [restricted_gauge _ _ (classified i j k) univ]
  split
  · exact iff_of_true controls.2.2 (by assumption)
  · exact iff_of_false (fun h => h (flat _)) (by assumption)

#print axioms eval
#print axioms certificates
#print axioms classified
#print axioms nonzero_iff
end TwistStudy.Circuit.Routes

namespace TwistStudy.Circuit.Routes
set_option maxHeartbeats 6000000

theorem transfer (f g : Bulk) (h : Matches f g) (hg : Blind g) : Blind f := by
  refine ⟨?_, (restricted_gauge _ _ h _).mpr hg.2.1, (restricted_gauge _ _ h _).mpr hg.2.2⟩
  obtain ⟨R,hR⟩ := h
  intro p q r s t
  obtain ⟨n,hn⟩ := hg.1 p q r s t
  obtain ⟨m,hm⟩ := path_cocycle R p q r s t
  obtain ⟨n₀,h₀⟩ := hR q r s t rfl rfl rfl rfl
  obtain ⟨n₁,h₁⟩ := hR (gmul p q) r s t rfl rfl rfl rfl
  obtain ⟨n₂,h₂⟩ := hR p (gmul q r) s t rfl rfl rfl rfl
  obtain ⟨n₃,h₃⟩ := hR p q (gmul r s) t rfl rfl rfl rfl
  obtain ⟨n₄,h₄⟩ := hR p q r (gmul s t) rfl rfl rfl rfl
  obtain ⟨n₅,h₅⟩ := hR p q r s rfl rfl rfl rfl
  refine ⟨n + m + n₀ - n₁ + n₂ - n₃ + n₄ - n₅, ?_⟩
  simp only [path_formula, cob4] at hn hm ⊢
  push_cast
  grind

theorem valid (i j k : I) : Blind (route i j k) :=
  transfer _ _ (classified i j k) (by split <;> first | exact controls.1 | exact controls.2.1)

theorem routes_iff (i j k : I) (l : Fin 4) :
    Panel (route i j k) tt l (fun _ => True) ↔ two i j k = true := by
  rw [panel_iff _ (valid i j k) tt QuaternionDomainWall.tt_central (by decide) l,
      ← exact_failure _ (valid i j k), explanation, nonzero_iff]

#print axioms valid
#print axioms routes_iff
end TwistStudy.Circuit.Routes
