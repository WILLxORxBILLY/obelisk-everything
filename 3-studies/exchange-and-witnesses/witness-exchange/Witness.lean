import Std
namespace Witness
set_option autoImplicit false
variable {A : Type} (B : A → A → Bool)

def D (p h t : A) : Prop := B t p ≠ B t h
def blind (p h x y : A) : Prop := ∀ t, B t p = B t h → B t x = B t y
def separated : Prop := ∀ x y, (∀ t, B t x = B t y) → x = y
def exactMap (p h : A) (f : A → A) : Prop :=
  f p = h ∧ (∀ s t, B (f s) (f t) = B s t) ∧
  ∀ t, B t p = B t h → f t = t

theorem forced (p h : A) (f : A → A) (send : f p = h)
    (keep : ∀ s t, B (f s) (f t) = B s t) (t : A) (d : D B p h t) : f t ≠ t := by
  intro eq
  have e := keep t p
  rw [eq,send] at e
  exact d e.symm

theorem hidden (p h : A) (f : A → A) (m : exactMap B p h f) (x : A) :
    blind B p h x (f x) := by
  intro t same
  have e := m.2.1 t x
  rw [m.2.2 t same] at e
  exact e.symm

def covered (p h : A) : Prop :=
  ∀ x, D B p h x → ∃ y, y ≠ x ∧ blind B p h x y

theorem necessary (p h : A) (f : A → A) (m : exactMap B p h f) :
    covered B p h := fun x d => ⟨f x,forced B p h f m.1 m.2.1 x d,hidden B p h f m x⟩

-- If a hidden alternative fails to reproduce the full set of witnesses,
-- it gives a strictly finer nonempty distinction in the same table.
def finer (p h x y : A) : Prop :=
  (∃ t, D B x y t) ∧ blind B p h x y ∧ ∃ t, D B p h t ∧ B t x = B t y

theorem descent (sep : separated B) (p h x y t : A) (ne : y ≠ x)
    (hide : blind B p h x y) (d : D B p h t) (same : B t x = B t y) :
    finer B p h x y := by
  refine ⟨?_,hide,t,d,same⟩
  apply Classical.byContradiction
  intro none
  apply ne
  apply sep
  intro u
  cases a : B u x <;> cases b : B u y <;> first | rfl | exact False.elim (none ⟨u,by simp [D,a,b]⟩)

-- No single probe, answer label or operation on positions is privileged.
def mate (p h x y : A) : Prop :=
  ∀ t, (B t x = B t y ↔ B t p = B t h)

theorem recover (sep : separated B) (p h : A) (noFiner : ∀ x y, ¬ finer B p h x y)
    (x y : A) (ne : y ≠ x) (hide : blind B p h x y) : mate B p h x y := by
  intro t
  refine ⟨fun e => ?_,hide t⟩
  by_cases k : B t p = B t h
  · exact k
  · exact False.elim (noFiner x y (descent B sep p h x y t ne hide k e))

theorem only (sep : separated B) (p h x y z : A)
    (a : mate B p h x y) (b : mate B p h x z) : y = z := by
  apply sep
  intro t
  have k := (a t).trans (b t).symm
  cases u : B t x <;> cases v : B t y <;> cases w : B t z <;> simp [u,v,w] at k ⊢

-- This relation may be partial on a raw table.
def graph (p h x y : A) : Prop :=
  (B x p = B x h ∧ y = x) ∨ (D B p h x ∧ mate B p h x y)

theorem unique (sep : separated B) (p h x y z : A)
    (a : graph B p h x y) (b : graph B p h x z) : y = z := by
  rcases a with ⟨e,rfl⟩|⟨e,m⟩ <;> rcases b with ⟨k,rfl⟩|⟨k,n⟩
  · rfl
  · exact False.elim (k e)
  · exact False.elim (e k)
  · exact only B sep p h x y z m n

theorem total (sep : separated B) (p h : A) (noFiner : ∀ x y, ¬ finer B p h x y)
    (cover : covered B p h) (x : A) : ∃ y, graph B p h x y := by
  by_cases d : B x p = B x h
  · exact ⟨x,Or.inl ⟨d,rfl⟩⟩
  · obtain ⟨y,n,k⟩ := cover x d
    exact ⟨y,Or.inr ⟨d,recover B sep p h noFiner x y n k⟩⟩

variable (sym : ∀ s t, B s t = B t s) (alt : ∀ t, B t t = false)
include sym alt

