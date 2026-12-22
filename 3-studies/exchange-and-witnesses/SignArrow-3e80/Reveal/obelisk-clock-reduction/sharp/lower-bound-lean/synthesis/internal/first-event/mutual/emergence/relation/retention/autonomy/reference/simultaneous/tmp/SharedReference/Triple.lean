namespace Triple
open RefFrame Obelisk.One RationalPorts Generators Worlds
noncomputable section
def L : Set Pt := {none,some 0,some 1,some (-1)}
def R : Set Pt := {some 2,some 3,some 4,some 5}
theorem leftFinite : L.Finite := by
  unfold L;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem rightFinite : R.Finite := by
  unfold R;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem apart : separate L R (identity op) (identity op) := by
  intro a u b v
  change a ≠ b
  simp only [L,R,Set.mem_insert_iff,Set.mem_singleton_iff] at u v
  rcases u with rfl|rfl|rfl|rfl <;> rcases v with rfl|rfl|rfl|rfl <;> norm_num
theorem yes : s op none (some 0) (some 1) = some (-1) := by rw [affine];norm_num
theorem no : s op (some 2) (some 3) (some 4) ≠ some 5 := by
  rw [Ne,harmonic (by norm_num)];norm_num [form,det]
theorem noMap : ¬∃ g : Aut op, g.val none = some 2 ∧ g.val (some 0)=some 3 ∧
    g.val (some 1)=some 4 ∧ g.val (some (-1))=some 5 := by
  rintro ⟨g,a,b,c,d⟩
  rw [← yes,g.property,a,b,c] at d
  exact no d

theorem full : total op L ∧ total op R := by
  have widen {A B : Set Pt} (t : total op A) (i : A ⊆ B) : total op B :=
    fun x => Generators.map (f:=id) (H:=op) (fun _ _ _ => rfl) (fun _ h => i h) (t x)
  refine ⟨widen rational ?_,widen (triple (a:=some 2) (b:=some 3) (c:=some 4)
    (by norm_num) (by norm_num) (by norm_num)) ?_⟩
  · intro x; simp only [std,L,Set.mem_insert_iff,Set.mem_singleton_iff];tauto
  · intro x; simp only [R,Set.mem_insert_iff,Set.mem_singleton_iff];tauto

theorem counterexample : Axiom op ∧ separate L R (identity op) (identity op) ∧
    s op none (some 0) (some 1) = some (-1) ∧
    s op (some 2) (some 3) (some 4) ≠ some 5 ∧ total op L ∧ total op R :=
  ⟨sentence,apart,yes,no,full⟩
theorem anchored {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (Capacity.message (Gauge.profile op {a,b,c}) (Gauge.profile op {a,b,c})) (Capacity.bit op) :=
  (Gauge.criterion sentence Concrete.roomPt _).mpr (locks (triple ab ac bc))
end
end Triple
