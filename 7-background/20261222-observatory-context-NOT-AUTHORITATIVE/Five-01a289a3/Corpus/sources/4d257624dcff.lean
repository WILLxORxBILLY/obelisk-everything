import Survival
namespace Other
open Classical
variable {I Y : Type}

def different (x y : I) (v : World I) := v x ≠ v y

def merge (S : Finset I) : World I := fun x => {y | x = y ∨ x ∈ S ∧ y ∈ S}

theorem merged (S : Finset I) (x y : I) :
    merge S x = merge S y ↔ x = y ∨ x ∈ S ∧ y ∈ S := by
  constructor
  · intro e
    change y ∈ merge S x
    rw [e]
    exact Or.inl rfl
  · rintro (rfl|⟨a,b⟩)
    · rfl
    ext z
    simp only [merge, Set.mem_ofPred_eq]
    grind

noncomputable def star (x : I) (S : Finset I) := S.image (fun y => (x,y))
def together (x : I) (S : Finset I) (v : World I) := ∀ y ∈ S, v x = v y

theorem collision (x : I) (S : Finset I) (missing : x ∉ S) (somebody : S.Nonempty) :
    ¬ Rec (read (star x S)) (together x S) := by
  intro g
  let v := merge (insert x S)
  let w := merge S
  have eq : read (star x S) v = read (star x S) w := by
    apply read_of_equal
    intro a b seen
    unfold v w
    rw [merged,merged]
    simp
    have ab : a = x → b ∉ S := by
      rintro rfl hb
      exact seen.1 (Finset.mem_image.mpr ⟨b,hb,rfl⟩)
    have ba : b = x → a ∉ S := by
      rintro rfl ha
      exact seen.2 (Finset.mem_image.mpr ⟨a,ha,rfl⟩)
    grind
  have good : together x S v := by
    intro y hy
    simp [v,merged,hy]
  have bad := ((Obelisk.recovery_iff_constant_on_fibres _ _).mp g v w eq).mp good
  obtain ⟨y,hy⟩ := somebody
  have n : x ≠ y := by rintro rfl; contradiction
  have k := bad y hy
  simp [w,merged,missing,n] at k

theorem one_more (x : I) (S : Finset I) (missing : x ∉ S) (j : I) (inside : j ∈ S) :
    Rec (fun v => (read (star x S) v,different x j v)) (together x S) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro v w eq
  have one : v x = v j ↔ w x = w j := not_iff_not.mp (Iff.of_eq (congrArg Prod.snd eq))
  have sub (i : I) (hi : i ∈ S) : v j = v i ↔ w j = w i := by
    apply agree (congrArg Prod.fst eq : read (star x S) v = read (star x S) w)
    have a : x ≠ j := by rintro rfl; contradiction
    have b : x ≠ i := by rintro rfl; contradiction
    simp [known,star,a,b]
  apply propext
  constructor
  · intro h i hi
    exact (one.mp (h j inside)).trans ((sub i hi).mp ((h j inside).symm.trans (h i hi)))
  · intro h i hi
    exact (one.mpr (h j inside)).trans ((sub i hi).mpr ((h j inside).symm.trans (h i hi)))

theorem threshold (x : I) (S : Finset I) (missing : x ∉ S) (somebody : S.Nonempty)
    (k : Nat) : stable k (together x S) ↔ k < S.card := by
  constructor
  · intro h
    by_contra! no
    exact collision x S missing somebody (h _ (le_trans Finset.card_image_le no))
  · intro limit E size
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro v w same
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (core_stable k E size) v w same
    have big (p : World I) (e : together x S p) : ¬ small k p x := by
      rintro ⟨U,l,g⟩
      apply (Nat.not_le_of_gt limit)
      apply le_trans _ l
      apply Finset.card_le_card
      intro i hi
      exact g i (e i hi) (by rintro rfl; contradiction)
    apply propext
    constructor
    · intro h y hy
      have a : core k v x y := ⟨big v h,h y hy⟩
      rw [eq] at a
      exact a.2
    · intro h y hy
      have a : core k w x y := ⟨big w h,h y hy⟩
      rw [← eq] at a
      exact a.2
theorem lost_pair (x y : I) (ne : x ≠ y) :
    ¬ Rec (read {(x,y)}) (different x y) := by
  intro dec
  apply collision x {y} (by simp [ne]) (by simp)
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro v w e
  have g := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec v w (by simpa [star] using e)
  simp only [different] at g
  simp only [together,Finset.mem_singleton,forall_eq]
  exact propext (not_iff_not.mp (Iff.of_eq g))
end Other
#print axioms Other.lost_pair
#print axioms Other.collision
#print axioms Other.one_more
#print axioms Other.threshold
