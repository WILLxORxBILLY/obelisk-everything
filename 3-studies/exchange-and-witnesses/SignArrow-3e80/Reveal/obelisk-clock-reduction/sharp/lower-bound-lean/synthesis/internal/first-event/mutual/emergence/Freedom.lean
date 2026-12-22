import FirstContact
namespace Freedom
open Register Spectrum Extension
abbrev Vector (m : ℕ) := Fin m → Bool
variable {m : ℕ}
def slot (i : Fin m) : ℤ := m+1+(i.val : ℤ)
def K (v : Vector m) (t : ℤ) :=
  t = 0 ∨ 2*(m:ℤ)+1 ≤ t ∨ ∃ i : Fin m, t = slot i ∧ v i = true
instance (v : Vector m) : DecidablePred (K v) := by intro t;unfold K;infer_instance
lemma rangeK (v : Vector m) (t : ℤ) (h : K v t) : t = 0 ∨ (m:ℤ)+1 ≤ t := by
  rcases h with e|e|⟨i,rfl,_⟩
  · exact Or.inl e
  · omega
  · unfold slot;omega
theorem monoid (v : Vector m) : Spectrum.Additive (K v) := by
  refine ⟨Or.inl rfl,?_⟩
  intro a b h g
  rcases rangeK v a h with rfl|u
  · simpa using g
  rcases rangeK v b g with rfl|j
  · simpa using h
  exact Or.inr (Or.inl (by omega))
lemma atSlot (v : Vector m) (i : Fin m) : K v (slot i) ↔ v i = true := by
  constructor
  · rintro (a|a|⟨j,e,h⟩)
    · unfold slot at a;omega
    · unfold slot at a;omega
    · have eq : i = j := by apply Fin.ext;unfold slot at e;omega
      exact eq.symm ▸ h
  · exact fun h => Or.inr (Or.inr ⟨i,rfl,h⟩)
theorem first (v : Vector m) :
    run (K v) 1 (z (-1),blank) = (z 0,hot) ∧
    run (K v) 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F (K v) 1) id :=
  (sameFirst (K v) (monoid v).zero (fun e => by have := rangeK v _ e;omega)).2
theorem fixedCollisions (v : Vector m) (k : ℤ) (pos : 0 < k) :
    ¬Return.solve (F (K v) k) id ∧
      Return.solve (fun y => (F (K v) k y,bit (K v) k y)) id := by
  have j := repair (K v) k
  rw [j.2,(realise _ (monoid v) _).1]
  exact ⟨fun a => by have := rangeK v _ a;omega,j.1⟩
theorem choice (v : Vector m) (i : Fin m) :
    (native (K v) (slot i) ↔ v i = true) ∧
    (safe (K v) (slot i) ↔ v i = true) :=
  ⟨(realise _ (monoid v) _).2.1.trans (atSlot v i),(realise _ (monoid v) _).1.trans (atSlot v i)⟩
def snapshot (v : Vector m) (k : ℤ) := run (K v) k (z (-1),blank)
lemma path (v : Vector m) (k : ℤ) :
    snapshot v k = (z (k-1),if K v (k-1) then hot else blank) := by
  have h : ¬K v (-1) := fun a => by have := rangeK v _ a;omega
  rw [snapshot,moved _ _ _ h]
  simp [ink,shift,z,show -1+k=k-1 by omega]
def Outside (m : ℕ) := {k : ℤ // k ≤ (m:ℤ)+1 ∨ 2*(m:ℤ)+2 ≤ k}
def visible (v : Vector m) (k : Outside m) := snapshot v k.val
theorem agreement (v w : Vector m) : visible v = visible w := by
  funext k
  have e (u : Vector m) : K u (k.val-1) ↔ k.val-1=0 ∨ 2*(m:ℤ)+1 ≤ k.val-1 := by
    have t := k.property
    constructor
    · rintro (h|h|⟨i,h,_⟩)
      · exact Or.inl h
      · exact Or.inr h
      · unfold slot at h;omega
    · rintro (h|h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
  unfold visible;rw [path,path];simp only [e]
def profile (v : Vector m) (k : ℤ) := native (K v) k
theorem different : Function.Injective (profile (m:=m)) := by
  intro v w eq;funext i
  exact Bool.eq_iff_iff.mpr (((choice v i).1).symm.trans
    ((iff_of_eq (congrFun eq (slot i))).trans (choice w i).1))
theorem cost {Y : Type} (tag : Vector m → Y) :
    Return.solve (fun v => (visible v,tag v)) profile ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => different (h a b (Prod.ext (agreement a b) e)),
    fun h a b e => congrArg profile (h (Prod.mk.inj e).2)⟩
theorem bound {Y : Type} [Fintype Y] (tag : Vector m → Y)
    (h : Return.solve (fun v => (visible v,tag v)) profile) : 2^m ≤ Fintype.card Y := by
  simpa [Vector] using Fintype.card_le_of_injective _ ((cost tag).mp h)
theorem exactCost (m : ℕ) : Fintype.card (Vector m) = 2^m ∧
    Return.solve (fun v : Vector m => (visible v,v)) profile :=
  ⟨by simp [Vector],(cost id).mpr Function.injective_id⟩
def answer (v : Vector m) (k : ℤ) := decide (K v k)
theorem answers (v : Vector m) (k : ℤ) : answer v k = true ↔ profile v k := by
  rw [answer,decide_eq_true_eq,profile,(realise _ (monoid v) _).2.1]
theorem separating (a b : Vector m) (ne : a ≠ b) : ∃ k, answer a k ≠ answer b k := by
  by_contra! h
  exact ne (different (by funext k;exact propext ((answers a k).symm.trans
    ((iff_of_eq (congrArg (fun t => t=true) (h k))).trans (answers b k)))))
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum [FiniteDimensional ℂ Y] {rho : Vector m → T → Y} {D : ℤ → Bool → Y →ₗ[ℂ] Z}
    (h : Seven.Readable answer rho D) : 2^m ≤ finrank ℂ Y := by
  simpa [Vector] using Seven.dimension h separating
theorem quantumAttain (m : ℕ) :
    Seven.Readable (answer (m:=m)) Seven.basis (Seven.mask answer) ∧
      finrank ℂ (EuclideanSpace ℂ (Vector m)) = 2^m :=
  ⟨Seven.attains _,by simp [Vector]⟩