theorem remains (p h x y : A) (pos : B p h = true)
    (d : D B p h x) (m : mate B p h x y) : D B p h y := by
  have u := m p
  have v := m h
  rw [sym p x,sym p y,alt,pos] at u
  rw [sym h x,sym h y,sym h p,alt,pos] at v
  unfold D at *
  cases a : B x p <;> cases b : B x h <;> cases c : B y p <;> cases e : B y h <;>
    simp [a,b,c,e] at u v d ⊢

theorem reverse (p h x y : A) (pos : B p h = true)
    (g : graph B p h x y) : graph B p h y x := by
  rcases g with ⟨e,rfl⟩|⟨d,m⟩
  · exact Or.inl ⟨e,rfl⟩
  · exact Or.inr ⟨remains B sym alt p h x y pos d m,fun t => eq_comm.trans (m t)⟩

theorem preserve (p h x y u v : A) (pos : B p h = true)
    (g : graph B p h x y) (k : graph B p h u v) : B y v = B x u := by
  rcases g with ⟨e,rfl⟩|⟨d,m⟩ <;> rcases k with ⟨a,rfl⟩|⟨b,n⟩
  · rfl
  · exact ((n y).mpr e).symm
  · rw [sym y v,sym x v]; exact ((m v).mpr a).symm
  · have i : B x u ≠ B y u := by
      rw [sym x u,sym y u]; exact fun eq => b ((m u).mp eq)
    have j : B y u ≠ B y v := fun eq => remains B sym alt p h x y pos d m ((n y).mp eq)
    cases r : B x u <;> cases s : B y u <;> cases t : B y v <;>
      simp [r,s,t] at i j ⊢

theorem derive (sep : separated B) (p h : A) (pos : B p h = true)
    (noFiner : ∀ x y, ¬ finer B p h x y) :
    covered B p h ↔ ∃ f, exactMap B p h f ∧ (∀ x, f (f x) = x) ∧
      ∀ g, exactMap B p h g → ∀ x, g x = f x := by
  constructor
  · intro cover
    have all := total B sep p h noFiner cover
    let f := fun x => Classical.choose (all x)
    have G : ∀ x, graph B p h x (f x) := fun x => Classical.choose_spec (all x)
    refine ⟨f,⟨?_,fun x y => preserve B sym alt p h x (f x) y (f y) pos (G x) (G y),?_⟩,?_,?_⟩
    · exact unique B sep p h p _ _ (G p) (Or.inr ⟨by simp [D,alt,pos],fun _ => Iff.rfl⟩)
    · intro x same
      exact unique B sep p h x _ _ (G x) (Or.inl ⟨same,rfl⟩)
    · intro x
      exact unique B sep p h _ _ _ (G (f x)) (reverse B sym alt p h x _ pos (G x))
    · intro g m x
      refine unique B sep p h x _ _ ?_ (G x)
      by_cases e : B x p = B x h
      · exact Or.inl ⟨e,m.2.2 x e⟩
      · exact Or.inr ⟨e,recover B sep p h noFiner x _ (forced B p h g m.1 m.2.1 x e)
          (hidden B p h g m x)⟩
  · rintro ⟨f,k,_⟩
    exact necessary B p h f k
end Witness
#print axioms Witness.forced
#print axioms Witness.necessary
#print axioms Witness.descent
#print axioms Witness.recover
#print axioms Witness.unique
#print axioms Witness.total
#print axioms Witness.reverse
#print axioms Witness.preserve
#print axioms Witness.derive

namespace Witness
variable {A : Type} (B : A → A → Bool)
-- Arithmetic notation is introduced only to describe the derived truth tables.
def bit (p h t : A) := xor (B t p) (B t h)
theorem read (p h x y t : A) (g : graph B p h x y) :
    B t y = xor (B t x) (bit B p h x && bit B p h t) := by
  rcases g with ⟨a,rfl⟩|⟨d,m⟩
  · simp [bit,a]
  · have k := m t
    unfold D at d
    unfold bit
    have on : xor (B x p) (B x h) = true := by
      cases i : B x p <;> cases j : B x h <;> simp [i,j] at d ⊢
    rw [on]
    cases i : B t p <;> cases j : B t h <;> cases u : B t x <;> cases v : B t y <;>
      simp [i,j,u,v] at k ⊢

def cross (p h r s : A) := xor (bit B p h r) (bit B p h s)
theorem reciprocal (sym : ∀ s t, B s t = B t s) (p h r s : A) :
    cross B p h r s = cross B r s p h := by
  unfold cross bit
  rw [sym r p,sym r h,sym s p,sym s h]
  cases B p r <;> cases B p s <;> cases B h r <;> cases B h s <;> rfl

private theorem distribute : ∀ a b c d e : Bool,
    xor (xor a (c && d)) (xor b (c && e)) = xor (xor a b) (c && xor d e) := by decide
