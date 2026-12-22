import Gluing

/-! An inclusion-minimal list of local junction comparisons. The junction
table is completely free, including pairs containing the identity. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul c3 cyc pair3 half δ2 one)
namespace TwistStudy
set_option maxHeartbeats 6000000
set_option maxRecDepth 6000

abbrev Row := Int × Q × Q × Q
def row (k : Fin 11) : Row := cyc.get k
def atRow (α : Phase) (k : Fin 11) := α (row k).2.1 (row k).2.2.1 (row k).2.2.2
def Panel (f : Bulk) (d : G) (i : Fin 4) (keep : Fin 11 → Prop) :=
  ∃ j : Q → Q → Rat, ∀ k, keep k → ∃ n : Int,
    atRow beta k + atRow (slide f d i) k - atRow (δ2 mul one j) k = n

theorem restrict_panel (f : Bulk) (d : G) (i : Fin 4) (h : Glue f d i beta)
    (keep : Fin 11 → Prop) : Panel f d i keep := by
  obtain ⟨j, hj⟩ := h
  exact ⟨j, fun k _ => hj (row k).2.1 (row k).2.2.1 (row k).2.2.2⟩

theorem integral_on (F H : Phase) (L : List Row)
    (h : ∀ t ∈ L, ∃ n : Int, F t.2.1 t.2.2.1 t.2.2.2 - H t.2.1 t.2.2.1 t.2.2.2 = n) :
    ∃ m : Int, pair3 F L - pair3 H L = m := by
  induction L with
  | nil => exact ⟨0, by simp [pair3]; grind⟩
  | cons t L ih =>
    obtain ⟨m, hm⟩ := ih (fun u hu => h u (List.mem_cons_of_mem _ hu))
    obtain ⟨n, hn⟩ := h t (by simp)
    refine ⟨t.1 * n + m, ?_⟩
    simp only [pair3, List.map_cons, List.sum_cons] at hm ⊢
    push_cast
    rw [← hn, ← hm]
    grind

theorem panel_excludes (f : Bulk) (d : G) (hd : Central d) (i : Fin 4)
    (h : Panel f d i (fun _ => True)) : ¬ TrivialOn gmul univ f := by
  intro hf
  obtain ⟨j, hj⟩ := h
  obtain ⟨k, hk⟩ := gauge f zero ((to_zero f).mpr hf) d hd i
  let l : Q → Q → Rat := fun p q => j p q - k p q
  obtain ⟨m, hm⟩ : ∃ m : Int, pair3 beta cyc - pair3 (δ2 mul one l) cyc = m := by
    apply integral_on
    intro t ht
    obtain ⟨idx, rfl⟩ := List.mem_iff_get.mp ht
    obtain ⟨u, hu⟩ := hj idx trivial
    obtain ⟨v, hv⟩ := hk (row idx).2.1 (row idx).2.2.1 (row idx).2.2.2
    have hz : slide zero d i = fun _ _ _ => 0 := by
      funext p q r
      simp only [slide, zero]
      grind
    rw [hz] at hv
    refine ⟨u - v, ?_⟩
    simp only [l, atRow, row, δ2, one] at hu hv ⊢
    push_cast at hu hv ⊢
    grind
  rw [beta, QuaternionClass.cyc_pairing, QuaternionClass.pair_delta,
    QuaternionClass.pair2_perm _ QuaternionClass.cyc_closed, QuaternionClass.pair2_cancel] at hm
  exact QuaternionDomainWall.not_int_of_three_halves _ m 0 (by push_cast; grind) hm

theorem panel_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d)
    (ha : aa d = 1) (i : Fin 4) :
    Panel f d i (fun _ => True) ↔ Matches f twist := by
  constructor
  · intro hp
    exact (cases_bulk f hf).resolve_left
      (fun h => panel_excludes f d hd i hp ((to_zero f).mp h))
  · intro hm
    exact restrict_panel _ _ _ ((single_test f hf d hd i).mpr ⟨ha, hm⟩) _

def mask (k : Fin 11) : Nat :=
  [2052,2053,33589760,34816,33721856,33587712,17213458944,2048,2309,165888,33589248][k.val]!
def bit (k : Fin 11) (p q : Q) := (mask k >>> (8*p.val + q.val)) % 2
def repair (k : Fin 11) (p q : Q) : Rat := (bit k p q : Rat) / 2
def residual (k : Fin 11) (p q r : Q) : Int :=
  (c3 p q r : Int) - bit k q r + bit k (mul p q) r - bit k p (mul q r) + bit k p q

theorem repairs : ∀ k l : Fin 11, l ≠ k →
    residual k (row l).2.1 (row l).2.2.1 (row l).2.2.2 % 2 = 0 := by decide +kernel

theorem smaller (keep : Fin 11 → Prop) (k : Fin 11) (missing : ¬ keep k)
    (d : G) (i : Fin 4) : Panel zero d i keep := by
  refine ⟨repair k, fun l hl => ?_⟩
  have h := repairs k l (fun e => missing (e ▸ hl))
  let p := (row l).2.1
  let q := (row l).2.2.1
  let r := (row l).2.2.2
  let m := residual k p q r / 2
  have he : residual k p q r = 2*m := by
    change residual k p q r % 2 = 0 at h
    unfold m
    omega
  have cast := congrArg (fun n : Int => (n : Rat)) he
  refine ⟨m, ?_⟩
  change beta p q r + slide zero d i p q r - δ2 mul one (repair k) p q r = m
  simp only [beta, half, δ2, one, repair, residual, slide, zero] at cast ⊢
  push_cast at cast ⊢
  grind

#print axioms panel_excludes
#print axioms panel_iff
#print axioms smaller
end TwistStudy
