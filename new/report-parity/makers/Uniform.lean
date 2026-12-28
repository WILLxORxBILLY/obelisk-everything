import Balance

/-! Lifted transitivity also kills the remaining triangle sign obstruction. -/
namespace Balance
open Paths Axial
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
variable {d : Rule}

theorem lifted_path {f : Site ≃ Site} {s : Names} (h : Lift d f s)
    (i j k l : Site) (a : Four i j k l) : flat d i j k l ↔ flat d (f i) (f j) (f k) (f l) := by
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := a
  have key : ∀ x y u v r q a b c : Bool,
      (x ^^ r) = (a ^^ b ^^ u) → (y ^^ q) = (r ^^ c ^^ v) →
      (x ^^ y ^^ q) = (a ^^ b ^^ c ^^ (u ^^ v)) := by
    decide
  have left := key _ _ _ _ _ _ _ _ _ (h.2 i j k ⟨ij,ik,jk⟩) (h.2 i k l ⟨ik,il,kl⟩)
  have right := key _ _ _ _ _ _ _ _ _ (h.2 j k l ⟨jk,jl,kl⟩)
    (show (d i j l ^^ s i l) = (s j l ^^ s i j ^^ d (f i) (f j) (f l)) by
      rw [Bool.xor_comm (s j l) (s i j)]; exact h.2 i j l ⟨ij,il,jl⟩)
  exact (show ∀ x y z w q a b c : Bool, (x ^^ q) = (a ^^ b ^^ c ^^ z) →
    (y ^^ q) = (b ^^ c ^^ a ^^ w) → (x = y ↔ z = w) by decide) _ _ _ _ _ _ _ _ left right

def Outside (u v i j k l : Site) := u ≠ v ∧ (u ≠ i ∧ u ≠ j ∧ u ≠ k ∧ u ≠ l) ∧
    (v ≠ i ∧ v ≠ j ∧ v ≠ k ∧ v ≠ l)

theorem outside_exists : ∀ i j k l, Four i j k l → ∃ u v, Outside u v i j k l := by
  unfold Outside
  decide +kernel

theorem corners (o : Reverse d) (t : Transitive d) (i j k l : Site) (a : Four i j k l)
    (h : ¬flat d i j k l) : ¬flat d j i k l ∧ ¬flat d i k j l ∧ ¬flat d i j l k := by
  have flip (x y z : Site) (b : Tri x y z) : d y x z = d x y z := by
    rw [o y x z ⟨b.1.symm,b.2.2,b.2.1⟩,cyclic o t z x y ⟨b.2.1.symm,b.2.2.symm,b.1⟩,
      o z y x ⟨b.2.2.symm,b.2.1.symm,b.1.symm⟩]
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := a
  unfold flat at *
  rw [flip i j k ⟨ij,ik,jk⟩,flip i j l ⟨ij,il,jl⟩,cyclic o t i k j ⟨ik,ij,jk.symm⟩,
      flip j k l ⟨jk,jl,kl⟩,cyclic o t i l k ⟨il,ik,kl.symm⟩,cyclic o t j l k ⟨jl,jk,kl.symm⟩]
  exact (show ∀ a b c f : Bool, (a ^^ b) ≠ (c ^^ f) →
    (a ^^ c) ≠ (b ^^ f) ∧ (a ^^ f) ≠ (c ^^ b) ∧ (f ^^ b) ≠ (c ^^ a)
    by decide) _ _ _ _ h

/-- Sort the four sites by adjacent swaps, which preserve the equation. -/
abbrev Q4 := Site × Site × Site × Site
def F (d : Rule) (p : Q4) := Four p.1 p.2.1 p.2.2.1 p.2.2.2 ∧ ¬flat d p.1 p.2.1 p.2.2.1 p.2.2.2
def a1 (p : Q4) : Q4 := if p.1 < p.2.1 then p else (p.2.1,p.1,p.2.2)
def a2 (p : Q4) : Q4 := if p.2.1 < p.2.2.1 then p else (p.1,p.2.2.1,p.2.1,p.2.2.2)
def a3 (p : Q4) : Q4 := if p.2.2.1 < p.2.2.2 then p else (p.1,p.2.1,p.2.2.2,p.2.2.1)
def sort4 (p : Q4) := a2 (a3 (a1 (a2 (a3 (a1 p)))))

theorem swap_all (o : Reverse d) (t : Transitive d) (p : Q4) (h : F d p) :
    F d (a1 p) ∧ F d (a2 p) ∧ F d (a3 p) := by
  obtain ⟨i,j,k,l⟩ := p
  have e := corners o t i j k l h.1 h.2
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := h.1
  refine ⟨?_,?_,?_⟩
  · unfold a1; split
    · exact h
    exact ⟨⟨⟨ij.symm,jk,ik⟩,jl,il,kl⟩,e.1⟩
  · unfold a2; split
    · exact h
    exact ⟨⟨⟨ik,ij,jk.symm⟩,il,kl,jl⟩,e.2.1⟩
  · unfold a3; split
    · exact h
    exact ⟨⟨⟨ij,il,jl⟩,ik,jk,kl.symm⟩,e.2.2⟩

