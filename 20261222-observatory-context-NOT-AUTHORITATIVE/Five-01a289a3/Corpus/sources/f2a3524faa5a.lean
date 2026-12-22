import Obelisk.Recovery
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Operational
open Finset
variable {V : Type} [DecidableEq V]
structure Net (V : Type) where
  l : V → V
  r : V → V
  left : ∀ i, l i ≠ i
  right : ∀ i, r i ≠ i
  sep : ∀ i, l i ≠ r i

variable (N : Net V)
def row (i : V) : Finset V := {i,N.l i,N.r i}
def valid (x : V → Bool) (i : V) := x i = (x (N.l i) != x (N.r i))
def state (x : V → Bool) := ∀ i, valid N x i
def free (P : Finset V) := ∀ z : V → Bool, ∃ x, state N x ∧ ∀ i ∈ P, x i = z i
def preserves (P : Finset V) := ∀ x, (∀ i ∉ P, valid N x i) → state N x
def uniqueRows := ∀ i j, (∀ x, state N x → x i = x j) → i = j
def active := ∀ i, ∃ x, state N x ∧ x i = true
def uses (i j : V) := N.l i = j ∨ N.r i = j

omit [DecidableEq V] in
theorem pairLaw (u : uniqueRows N) {i j k : V} (h : uses N i j)
    (eq : ∀ x, state N x → x j = (x i != x k)) : uses N i k := by
  rcases h with h|h
  · right
    apply u
    intro x s
    have a := s i
    unfold valid at a
    rw [h] at a
    have b := eq x s
    revert a b
    cases x i <;> cases x j <;> cases x k <;> cases x (N.r i) <;> decide
  · left
    apply u
    intro x s
    have a := s i
    unfold valid at a
    rw [h] at a
    have b := eq x s
    revert a b
    cases x i <;> cases x j <;> cases x k <;> cases x (N.l i) <;> decide

variable [Fintype V]
def col (i : V) := univ.filter (fun j => i ∈ row N j)
theorem cmem (i j : V) : j ∈ col N i ↔ i = j ∨ uses N j i := by
  simp [col,row,uses,eq_comm]

theorem obstruction {i : V} {P : Finset V} (sub : col N i ⊆ P) :
    ¬ preserves N P := by
  let x := fun j => decide (j = i)
  have h : ∀ j ∉ P, valid N x j := by
    intro j hj
    have out : j ∉ col N i := fun e => hj (sub e)
    rw [cmem] at out
    simp only [uses,not_or] at out
    simp [valid,x,Ne.symm out.1,out.2.1,out.2.2]
  intro good
  have b := good x h i
  simp [valid,x,N.left i,N.right i] at b

theorem total : ∑ i, (col N i).card = ∑ _ : V, 3 := by
  have a (i : V) : (col N i).card = ∑ j : V, if i ∈ row N j then 1 else 0 := by
    rw [← sum_filter]; simp [col]
  simp_rw [a]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  have h (s : Finset V) : (∑ j : V, if j ∈ s then 1 else 0) = s.card := by simp
  rw [h]
  simp [row,N.sep i,Ne.symm (N.left i),Ne.symm (N.right i)]

end Operational

namespace Operational
open Finset
variable {V : Type} [DecidableEq V] [Fintype V] (N : Net V)

def dep (s : Finset V) := s.Nonempty ∧
  ∀ x, state N x → (∑ i ∈ s, (x i).toNat) % 2 = 0

def shielded := ∀ i, ∃ s ⊆ col N i, dep N s

omit [Fintype V] [DecidableEq V] in
theorem minThree (u : uniqueRows N) (a : active N) {s} (d : dep N s) : 3 ≤ s.card := by
  classical
  have pos := card_pos.mpr d.1
  by_contra! small
  rcases (show s.card = 1 ∨ s.card = 2 by omega) with h | h
  · obtain ⟨i,rfl⟩ := card_eq_one.mp h
    obtain ⟨x,sx,e⟩ := a i
    simpa [e] using d.2 x sx
  · obtain ⟨i,j,ne,rfl⟩ := card_eq_two.mp h
    apply ne
    apply u
    intro x sx
    have h := d.2 x sx
    cases f : x i <;> cases g : x j <;> simp_all

