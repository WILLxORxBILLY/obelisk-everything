import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Tactic.Abel

namespace Obelisk.Pack
variable {V : Type} [AddCommGroup V]

def sums : List (Set V) → Set V
  | [] => {0}
  | a :: l => {z | ∃ x ∈ a, ∃ y ∈ sums l, x+y=z}

def cut (C R : Set V) := {u | ∀ r ∈ R, r+u ∈ C}

theorem step (C R : Set V) (l : List (Set V)) :
    sums (R::l) ⊆ C ↔ sums l ⊆ cut C R := by
  constructor
  · intro h y hy x hx
    exact h ⟨x,hx,y,hy,rfl⟩
  · intro h z hz
    obtain ⟨x,hx,y,hy,rfl⟩ := hz
    exact h hy x hx

theorem commute (C R S : Set V) : cut (cut C R) S = cut (cut C S) R := by
  ext u
  change (∀ s ∈ S, ∀ r ∈ R, r+(s+u) ∈ C) ↔ (∀ r ∈ R, ∀ s ∈ S, s+(r+u) ∈ C)
  constructor
  · intro h r hr s hs
    rw [add_left_comm]
    exact h s hs r hr
  · intro h s hs r hr
    rw [add_left_comm]
    exact h r hr s hs

def six (e : V) (R : Set V) : Prop :=
  ∃ a b c d f : V, a+b+c+d+f=e ∧ R={0,a,b,c,d,f}

def search (e : V) : ℕ → Set V → Prop
  | 0,C => 0 ∈ C
  | n+1,C => ∃ R, six e R ∧ R ⊆ C ∧ search e n (cut C R)

theorem origin {e : V} {l : List (Set V)} (h : ∀ R ∈ l, six e R) : 0 ∈ sums l := by
  induction l with
  | nil => exact rfl
  | cons R l ih =>
    simp only [List.forall_mem_cons] at h
    have m : (0 : V) ∈ R := by
      obtain ⟨a,b,c,d,f,_,rfl⟩ := h.1
      exact Or.inl rfl
    exact ⟨0,m,0,ih h.2,add_zero _⟩

theorem exactSearch (e : V) (n : ℕ) (C : Set V) : search e n C ↔
    ∃ l : List (Set V), l.length = n ∧ (∀ R ∈ l, six e R) ∧ sums l ⊆ C := by
  induction n generalizing C with
  | zero =>
    simp [search,sums]
    exact ⟨fun h _ hx => (show _ = (0 : V) from hx).symm ▸ h,fun h => h rfl⟩
  | succ n ih =>
    constructor
    · rintro ⟨R,hR,_,h⟩
      obtain ⟨l,hl,hb,hs⟩ := (ih _).mp h
      exact ⟨R::l,by simp [hl],List.forall_mem_cons.mpr ⟨hR,hb⟩,(step _ _ _).mpr hs⟩
    · rintro ⟨l,hl,hb,hs⟩
      cases l with
      | nil => simp at hl
      | cons R l =>
        simp only [List.length_cons,Nat.succ.injEq] at hl
        simp only [List.forall_mem_cons] at hb
        have h := (step _ _ _).mp hs
        refine ⟨R,hb.1,?_,(ih _).mpr ⟨l,hl,hb.2,h⟩⟩
        intro x hx
        simpa using h (origin hb.2) x hx

theorem packedFour (C R : Set V) (twice : ∀ x : V, x+x=0)
    {a b c d e x y : V} (odd : a+b+c+d=e)
    (disjoint : ∀ u ∈ C, u+e ∉ C) (hx : x ∈ cut C R) (hy : y ∈ cut C R)
    (hc : c ∈ R) (hd : d ∈ R) : a+x ≠ b+y := by
  intro h
  have yy : y=a+x+b := by rw [h,add_right_comm,twice,zero_add]
  have m : c+x+e=d+y := by
    rw [yy,← odd]
    calc
      c+x+(a+b+c+d) = c+c+(d+(a+x+b)) := by abel
      _ = _ := by rw [twice,zero_add]
  apply disjoint _ (hx c hc)
  rw [m]
  exact hy d hd

theorem independentBits (t c r x : ℕ) (needs : c+3 ≤ t) (paid : t ≤ r+x)
    (dims : c=r+47) : 50 ≤ x := by omega


theorem third (h u c v m eps delta : Bool) :
    let g := (h ^^ u) && c
    let d := m ^^ (delta && u)
    ((g ^^ v ^^ (eps && h)) && (m ^^ (delta && h))) =
      ((h && c && d) ^^ (u && c && d) ^^ (delta && u && c) ^^
       (delta && h && c) ^^ (v && m) ^^ (delta && h && v) ^^
       (eps && h && m) ^^ (eps && delta && h)) := by
  decide +revert

theorem independentSecond (h g u v : Bool) :
    ((h ^^ u) && (g ^^ v)) = ((h && g) ^^ (u && g) ^^ (h && v) ^^ (u && v)) := by
  decide +revert

theorem disjointPair (a b : Bool) (hd : (a && b) = false)
    (ha : a = b) : a = false ∧ b = false := by
  cases a <;> cases b <;> simp_all

#print axioms step
#print axioms commute
#print axioms origin
#print axioms exactSearch
#print axioms packedFour
#print axioms independentBits
#print axioms third
#print axioms independentSecond
#print axioms disjointPair
end Obelisk.Pack
