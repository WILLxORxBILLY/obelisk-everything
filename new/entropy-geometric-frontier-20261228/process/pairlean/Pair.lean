import Mathlib.Data.ZMod.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace PairDynamics
open Finset
set_option autoImplicit false

abbrev Bit := ZMod 2
theorem bits (x : Bit) : x = 0 ∨ x = 1 := by revert x; decide
theorem flip (x : Bit) : x + 1 = 1 ↔ x ≠ 1 := by revert x; decide

variable {V : Type*} [AddCommGroup V]

/-- Connectedness by induction over positive edges. Separation uses only the reached family. -/
structure Family (V : Type*) [AddCommGroup V] where
  S : Finset V
  B : V → V → Bit
  two : ∀ x, x + x = (0 : V)
  alt : ∀ x, B x x = 0
  sym : ∀ x y, B x y = B y x
  add : ∀ x y z, B x (y+z) = B x y + B x z
  closed : ∀ x ∈ S, ∀ y ∈ S, B x y = 1 → x+y ∈ S
  sep : ∀ x ∈ S, ∀ y ∈ S, (∀ z ∈ S, B x z = B y z) → x = y
  conn : ∀ P : V → Prop, (∃ x ∈ S, P x) →
    (∀ x ∈ S, P x → ∀ y ∈ S, B x y = 1 → P y) → ∀ x ∈ S, P x

namespace Family
variable (F : Family V) {a w u v : V}

def N (w : V) := F.S.filter (fun z => F.B w z = 1)
def U (a w : V) := (F.N w).filter (fun z => F.B a z = 1)
/-- Each unordered pair occurs twice in the ordered sum. -/
def Q (x : V → ℝ) (w : V) := (∑ u ∈ F.N w, x (u+w) * x u) / 2

theorem memN : u ∈ F.N a ↔ u ∈ F.S ∧ F.B a u = 1 := mem_filter
theorem memU : u ∈ F.U a w ↔ u ∈ F.N a ∧ F.B w u = 1 := by
  simp only [U, mem_filter, memN]; tauto

theorem addL (x y z : V) : F.B (x+y) z = F.B x z + F.B y z := by
  rw [F.sym (x+y), F.add, F.sym z, F.sym z]

include F in
theorem undo (x y : V) : x+y+y = x := by rw [add_assoc, F.two, add_zero]
include F in
theorem fixedSum (x y z : V) : x+z+(y+z) = x+y := by
  rw [add_add_add_comm, F.two, add_zero]

theorem mate (ha : a ∈ F.S) (hw : w ∈ F.N a) : w+a ∈ F.N a := by
  obtain ⟨h,b⟩ := F.memN.mp hw
  exact F.memN.mpr ⟨F.closed w h a ha ((F.sym w a).trans b), by rw [F.add, b, F.alt, add_zero]⟩

theorem mateEdge (hw : w ∈ F.N a) : F.B w (w+a) = 1 := by
  rw [F.add, F.alt, zero_add, F.sym, (F.memN.mp hw).2]

theorem orient (x : V → ℝ) (hw : w ∈ F.S) (b : F.B a w = 1) :
    F.Q x w = ∑ u ∈ F.U a w, x (u+w) * x u := by
  let g (u : V) := x (u+w) * x u
  have eq : (∑ u ∈ F.U a w, g u) =
      ∑ u ∈ (F.N w).filter (fun u => ¬ F.B a u = 1), g u := by
    refine sum_bij (fun u _ => u+w) ?_ ?_ ?_ ?_
    · intro u h
      obtain ⟨n,c⟩ := mem_filter.mp h
      exact mem_filter.mpr ⟨F.mate hw n, by rw [F.add, b, c]; decide⟩
    · intro u _ v _ e
      exact add_right_cancel e
    · intro u h
      obtain ⟨n,c⟩ := mem_filter.mp h
      exact ⟨u+w, mem_filter.mpr ⟨F.mate hw n, by rw [F.add, b, flip]; exact c⟩, F.undo u w⟩
    · intro u _
      simp only [g, F.undo, mul_comm]
  have split := sum_filter_add_sum_filter_not (F.N w) (fun u => F.B a u = 1) g
  change (∑ u ∈ F.N w, g u) / 2 = ∑ u ∈ F.U a w, g u
  rw [← split, ← eq]
  unfold U
  ring