theorem sorted (o : Reverse d) (t : Transitive d) (p : Q4) (h : F d p) : F d (sort4 p) := by
  have b := (swap_all o t p h).1
  have c := (swap_all o t _ b).2.2
  have e := (swap_all o t _ c).2.1
  have f := (swap_all o t _ e).1
  have g := (swap_all o t _ f).2.2
  exact (swap_all o t _ g).2.1

def remaining (r : Site) : Q4 :=
  match r.val with
  | 0 => (1,2,3,4)
  | 1 => (0,2,3,4)
  | 2 => (0,1,3,4)
  | 3 => (0,1,2,4)
  | _ => (0,1,2,3)

theorem identify : ∀ r i j k l, Four i j k l → Outside r 5 i j k l →
    sort4 (i,j,k,l) = remaining r := by
  unfold Outside
  decide +kernel

set_option synthInstance.maxSize 4096 in
theorem parity (h : ∀ r, r ≠ 5 → F d (remaining r)) : False := by
  exact (show ∀ a b c d e f g h i j : Bool, (g ^^ i) ≠ (j ^^ h) → (d ^^ f) ≠ (j ^^ e) →
    (b ^^ f) ≠ (i ^^ c) → (a ^^ e) ≠ (h ^^ c) → (a ^^ d) ≠ (g ^^ b) → False
    by decide +kernel)
    (d 0 1 2) (d 0 1 3) (d 0 1 4) (d 0 2 3) (d 0 2 4) (d 0 3 4)
    (d 1 2 3) (d 1 2 4) (d 1 3 4) (d 2 3 4)
    (h 0 (by decide)).2 (h 1 (by decide)).2 (h 2 (by decide)).2
    (h 3 (by decide)).2 (h 4 (by decide)).2

theorem all_flat (o : Reverse d) (t : Transitive d) : PathsAgree d := by
  intro i j k l a
  by_contra bad
  obtain ⟨u,v,uv,U,V⟩ := outside_exists i j k l a
  apply parity (d := d)
  intro r r5
  obtain ⟨f,s,h,p⟩ := t u v r 5 uv r5
  have q : Four (f i) (f j) (f k) (f l) := by simpa [Four,Tri] using a
  have miss (x : Site) (e : x ≠ i ∧ x ≠ j ∧ x ≠ k ∧ x ≠ l) :
      f x ≠ f i ∧ f x ≠ f j ∧ f x ≠ f k ∧ f x ≠ f l := by simpa using e
  have m : Outside r 5 (f i) (f j) (f k) (f l) := by
    refine ⟨r5,?_⟩
    rcases p with ⟨x,y⟩|⟨x,y⟩
    · rw [← x,← y]; exact ⟨miss u U,miss v V⟩
    · rw [← x,← y]; exact ⟨miss v V,miss u U⟩
  rw [← identify r _ _ _ _ q m]
  exact sorted o t _ ⟨q,fun e => bad ((lifted_path h _ _ _ _ a).mpr e)⟩

def flipName (d : Rule) (i j : Site) :=
  if i = 0 ∨ j = 0 then false else d i j 0

theorem uniform (o : Reverse d) (t : Transitive d) :
    (∀ i j, flipName d i j = flipName d j i) ∧ Directed d (flipName d) := by
  constructor
  · intro i j
    unfold flipName
    by_cases i0 : i = 0
    · simp [i0]
    by_cases j0 : j = 0
    · simp [j0]
    by_cases eq : i = j
    · subst j; rfl
    simp only [i0,j0,or_self,↓reduceIte]
    rw [cyclic o t i j 0 ⟨eq,i0,j0⟩,o i 0 j ⟨i0,eq,Ne.symm j0⟩,
        cyclic o t j 0 i ⟨j0,Ne.symm eq,Ne.symm i0⟩]
  intro i j k a
  unfold coboundary flipName
  obtain ⟨ij,ik,jk⟩ := a
  by_cases i0 : i = 0
  · subst i
    simp [ij.symm,ik.symm]
    rw [cyclic o t 0 j k ⟨ij,ik,jk⟩,o 0 k j ⟨ik,ij,jk.symm⟩]
  by_cases j0 : j = 0
  · subst j; simpa [i0,jk.symm] using cyclic o t i 0 k ⟨ij,ik,jk⟩
  by_cases k0 : k = 0
  · subst k; simp [i0,j0]
  have e := all_flat o t i j k 0 ⟨⟨ij,ik,jk⟩,i0,j0,k0⟩
  simp only [i0,j0,k0,or_self,↓reduceIte]
  exact (show ∀ a b c f : Bool, (a ^^ b) = (c ^^ f) → a = (f ^^ c ^^ b)
    by decide) _ _ _ _ e

#print axioms lifted_path
#print axioms outside_exists
#print axioms corners
#print axioms swap_all
#print axioms sorted
#print axioms identify
#print axioms parity
#print axioms all_flat
#print axioms uniform
end Balance
