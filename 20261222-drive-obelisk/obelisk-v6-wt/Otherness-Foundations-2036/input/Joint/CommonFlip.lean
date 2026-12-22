import Init
/-! Only readable bits need to survive. Local updates may merge states.
An edge constraint holds for every allowed pair of local states. -/
set_option autoImplicit false
namespace Otherness.CommonFlip
variable {I S : Type}

theorem rectangle : ∀ a b c d : Bool,
    xor a b = xor c d ↔ xor a c = xor b d := by decide +kernel

theorem factor : ∀ a b k : Bool, xor a b = k ↔ b = xor a k := by decide +kernel

def UniqueBit (P : Bool → Prop) := ∃ k, P k ∧ ∀ l, P l → l = k

def Triangle (D : S → S → Bool) := ∀ x y z, xor (D x y) (D y z) = D x z

theorem anchored {D : S → S → Bool} (law : Triangle D) (r x y : S) :
    D x y = xor (D r x) (D r y) :=
  (factor _ _ _).mp (law r x y)

/-- A possibly different operation at each end. Neither injectivity,
surjectivity, nor invertibility of the operations is required. -/
theorem independent {D : S → S → Bool} (law : Triangle D) (r : S) (f g : S → S) :
    (∀ x y, D (f x) (g y) = D x y) ↔
    UniqueBit fun k => (∀ x, D r (f x) = xor (D r x) k) ∧
                  (∀ y, D r (g y) = xor (D r y) k) := by
  have eq (x y : S) : D (f x) (g y) = D x y ↔
      xor (D r x) (D r (f x)) = xor (D r y) (D r (g y)) := by
    rw [anchored law r (f x),anchored law r x,eq_comm,rectangle]
  constructor
  · intro keep
    have h (x y) := (eq x y).mp (keep x y)
    refine ⟨xor (D r r) (D r (g r)),⟨fun x => (factor _ _ _).mp (h x r),
      fun y => (factor _ _ _).mp ((h r y).symm.trans (h r r))⟩,?_⟩
    exact fun k hk => ((factor _ _ k).mpr (hk.2 r)).symm
  · rintro ⟨k,⟨hf,hg⟩,_⟩ x y
    exact (eq x y).mpr (((factor _ _ _).mpr (hf x)).trans ((factor _ _ _).mpr (hg y)).symm)

inductive Path (E : I → I → Prop) : I → I → Prop
| here (i) : Path E i i
| edge {i j} : E i j → Path E i j
| back {i j} : Path E i j → Path E j i
| join {i j k} : Path E i j → Path E j k → Path E i k

def Connected (E : I → I → Prop) := ∀ i j, Path E i j

theorem propagate {E : I → I → Prop} {u : I → Bool} (h : ∀ i j, E i j → u i = u j)
    {i j : I} (path : Path E i j) : u i = u j := by
  induction path with
  | here => rfl
  | edge e => exact h _ _ e
  | back _ ih => exact ih.symm
  | join _ _ a b => exact a.trans b

theorem fixed_graph {E : I → I → Prop} (conn : Connected E) (r : I) (a b : I → Bool) :
    (∀ i j, E i j → xor (a i) (a j) = xor (b i) (b j)) ↔
    UniqueBit fun k => ∀ i, b i = xor (a i) k := by
  constructor
  · intro h
    have e (i j) e := (rectangle _ _ _ _).mp (h i j e)
    refine ⟨xor (a r) (b r),fun i => (factor _ _ _).mp
      (propagate (u := fun x => xor (a x) (b x)) e (conn i r)),?_⟩
    exact fun k hk => ((factor _ _ k).mpr (hk r)).symm
  · rintro ⟨k,h,_⟩ i j _
    exact (rectangle _ _ _ _).mpr (((factor _ _ _).mpr (h i)).trans ((factor _ _ _).mpr (h j)).symm)

/-- One common bit for all vertices and all independent choices of
local inputs. A lone untested vertex must be excluded. -/
theorem local_graph {E : I → I → Prop} (conn : Connected E) (r s : I) (rs : E r s)
    (state : I → Type) (base : ∀ i, state i) (read : ∀ i, state i → Bool)
    (op : ∀ i, state i → state i)
    (keep : ∀ i j, E i j → ∀ x y,
      xor (read i x) (read j y) = xor (read i (op i x)) (read j (op j y))) :
    UniqueBit fun k => ∀ i x, read i (op i x) = xor (read i x) k := by
  let d (i : I) (x : state i) := xor (read i x) (read i (op i x))
  have e (i j) edge x y : d i x = d j y := (rectangle _ _ _ _).mp (keep i j edge x y)
  have common (i j) : d i (base i) = d j (base j) :=
    propagate (u := fun t => d t (base t)) (fun u v edge => e u v edge _ _) (conn i j)
  have incident (i : I) : ∃ j, E i j ∨ E j i := by
    have aux {u v : I} (path : Path E u v) :
        u = v ∨ (∃ j, E u j ∨ E j u) ∧ (∃ j, E v j ∨ E j v) := by
      induction path with
      | here => exact Or.inl rfl
      | edge h => exact Or.inr ⟨⟨_,Or.inl h⟩,⟨_,Or.inr h⟩⟩
      | back _ h => exact h.imp Eq.symm And.symm
      | join _ _ h g =>
        rcases h with h|h
        · exact h.symm ▸ g
        rcases g with g|g
        · exact Or.inr ⟨h.1,g ▸ h.2⟩
        exact Or.inr ⟨h.1,g.2⟩
    rcases aux (conn i r) with h|h
    · exact h.symm ▸ ⟨s,Or.inl rs⟩
    exact h.1
  refine ⟨d r (base r),?_,fun k hk => ((factor _ _ _).mpr (hk r (base r))).symm⟩
  intro i x
  apply (factor _ _ _).mp
  obtain ⟨j,h|h⟩ := incident i
  · exact (e _ _ h x (base j)).trans (common j r)
  · exact (e _ _ h (base j) x).symm.trans (common j r)

theorem fault (a b : I → Bool) (i j : I) :
    xor (a i) (a j) ≠ xor (b i) (b j) ↔ xor (a i) (b i) ≠ xor (a j) (b j) :=
  not_congr (rectangle _ _ _ _)

theorem one_anchor {E : I → I → Prop} (conn : Connected E) (r : I) (a b : I → Bool)
    (same : a r = b r)
    (keep : ∀ i j, E i j → xor (a i) (a j) = xor (b i) (b j)) : b = a := by
  obtain ⟨k,h,_⟩ := (fixed_graph conn r a b).mp keep
  have e := (factor _ _ _).mpr (h r)
  rw [same,Bool.xor_self] at e
  funext i
  rw [h i,← e,Bool.xor_false]

def forget (x : Bool × Bool) := (!x.1,false)

theorem hidden_loss :
    (∀ x y : Bool × Bool, xor (forget x).1 (forget y).1 = xor x.1 y.1) ∧
    forget (true,true) = forget (true,false) ∧ (true,true) ≠ (true,false) := by
  refine ⟨?_,rfl,by decide⟩
  rintro ⟨x,u⟩ ⟨y,v⟩
  cases x <;> cases y <;> rfl
end Otherness.CommonFlip
#print axioms Otherness.CommonFlip.independent
#print axioms Otherness.CommonFlip.fixed_graph
#print axioms Otherness.CommonFlip.local_graph
#print axioms Otherness.CommonFlip.hidden_loss

#print axioms Otherness.CommonFlip.fault
#print axioms Otherness.CommonFlip.one_anchor
