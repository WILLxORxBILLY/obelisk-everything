import Std
set_option autoImplicit false
namespace Obligation
variable {X I C : Type}
-- The comparison matrix may depend on which realization x belongs to.
structure Contact (X I C : Type) where
  bit : X → I → Bool
  edge : X → I → I → Bool
  turn : I → X → X
  record : X → C
  silent : ∀ x i, bit x i = false → turn i x = x
  write : ∀ x i j, bit (turn i x) j = (bit x j ^^ (bit x i && edge x i j))
  fixed : ∀ x i j k, edge (turn i x) j k = edge x j k
  reuse : ∀ x y i, record x = record y → record (turn i x) = record (turn i y)
  connected : ∀ x (P : I → Prop), (∀ i j, P i → edge x i j = true → P j) →
    ∀ i j, P i → P j

variable (A : Contact X I C)
def Mixed (c : C) (i : I) : Prop :=
  (∃ x, A.record x = c ∧ A.bit x i = true) ∧
  (∃ y, A.record y = c ∧ A.bit y i = false)

theorem unseen {c : C} {i : I} (h : Mixed A c i) (z : X) (hz : A.record z = c) :
    A.record (A.turn i z) = c := by
  obtain ⟨y,hy,byi⟩ := h.2
  rw [A.reuse z y i (hz.trans hy.symm), A.silent y i byi, hy]

-- Within a fixed world we can propagate ambiguity. The silent witness
-- may belong to another world.
def Vary (x : X) (i : I) : Prop :=
  (∃ z, A.record z = A.record x ∧ A.edge z = A.edge x ∧ A.bit z i = true) ∧
  (∃ y, A.record y = A.record x ∧ A.bit y i = false)
theorem spread (x : X) (i j : I) (v : Vary A x i) (e : A.edge x i j = true) :
    Vary A x j := by
  obtain ⟨⟨z,hz,gz,bz⟩,neg⟩ := v
  have h := unseen A (i:=i) ⟨⟨z,hz,bz⟩,neg⟩ z hz
  have g : A.edge (A.turn i z) = A.edge x := by
    funext a b
    rw [A.fixed,gz]
  have b := A.write z i j
  rw [bz,gz,e] at b
  cases hj : A.bit z j with
  | false =>
    rw [hj] at b
    exact ⟨⟨_,h,g,b⟩,⟨z,hz,hj⟩⟩
  | true =>
    rw [hj] at b
    exact ⟨⟨z,hz,gz,hj⟩,⟨_,h,b⟩⟩

-- No selection function or output map. A mixed bit makes the whole
-- record fixed. The proof of this lemma needs only the turn equations,
-- connectedness, and compatibility, even when liveness is dropped.
theorem freezes (x y : X) (i : I) (h : A.record x = A.record y)
    (p : A.bit x i = true) (n : A.bit y i = false) :
    ∀ j, A.record (A.turn j x) = A.record x := by
  have v : Vary A x i := ⟨⟨x,rfl,rfl,p⟩,⟨y,h.symm,n⟩⟩
  intro j
  obtain ⟨⟨z,hz,_,bz⟩,neg⟩ := A.connected x (Vary A x) (spread A x) i j v
  exact unseen A (i:=j) ⟨⟨z,hz,bz⟩,neg⟩ x rfl

variable (live : ∀ x, ∃ i, A.record (A.turn i x) ≠ A.record x)
include live
theorem excludes (x y : X) (i : I) (h : A.record x = A.record y)
    (p : A.bit x i = true) (n : A.bit y i = false) : False := by
  obtain ⟨j,hj⟩ := live x
  exact hj (freezes A x y i h p n j)

theorem recover (x y : X) (h : A.record x = A.record y) : A.bit x = A.bit y := by
  funext i
  cases p : A.bit x i <;> cases n : A.bit y i
  · rfl
  · exact False.elim (excludes A live y x i h.symm n p)
  · exact False.elim (excludes A live x y i h p n)
  · rfl

theorem changed (x : X) (i : I) (link : ∃ j, A.edge x i j = true) :
    A.bit x i = true ↔ A.record (A.turn i x) ≠ A.record x := by
  constructor
  · intro b he
    obtain ⟨j,hj⟩ := link
    have h := congrFun (recover A live _ _ he) j
    rw [A.write,b,hj] at h
    cases t : A.bit x j <;> simp [t] at h
  · intro hn
    cases b : A.bit x i with
    | true => rfl
    | false => exact False.elim (hn (congrArg A.record (A.silent x i b)))

omit live
-- To recover a row in both worlds, transport a pair of equal records.
def PairAt (x y : X) (i : I) : Prop :=
  ∃ z w, A.record z = A.record w ∧ A.edge z = A.edge x ∧ A.edge w = A.edge y ∧ A.bit z i = true

theorem onward (x y : X) (i j : I) (p : PairAt A x y i) (e : A.edge x i j = true) :
    PairAt A x y j := by
  obtain ⟨z,w,h,g,k,b⟩ := p
  cases t : A.bit z j with
  | true => exact ⟨z,w,h,g,k,t⟩
  | false =>
    refine ⟨A.turn i z,A.turn i w,A.reuse z w i h,?_,?_,?_⟩
    · funext a d; rw [A.fixed,g]
    · funext a d; rw [A.fixed,k]
    · rw [A.write,t,b,g,e]; rfl

include live
theorem wiring (x y : X) (h : A.record x = A.record y) : A.edge x = A.edge y := by
  funext i j
  obtain ⟨k,hk⟩ := live x
  have b0 : A.bit x k = true := by
    cases t : A.bit x k with
    | true => rfl
    | false => exact False.elim (hk (congrArg A.record (A.silent x k t)))
  have p : PairAt A x y k := ⟨x,y,h,rfl,rfl,b0⟩
  obtain ⟨z,w,hz,g,k,b⟩ := A.connected x (PairAt A x y) (onward A x y) _ i p
  have u := recover A live z w hz
  have v := congrFun (recover A live _ _ (A.reuse z w i hz)) j
  rw [A.write,A.write,← u,b,g,k] at v
  cases t : A.bit z j <;> simpa [t] using v
#print axioms freezes
#print axioms recover
#print axioms changed
#print axioms wiring
end Obligation
