namespace OrbitLoss
open Native Coordinates Correlation Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
abbrev Pairing (P : Type) := (P × P) × (P × P)
abbrev ReadOrder := Bool × Bool × Bool
def rev (i : Bool) (p : P × P) := if i then p.swap else p
def order (v : Pairing P) (t : ReadOrder) : Pairing P :=
  let x := rev t.1 v
  (rev t.2.1 x.1,rev t.2.2 x.2)
def valid (v : Pairing P) := four v.1.1 v.1.2 v.2.1 v.2.2
def hit (H : Op P) (v : Pairing P) := comparison H v.1.1 v.1.2 v.2.1 v.2.2
def spectrum (H : Op P) (v : Pairing P) (n : ℕ) := ∃ t, hit H (order v t) n
def fam (H : Op P) (a b c : P) (n : ℕ) : Pairing P := ((a,b),(c,far H a b c n))

theorem reorders (t : ReadOrder) :
    Function.Surjective (fun u : ReadOrder => (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2)) := by
  rintro ⟨i,j,k⟩
  refine ⟨(t.1 ^^ i, (if t.1 ^^ i then t.2.2 else t.2.1) ^^ j,
    (if t.1 ^^ i then t.2.1 else t.2.2) ^^ k),?_⟩
  simp
theorem unsigned (H : Op P) (v : Pairing P) (t : ReadOrder) :
    spectrum H (order v t) = spectrum H v := by
  have law (u : ReadOrder) : order (order v t) u = order v (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2) := by
    rcases t with ⟨i,j,k⟩;rcases u with ⟨l,m,n⟩
    cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> rfl
  funext n;apply propext
  constructor
  · rintro ⟨u,e⟩;rw [law] at e;exact ⟨_,e⟩
  · rintro ⟨u,e⟩;obtain ⟨w,g⟩ := reorders t u
    dsimp only at g
    exact ⟨w,by rw [law,g];exact e⟩

def act (g : P → P) (v : Pairing P) : Pairing P :=
  ((g v.1.1,g v.1.2),(g v.2.1,g v.2.2))
theorem invariantJoint (h : Axiom H) (v : Pairing P) (u w : P) :
    spectrum H (act (s H u w) v) = spectrum H v := by
  have k (t : ReadOrder) : order (act (s H u w) v) t = act (s H u w) (order v t) := by
    rcases t with ⟨i,j,l⟩;cases i <;> cases j <;> cases l <;> rfl
  funext n;apply propext
  simp only [spectrum,k]
  simp only [hit,act,invariant h]
theorem permute {v : Pairing P} (f : valid v) (t : ReadOrder) : valid (order v t) := by
  rcases v with ⟨⟨i,j⟩,⟨l,m⟩⟩
  rcases t with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> simp [valid,order,rev,four] at f ⊢ <;> grind
theorem one (h : Axiom H) {v : Pairing P} (f : valid v) {i j}
    (a : hit H v i) (b : hit H v j) : i=j :=
  farInjective h f.1 f.2.1 f.2.2.1 (a.trans b.symm)
theorem contains (H : Op P) (a b c : P) (n : ℕ) : spectrum H (fam H a b c n) n :=
  ⟨(false,false,false),rfl⟩

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
-- Each distinct pooled response is compatible with at most eight members of the family.
theorem atMostEight {I : Type} (f : I → ℕ) (j : Function.Injective f) {z : ℕ}
    (k : ∀ i, spectrum H (fam H a b c (f i)) = spectrum H (fam H a b c z)) :
    ∃ r : I → ReadOrder, Function.Injective r := by
  have l (i : I) := contains H a b c (f i)
  have e (i : I) : spectrum H (fam H a b c z) (f i) := by rw [← k i];exact l i
  unfold spectrum at e
  choose r m using e
  refine ⟨r,fun x y t => j ?_⟩
  have q := m x;rw [t] at q
  have v : valid (fam H a b c z) := disjoint h ab ac bc z
  exact one h (permute v _) q (m y)
theorem lower {I Y : Type} [Fintype I] [Fintype Y] (f : I → ℕ) (j : Function.Injective f)
    (tag : I → Y) (k : Return.solve (fun i => (localPair H a b c (f i),tag i))
      (fun i => spectrum H (fam H a b c (f i)))) : Fintype.card I ≤ 8 * Fintype.card Y := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  let S := Set.range tag
  have get (y : S) := Classical.choose_spec y.property
  let rep (y : S) := Classical.choose y.property
  let img (i : I) : S := ⟨tag i,i,rfl⟩
  have e (i : I) : spectrum H (fam H a b c (f (rep (img i)))) (f i) := by
    have a1 : tag (rep (img i)) = tag i := get (img i)
    rw [k _ i (Prod.ext (indist h ab ac bc _ _) a1)]
    exact contains _ _ _ _ _
  unfold spectrum at e
  choose r m using e
  have bnd : Function.Injective (fun i => (r i,tag i)) := by
    intro x y v;obtain ⟨u,w⟩ := Prod.mk.inj v
    have g : img x=img y := Subtype.ext w
    have q := m x;rw [u,g] at q
    have p : valid (fam H a b c (f (rep (img y)))) := disjoint h ab ac bc _
    exact j (one h (permute p _) q (m y))
  have v := Fintype.card_le_of_injective _ bnd
  simpa [ReadOrder,Fintype.card_prod] using v
theorem noFinite {Y : Type} [Fintype Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i))
      (fun i => spectrum H (fam H a b c i)) := by
  intro k
  let n := 8 * Fintype.card Y + 1
  have f : Return.solve (fun i : Fin n => (localPair H a b c i.val,tag i.val))
      (fun i => spectrum H (fam H a b c i.val)) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun i j => k i.val j.val
  have m := lower h ab ac bc Fin.val Fin.val_injective _ f
  rw [Fintype.card_fin] at m;unfold n at m;omega
end
end OrbitLoss
