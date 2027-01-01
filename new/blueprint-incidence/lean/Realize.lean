import Path

/-!
Exact lifting from site observations on one Cartesian family to the path
criterion. The incoming bit is the XOR of the preceding signs. The final
running bit is observed. No restriction to independent probabilities is used.
-/
namespace Path28
variable {A B : Type}

structure Gate (A B : Type) where
  ok : Nat → A → Prop
  sign : Nat → A → Bool
  read : Nat → A → Bool → B
  stable : ∀ i x y s t, read i x s = read i y t ↔ read i x false = read i y (s ^^ t)
  possible : ∀ i, ∃ x, ok i x

abbrev Input (A : Type) := Nat → A

namespace Gate
variable (G : Gate A B) {n k : Nat}

def phase (u : Input A) : Nat → Bool
  | 0 => false
  | i+1 => phase u i ^^ G.sign i (u i)

def query (r : Bits) (u : Input A) : Nat → Bool
  | 0 => false
  | i+1 => query r u i ^^ (r i && G.sign i (u i))

def Seen (n : Nat) (u v : Input A) : Prop :=
  G.phase u n = G.phase v n ∧
  ∀ i, i < n → G.ok i (u i) ∧ G.ok i (v i) ∧
    G.read i (u i) (G.phase u i) = G.read i (v i) (G.phase v i)

def Covers (n : Nat) (r : Bits) : Prop :=
  ∀ u v, G.Seen n u v → G.query r u n = G.query r v n

def Step (i : Nat) (x y : A) (d e : Bool) : Prop :=
  G.ok i x ∧ G.ok i y ∧ G.read i x false = G.read i y d ∧
  e = ((d ^^ G.sign i x) ^^ G.sign i y)

def diff (i : Nat) (d e : Bool) : Prop := ∃ x y, G.Step i x y d e

theorem diff_zero (i : Nat) : G.diff i false false := by
  obtain ⟨x,hx⟩ := G.possible i
  exact ⟨x,x,hx,hx,rfl, by simp⟩

def delta (u v : Input A) (i : Nat) : Bool := G.phase u i ^^ G.phase v i

theorem step_delta (u v : Input A) (i : Nat) :
    G.delta u v (i+1) = (G.delta u v i ^^ G.sign i (u i) ^^ G.sign i (v i)) := by
  simp only [delta,phase]
  cases G.phase u i <;> cases G.phase v i <;>
    cases G.sign i (u i) <;> cases G.sign i (v i) <;> rfl

theorem sound (u v : Input A) (e : G.Seen n u v) :
    Accepts n G.diff (G.delta u v) := by
  refine ⟨rfl,by simp [delta,e.1],?_⟩
  intro i hi
  obtain ⟨h₁,h₂,h₃⟩ := e.2 i hi
  exact ⟨u i,v i,h₁,h₂,(G.stable _ _ _ _ _).mp h₃,G.step_delta u v i⟩

theorem complete (p : Bits) (a : Accepts n G.diff p) :
    ∃ u v, G.Seen n u v ∧ ∀ i, i ≤ n → G.delta u v i = p i := by
  classical
  have choices : ∀ i, ∃ x y, i < n → G.Step i x y (p i) (p (i+1)) := by
    intro i
    by_cases hi : i < n
    · obtain ⟨x,y,s⟩ := a.2.2 i hi
      exact ⟨x,y,fun _ => s⟩
    · obtain ⟨x,_⟩ := G.possible i
      exact ⟨x,x,fun h => False.elim (hi h)⟩
  let u := fun i => Classical.choose (choices i)
  have second : ∀ i, ∃ y, i < n → G.Step i (u i) y (p i) (p (i+1)) :=
    fun i => Classical.choose_spec (choices i)
  let v := fun i => Classical.choose (second i)
  have hv : ∀ i, i < n → G.Step i (u i) (v i) (p i) (p (i+1)) :=
    fun i => Classical.choose_spec (second i)
  have allD : ∀ i, i ≤ n → G.delta u v i = p i := by
    intro i b
    induction i with
    | zero => exact a.1.symm
    | succ i ih =>
      rw [step_delta, ih (by omega)]
      exact (hv i b).2.2.2.symm
  refine ⟨u,v,⟨?_,?_⟩,allD⟩
  · have e := (allD n (Nat.le_refl _)).trans a.2.1
    unfold delta at e
    cases s : G.phase u n <;> cases t : G.phase v n <;> simp_all
  · intro i hi
    obtain ⟨h₁,h₂,h₃,_⟩ := hv i hi
    refine ⟨h₁,h₂,(G.stable _ _ _ _ _).mpr ?_⟩
    rw [← allD i (by omega)] at h₃
    exact h₃

