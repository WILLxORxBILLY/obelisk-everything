import Std
set_option autoImplicit false
namespace Cut
variable {X A M V W : Type}

-- A hidden move supplies no update. A received zero is a real symbol.
inductive Paired (start : X → X → Prop)
    (edge : X → Option A → X → Prop) : X → X → Prop
  | seed {x y} : start x y → Paired start edge x y
  | hideL {x y z} : Paired start edge x y → edge x none z → Paired start edge z y
  | hideR {x y z} : Paired start edge x y → edge y none z → Paired start edge x z
  | sync {x y p q a} : Paired start edge x y → edge x (some a) p →
      edge y (some a) q → Paired start edge p q

def feed (f : A → M → M) (m : M) : Option A → M
  | none => m
  | some a => f a m

theorem sameMemory (start : X → X → Prop) (edge : X → Option A → X → Prop)
    (R : X → M → Prop) (f : A → M → M)
    (init : ∀ x y, start x y → ∃ m, R x m ∧ R y m)
    (closed : ∀ x m a y, R x m → edge x a y → R y (feed f m a))
    {x y} (p : Paired start edge x y) : ∃ m, R x m ∧ R y m := by
  induction p with
  | seed e => exact init _ _ e
  | hideL _ e ih =>
    obtain ⟨m,l,r⟩ := ih
    exact ⟨m,closed _ m none _ l e,r⟩
  | hideR _ e ih =>
    obtain ⟨m,l,r⟩ := ih
    exact ⟨m,l,closed _ m none _ r e⟩
  | sync _ e g ih =>
    obtain ⟨m,l,r⟩ := ih
    exact ⟨_,closed _ m _ _ l e,closed _ m _ _ r g⟩

theorem noise (add : V → V → V) (L : V → W) (zero : W)
    (linear : ∀ u v, L (add u v) = zero ↔ L u = L v)
    (trial : X → V → Prop) (bad : X → X → Prop) :
    (∀ i j u v, trial i u → trial j v → bad i j → L u ≠ L v) ↔
    ∀ i j u v, trial i u → trial j v → bad i j → L (add u v) ≠ zero := by
  simp only [Ne,linear]

abbrev Cell (X : Type) := X → Prop
def Into (E : X → X → Prop) (S T : Cell X) := ∀ x y, S x → E x y → T y
def Match (E F : X → X → Prop) (S T : Cell X) := Into E S T ∧ Into F T S
structure Rows (M : Type) where
  fromL : M → M
  fromR : M → M
  toL : M → M
  toR : M → M
  l : ∀ x, fromL (toL x) = x
  r : ∀ x, fromR (toR x) = x
  l' : ∀ x, toL (fromL x) = x
  r' : ∀ x, toR (fromR x) = x

theorem balance (E F : X → X → Prop) (T : M → Cell X) :
    (∃ f g : M → M, (∀ i, g (f i) = i) ∧ (∀ i, f (g i) = i) ∧
       (∀ i, Into E (T i) (T (f i))) ∧ (∀ i, Into F (T i) (T (g i)))) ↔
    ∃ b : Rows M, ∀ j, Match E F (T (b.fromL j)) (T (b.fromR j)) := by
  constructor
  · rintro ⟨f,g,h,k,p,q⟩
    refine ⟨⟨id,f,id,g,fun _ => rfl,k,fun _ => rfl,h⟩,?_⟩
    intro j
    exact ⟨p j,by change Into F (T (f j)) (T j); simpa only [h] using q (f j)⟩
  · rintro ⟨b,r⟩
    refine ⟨fun i => b.fromR (b.toL i),fun i => b.fromL (b.toR i),?_,?_,?_,?_⟩
    · intro i
      simp only [b.r',b.l]
    · intro i
      simp only [b.l',b.r]
    · intro i
      simpa only [b.l] using (r (b.toL i)).1
    · intro i
      simpa only [b.r] using (r (b.toR i)).2

-- M can itself be a joint slot tuple, with its actual alias pattern.
theorem joint (ok : M → M → Prop) :
    (∃ f g : M → M, (∀ i, g (f i) = i) ∧ (∀ i, f (g i) = i) ∧ (∀ i, ok i (f i))) ↔
    ∃ b : Rows M, ∀ j, ok (b.fromL j) (b.fromR j) := by
  constructor
  · rintro ⟨f,g,h,k,p⟩
    exact ⟨⟨id,f,id,g,fun _ => rfl,k,fun _ => rfl,h⟩,p⟩
  · rintro ⟨b,r⟩
    refine ⟨fun i => b.fromR (b.toL i),fun i => b.fromL (b.toR i),?_,?_,?_⟩
    · intro i
      simp only [b.r',b.l]
    · intro i
      simp only [b.l',b.r]
    · intro i
      simpa only [b.l] using r (b.toL i)

def fused (op : V → V → V) (tag : W → W → W) (L : V → W)
    (b : Bool) (a : V) (x : V × W) : V × W :=
  if b then (op x.1 a,tag x.2 (L a)) else x

theorem twice (op : V → V → V) (tag : W → W → W) (L : V → W)
    (h : ∀ x a, op (op x a) a = x) (k : ∀ x a, tag (tag x a) a = x)
    (b : Bool) (a : V) (x : V × W) :
    fused op tag L b a (fused op tag L b a x) = x := by
  cases b <;> simp [fused,h,k]

theorem occurrence (op : V → V → V) (tag : W → W → W) (L : V → W)
    (z : W) (unit : ∀ t, tag z t = t) (a : V) (x : V) (b : Bool)
    (visible : L a ≠ z) :
    (fused op tag L b a (x,z)).2 ≠ z ↔ b = true := by
  cases b <;> simp [fused,unit,visible]

#print axioms sameMemory
#print axioms noise
#print axioms balance
#print axioms joint
#print axioms twice
#print axioms occurrence
end Cut