theorem balanced (u : uniqueRows N) (a : active N) (b : shielded N) (i : V) :
    (col N i).card = 3 ∧ dep N (col N i) := by
  have low (j : V) : 3 ≤ (col N j).card := by
    obtain ⟨s,sub,d⟩ := b j
    exact (minThree N u a d).trans (card_le_card sub)
  have e : (col N i).card = 3 := by
    by_contra ne
    have bad : (∑ _ : V, 3) < ∑ j, (col N j).card :=
      sum_lt_sum (fun j _ => low j) ⟨i,mem_univ _,lt_of_le_of_ne (low i) (Ne.symm ne)⟩
    rw [total] at bad
    exact (lt_irrefl _ bad)
  obtain ⟨s,sub,d⟩ := b i
  have eq := eq_of_subset_of_card_le sub (e.le.trans (minThree N u a d))
  exact ⟨e,eq ▸ d⟩

theorem consumers (u : uniqueRows N) (a : active N) (b : shielded N) {i j : V}
    (h : uses N j i) :
    ∃ k, uses N k i ∧ k ≠ j ∧ (∀ x, state N x → x i = (x j != x k)) := by
  have e : i ≠ j := by
    rintro rfl
    rcases h with h|h
    · exact N.left _ h
    · exact N.right _ h
  obtain ⟨size,d⟩ := balanced N u a b i
  have mi : i ∈ col N i := (cmem N i i).mpr (Or.inl rfl)
  have mj : j ∈ col N i := (cmem N i j).mpr (Or.inr h)
  have sub : ({i,j} : Finset V) ⊆ col N i := by simp only [insert_subset_iff,singleton_subset_iff]; exact ⟨mi,mj⟩
  have strict : ({i,j} : Finset V) ⊂ col N i := by
    refine ⟨sub, fun rev => ?_⟩
    have := card_le_card rev
    simp [e,size] at this
  obtain ⟨k,mk,out⟩ := exists_of_ssubset strict
  simp at out
  have ki := out.1
  have kj := out.2
  have eq : ({k,i,j} : Finset V) = col N i := by
    apply eq_of_subset_of_card_le
    · rw [insert_subset_iff]; exact ⟨mk,sub⟩
    · simp [size,ki,kj,e]
  refine ⟨k, ((cmem N i k).mp mk).resolve_left (Ne.symm ki),kj,?_⟩
  intro x sx
  have law := d.2 x sx
  rw [← eq] at law
  simp [ki,kj,e] at law
  revert law
  cases x i <;> cases x j <;> cases x k <;> decide
end Operational

namespace Operational
variable {V : Type} [DecidableEq V] [Fintype V] (N : Net V)

theorem reciprocal (u : uniqueRows N) (a : active N) (b : shielded N)
    {i j : V} (h : uses N j i) : uses N i j := by
  obtain ⟨k,ki,_,eq⟩ := consumers N u a b h
  have kj := pairLaw N u ki (k:=j) (by
    intro x s
    rw [eq x s]
    cases x j <;> cases x k <;> rfl)
  obtain ⟨z,zj,_,law⟩ := consumers N u a b kj
  have iz : i = z := by
    apply u
    intro x s
    rw [eq x s,law x s]
    cases x k <;> cases x z <;> rfl
  exact iz.symm ▸ zj

theorem triangle (u : uniqueRows N) (a : active N) (b : shielded N)
    {i j : V} (h : uses N j i) : row N i = row N j := by
  obtain ⟨k,ki,kj,eq⟩ := consumers N u a b h
  have jk := pairLaw N u h eq
  have ij := reciprocal N u a b h
  have ik := reciprocal N u a b ki
  have ne : i ≠ j := by
    rintro rfl
    exact h.elim (N.left _) (N.right _)
  have nk : k ≠ i := by
    rintro rfl
    exact ki.elim (N.left _) (N.right _)
  ext v
  simp only [row,Finset.mem_insert,Finset.mem_singleton]
  unfold uses at ij ik jk h
  grind

