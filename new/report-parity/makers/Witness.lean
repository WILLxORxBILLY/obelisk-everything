import FourCases

/-! One alternating path detects every failure. Lifted exchange of the two
    triples is equivalent to agreement of all defined path bracketings. -/
namespace Axial
open Paths
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 50000

variable {d : Rule}

def alt (i j k l : Site) := side i ≠ side j ∧ side j ≠ side k ∧ side k ≠ side l
def balanced (d : Rule) := choice d false = choice d true

theorem defect (o : Reverse d) (h : Six d) (i j k l : Site) (a : Four i j k l) :
    flat d i j k l ↔ (alt i j k l → balanced d) := by
  have e := clean_paths o h i j k l a
  unfold clean at e
  have calcBit : ∀ x y z w a b c f : Bool,
      ((x ^^ a) ^^ (y ^^ b)) = ((z ^^ c) ^^ (w ^^ f)) →
      ((x ^^ y) = (z ^^ w) ↔ (a ^^ b) = (c ^^ f)) := by decide
  apply (calcBit _ _ _ _ _ _ _ _ e).trans
  unfold twist alt balanced
  generalize side i = u
  generalize side j = v
  generalize side k = w
  generalize side l = x
  cases u <;> cases v <;> cases w <;> cases x <;> simp [eq_comm]

theorem one_path (o : Reverse d) (h : Six d) : flat d 0 3 1 4 ↔ balanced d := by
  exact (defect o h 0 3 1 4 (by decide)).trans
    ⟨fun e => e (by unfold alt; decide),fun e _ => e⟩

theorem all_paths (o : Reverse d) (h : Six d) : PathsAgree d ↔ flat d 0 3 1 4 :=
  ⟨fun e => e 0 3 1 4 (by decide),
    fun e i j k l a => (defect o h i j k l a).mpr (fun _ => (one_path o h).mp e)⟩

/-- A permutation of sites, lifting to the two readings over each edge by
    a possible reversal. The reference operation is directed concatenation. -/
def Exchange (d : Rule) := ∃ (f : Site → Site) (s : Names),
  (∀ i j, f i = f j → i = j) ∧ (∀ i, side (f i) = !side i) ∧
  (∀ i j, s i j = s j i) ∧
  ∀ i j k, Tri i j k →
    (d i j k ^^ s i k) = (s i j ^^ s j k ^^ d (f i) (f j) (f k))

theorem exchange_needs (o : Reverse d) (h : Six d) (e : Exchange d) : balanced d := by
  obtain ⟨f,s,inj,opp,sym,eq⟩ := e
  have a := eq 0 1 3 (by decide)
  have b := eq 0 3 1 (by decide)
  rw [sym 3 1] at b
  have ne (i j : Site) (n : i ≠ j) : f i ≠ f j := fun t => n (inj i j t)
  have r : choice d false = err d (f 0) (f 1) (f 3) :=
    (show ∀ x y z w a b c : Bool, (x ^^ c) = (a ^^ b ^^ z) →
      (y ^^ a) = (c ^^ b ^^ w) → (x ^^ y) = (z ^^ w) by decide) _ _ _ _ _ _ _ a b
  rw [ticks o h _ _ _ ⟨ne 0 1 (by decide),ne 0 3 (by decide),ne 1 3 (by decide)⟩,
      opp 0,opp 1,opp 3,ite_eq_right (by decide : (!side 1) ≠ (!side 3))] at r
  exact r

def opposite (i : Site) : Site := i + 3

theorem exchange_of_balanced (o : Reverse d) (h : Six d) (b : balanced d) : Exchange d := by
  have inj : ∀ i j, opposite i = opposite j → i = j := by decide +kernel
  have opp : ∀ i, side (opposite i) = !side i := by decide +kernel
  have ne (i j : Site) (n : i ≠ j) : opposite i ≠ opposite j := fun e => n (inj i j e)
  obtain ⟨sym,eq⟩ := normal o h
  refine ⟨opposite,fun i j => names d i j ^^ names d (opposite i) (opposite j),
      inj,opp,?_,?_⟩
  · intro i j
    dsimp only
    rw [sym i j,sym (opposite i) (opposite j)]
  intro i j k a
  have keep : twist (choice d) (opposite i) (opposite j) (opposite k) = twist (choice d) i j k := by
    unfold twist
    rw [opp,opp,opp]
    generalize side i = x
    generalize side j = y
    generalize side k = z
    unfold balanced at b
    cases x <;> cases y <;> cases z <;> simp [b]
  rw [eq i j k a,eq _ _ _ ⟨ne _ _ a.1,ne _ _ a.2.1,ne _ _ a.2.2⟩,keep]
  exact (show ∀ p x y z a b c : Bool,
    ((p ^^ (x ^^ y ^^ z)) ^^ (z ^^ c)) = ((x ^^ a) ^^ (y ^^ b) ^^ (p ^^ (a ^^ b ^^ c)))
    by decide) _ _ _ _ _ _ _

theorem exchange_iff (o : Reverse d) (h : Six d) : Exchange d ↔ PathsAgree d :=
  (show Exchange d ↔ balanced d from ⟨exchange_needs o h,exchange_of_balanced o h⟩).trans
    ((all_paths o h).trans (one_path o h)).symm

#print axioms defect
#print axioms one_path
#print axioms all_paths
#print axioms exchange_needs
#print axioms exchange_of_balanced
#print axioms exchange_iff
end Axial
