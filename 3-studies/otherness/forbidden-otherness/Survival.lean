import Triangle
namespace Other
open Classical
variable {I Y : Type}
abbrev World (I : Type) := I → Set I
abbrev Mask (I : Type) := Finset (I × I)

def known (E : Mask I) (x y : I) := (x,y) ∉ E ∧ (y,x) ∉ E
def read (E : Mask I) (v : World I) (x y : I) := known E x y ∧ v x ≠ v y
def stable (k : Nat) (T : World I → Y) := ∀ E : Mask I, E.card ≤ k → Rec (read E) T
def small (k : Nat) (v : World I) (x : I) :=
  ∃ S : Finset I, S.card ≤ k ∧ ∀ z, v x = v z → z ≠ x → z ∈ S
def core (k : Nat) (v : World I) (x y : I) := ¬ small k v x ∧ v x = v y

theorem agree {E : Mask I} {v w : World I} (e : read E v = read E w)
    (x y : I) (a : known E x y) : v x = v y ↔ w x = w y := by
  have h := congrFun (congrFun e x) y
  simp only [read,a,true_and] at h
  exact not_iff_not.mp (Iff.of_eq h)

-- Each other member of a split class can be charged to a distinct omitted pair.
theorem split_cost (k : Nat) (E : Mask I) (size : E.card ≤ k)
    (v w : World I) (e : read E v = read E w) (x y : I)
    (same : v x = v y) (diff : w x ≠ w y) : small k v x := by
  let pick := fun p : I × I =>
    if p.1 = x ∨ (p.1 = y ∧ p.2 ≠ x) then p.2 else p.1
  refine ⟨E.image pick,le_trans Finset.card_image_le size,?_⟩
  intro z eq ne
  by_cases h : w x = w z
  · have zy : z ≠ y := by intro a; rw [a] at h; contradiction
    have nx : y ≠ x := by intro a; subst y; contradiction
    have lost : ¬ known E y z := fun a =>
      diff (h.trans (((agree e y z a).mp (same.symm.trans eq)).symm))
    unfold known at lost
    by_cases l : (y,z) ∈ E
    · exact Finset.mem_image.mpr ⟨(y,z),l,by simp [pick,ne]⟩
    have r : (z,y) ∈ E := by by_contra bad; exact lost ⟨l,bad⟩
    exact Finset.mem_image.mpr ⟨(z,y),r,by simp [pick,ne,zy]⟩
  · have lost : ¬ known E x z := fun a => h ((agree e x z a).mp eq)
    by_cases l : (x,z) ∈ E
    · exact Finset.mem_image.mpr ⟨(x,z),l,by simp [pick]⟩
    have r : (z,x) ∈ E := by by_contra bad; exact lost ⟨l,bad⟩
    exact Finset.mem_image.mpr ⟨(z,x),r,by simp [pick,ne]⟩

theorem keep (k : Nat) (E : Mask I) (size : E.card ≤ k) (v w : World I)
    (e : read E v = read E w) (x y : I) (h : core k v x y) : core k w x y := by
  have sub (z : I) (a : v x = v z) : w x = w z := by
    by_contra no
    exact h.1 (split_cost k E size v w e x z a no)
  refine ⟨?_,sub y h.2⟩
  rintro ⟨s,u,c⟩
  exact h.1 ⟨s,u,fun z g => c z (sub z g)⟩

theorem core_stable (k : Nat) : stable k (@core I k) := by
  intro E size
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro v w e
  funext x y
  exact propext ⟨keep k E size v w e x y,keep k E size w v e.symm x y⟩

-- Isolate the positions in S. Equality of profiles is the only state information.
def trim (v : World I) (S : Finset I) : World I :=
  fun x => {y | x = y ∨ (x ∉ S ∧ y ∉ S ∧ v x = v y)}

theorem trimmed (v : World I) (S : Finset I) (x y : I) :
    trim v S x = trim v S y ↔ x = y ∨ (x ∉ S ∧ y ∉ S ∧ v x = v y) := by
  constructor
  · intro eq
    change y ∈ trim v S x
    rw [eq]
    exact Or.inl rfl
  · rintro (rfl|⟨a,b,c⟩)
    · rfl
    ext z
    change (x = z ∨ _) ↔ (y = z ∨ _)
    constructor
    · rintro (rfl|⟨_,k,g⟩)
      · exact Or.inr ⟨b,a,c.symm⟩
      · exact Or.inr ⟨b,k,c.symm.trans g⟩
    · rintro (rfl|⟨_,k,g⟩)
      · exact Or.inr ⟨a,b,c⟩
      · exact Or.inr ⟨a,k,c.trans g⟩