-- Any reading basis containing the column can realize the single-site
-- pattern on it. After clamping, both that state and the isolated flip fit.
theorem collision {i : V} {P : Finset V} (sub : col N i ⊆ P) (h : free N P) :
    ¬ (∃ decode : {y : (P → Bool) // ∃ x : {v // ∀ j ∉ P, valid N v j},
          (fun j : P => x.val j) = y} → (V → Bool),
        ∀ x : {v // ∀ j ∉ P, valid N v j},
          decode ⟨fun j => x.val j,x,rfl⟩ = x.val) := by
  let read := fun x : {v // ∀ j ∉ P, valid N v j} => fun j : P => x.val j
  intro dec
  have same := (Obelisk.recovery_iff_constant_on_fibres read Subtype.val).mp dec
  apply obstruction N sub
  intro x ok
  obtain ⟨y,s,eq⟩ := h x
  have e : y = x := same ⟨y,fun j _ => s j⟩ ⟨x,ok⟩ (funext fun j => eq j j.property)
  exact e ▸ s
end Operational

namespace Operational
variable {V : Type} [DecidableEq V] (N : Net V)
def kept (P : Finset V) (x : V → Bool) := ∀ j ∉ P, valid N x j
def forces (P : Finset V) (i : V) :=
  ∀ x y, kept N P x → kept N P y → x i ≠ y i →
    (∀ j ∈ P, j ≠ i → x j = y j) → ∃ j ∉ P, x j ≠ y j

theorem actualEffect {i} {P : Finset V} (hp : i ∈ P) :
    forces N P i ↔ ∃ j ∉ P, uses N j i := by
  classical
  constructor
  · intro f
    by_contra! none
    let on := fun j => decide (j = i)
    have steady : kept N P on := by
      intro j out
      have ne : j ≠ i := fun e => out (e.symm ▸ hp)
      have inputs := none j out
      simp only [uses,not_or] at inputs
      simp [valid,on,ne,inputs.1,inputs.2]
    obtain ⟨j,out,diff⟩ := f on (fun _ => false) steady
      (by intro j _; rfl) (by simp [on]) (by intro j _ ne; simp [on,ne])
    have ne : j ≠ i := fun e => out (e.symm ▸ hp)
    exact diff (by simp [on,ne])
  · rintro ⟨j,out,h⟩ x y sx sy flip agree
    by_contra! never
    have all (k : V) (ne : k ≠ i) : x k = y k := by
      by_cases hk : k ∈ P
      · exact agree k hk ne
      · exact never k hk
    have eq := never j out
    rw [sx j out,sy j out] at eq
    rcases h with l|r
    · have ne : N.r j ≠ i := by rw [← l]; exact Ne.symm (N.sep j)
      rw [l,all _ ne] at eq
      apply flip
      revert eq
      cases x i <;> cases y i <;> cases y (N.r j) <;> decide
    · have ne : N.l j ≠ i := by rw [← r]; exact N.sep j
      rw [r,all _ ne] at eq
      apply flip
      revert eq
      cases x i <;> cases y i <;> cases y (N.l j) <;> decide

theorem forcedFromControl (P : Finset V) (h : preserves N P) {i} (p : i ∈ P) :
    forces N P i := by
  classical
  rw [actualEffect N p]
  by_contra! none
  let on := fun j => decide (j = i)
  have sol : state N on := by
    apply h
    intro j out
    have ne : j ≠ i := fun e => out (e.symm ▸ p)
    have inputs := none j out
    simp only [uses,not_or] at inputs
    simp [valid,on,ne,inputs.1,inputs.2]
  have bad := sol i
  simp [valid,on,N.left i,N.right i] at bad
end Operational
