namespace Alignment
open RefFrame Obelisk.One RationalPorts Worlds TripleLoss
noncomputable section
variable {A B : Set Pt}
abbrev State (A B : Set Pt) := {e : Aut op // avoid A B e}
def image (x : Pt) (u : State A B) := u.val.val x
def next (a : Pt) (q : Pt → Pt) (u : State A B) :=
  (image a u,image (q (image a u)) u)
def answers (u : State A B) (x y : Pt) := image x u = y
theorem identifies : Function.Injective (answers (A:=A) (B:=B)) := by
  intro u v e;apply Subtype.ext;apply RefFrame.ext;intro x
  have t : answers u x (image x u) := rfl
  rw [e] at t
  exact Eq.symm t
theorem determine {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {u v : State A B} (i : image a u = image a v) (j : image b u = image b v)
    (k : image c u = image c v) : u=v := by
  apply Subtype.ext;apply RefFrame.ext;intro x
  apply Generators.unique u.val.property v.val.property _ (Generators.triple ab ac bc x)
  intro y p
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at p
  rcases p with rfl|rfl|rfl
  · exact i
  · exact j
  · exact k
theorem three {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (fun u : State A B => (image a u,image b u,image c u)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  obtain ⟨i,g⟩ := Prod.mk.inj e
  exact congrArg answers (determine ab ac bc i (Prod.mk.inj g).1 (Prod.mk.inj g).2)

theorem nzQ (n : ℕ) : (n:ℚ)+1 ≠ 0 := by
  have k : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
  linarith
def twist (g : Pt ≃ Pt) (k : good g) (n : ℕ) : Aut op :=
  ⟨(g.trans (dilate _ (nzQ n))).trans g.symm,
    natural (compose (compose k (dilation _ (nzQ n))) (undo k))⟩
theorem through {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) (n : ℕ) :
    (twist g k n).val a = a ∧ (twist g k n).val b = b := by
  constructor <;> apply g.injective <;> simp [twist,dilate,x,y]
theorem varies {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) {z : Pt} (u : z ≠ a) (v : z ≠ b) :
    Function.Injective (fun n => (twist g k n).val z) := by
  cases r : g z with
  | none => exact (u (g.injective (r.trans x.symm))).elim
  | some d =>
    have p : d ≠ 0 := by intro e;subst d;exact v (g.injective (r.trans y.symm))
    intro i j h
    simp [twist,dilate,r] at h
    have l : d*((j:ℚ)+1) = d*((i:ℚ)+1) :=
      (div_eq_div_iff (nzQ i) (nzQ j)).mp h
    have z' : (j:ℚ)+1=(i:ℚ)+1 := mul_left_cancel₀ p l
    exact_mod_cast (add_right_cancel z').symm

theorem abundant (l : A.Finite) (r : B.Finite) (u : State A B)
    {a b : Pt} (ab : a ≠ b) :
    ∃ f : ℕ → State A B, Function.Injective f ∧
      ∀ i, image a (f i) = image a u ∧ image b (f i) = image b u := by
  obtain ⟨g,k,x,y⟩ := normal ab
  let rot := fun n => join (twist g k n) u.val
  have fix (n) : (rot n).val a = image a u ∧ (rot n).val b = image b u :=
    ⟨congrArg u.val.val (through k x y n).1,congrArg u.val.val (through k x y n).2⟩
  have distinct {z : Pt} (p : z ≠ a) (q : z ≠ b) :
      Function.Injective (fun n => (rot n).val z) :=
    u.val.val.injective.comp (varies k x y p q)
  let bad := fun z => {n | (rot n).val z ∈ B}
  have finiteBad (z) (e : z ∈ A) : (bad z).Finite := by
    by_cases p : z = a
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).1) t))
    by_cases q : z = b
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).2) t))
    exact r.preimage (distinct p q).injOn
  let E := (Set.univ : Set ℕ) \ (⋃ z ∈ A, bad z)
  have i : E.Infinite := Set.infinite_univ.sdiff (l.biUnion finiteBad)
  have := i.to_subtype
  let t := Infinite.natEmbedding E
  have valid (n : ℕ) : avoid A B (rot (t n).val) := by
    intro z h j
    exact (t n).property.2 (Set.mem_biUnion h (show (t n).val ∈ bad z from j))
  refine ⟨fun n => ⟨rot (t n).val,valid n⟩,?_,fun n => fix _⟩
  obtain ⟨c,p,q⟩ := Concrete.roomPt a b ab
  intro n m e
  exact t.injective (Subtype.ext (distinct p.symm q.symm (congrArg (image c) e)))

theorem adaptive (l : A.Finite) (r : B.Finite) (u : State A B) (a : Pt) (q : Pt → Pt) :
    ∃ f : ℕ → State A B, Function.Injective f ∧ ∀ i, next a q (f i) = next a q u := by
  by_cases d : a = q (image a u)
  · obtain ⟨b,e⟩ : ∃ b : Pt, a ≠ b := by
      by_cases w : a = none
      · exact ⟨some 0,by simp [w]⟩
      · exact ⟨none,w⟩
    obtain ⟨f,g,h⟩ := abundant l r u e
    exact ⟨f,g,fun i => by unfold next;rw [(h i).1,← d,(h i).1]⟩
  obtain ⟨f,g,h⟩ := abundant l r u d
  exact ⟨f,g,fun i => by unfold next;rw [(h i).1,(h i).2]⟩
theorem noFinite {Y : Type} [Finite Y] (l : A.Finite) (r : B.Finite)
    (u : State A B) (a : Pt) (q : Pt → Pt) (tag : State A B → Y) :
    ¬Return.solve (fun v => (next a q v,tag v)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,g,h⟩ := adaptive l r u a q
  intro k
  have j : Function.Injective (tag ∘ f) := fun i j e =>
    g (identifies (k (f i) (f j) (Prod.ext ((h i).trans (h j).symm) e)))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
end
end Alignment