theorem update (sym : ∀ s t, B s t = B t s) (p h r s x y : A) (g : graph B p h x y) :
    bit B r s y = xor (bit B r s x) (bit B p h x && cross B p h r s) := by
  unfold bit
  rw [sym y r,sym y s,sym x r,sym x s,read B p h x y r g,read B p h x y s g]
  exact distribute _ _ _ _ _

private theorem twice : ∀ a b c d e : Bool,
    xor (xor a (b && c)) (d && e) = xor (xor a (d && e)) (b && c) := by decide
theorem commute (sep : separated B) (sym : ∀ s t, B s t = B t s)
    (p h r s : A) (f g : A → A)
    (off : cross B p h r s = false) (x : A)
    (fx : graph B p h x (f x)) (gx : graph B r s x (g x))
    (fg : graph B p h (g x) (f (g x))) (gf : graph B r s (f x) (g (f x))) : g (f x) = f (g x) := by
  apply sep
  intro t
  rw [read B _ _ _ _ t gf,read B _ _ _ _ t fg,
      read B _ _ _ _ t fx,read B _ _ _ _ t gx,
      update B sym _ _ _ _ _ _ fx,update B sym _ _ _ _ _ _ gx,
      reciprocal B sym r s p h,off]
  simp only [Bool.and_false,Bool.xor_false]
  exact twice _ _ _ _ _

private theorem thrice : ∀ a b c d e : Bool,
    xor (xor (xor a (b && c)) (xor d b && e)) (xor b (xor d b) && c) =
    xor (xor (xor a (d && e)) (xor b d && c)) (xor d (xor b d) && e) := by decide
theorem braid (sep : separated B) (sym : ∀ s t, B s t = B t s) (alt : ∀ t, B t t = false)
    (p h r s : A) (f g : A → A)
    (on : cross B p h r s = true) (x : A)
    (fx : graph B p h x (f x)) (gx : graph B r s x (g x))
    (fg : graph B p h (g x) (f (g x))) (gf : graph B r s (f x) (g (f x)))
    (fgf : graph B p h (g (f x)) (f (g (f x)))) (gfg : graph B r s (f (g x)) (g (f (g x)))) : f (g (f x)) = g (f (g x)) := by
  apply sep
  intro t
  have own (u v : A) : cross B u v u v = xor (B u u) (B v v) := by
    unfold cross bit
    rw [sym v u]
    cases B u u <;> cases B u v <;> cases B v v <;> rfl
  rw [read B _ _ _ _ t fgf,read B _ _ _ _ t gfg,
      read B _ _ _ _ t gf,read B _ _ _ _ t fg,
      read B _ _ _ _ t fx,read B _ _ _ _ t gx,
      update B sym _ _ _ _ _ _ gf,update B sym _ _ _ _ _ _ fg]
  simp only [update B sym _ _ _ _ _ _ fx,update B sym _ _ _ _ _ _ gx,
    reciprocal B sym r s p h,on,own,alt,Bool.and_true,Bool.and_false,Bool.xor_false]
  exact thrice _ _ _ _ _
end Witness
#print axioms Witness.read
#print axioms Witness.commute
#print axioms Witness.braid

namespace Inequality
variable {A : Type} [DecidableEq A]
def table (p h : A) := decide (p ≠ h)
def trade (p h t : A) := if t = p then h else if t = h then p else t
theorem all_pairs (p h : A) (ne : p ≠ h) : Witness.exactMap table p h (trade p h) := by
  have back (x : A) : trade p h (trade p h x) = x := by
    by_cases a : x = p
    · simp [a,trade,Ne.symm ne]
    by_cases b : x = h
    · simp [b,trade,Ne.symm ne]
    simp [trade,a,b]
  have inj : Function.Injective (trade p h) := by
    intro x y e
    have k := congrArg (trade p h) e
    rwa [back,back] at k
  refine ⟨by simp [trade],?_,?_⟩
  · intro x y
    simp [table,inj.eq_iff]
  · intro t same
    by_cases a : t = p
    · simp [table,a,ne] at same
    by_cases b : t = h
    · simp [table,b,Ne.symm ne] at same
    simp [trade,a,b]

theorem no_sum (p h u v : A) (a : u ≠ p) (b : u ≠ h) (c : v ≠ p) (d : v ≠ h)
    (e : u ≠ v) : ¬ ∃ z, ∀ t, table t z = true ↔ Witness.D table p h t := by
  rintro ⟨z,k⟩
  have i := k u
  have j := k v
  simp [table,Witness.D,a,b] at i
  simp [table,Witness.D,c,d] at j
  exact e (i.trans j.symm)
end Inequality
#print axioms Inequality.all_pairs
#print axioms Inequality.no_sum
