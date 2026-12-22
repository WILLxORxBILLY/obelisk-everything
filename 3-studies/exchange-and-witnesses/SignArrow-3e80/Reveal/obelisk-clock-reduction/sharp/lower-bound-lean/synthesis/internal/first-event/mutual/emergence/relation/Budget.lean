open Boundary
abbrev Window (n : ℕ) := {k : ℤ // -(n:ℤ) ≤ k}
def requests (n : ℕ) (z : ℤ) (k : Window n) := Boundary.read (z+k.1)
def tag (n : ℕ) (z : ℤ) : Fin (n+1) :=
  ⟨min (z-1).toNat n,by omega⟩
def sample {n : ℕ} (i : Fin (n+1)) := (i.val : ℤ)+1
def atLimit (n : ℕ) : Window n := ⟨-(n:ℤ),le_rfl⟩
theorem same {n : ℕ} (i : Fin (n+1)) : Boundary.read (sample i) = 0 := by
  unfold Boundary.read sample;omega
theorem separate {n : ℕ} (i j : Fin (n+1)) (e : requests n (sample i) = requests n (sample j)) :
    i=j := by
  have a := congrFun e (atLimit n)
  simp only [requests,atLimit,sample,Boundary.read] at a
  apply Fin.ext;omega
theorem lower {n : ℕ} {Y : Type} (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    Function.Injective (fun i : Fin (n+1) => r (sample i)) := by
  unfold Return.solve at h;rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro i j e
  exact separate i j (h _ _ (Prod.ext ((same i).trans (same j).symm) e))
theorem cost {n : ℕ} {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    n+1 ≤ Fintype.card Y := by simpa using Fintype.card_le_of_injective _ (lower r h)
theorem exact (n : ℕ) :
    Return.solve (fun z => (Boundary.read z,tag n z)) (requests n) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨a,b⟩ := Prod.mk.inj e
  have v := congrArg Fin.val b
  simp only [tag] at v
  funext k;have := k.property
  unfold requests Boundary.read;unfold Boundary.read at a
  omega
-- The binary tests ask whether there is direct contact after j backward turns.
def question {n : ℕ} (i : Fin (n+1)) (j : Fin (n+1)) := decide (sample i - (j.val:ℤ) = 0)
theorem distinguish {n : ℕ} (i j : Fin (n+1)) (a : i ≠ j) :
    ∃ k, question i k ≠ question j k := by
  have ne : i.val ≠ j.val := mt Fin.ext a
  rcases lt_or_gt_of_ne ne with h|h
  · refine ⟨⟨i.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
  · refine ⟨⟨j.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
theorem faithful (n : ℕ) (z : ℤ) (v : Boundary.read z = 0) (j : Fin (n+1)) :
    question (tag n z) j = true ↔ z-(j.val:ℤ)=0 := by
  simp [question,sample,tag]
  unfold Boundary.read at v;omega
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum {n : ℕ} [FiniteDimensional ℂ Y] {rho : Fin (n+1) → T → Y}
    {D : Fin (n+1) → Bool → Y →ₗ[ℂ] Z} (h : Seven.Readable question rho D) :
    n+1 ≤ finrank ℂ Y := by
  simpa using Seven.dimension h distinguish
theorem attains (n : ℕ) :
    Seven.Readable (question (n:=n)) Seven.basis (Seven.mask question) ∧
      finrank ℂ (EuclideanSpace ℂ (Fin (n+1))) = n+1 :=
  ⟨Seven.attains _,by simp⟩
