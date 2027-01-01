import Path

/- The forward and backward Boolean relations used by the discovery sweep.
   Endpoints in any witness predicates remain explicit. -/
namespace Path28
variable {n i j k : Nat} {D : Relation} {x y : Bool}

def Forward (D : Relation) : Nat → Bool → Prop
  | 0, x => x = false
  | k+1, x => ∃ y, Forward D k y ∧ D k y x

def Backward (D : Relation) : Nat → Nat → Bool → Prop
  | 0, _, x => x = false
  | k+1, i, x => ∃ y, D i x y ∧ Backward D k (i+1) y

def Prefix (D : Relation) (k : Nat) (p : Bits) : Prop :=
  p 0 = false ∧ ∀ i, i < k → D i (p i) (p (i+1))

def Suffix (D : Relation) (k i : Nat) (p : Bits) : Prop :=
  p (i+k) = false ∧ ∀ j, i ≤ j → j < i+k → D j (p j) (p (j+1))

theorem forward_iff : Forward D k x ↔ ∃ p, Prefix D k p ∧ p k = x := by
  induction k generalizing x with
  | zero =>
    constructor
    · rintro (e : x = false)
      exact ⟨fun _ => false,⟨rfl,fun _ b => by omega⟩,e.symm⟩
    · rintro ⟨p,h,e⟩
      exact e.symm.trans h.1
  | succ k ih =>
    rw [Forward]
    constructor
    · rintro ⟨y,a,b⟩
      obtain ⟨p,hp,hy⟩ := ih.mp a
      let q := splice p (fun _ => x) k
      have l : ∀ j, j ≤ k → q j = p j := fun _ h => splice_l _ _ h
      have r : q (k+1) = x := by simp [q,splice,show ¬ k+1 ≤ k by omega]
      refine ⟨q,⟨(l 0 (by omega)).trans hp.1,?_⟩,r⟩
      intro j hj
      by_cases e : j = k
      · subst j
        rw [l k (by omega),hy,r]
        exact b
      · rw [l j (by omega),l _ (by omega)]
        exact hp.2 j (by omega)
    · rintro ⟨p,hp,rfl⟩
      exact ⟨p k,ih.mpr ⟨p,⟨hp.1,fun j h => hp.2 j (by omega)⟩,rfl⟩,hp.2 _ (by omega)⟩

theorem backward_iff : Backward D k i x ↔ ∃ p, Suffix D k i p ∧ p i = x := by
  induction k generalizing i x with
  | zero =>
    constructor
    · rintro (e : x = false)
      exact ⟨fun _ => false,⟨rfl,fun _ _ b => by omega⟩,e.symm⟩
    · rintro ⟨p,h,e⟩
      exact e.symm.trans h.1
  | succ k ih =>
    rw [Backward]
    constructor
    · rintro ⟨y,a,b⟩
      obtain ⟨p,hp,hy⟩ := ih.mp b
      let q := splice (fun _ => x) p i
      have l : q i = x := by simp [q,splice]
      have r : ∀ j, i < j → q j = p j := by
        intro j h
        simp [q,splice,show ¬ j ≤ i by omega]
      refine ⟨q,⟨?_,?_⟩,l⟩
      · rw [r _ (by omega), show i+(k+1)=i+1+k by omega]; exact hp.1
      · intro j h e
        by_cases z : j = i
        · subst j
          rw [l,r _ (by omega),hy]
          exact a
        · rw [r _ (by omega),r _ (by omega)]
          exact hp.2 j (by omega) (by omega)
    · rintro ⟨p,hp,rfl⟩
      refine ⟨p (i+1),hp.2 _ (by omega) (by omega),ih.mpr ⟨p,⟨?_,?_⟩,rfl⟩⟩
      · rw [show i+1+k=i+(k+1) by omega]; exact hp.1
      · intro j a b
        exact hp.2 j (by omega) (by omega)

theorem trim_vertex (h : i ≤ n) :
    (Forward D i x ∧ Backward D (n-i) i x) ↔ ∃ p, Accepts n D p ∧ p i = x := by
  rw [forward_iff, backward_iff]
  constructor
  · rintro ⟨⟨p,hp,ep⟩,⟨q,hq,eq⟩⟩
    have a := ep.trans eq.symm
    have z : i+(n-i)=n := by omega
    refine ⟨splice p q i,⟨(splice_l _ _ (Nat.zero_le _)).trans hp.1,?_,?_⟩,
      (splice_l _ _ (Nat.le_refl _)).trans ep⟩
    · rw [splice_r a h,← z]; exact hq.1
    · intro j hj
      by_cases b : j < i
      · rw [splice_l p q (by omega : j ≤ i), splice_l p q (by omega : j+1 ≤ i)]
        exact hp.2 _ b
      · rw [splice_r a (by omega : i ≤ j), splice_r a (by omega : i ≤ j+1)]
        exact hq.2 _ (by omega) (by omega)
  · rintro ⟨p,hp,rfl⟩
    refine ⟨⟨p,⟨hp.1,fun j hj => hp.2.2 _ (by omega)⟩,rfl⟩,⟨p,⟨?_,?_⟩,rfl⟩⟩
    · rw [show i+(n-i)=n by omega]; exact hp.2.1
    · exact fun j _ hj => hp.2.2 _ (by omega)

theorem trim_edge (h : i < n) :
    (Forward D i x ∧ D i x y ∧ Backward D (n-(i+1)) (i+1) y) ↔
    Supported n D i x y := by
  rw [forward_iff, backward_iff]
  constructor
  · rintro ⟨⟨p,hp,ep⟩,e,⟨q,hq,eq⟩⟩
    let t := splice p q i
    have l : ∀ j, j ≤ i → t j = p j := fun _ b => splice_l _ _ b
    have r : ∀ j, i < j → t j = q j := by
      intro j b
      simp [t,splice,show ¬ j ≤ i by omega]
    refine ⟨h,t,⟨(l _ (by omega)).trans hp.1,?_,?_⟩,
      (l _ (by omega)).trans ep,(r _ (by omega)).trans eq⟩
    · rw [r _ h,← show i+1+(n-(i+1))=n by omega]; exact hq.1
    · intro j hj
      by_cases b : j < i
      · rw [l _ (by omega),l _ (by omega)]; exact hp.2 _ b
      by_cases c : j = i
      · subst j;rw [l _ (by omega),ep,r _ (by omega),eq]; exact e
      rw [r _ (by omega),r _ (by omega)]; exact hq.2 _ (by omega) (by omega)
  · rintro ⟨_,p,hp,rfl,rfl⟩
    refine ⟨⟨p,⟨hp.1,fun j hj => hp.2.2 _ (by omega)⟩,rfl⟩,
      hp.2.2 _ h,⟨p,⟨?_,?_⟩,rfl⟩⟩
    · rw [show i+1+(n-(i+1))=n by omega]; exact hp.2.1
    · exact fun j _ hj => hp.2.2 _ (by omega)
end Path28