theorem read_of_equal (E : Mask I) (v w : World I)
    (e : ∀ x y, known E x y → (v x = v y ↔ w x = w y)) :
    read E v = read E w := by
  funext x y
  apply propext
  exact ⟨fun a => ⟨a.1,mt (e x y a.1).mpr a.2⟩,fun a => ⟨a.1,mt (e x y a.1).mp a.2⟩⟩

theorem trim_unchanged {k : Nat} {T : World I → Y} (h : stable k T)
    (v : World I) (S : Finset I) (tiny : ∀ x ∈ S, small k v x) : T v = T (trim v S) := by
  induction S using Finset.induction_on with
  | empty =>
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h ∅ (by simp))
    apply read_of_equal
    intro x y _
    rw [trimmed]
    simp
    exact fun a => a ▸ rfl
  | @insert i S _ ih =>
    obtain ⟨U,size,sub⟩ := tiny i (by simp)
    let E := U.image (fun x => (i,x))
    have a := ih (fun x hx => tiny x (by simp [hx]))
    refine a.trans ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      (h E (le_trans Finset.card_image_le size)) _ _ ?_)
    apply read_of_equal
    intro x y known'
    rw [trimmed,trimmed]
    simp only [Finset.mem_insert]
    constructor
    · rintro (eq|⟨l,r,e⟩)
      · exact Or.inl eq
      by_cases eq : x = y
      · exact Or.inl eq
      right
      have notx : x ≠ i := by
        rintro rfl
        exact known'.1 (Finset.mem_image.mpr ⟨y,sub y e (Ne.symm eq),rfl⟩)
      have noty : y ≠ i := by
        rintro rfl
        exact known'.2 (Finset.mem_image.mpr ⟨x,sub x e.symm eq,rfl⟩)
      exact ⟨not_or.mpr ⟨notx,l⟩,not_or.mpr ⟨noty,r⟩,e⟩
    · rintro (eq|⟨l,r,e⟩)
      · exact Or.inl eq
      exact Or.inr ⟨fun g => l (.inr g),fun g => r (.inr g),e⟩

def close (v w : World I) :=
  ∃ S : Finset I, ∀ x, x ∉ S → ∀ y, (v x = v y ↔ w x = w y)

theorem exact_all (k : Nat) (T : World I → Y) :
    stable k T ↔ ∀ v w, core k v = core k w → close v w → T v = T w := by
  constructor
  · rintro h v w e ⟨S,c⟩
    let A := S.filter (small k v)
    have eq (x y) : core k v x y ↔ core k w x y := by rw [e]
    have sv (x) (hx : x ∈ A) := (Finset.mem_filter.mp hx).2
    have sw (x) (hx : x ∈ A) : small k w x := by
      by_contra bad
      exact ((eq x x).mpr ⟨bad,rfl⟩).1 (sv x hx)
    have t : trim v A = trim w A := by
      funext x
      ext y
      have g (nh : x ∉ A) : v x = v y ↔ w x = w y := by
        by_cases b : x ∈ S
        · have l : ¬ small k v x := fun u => nh (Finset.mem_filter.mpr ⟨b,u⟩)
          have r := ((eq x x).mp ⟨l,rfl⟩).1
          exact ⟨fun u => ((eq x y).mp ⟨l,u⟩).2,fun u => ((eq x y).mpr ⟨r,u⟩).2⟩
        · exact c x b y
      by_cases u : x ∈ A
      · simp [trim,u]
      · simp [trim,u,g u]
    rw [trim_unchanged h v A sv,trim_unchanged h w A sw,t]
  · intro h E size
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro v w e
    apply h v w ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (core_stable k E size) v w e)
    refine ⟨E.image Prod.fst ∪ E.image Prod.snd,?_⟩
    intro x a y
    apply agree e
    exact ⟨fun g => a (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(x,y),g,rfl⟩)),
      fun g => a (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(y,x),g,rfl⟩))⟩

theorem exact_finite [Fintype I] (k : Nat) (T : World I → Y) :
    stable k T ↔ Rec (core k) T := by
  rw [exact_all,Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h v w e => h v w e ⟨Finset.univ,by simp⟩,fun h v w e _ => h v w e⟩
end Other
#print axioms Other.split_cost
#print axioms Other.core_stable
#print axioms Other.trim_unchanged
#print axioms Other.exact_all
#print axioms Other.exact_finite