theorem xor_cancel (a b c d e f : Bool) :
    ((a ^^ b) ^^ (c && (d ^^ (d ^^ e ^^ f)))) =
      ((a ^^ (c && e)) ^^ (b ^^ (c && f))) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem query_delta (r p : Bits) (u v : Input A)
    (e : ∀ i, i ≤ k → G.delta u v i = p i) :
    acc r p k = (G.query r u k ^^ G.query r v k) := by
  induction k with
  | zero => rfl
  | succ i ih =>
    have hi : i ≤ i+1 := Nat.le_succ _
    rw [acc, ih (fun j b => e j (by omega)), query,query]
    unfold charge
    rw [← e i hi, ← e _ (Nat.le_refl _), step_delta]
    exact xor_cancel _ _ _ _ _ _

theorem exact (n : Nat) (r : Bits) : G.Covers n r ↔ Observable n G.diff r := by
  constructor
  · intro cov p a
    obtain ⟨u,v,h,z⟩ := G.complete p a
    rw [G.query_delta r p u v z,cov u v h]
    simp
  · intro o u v e
    have z := o _ (G.sound u v e)
    rw [G.query_delta r (G.delta u v) u v (fun _ _ => rfl)] at z
    cases s : G.query r u n <;> cases t : G.query r v n <;> simp_all

theorem exact_grouped (n : Nat) (r : Bits) :
    G.Covers n r ↔ Grouped n G.diff r :=
  (G.exact n r).trans (observable_iff_grouped (fun i _ => G.diff_zero i))

end Gate
end Path28

namespace Path28
/- Simultaneous passive observations plus any list of signed checkpoints.
   A checkpoint carries the incoming phase by XOR. -/
def shift (x : List Bool) (s : Bool) : List Bool := x.map (fun z => s ^^ z)

theorem shift_stable (x y : List Bool) (s t : Bool) :
    shift x s = shift y t ↔ shift x false = shift y (s ^^ t) := by
  induction x generalizing y with
  | nil => cases y <;> simp [shift]
  | cons a x ih =>
    cases y with
    | nil => simp [shift]
    | cons b y =>
      change ((s ^^ a) :: shift x s = (t ^^ b) :: shift y t) ↔
        ((false ^^ a) :: shift x false = ((s ^^ t) ^^ b) :: shift y (s ^^ t))
      rw [List.cons.injEq, List.cons.injEq, ih]
      cases a <;> cases b <;> cases s <;> cases t <;> simp

def signedGate {A B : Type} (ok : Nat → A → Prop)
    (q : Nat → A → Bool) (raw : Nat → A → B) (checks : Nat → A → List Bool)
    (possible : ∀ i, ∃ x, ok i x) : Gate A (B × List Bool) where
  ok := ok
  sign := q
  read i x s := (raw i x, shift (checks i x) s)
  stable i x y s t := by
    simp only [Prod.mk.injEq]
    rw [shift_stable]
  possible := possible

-- Collapsing all incoming history to the running sign is the key premise.
-- A non-Cartesian cross-copy restriction would invalidate the lifting theorem.
theorem signed_characterization {A B : Type} (ok : Nat → A → Prop)
    (q : Nat → A → Bool) (raw : Nat → A → B) (checks : Nat → A → List Bool)
    (possible : ∀ i, ∃ x, ok i x) (n : Nat) (r : Bits) :
    (signedGate ok q raw checks possible).Covers n r ↔
      Grouped n (signedGate ok q raw checks possible).diff r :=
  (signedGate ok q raw checks possible).exact_grouped n r
end Path28