theorem shift (ha : a ∈ F.S) (hw : w ∈ F.N a) (hu : u ∈ F.U a w) :
    u+a ∈ F.U a (w+a) := by
  obtain ⟨n,c⟩ := F.memU.mp hu
  refine F.memU.mpr ⟨F.mate ha n, ?_⟩
  rw [F.addL, F.add, F.add, c, F.sym w a, (F.memN.mp hw).2,
    (F.memN.mp n).2, F.alt]
  decide

/-- The comparison uses exactly the same first factors. -/
theorem orientMate (x : V → ℝ) (ha : a ∈ F.S) (hw : w ∈ F.N a) :
    F.Q x (w+a) = ∑ u ∈ F.U a w, x (u+w) * x (u+a) := by
  obtain ⟨h,b⟩ := F.memN.mp (F.mate ha hw)
  rw [F.orient x h b]
  symm
  refine sum_bij (fun u _ => u+a) (fun _ => F.shift ha hw) ?_ ?_ ?_
  · intro u _ v _ e
    exact add_right_cancel e
  · intro u hu
    have h' := F.shift ha (F.mate ha hw) hu
    rw [F.undo] at h'
    exact ⟨_, h', F.undo u a⟩
  · intro u _
    rw [F.fixedSum]

def W (x : V → ℝ) (w y z : V) := F.Q x (y+w) * x (z+y)

