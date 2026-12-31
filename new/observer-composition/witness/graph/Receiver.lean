import Graph
import ManyQuestions

set_option autoImplicit false
namespace Receiver
open ObeliskChain ObeliskChain.SwitchSAT
abbrev C := Fin 3
abbrev W := List C
abbrev Edges := List (Nat × Nat)
def Inj (s : C → C) := ∀ a b, s a = s b → a = b
def Accept (E : Edges) (w : W) := ∃ c, Proper E c ∧ ∀ i, i < w.length → c i = w.getD i 0

theorem inverse (s : C → C) (hs : Inj s) : ∃ p, Inj p ∧ ∀ i, p (s i) = i := by
  have i01 : s 0 ≠ s 1 := fun h => (by decide : (0:C) ≠ 1) (hs _ _ h)
  have i02 : s 0 ≠ s 2 := fun h => (by decide : (0:C) ≠ 2) (hs _ _ h)
  have i12 : s 1 ≠ s 2 := fun h => (by decide : (1:C) ≠ 2) (hs _ _ h)
  let p : C → C := fun x => if x = s 0 then 0 else if x = s 1 then 1 else 2
  have left (a : C) : p (s a) = a := by
    have h : a = 0 ∨ a = 1 ∨ a = 2 := (by decide : ∀ x : C, x = 0 ∨ x = 1 ∨ x = 2) a
    rcases h with h | h | h <;> subst a <;> simp [p,Ne.symm i01,Ne.symm i02,Ne.symm i12]
  have right (a : C) : s (p a) = a := by
    have h : a = s 0 ∨ a = s 1 ∨ a = s 2 := (by decide : ∀ x y z w : C, x ≠ y → x ≠ z → y ≠ z → w = x ∨ w = y ∨ w = z) _ _ _ _ i01 i02 i12
    rcases h with h | h | h <;> subst a <;> rw [left]
  exact ⟨p,fun x y h => by rw [← right x,← right y,h],left⟩

variable {X : Type} (row : X → W) (pay forbid : X → Prop)
def Sep := ∀ a b, pay a → forbid b → ∀ s, Inj s → (row a).map s ≠ row b
def Sat (E : Edges) := (∀ a, pay a → Accept E (row a)) ∧ (∀ b, forbid b → ¬ Accept E (row b))
def Orbit (w : W) := ∃ a, pay a ∧ ∃ s, Inj s ∧ (row a).map s = w
theorem orbit_closed (w : W) (s : C → C) (hs : Inj s) :
    Orbit row pay (w.map s) ↔ Orbit row pay w := by
  constructor
  · rintro ⟨a,h,t,ht,e⟩
    obtain ⟨p,hp,f⟩ := inverse s hs
    refine ⟨a,h,p ∘ t,fun x y d => ht _ _ (hp _ _ d),?_⟩
    rw [← List.map_map,e,List.map_map,show p ∘ s = id from funext f,List.map_id]
  · rintro ⟨a,h,t,ht,e⟩
    exact ⟨a,h,s ∘ t,fun x y d => ht _ _ (hs _ _ d),by rw [← List.map_map,e]⟩

theorem graph_iff (n : Nat) (pos : 1 ≤ n) (len : ∀ x, (row x).length = n) :
    (∃ E, Sat row pay forbid E) ↔ Sep row pay forbid := by
  constructor
  · rintro ⟨E,p,q⟩ a b ha hb s hs e
    apply q _ hb
    unfold Accept
    rw [← e,List.length_map]
    exact Realize.only_invariant E _ s hs _ (p _ ha) rfl
  · intro sep
    classical
    let R := fun w => decide (Orbit row pay w)
    have hi : ∀ s, Inj s → ∀ w, R (w.map s) = R w :=
      fun s hs w => by simp only [R,propext (orbit_closed row pay w s hs)]
    have test (x : X) : Accept (Realize.graph n R) (row x) ↔ Orbit row pay (row x) := by
      unfold Accept
      rw [len,Realize.realize n pos R hi _ (len x)]
      simp [R]
    refine ⟨Realize.graph n R, fun x hx => (test x).mpr ?_, fun y hy h => ?_⟩
    · exact ⟨x,hx,id,fun _ _ h => h,List.map_id _⟩
    · obtain ⟨x,hx,s,hs,e⟩ := (test y).mp h
      exact sep x y hx hy s hs e

-- Appending an independently bound actual identity and an intended one
-- permits a single common verifier even when all colours are anonymous.
theorem same_cut (actual wanted : X → C) :
    ∃ E, Sat (fun x => [actual x,wanted x]) (fun x => actual x = wanted x)
      (fun x => actual x ≠ wanted x) E := by
  apply (graph_iff _ _ _ 2 (by decide) (fun _ => rfl)).mpr
  intro a b ha hb s _ e
  simp only [List.map_cons,List.map_nil,List.cons.injEq] at e
  exact hb (e.1.symm.trans ((congrArg s ha).trans e.2.1))

theorem two_anchors (s : C → C) (hs : Inj s) (h : [0,1].map s = [0,1]) : s = id := by
  simp only [List.map_cons,List.map_nil,List.cons.injEq] at h
  funext x
  by_cases x0 : s x = 0
  · exact x0.trans (hs x 0 (x0.trans h.1.symm)).symm
  by_cases x1 : s x = 1
  · exact x1.trans (hs x 1 (x1.trans h.2.1.symm)).symm
  have a : x ≠ 0 := by intro e; rw [e] at x0; exact x0 h.1
  have b : x ≠ 1 := by intro e; rw [e] at x1; exact x1 h.2.1
  show s x = x
  exact (by decide : ∀ u v : C, u ≠ 0 → u ≠ 1 → v ≠ 0 → v ≠ 1 → u = v) _ _ x0 x1 a b

-- Closed temporal records can have two definite bits. Treating their
-- individual signs as anticommuting axes forces zero mass.
open Lean.Grind ManyQ
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]
theorem definite_pair {δ ι σ : Type} [DecidableEq ι] (L : List δ) (I : List ι)
    (distinct : I.Nodup) (Q : ι → (δ → R) → (δ → R))
    (hq : Questions L I Q) (ss : List σ) (f : σ → δ → R) (i j : ι)
    (hi : i ∈ I) (hj : j ∈ I) (hne : j ≠ i)
    (a : lean L Q ss f i * lean L Q ss f i = whole L ss f * whole L ss f)
    (b : lean L Q ss f j * lean L Q ss f j = whole L ss f * whole L ss f) :
    whole L ss f = 0 := by
  have zero := forced_balanced L I distinct Q hq ss f i hi a j hj hne
  rw [zero] at b
  exact sq_zero _ (by grind)

#print axioms graph_iff
#print axioms same_cut
#print axioms two_anchors
#print axioms definite_pair
end Receiver
