import Actual
namespace Stable
set_option maxHeartbeats 10000000
set_option maxRecDepth 8192
set_option synthInstance.maxSize 4096
abbrev V := Fin 13
def bit (n : Nat) (i : V) := (n >>> i.val) &&& 1 == 1
def E (i j : V) := bit (([4862, 2557, 843, 1303, 3371, 5715, 1575, 6915, 7326, 7397, 7032, 6034, 4001] : List Nat)[i.val]!) j
def side (i j x : V) := bit (([0, 0, 514, 2, 2, 514, 514, 4096, 0, 4160, 0, 0, 512, 0, 0, 257, 257, 257, 1, 1, 256, 2056, 0, 0, 256, 0, 514, 257, 0, 2, 0, 0, 1, 0, 2, 1, 0, 0, 0, 2, 257, 2, 0, 257, 0, 0, 0, 1026, 0, 256, 0, 0, 2, 257, 0, 257, 0, 1, 0, 0, 2056, 0, 256, 256, 0, 514, 1, 0, 0, 1, 0, 1025, 0, 0, 1025, 512, 0, 512, 514, 1, 1, 0, 0, 1025, 0, 0, 0, 1025, 512, 0, 0, 4096, 256, 0, 0, 0, 0, 0, 0, 2048, 4096, 0, 768, 2049, 0, 2056, 2, 1026, 2056, 0, 0, 2048, 0, 0, 2056, 0, 2048, 4160, 0, 1, 0, 0, 1025, 1025, 4096, 0, 0, 2080, 4096, 0, 0, 0, 0, 256, 256, 512, 512, 0, 2056, 2080, 0, 768, 768, 0, 256, 0, 0, 256, 0, 0, 768, 0, 4096, 768, 0, 768, 512, 0, 0, 0, 0, 512, 0, 2049, 2048, 0, 768, 768, 0] : List Nat)[13*i.val+j.val]!) x
def mate (i : V) : V := ([1, 0, 2, 3, 4, 5, 6, 7, 11, 12, 10, 8, 9] : List V)[i.val]!
def H (i : V) := E 7 i
def P (i j : V) := H i = true ∧ mate i = j
def C (i j x : V) := E i x = true ∧ E j x = true
def thick (i j : V) := E i j = true ∧ ∃ a b c d e, C i j a ∧ C i j b ∧
 C i j c ∧ C i j d ∧ C i j e ∧ E a b = true ∧ E b c = true ∧ E c d = true ∧
 E d e = true ∧ E e a = true
def Keeps (f : V → V) := ∀ i j, E i j = true → E (f i) (f j) = true

theorem bip : ∀ i j, E i j = true → (H i = false ∨ mate i ≠ j) →
    ∀ x y, E i x = true → E j x = true → E i y = true → E j y = true →
    E x y = true → side i j x ≠ side i j y := by decide +kernel

theorem support (i j : V) : thick i j ↔ P i j := by
  constructor
  · rintro ⟨e,a,b,c,d,u,h,k,l,m,n,r,s,t,v,w⟩
    apply Classical.byContradiction
    intro z
    have bad : H i = false ∨ mate i ≠ j := by
      cases o : H i
      · exact .inl rfl
      · exact .inr (fun q => z ⟨o,q⟩)
    have diff (x y : V) (p : C i j x) (q : C i j y) :=
      bip i j e bad x y p.1 p.2 q.1 q.2
    have odd : ∀ A B C D F : Bool, A ≠ B → B ≠ C → C ≠ D → D ≠ F → F ≠ A → False := by
      intro A B C D F
      cases A <;> cases B <;> cases C <;> cases D <;> cases F <;> simp
    exact odd _ _ _ _ _ (diff a b h k r) (diff b c k l s) (diff c d l m t)
      (diff d u m n v) (diff u a n h w)
  · rintro ⟨h,rfl⟩
    have choices : ∀ x, H x = true → x=0 ∨ x=1 ∨ x=8 ∨ x=9 ∨ x=11 ∨ x=12 := by decide
    rcases choices i h with rfl|rfl|rfl|rfl|rfl|rfl
    · exact ⟨by decide,2,3,4,5,6,by unfold C; decide⟩
    · exact ⟨by decide,2,3,4,5,6,by unfold C; decide⟩
    · exact ⟨by decide,1,4,10,12,7,by unfold C; decide⟩
    · exact ⟨by decide,0,5,10,11,7,by unfold C; decide⟩
    · exact ⟨by decide,1,4,10,12,7,by unfold C; decide⟩
    · exact ⟨by decide,0,5,10,11,7,by unfold C; decide⟩

theorem represents (x : V) : E 7 x = true ↔ ∃ y, thick x y :=
  ⟨fun h => ⟨mate x,(support _ _).mpr ⟨h,rfl⟩⟩,fun ⟨_,h⟩ => ((support _ _).mp h).1⟩