/-- Both expansions use identical paths and coefficients. -/
theorem paths (x : V → ℝ) (ha : a ∈ F.S) (hw : w ∈ F.N a) :
    (F.Q (F.Q x) w = ∑ y ∈ F.U a w, ∑ z ∈ F.U a y, F.W x w y z * x z) ∧
    (F.Q (F.Q x) (w+a) = ∑ y ∈ F.U a w, ∑ z ∈ F.U a y, F.W x w y z * x (z+a)) := by
  obtain ⟨h,c⟩ := F.memN.mp hw
  rw [F.orient (F.Q x) h c, F.orientMate (F.Q x) ha hw]
  constructor
  · apply sum_congr rfl
    intro y hy
    obtain ⟨hy',b⟩ := F.memN.mp (F.memU.mp hy).1
    rw [F.orient x hy' b, mul_sum]
    simp only [W, mul_assoc]
  · apply sum_congr rfl
    intro y hy
    rw [F.orientMate x ha (F.memU.mp hy).1, mul_sum]
    simp only [W, mul_assoc]

/-- Every vertex compares positively to some member of the neighbourhood. -/
theorem reaches (ha : a ∈ F.S) (hw : w ∈ F.N a) :
    ∀ t ∈ F.S, ∃ z ∈ F.N a, F.B t z = 1 := by
  refine F.conn _ ⟨a, ha, w, hw, (F.memN.mp hw).2⟩ ?_
  rintro x hx ⟨u,hu,bu⟩ y _ b
  have e := (F.sym y x).trans b
  rcases bits (F.B a x) with h | h
  · rcases bits (F.B y u) with g | g
    · obtain ⟨hs,ba⟩ := F.memN.mp hu
      exact ⟨x+u, F.memN.mpr ⟨F.closed x hx u hs bu, by rw [F.add,h,ba,zero_add]⟩,
        by rw [F.add,e,g,add_zero]⟩
    · exact ⟨u,hu,g⟩
  · exact ⟨x,F.memN.mpr ⟨hx,h⟩,e⟩

/-- Every vertex is in the neighbourhood or is a sum of two of its members. -/
theorem decompose (ha : a ∈ F.S) (hw : w ∈ F.N a) (t : V) (ht : t ∈ F.S) :
    t ∈ F.N a ∨ ∃ z ∈ F.N a, ∃ y ∈ F.N a, t = y+z := by
  obtain ⟨z,hz,b⟩ := F.reaches ha hw t ht
  obtain ⟨h,c⟩ := F.memN.mp hz
  rcases bits (F.B a t) with g | g
  · exact Or.inr ⟨z,hz,t+z,F.memN.mpr ⟨F.closed t ht z h b,
      by rw [F.add,g,c,zero_add]⟩, (F.undo t z).symm⟩
  · exact Or.inl (F.memN.mpr ⟨ht,g⟩)

theorem localSep (ha : a ∈ F.S) (hw : w ∈ F.N a) (hu : u ∈ F.N a) (ne : w ≠ u) :
    ∃ z ∈ F.N a, F.B w z ≠ F.B u z := by
  by_contra! h
  apply ne
  refine F.sep _ (F.memN.mp hw).1 _ (F.memN.mp hu).1 ?_
  intro t ht
  rcases F.decompose ha hw t ht with ht' | ⟨z,hz,y,hy,rfl⟩
  · exact h t ht'
  · rw [F.add, F.add, h y hy, h z hz]

theorem branch (large : 3 < F.S.card) (ha : a ∈ F.S) (hw : w ∈ F.N a) :
    ∃ u ∈ F.U a w, w ≠ u+a := by
  classical
  have other : ∃ z ∈ F.N a, z ≠ w ∧ z ≠ w+a := by
    by_contra! no
    have dich : ∀ z ∈ F.N a, z = w ∨ z = w+a := fun z h => or_iff_not_imp_left.mpr (no z h)
    have sub : F.S ⊆ {a,w,w+a} := by
      intro t ht
      rcases F.decompose ha hw t ht with f | ⟨z,hz,y,hy,rfl⟩
      · rcases dich _ f with rfl|rfl <;> simp
      · have ne : y ≠ z := by
          obtain ⟨j,_,b⟩ := F.reaches ha hw (y+z) ht
          rintro rfl
          rw [F.addL, CharTwo.add_self_eq_zero] at b
          exact zero_ne_one b
        have e : y+z = a := by
          rcases dich _ hy with rfl|rfl <;> rcases dich _ hz with e|e <;> subst z
          · exact False.elim (ne rfl)
          · rw [← add_assoc, F.two, zero_add]
          · rw [add_comm w a, F.undo]
          · exact False.elim (ne rfl)
        simp [e]
    have l := card_le_card sub
    have l₁ := card_insert_le a {w,w+a}
    have l₂ := card_insert_le w {w+a}
    rw [card_singleton] at l₂
    omega
  obtain ⟨z,hz,n,m⟩ := other
  rcases bits (F.B w z) with g | g
  · refine ⟨z+a,F.memU.mpr ⟨F.mate ha hz, ?_⟩, ?_⟩
    · rw [F.add,g,F.sym w a,(F.memN.mp hw).2,zero_add]
    · rw [F.undo]; exact n.symm
  · exact ⟨z,F.memU.mpr ⟨hz,g⟩, fun e => m (by rw [e,F.undo])⟩

/-- Two paths start at w. Their endpoints are exchanged by adding a. -/
theorem pairedPaths (large : 3 < F.S.card) (ha : a ∈ F.S) (hw : w ∈ F.N a) :
    ∃ u ∈ F.N a, (∃ y ∈ F.U a w, u ∈ F.U a y) ∧
      (∃ y ∈ F.U a w, u+a ∈ F.U a y) := by
  obtain ⟨u,hu,hne⟩ := F.branch large ha hw
  have un := (F.memU.mp hu).1
  refine ⟨u, un, ?_, w+a, F.memU.mpr ⟨F.mate ha hw, F.mateEdge hw⟩, F.shift ha hw hu⟩
  obtain ⟨z,hz,d⟩ := F.localSep ha hw (F.mate ha un) hne
  rw [F.addL, (F.memN.mp hz).2] at d
  have b : F.B w z = F.B u z := by
    have aux : ∀ p q : Bit, p ≠ q+1 → p = q := by decide
    exact aux _ _ d
  rcases bits (F.B u z) with g | g
  · refine ⟨z+a, F.memU.mpr ⟨F.mate ha hz, ?_⟩, F.memU.mpr ⟨un, ?_⟩⟩
    · rw [F.add, b, g, F.sym w a, (F.memN.mp hw).2,zero_add]
    · rw [F.sym, F.add, g, F.sym u a, (F.memN.mp un).2,zero_add]
  · exact ⟨z, F.memU.mpr ⟨hz,b.trans g⟩, F.memU.mpr ⟨un,(F.sym z u).trans g⟩⟩

variable {x : V → ℝ} {K : ℝ}

def EdgeLe (x : V → ℝ) (K : ℝ) : Prop :=
  ∀ w ∈ F.S, ∀ v ∈ F.N w, x w ≤ K * x v

theorem asMate (hw : w ∈ F.S) (hv : v ∈ F.N w) : w ∈ F.N (w+v) := by
  exact F.memN.mpr ⟨hw, by rw [F.addL, F.alt, zero_add, F.sym, (F.memN.mp hv).2]⟩

theorem leMate (h : F.EdgeLe x K) (ha : a ∈ F.S) (hu : u ∈ F.N a) :
    x u ≤ K * x (u+a) :=
  h u (F.memN.mp hu).1 _ (F.memN.mpr ⟨(F.memN.mp (F.mate ha hu)).1,F.mateEdge hu⟩)

theorem oneStep (hx : ∀ t ∈ F.S, 0 < x t) (h : F.EdgeLe x K) :
    F.EdgeLe (F.Q x) K := by
  intro w hw v hv
  let a := w+v
  have ha : a ∈ F.S := F.closed _ hw _ (F.memN.mp hv).1 (F.memN.mp hv).2
  have hw' : w ∈ F.N a := F.asMate hw hv
  have e : v = w+a := by unfold a; rw [← add_assoc, F.two,zero_add]
  rw [e, F.orient x hw (F.memN.mp hw').2, F.orientMate x ha hw', mul_sum]
  apply sum_le_sum
  intro u hu
  have h' := hx _ (F.memN.mp (F.mate hw (mem_filter.mp hu).1)).1
  rw [mul_left_comm K]
  exact mul_le_mul_of_nonneg_left (F.leMate h ha (F.memU.mp hu).1) h'.le

theorem Qpos (hx : ∀ t ∈ F.S, 0 < x t) (hw : w ∈ F.S) (hn : (F.N w).Nonempty) :
    0 < F.Q x w := by
  unfold Q
  apply div_pos _ zero_lt_two
  apply sum_pos _ hn
  intro u hu
  exact mul_pos (hx _ (F.memN.mp (F.mate hw hu)).1) (hx _ (F.memN.mp hu).1)

theorem Wpos (hx : ∀ t ∈ F.S, 0 < x t) (hw : w ∈ F.S)
    (hy : u ∈ F.U a w) (hz : v ∈ F.U a u) : 0 < F.W x w u v := by
  have h := (mem_filter.mp hy).1
  have n := (F.memN.mp h).1
  have s := (F.memN.mp (F.mate hw h)).1
  have t := (F.memN.mp (F.mate n (mem_filter.mp hz).1)).1
  have p : w ∈ F.N (u+w) := by rw [add_comm]; exact F.asMate hw h
  exact mul_pos (F.Qpos hx s ⟨_,p⟩) (hx _ t)

/-- On every ordered comparison the original upper bound becomes strict in two steps. -/
theorem strictTwo (large : 3 < F.S.card) (hx : ∀ t ∈ F.S, 0 < x t)
    (hK : 1 < K) (h : F.EdgeLe x K) :
    ∀ w ∈ F.S, ∀ v ∈ F.N w, F.Q (F.Q x) w < K * F.Q (F.Q x) v := by
  intro w hw v hv
  let a := w+v
  have ha : a ∈ F.S := F.closed _ hw _ (F.memN.mp hv).1 (F.memN.mp hv).2
  have hw' : w ∈ F.N a := F.asMate hw hv
  have e : v = w+a := by unfold a; rw [← add_assoc, F.two,zero_add]
  have strict : ∃ y ∈ F.U a w, ∃ z ∈ F.U a y, x z < K * x (z+a) := by
    obtain ⟨u,hu,⟨j,hj,b⟩,⟨k,hk,c⟩⟩ := F.pairedPaths large ha hw'
    rcases le_total (x u) (x (u+a)) with d | d
    · exact ⟨j,hj,u,b, d.trans_lt (lt_mul_of_one_lt_left
        (hx _ (F.memN.mp (F.mate ha hu)).1) hK)⟩
    · refine ⟨k,hk,u+a,c,?_⟩
      rw [F.undo]
      exact d.trans_lt (lt_mul_of_one_lt_left (hx _ (F.memN.mp hu).1) hK)
  have bound (y : V) (hy : y ∈ F.U a w) (z : V) (hz : z ∈ F.U a y) :
      F.W x w y z * x z ≤ K * (F.W x w y z * x (z+a)) := by
    rw [mul_left_comm K]
    exact mul_le_mul_of_nonneg_left (F.leMate h ha (F.memU.mp hz).1)
      (F.Wpos hx hw hy hz).le
  obtain ⟨p,q⟩ := F.paths x ha hw'
  rw [e,p,q]
  simp only [mul_sum]
  apply sum_lt_sum (fun y hy => sum_le_sum (bound y hy))
  obtain ⟨y,hy,z,hz,l⟩ := strict
  refine ⟨y,hy,sum_lt_sum (bound y hy) ⟨z,hz,?_⟩⟩
  rw [mul_left_comm K]
  exact mul_lt_mul_of_pos_left l (F.Wpos hx hw hy hz)

#print axioms orient
#print axioms orientMate
#print axioms paths
#print axioms pairedPaths
#print axioms oneStep
#print axioms strictTwo

end Family
end PairDynamics