theorem maps (f : V → V) (p : Keeps f) (x : V) (hx : H x = true) :
    H (f x) = true ∧ mate (f x) = f (mate x) := by
  obtain ⟨e,a,b,c,d,u,h,k,l,m,n,r,s,t,v,w⟩ := (support x (mate x)).mpr ⟨hx,rfl⟩
  have go (y : V) (g : C x (mate x) y) : C (f x) (f (mate x)) (f y) :=
    ⟨p _ _ g.1,p _ _ g.2⟩
  exact (support _ _).mp ⟨p _ _ e,f a,f b,f c,f d,f u,go _ h,go _ k,go _ l,go _ m,
    go _ n,p _ _ r,p _ _ s,p _ _ t,p _ _ v,p _ _ w⟩

theorem rigid (f : V → V) (p : Keeps f) : ∀ x, f (f x) = x := by
  have q : Keeps (fun x => f (f x)) := fun i j e => p _ _ (p i j e)
  obtain ⟨h0,k0⟩ := maps f p 0 (by decide)
  obtain ⟨h8,k8⟩ := maps f p 8 (by decide)
  obtain ⟨h9,k9⟩ := maps f p 9 (by decide)
  have choices : ∀ a b c : V, H a = true → H b = true → H c = true →
    E a c = true → E a (mate c) = true → E (mate a) b = true → E (mate a) (mate b) = true → E b (mate c) = true → E c (mate b) = true → E (mate b) (mate c) = true → (a = 0 ∧ b = 8 ∧ c = 9) ∨ (a = 1 ∧ b = 9 ∧ c = 8) := by decide +kernel
  have opt := choices (f 0) (f 8) (f 9) h0 h8 h9
  rw [k0,k8,k9] at opt
  have fix : ∀ x : V, H x = true → f (f x) = x := by
    rcases opt (p 0 9 (by decide)) (p 0 12 (by decide)) (p 1 8 (by decide)) (p 1 11 (by decide)) (p 8 12 (by decide)) (p 9 11 (by decide)) (p 11 12 (by decide)) with ⟨u,v,w⟩|⟨u,v,w⟩
    · intro x hx
      have a0 := u
      have a1 : f 1 = 1 := k0.symm.trans (congrArg mate u)
      have a8 := v
      have a11 : f 11 = 11 := k8.symm.trans (congrArg mate v)
      have a9 := w
      have a12 : f 12 = 12 := k9.symm.trans (congrArg mate w)
      have casesH : ∀ z, H z = true → z=0 ∨ z=1 ∨ z=8 ∨ z=9 ∨ z=11 ∨ z=12 := by decide
      rcases casesH x hx with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [a0,a1,a8,a9,a11,a12]
    · intro x hx
      have a0 := u
      have a1 : f 1 = 0 := k0.symm.trans (congrArg mate u)
      have a8 := v
      have a11 : f 11 = 12 := k8.symm.trans (congrArg mate v)
      have a9 := w
      have a12 : f 12 = 11 := k9.symm.trans (congrArg mate w)
      have casesH : ∀ z, H z = true → z=0 ∨ z=1 ∨ z=8 ∨ z=9 ∨ z=11 ∨ z=12 := by decide
      rcases casesH x hx with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [a0,a1,a8,a9,a11,a12]
  let g := fun x => f (f x)
  have adj (i j : V) (e : E i j = true) (hj : g j = j) : E (g i) j = true := by
    have t : E (g i) (g j) = true := q i j e
    rwa [hj] at t
  have z0 : g 0 = 0 := fix 0 (by decide)
  have z1 : g 1 = 1 := fix 1 (by decide)
  have z8 : g 8 = 8 := fix 8 (by decide)
  have z9 : g 9 = 9 := fix 9 (by decide)
  have z11 : g 11 = 11 := fix 11 (by decide)
  have z12 : g 12 = 12 := fix 12 (by decide)
  have z2 : g 2 = 2 := by
    have b : ∀ x y : V, E x 0 = true → E x 1 = true → E x 8 = true → E x 9 = true → E y 0 = true → E y 1 = true → E y 8 = true → E x y = true → x = 2 := by decide +kernel
    exact b (g 2) (g 3) (adj 2 0 (by decide) z0) (adj 2 1 (by decide) z1) (adj 2 8 (by decide) z8) (adj 2 9 (by decide) z9) (adj 3 0 (by decide) z0) (adj 3 1 (by decide) z1) (adj 3 8 (by decide) z8) (q 2 3 (by decide))
  have z4 : g 4 = 4 := by
    have b : ∀ x y : V, E x 0 = true → E x 1 = true → E x 8 = true → E x 11 = true → E y 8 = true → E y 9 = true → E y 11 = true → E y 12 = true → E x y = true → x = 4 := by decide +kernel
    exact b (g 4) (g 10) (adj 4 0 (by decide) z0) (adj 4 1 (by decide) z1) (adj 4 8 (by decide) z8) (adj 4 11 (by decide) z11) (adj 10 8 (by decide) z8) (adj 10 9 (by decide) z9) (adj 10 11 (by decide) z11) (adj 10 12 (by decide) z12) (q 4 10 (by decide))
  have z5 : g 5 = 5 := by
    have b : ∀ x y : V, E x 0 = true → E x 1 = true → E x 4 = true → E x 9 = true → E x 12 = true → E y 4 = true → E y 8 = true → E y 9 = true → E y 11 = true → E y 12 = true → E x y = true → x = 5 := by decide +kernel
    exact b (g 5) (g 10) (adj 5 0 (by decide) z0) (adj 5 1 (by decide) z1) (adj 5 4 (by decide) z4) (adj 5 9 (by decide) z9) (adj 5 12 (by decide) z12) (adj 10 4 (by decide) z4) (adj 10 8 (by decide) z8) (adj 10 9 (by decide) z9) (adj 10 11 (by decide) z11) (adj 10 12 (by decide) z12) (q 5 10 (by decide))
  have z10 : g 10 = 10 := by
    have b : ∀ x y : V, E x 4 = true → E x 5 = true → E x 8 = true → E x 9 = true → E x 11 = true → E x 12 = true → E y 0 = true → E y 1 = true → E y 2 = true → E y 4 = true → E y 8 = true → E x y = true → x = 10 := by decide +kernel
    exact b (g 10) (g 3) (adj 10 4 (by decide) z4) (adj 10 5 (by decide) z5) (adj 10 8 (by decide) z8) (adj 10 9 (by decide) z9) (adj 10 11 (by decide) z11) (adj 10 12 (by decide) z12) (adj 3 0 (by decide) z0) (adj 3 1 (by decide) z1) (adj 3 2 (by decide) z2) (adj 3 4 (by decide) z4) (adj 3 8 (by decide) z8) (q 10 3 (by decide))
  have z7 : g 7 = 7 := by
    have b : ∀ x : V, E x 0 = true → E x 1 = true → E x 8 = true → E x 9 = true → E x 11 = true → E x 12 = true → x = 7 := by decide +kernel
    exact b (g 7) (adj 7 0 (by decide) z0) (adj 7 1 (by decide) z1) (adj 7 8 (by decide) z8) (adj 7 9 (by decide) z9) (adj 7 11 (by decide) z11) (adj 7 12 (by decide) z12)
  have z3 : g 3 = 3 := by
    have b : ∀ x : V, E x 0 = true → E x 1 = true → E x 2 = true → E x 4 = true → E x 8 = true → E x 10 = true → x = 3 := by decide +kernel
    exact b (g 3) (adj 3 0 (by decide) z0) (adj 3 1 (by decide) z1) (adj 3 2 (by decide) z2) (adj 3 4 (by decide) z4) (adj 3 8 (by decide) z8) (adj 3 10 (by decide) z10)
  have z6 : g 6 = 6 := by
    have b : ∀ x : V, E x 0 = true → E x 1 = true → E x 2 = true → E x 5 = true → E x 9 = true → E x 10 = true → x = 6 := by decide +kernel
    exact b (g 6) (adj 6 0 (by decide) z0) (adj 6 1 (by decide) z1) (adj 6 2 (by decide) z2) (adj 6 5 (by decide) z5) (adj 6 9 (by decide) z9) (adj 6 10 (by decide) z10)
  intro x
  have all : ∀ x : V, x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 ∨ x=9 ∨ x=10 ∨ x=11 ∨ x=12 := by decide
  rcases all x with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact z0
  · exact z1
  · exact z2
  · exact z3
  · exact z4
  · exact z5
  · exact z6
  · exact z7
  · exact z8
  · exact z9
  · exact z10
  · exact z11
  · exact z12

theorem recovery (f : V → V) (p : Keeps f) : Actual.Recover f id := by
  unfold Actual.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  exact (rigid f p x).symm.trans ((congrArg f h).trans (rigid f p y))

theorem unique (z : V) (h : ∀ i, E z i = true ↔ ∃ y, thick i y) : z = 7 := by
  have t : ∀ x : V, (∀ i, E x i = true ↔ E 7 i = true) → x = 7 := by decide +kernel
  exact t z (fun i => (h i).trans (represents i).symm)

#print axioms bip
#print axioms support
#print axioms represents
#print axioms maps
#print axioms rigid
#print axioms recovery
#print axioms unique
end Stable
