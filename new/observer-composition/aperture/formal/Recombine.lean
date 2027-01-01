import Std
set_option autoImplicit false

namespace Aperture45

/-- Explicit monoids. No subtraction, scalar, metric, or sign data. -/
structure Payload (A : Type) where
  zero : A
  add : A → A → A
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  right : ∀ x, add x zero = x

namespace Payload
variable {A : Type} (a : Payload A)
local infixl:65 " +ₐ " => a.add

theorem left (x : A) : a.zero +ₐ x = x := by rw [a.comm,a.right]

theorem regroup (w x y z : A) :
    (w +ₐ x) +ₐ (y +ₐ z) = (w +ₐ y) +ₐ (x +ₐ z) := by
  rw [a.assoc, ← a.assoc x, a.comm x y, a.assoc y, ← a.assoc]

theorem opposite_unique (x y z : A)
    (p : x +ₐ y = a.zero) (q : x +ₐ z = a.zero) : y = z := by
  calc
    y = (x +ₐ z) +ₐ y := by rw [q,a.left]
    _ = z +ₐ (x +ₐ y) := by rw [a.comm x z,a.assoc]
    _ = z := by rw [p,a.right]

def Opposites : Prop := ∀ x, ∃ y, x +ₐ y = a.zero
def DoubleOne : Prop := ∀ x y, x +ₐ x = y +ₐ y → x = y
def DoubleAll : Prop := ∀ x, ∃ y, y +ₐ y = x
def Ready : Prop := a.Opposites ∧ a.DoubleOne ∧ a.DoubleAll
end Payload

/-- Two additive readings of simultaneous paths. Only one dark output is demanded. -/
structure Readout {A E O : Type} (a : Payload A) (e : Payload E) (o : Payload O) where
  p : A → A → E
  r : A → A → O
  origin : p a.zero a.zero = e.zero
  addP : ∀ w x y z, p (a.add w y) (a.add x z) = e.add (p w x) (p y z)
  addR : ∀ w x y z, r (a.add w y) (a.add x z) = o.add (r w x) (r y z)
  symP : ∀ x y, p x y = p y x
  dark : ∀ x, r x x = o.zero

namespace Readout
variable {A E O : Type} {a : Payload A} {e : Payload E} {o : Payload O}
    (f : Readout a e o)
local infixl:65 " +ₐ " => a.add
local infixl:65 " +ₑ " => e.add
local infixl:65 " +ₒ " => o.add

def Faithful : Prop := ∀ w x y z, f.p w x = f.p y z → f.r w x = f.r y z → w = y ∧ x = z
def Axis : Prop := ∀ x, ∃ y z, f.p y z = e.zero ∧ f.r y z = f.r x a.zero
def Cover : Prop := ∀ u v, ∃ x y, f.p x y = u ∧ f.r x y = v

theorem even (x y : A) : f.p x y = f.p (x +ₐ y) a.zero := by
  have h := f.addP x a.zero a.zero y
  have k := f.addP x a.zero y a.zero
  rw [a.right, a.left, f.symP a.zero y] at h
  rw [a.right] at k
  exact h.trans k.symm

theorem odd (x y : A) : f.r x y = f.r x a.zero +ₒ f.r a.zero y := by
  have h := f.addR x a.zero a.zero y
  rw [a.right,a.left] at h
  exact h

theorem opposite (x : A) : f.r x a.zero +ₒ f.r a.zero x = o.zero := by
  rw [← f.odd, f.dark]

theorem exchange (x y : A) : f.r x y +ₒ f.r y x = o.zero := by
  rw [← f.addR, a.comm y x, f.dark]

theorem even_single (inj : f.Faithful) (x y : A)
    (h : f.p x a.zero = f.p y a.zero) : x = y := by
  apply (show f.p x x = f.p y y → x = y from fun k =>
    (inj x x y y k ((f.dark _).trans (f.dark _).symm)).1)
  have j := f.addP x a.zero a.zero x
  have i := f.addP y a.zero a.zero y
  rw [a.right, a.left, f.symP a.zero x,h] at j
  rw [a.right, a.left, f.symP a.zero y] at i
  exact j.trans i.symm

theorem odd_single (inj : f.Faithful) (x y : A)
    (h : f.r x a.zero = f.r y a.zero) : x = y := by
  apply (show f.r x y = f.r y x → x = y from fun k => (inj x y y x (f.symP _ _) k).1)
  calc
    f.r x y = o.zero := by rw [f.odd, h, f.opposite]
    _ = f.r y x := by rw [f.odd, ← h, f.opposite]

theorem double_one (inj : f.Faithful) : a.DoubleOne := by
  intro x y h
  have k : f.p x x = f.p y y := by rw [f.even, h, ← f.even]
  exact (inj x x y y k ((f.dark _).trans (f.dark _).symm)).1

/-- The pure odd calibration requests force both halves and inverses. -/
theorem half_pair (inj : f.Faithful) (ax : f.Axis) (x : A) :
    ∃ y z, y +ₐ z = a.zero ∧ y +ₐ y = x := by
  obtain ⟨y,z,p,r⟩ := ax x
  have yz : y +ₐ z = a.zero := f.even_single inj _ _ (by rw [← f.even,p,f.origin])
  have h : f.r a.zero z = f.r y a.zero := by
    apply o.opposite_unique (f.r z a.zero) _ _ (f.opposite _)
    rw [o.comm, ← f.addR, yz, a.right, f.dark]
  refine ⟨y,z,yz,f.odd_single inj _ _ ?_⟩
  rw [← r, f.odd y z, h, ← f.addR, a.right]

theorem necessity (inj : f.Faithful) (ax : f.Axis) : a.Ready := by
  refine ⟨?_, f.double_one inj, ?_⟩
  · intro x
    obtain ⟨y,z,h,k⟩ := f.half_pair inj ax x
    exact ⟨z +ₐ z, by rw [← k, a.regroup,h,a.right]⟩
  · intro x
    obtain ⟨y,_,_,k⟩ := f.half_pair inj ax x
    exact ⟨y,k⟩

theorem axis_of_cover (onto : f.Cover) : f.Axis :=
  fun x => onto e.zero (f.r x a.zero)

/-- In particular every binary profile has the same two outputs on the diagonal. -/
theorem diagonal (x : A) (torsion : x +ₐ x = a.zero) :
    f.p x x = e.zero ∧ f.r x x = o.zero := by
  exact ⟨by rw [f.even, torsion, f.origin],f.dark x⟩

/-- A rollback implementation can keep the missing information only in auxiliaries. -/
theorem hidden_lower {W : Type} (aux : A → A → W)
    (returnable : ∀ x y u v, f.p x y = f.p u v → f.r x y = f.r u v →
       aux x y = aux u v → x = u)
    (binary : ∀ x, x +ₐ x = a.zero)
    (x y : A) (h : aux x x = aux y y) : x = y := by
  obtain ⟨px,rx⟩ := f.diagonal x (binary x)
  obtain ⟨py,ry⟩ := f.diagonal y (binary y)
  exact returnable x x y y (px.trans py.symm) (rx.trans ry.symm) h
end Readout
end Aperture45

namespace Aperture45
namespace Payload
variable {A : Type} (a : Payload A)
local infixl:65 " +ₐ " => a.add

/-- The data realization of additive inverses, obtained from a pure-odd section. -/
structure Inverse where
  inv : A → A
  law : ∀ x, x +ₐ inv x = a.zero

noncomputable def chosen (h : a.Opposites) : a.Inverse :=
  ⟨fun x => Classical.choose (h x), fun x => Classical.choose_spec (h x)⟩

namespace Inverse
variable {a : Payload A} (n : a.Inverse)

theorem zero : n.inv a.zero = a.zero :=
  a.opposite_unique a.zero _ _ (n.law _) (a.right _)

theorem twice (x : A) : n.inv (n.inv x) = x :=
  a.opposite_unique (n.inv x) _ _ (n.law _) (by rw [a.comm,n.law])

theorem sum (x y : A) : n.inv (a.add x y) = a.add (n.inv x) (n.inv y) :=
  a.opposite_unique (a.add x y) _ _ (n.law _)
    (by rw [a.regroup, n.law, n.law, a.right])

def balance : Readout a a a where
  p x y := a.add x y
  r x y := a.add x (n.inv y)
  origin := a.right _
  addP := fun w x y z => a.regroup w y x z
  addR := fun w x y z => by rw [n.sum,a.regroup]
  symP := a.comm
  dark := n.law

/-- The two-port receiver squared is precisely componentwise doubling. -/
theorem square (x y : A) :
    n.balance.p (n.balance.p x y) (n.balance.r x y) = a.add x x ∧
    n.balance.r (n.balance.p x y) (n.balance.r x y) = a.add y y := by
  change a.add (a.add x y) (a.add x (n.inv y)) = a.add x x ∧
    a.add (a.add x y) (n.inv (a.add x (n.inv y))) = a.add y y
  constructor
  · rw [a.regroup, n.law,a.right]
  · rw [n.sum,n.twice,a.regroup,n.law,a.left]

theorem faithful_iff : n.balance.Faithful ↔ a.DoubleOne := by
  refine ⟨n.balance.double_one, ?_⟩
  intro inj w x y z p r
  obtain ⟨i,j⟩ := n.square w x
  obtain ⟨k,l⟩ := n.square y z
  rw [p,r] at i j
  exact ⟨inj _ _ (i.symm.trans k), inj _ _ (j.symm.trans l)⟩

theorem cover_iff : n.balance.Cover ↔ a.DoubleAll := by
  constructor
  · intro onto x
    obtain ⟨r,s,p,_⟩ := onto x a.zero
    obtain ⟨y,z,u,v⟩ := onto r s
    have eq := (n.square y z).1
    rw [u,v,p] at eq
    exact ⟨y,eq.symm⟩
  · intro all u v
    obtain ⟨x,p⟩ := all u
    obtain ⟨y,r⟩ := all v
    obtain ⟨i,j⟩ := n.square x y
    exact ⟨n.balance.p x y, n.balance.r x y, i.trans p, j.trans r⟩

/-- Preimage of one active even port. Each arm gets the same unique half. -/
theorem split (x h : A) (half : a.add h h = x) :
    n.balance.p h h = x ∧ n.balance.r h h = a.zero :=
  ⟨half,n.law h⟩

theorem forward_inverse (half : A → A) (d : ∀ x, a.add (half x) (half x) = x)
    (x y : A) :
    n.balance.p (n.balance.p (half x) (half y)) (n.balance.r (half x) (half y)) = x ∧
    n.balance.r (n.balance.p (half x) (half y)) (n.balance.r (half x) (half y)) = y :=
  ⟨(n.square _ _).1.trans (d x),(n.square _ _).2.trans (d y)⟩

theorem inverse_forward (inj : a.DoubleOne) (half : A → A)
    (d : ∀ x, a.add (half x) (half x) = x) (x y : A) :
    n.balance.p (half (n.balance.p x y)) (half (n.balance.r x y)) = x ∧
    n.balance.r (half (n.balance.p x y)) (half (n.balance.r x y)) = y :=
  n.faithful_iff.mpr inj _ _ _ _ (n.forward_inverse half d _ _).1
    (n.forward_inverse half d _ _).2

end Inverse

theorem representation :
    (∃ (E O : Type) (e : Payload E) (o : Payload O) (f : Readout a e o),
       f.Faithful ∧ f.Axis) ↔ a.Ready := by
  constructor
  · rintro ⟨_,_,_,_,f,inj,ax⟩
    exact f.necessity inj ax
  · rintro ⟨op,one,all⟩
    let n := a.chosen op
    exact ⟨A,A,a,a,n.balance,n.faithful_iff.mpr one,
      n.balance.axis_of_cover (n.cover_iff.mpr all)⟩

theorem full_representation :
    (∃ (E O : Type) (e : Payload E) (o : Payload O) (f : Readout a e o),
       f.Faithful ∧ f.Cover) ↔ a.Ready := by
  constructor
  · rintro ⟨_,_,_,_,f,inj,onto⟩
    exact f.necessity inj (f.axis_of_cover onto)
  · rintro ⟨op,one,all⟩
    let n := a.chosen op
    exact ⟨A,A,a,a,n.balance,n.faithful_iff.mpr one,n.cover_iff.mpr all⟩

theorem binary_no {E O : Type} {e : Payload E} {o : Payload O}
    (f : Readout a e o) (x : A) (ne : x ≠ a.zero) (binary : x +ₐ x = a.zero) :
    ¬ f.Faithful := by
  intro inj
  exact ne (f.double_one inj x a.zero (binary.trans (a.right a.zero).symm))

/-- In characteristic two the matching auxiliary is one payload. -/
theorem binary_return (binary : ∀ x, x +ₐ x = a.zero) (x y : A) :
    x +ₐ (x +ₐ y) = y := by rw [← a.assoc,binary,a.left]
end Payload

namespace Readout
variable {A E O : Type} {a : Payload A} {e : Payload E} {o : Payload O}
    (f : Readout a e o)

/-- Any such receiver on a group factors through the same sum and difference.
    The two output relabelings are injective by even_single and odd_single. -/
theorem normal_form (n : a.Inverse) (x y : A) :
    f.p x y = f.p (n.balance.p x y) a.zero ∧
    f.r x y = f.r (n.balance.r x y) a.zero := by
  refine ⟨f.even x y, ?_⟩
  have k : f.r a.zero y = f.r (n.inv y) a.zero := by
    apply o.opposite_unique (f.r y a.zero) _ _ (f.opposite _)
    rw [← f.addR, n.law, a.right, f.dark]
  change f.r x y = f.r (a.add x (n.inv y)) a.zero
  rw [f.odd x y, k, ← f.addR, a.right]

/-- Every unary arm channel is onto if paired readings are jointly onto. -/
theorem all_single (n : a.Inverse) (onto : f.Cover) (u : E) (v : O) :
    (∃ x, f.p x a.zero = u) ∧ (∃ y, f.r y a.zero = v) := by
  obtain ⟨x,y,h,k⟩ := onto u v
  obtain ⟨p,r⟩ := f.normal_form n x y
  exact ⟨⟨_,p.symm.trans h⟩,⟨_,r.symm.trans k⟩⟩
end Readout
end Aperture45

namespace Aperture45
namespace Row

/-- A finite set partitioned into disjoint pairs has even size. -/
theorem paired {O : Type} [DecidableEq O] (m : O → O)
    (xs : List O) (unique : xs.Nodup)
    (pairs : ∀ x ∈ xs, m x ∈ xs ∧ m x ≠ x ∧ m (m x) = x) :
    xs.length % 2 = 0 := by
  match xs with
  | [] => rfl
  | x :: ys =>
    obtain ⟨hx,ne,twice⟩ := pairs x List.mem_cons_self
    have h : m x ∈ ys := (List.mem_cons.mp hx).resolve_left ne
    obtain ⟨fresh,unique'⟩ := List.nodup_cons.mp unique
    have reduced : ∀ y ∈ ys.erase (m x),
        m y ∈ ys.erase (m x) ∧ m y ≠ y ∧ m (m y) = y := by
      intro y ymem
      have ym := List.mem_of_mem_erase ymem
      obtain ⟨my,nmy,yy⟩ := pairs y (List.mem_cons_of_mem _ ym)
      have h1 : m y ≠ x := by
        intro same
        have ee : y = m x := yy.symm.trans (congrArg m same)
        exact unique'.not_mem_erase (ee ▸ ymem)
      have h2 : m y ≠ m x := by
        intro same
        have ee : y = x := yy.symm.trans ((congrArg m same).trans twice)
        exact fresh (ee ▸ ym)
      exact ⟨(List.mem_erase_of_ne h2).mpr ((List.mem_cons.mp my).resolve_left h1),nmy,yy⟩
    have k := paired m _ (unique'.erase _) reduced
    rw [List.length_erase_of_mem h] at k
    have pos := List.length_pos_of_mem h
    rw [List.length_cons]
    omega
termination_by xs.length
decreasing_by rw [List.length_erase_of_mem h,List.length_cons]; omega

/-- A single full row containing a diagonal forces odd size. The output alphabets
    and the path alphabet can be completely different. No addition is used. -/
theorem odd {A E O : Type} [DecidableEq O] (P : A → A → E) (R : A → A → O)
    (z : O) (d : A) (xs : List O) (unique : xs.Nodup)
    (symmetric : ∀ x y, P x y = P y x) (dark : ∀ x, R x x = z)
    (faithful : ∀ x y u v, P x y = P u v → R x y = R u v → x = u ∧ y = v)
    (row : ∀ t, t ∈ xs ↔ ∃ x y, P x y = P d d ∧ R x y = t) :
    xs.length % 2 = 1 := by
  classical
  have pre : ∀ t : O, ∃ w : A × A, t ∈ xs →
      P w.1 w.2 = P d d ∧ R w.1 w.2 = t := by
    intro t
    by_cases h : t ∈ xs
    · obtain ⟨x,y,k⟩ := (row t).mp h
      exact ⟨(x,y),fun _ => k⟩
    · exact ⟨(d,d),fun hh => False.elim (h hh)⟩
  let w : O → A × A := fun t => Classical.choose (pre t)
  let m : O → O := fun t => R (w t).2 (w t).1
  have right : ∀ t ∈ xs, P (w t).1 (w t).2 = P d d ∧ R (w t).1 (w t).2 = t :=
    fun t ht => Classical.choose_spec (pre t) ht
  have zmem : z ∈ xs := (row z).mpr ⟨d,d,rfl,dark d⟩
  have pairs : ∀ t ∈ xs.erase z, m t ∈ xs.erase z ∧ m t ≠ t ∧ m (m t) = t := by
    intro t ht
    have nz : t ≠ z := fun h => unique.not_mem_erase (h ▸ ht)
    obtain ⟨p,r⟩ := right t (List.mem_of_mem_erase ht)
    have ps := (symmetric _ _).trans p
    have mt : m t ∈ xs := (row _).mpr ⟨_,_,ps,rfl⟩
    have mz : m t ≠ z := by
      intro h
      obtain ⟨l1,l2⟩ := faithful _ _ d d ps (h.trans (dark d).symm)
      exact nz (r.symm.trans (by rw [l1,l2,dark]))
    have mn : m t ≠ t := by
      intro h
      have eq := (faithful _ _ _ _ (ps.trans p.symm) (h.trans r.symm)).1
      exact nz (r.symm.trans (by rw [eq,dark]))
    obtain ⟨q,s⟩ := right (m t) mt
    obtain ⟨l1,l2⟩ := faithful _ _ _ _ (q.trans ps.symm) s
    refine ⟨(List.mem_erase_of_ne mz).mpr mt,mn,?_⟩
    change R (w (m t)).2 (w (m t)).1 = t
    rw [l1,l2,r]
  have k := paired m _ (unique.erase z) pairs
  rw [List.length_erase_of_mem zmem] at k
  have pos := List.length_pos_of_mem zmem
  omega
end Row
end Aperture45

namespace Aperture45
namespace Support
variable {A B : Type}

/-- Union of blocked-arm responses precludes a destructive dark port. -/
theorem no_dark {H : Type} (left right both : H → Prop)
    (exposed : H → Prop)
    (mono : ∀ h, left h ∨ right h → both h)
    (solo : ∃ h, exposed h ∧ (left h ∨ right h)) :
    ∃ h, exposed h ∧ both h := by
  obtain ⟨h,v,p⟩ := solo
  exact ⟨h,v,mono h p⟩

/-- Reversible relational composition is permutation-like on the complete
    underlying configuration space, even if private tags are included. -/
def Undo (f : A → B → Prop) (g : B → A → Prop) : Prop :=
  (∀ x y, (∃ b, f x b ∧ g b y) ↔ x = y) ∧
  (∀ b c, (∃ x, g b x ∧ f x c) ↔ b = c)

theorem converse {f : A → B → Prop} {g : B → A → Prop}
    (u : Undo f g) : Undo g f := ⟨u.2,u.1⟩

theorem reversed {f : A → B → Prop} {g : B → A → Prop}
    (u : Undo f g) (x : A) (b : B) (h : f x b) : g b x := by
  obtain ⟨y,p,q⟩ := (u.2 b b).mpr rfl
  have eq := (u.1 x y).mp ⟨b,h,p⟩
  exact eq.symm ▸ p

theorem no_fork {f : A → B → Prop} {g : B → A → Prop}
    (u : Undo f g) (x : A) (b c : B) (h : f x b) (k : f x c) : b = c :=
  (u.2 b c).mp ⟨x,reversed u x b h,k⟩

theorem one {f : A → B → Prop} {g : B → A → Prop}
    (u : Undo f g) (x : A) : ∃ b, f x b ∧ ∀ c, f x c → c = b := by
  obtain ⟨b,h,_⟩ := (u.1 x x).mpr rfl
  exact ⟨b,h,fun c k => no_fork u x c b k h⟩

/-- Exact return with legible labels precludes equating the two full outputs. -/
theorem tag {L : Type} (read : B → L) (y z : B) (ly lz : L)
    (h : read y = ly) (k : read z = lz) (ne : ly ≠ lz) : y ≠ z :=
  fun eq => ne (h.symm.trans ((congrArg read eq).trans k))
end Support

namespace Finite
def trit : Payload (Fin 3) where
  zero := 0
  add := (· + ·)
  assoc := by decide
  comm := by decide
  right := by decide

def tInv : trit.Inverse where
  inv x := 2 * x
  law := by decide

theorem trit_ok : tInv.balance.Faithful ∧ tInv.balance.Cover := by
  rw [tInv.faithful_iff,tInv.cover_iff]
  unfold Payload.DoubleOne Payload.DoubleAll
  decide

theorem trit_cut : tInv.balance.p 2 2 = 1 ∧ tInv.balance.r 2 2 = 0 ∧
    tInv.balance.p 2 1 = 0 ∧ tInv.balance.r 2 1 = 1 := by decide

/-- Only simultaneous, faithful *complete* two-port output is ruled out.
    A single XOR lamp can still have both solo responses and a dark joint response. -/
theorem xor_lamp : (true ^^ false) = true ∧ (false ^^ true) = true ∧
    (true ^^ true) = false := by decide

theorem byte_no {A E : Type} (P : A → A → E) (R : A → A → Fin 256)
    (d : A) (symmetric : ∀ x y, P x y = P y x) (dark : ∀ x, R x x = 0)
    (faithful : ∀ x y u v, P x y = P u v → R x y = R u v → x = u ∧ y = v)
    (full : ∀ t, ∃ x y, P x y = P d d ∧ R x y = t) : False := by
  have k := Row.odd P R 0 d (List.finRange 256) (List.nodup_finRange _)
    symmetric dark faithful (fun t => ⟨fun _ => full t, fun _ => List.mem_finRange t⟩)
  rw [List.length_finRange] at k
  omega
end Finite
end Aperture45

namespace Aperture45
namespace Byte
/-- Extended odd alphabet. No relation to XOR-additive service is postulated. -/
def wide (x y : Nat) : Nat := (x + 257 - y) % 257
def retained (x y : Nat) : Nat := if wide x y ≤ 128 then y else x
def decode (p r : Nat) : Nat × Nat :=
  if r ≤ 128 then ((p+r)%257,p) else (p,(p+257-r)%257)

theorem wide_properties (x y : Nat) (hx : x < 256) (hy : y < 256) :
    retained x y = retained y x ∧ retained x y < 256 ∧ wide x y < 257 ∧
    (wide x y = 0 ↔ x = y) ∧ (wide x y + wide y x) % 257 = 0 := by
  unfold retained wide
  split <;> split <;> omega

theorem wide_return (x y : Nat) (hx : x < 256) (hy : y < 256) :
    decode (retained x y) (wide x y) = (x,y) := by
  unfold decode retained wide
  split <;> apply Prod.ext <;> dsimp <;> omega

theorem wide_axis (r : Nat) (hr : r < 257) :
    ∃ x y : Nat, x < 256 ∧ y < 256 ∧ retained x y = 0 ∧ wide x y = r := by
  by_cases small : r ≤ 128
  · refine ⟨r,0,?_⟩
    unfold retained wide
    split <;> omega
  · refine ⟨0,257-r,?_⟩
    unfold retained wide
    split <;> omega

/-- Two bytes, one extra bit. The sum and difference are taken modulo 256. -/
theorem cyclic_tag (x y u v : Nat) (hx : x < 256) (hy : y < 256)
    (hu : u < 256) (hv : v < 256)
    (p : (x+y)%256 = (u+v)%256)
    (r : (x+256-y)%256 = (u+256-v)%256)
    (tag : (x < 128 ↔ u < 128)) : x = u ∧ y = v := by omega

end Byte
end Aperture45

#print axioms Aperture45.Payload.left
#print axioms Aperture45.Payload.regroup
#print axioms Aperture45.Payload.opposite_unique
#print axioms Aperture45.Readout.even
#print axioms Aperture45.Readout.odd
#print axioms Aperture45.Readout.opposite
#print axioms Aperture45.Readout.exchange
#print axioms Aperture45.Readout.even_single
#print axioms Aperture45.Readout.odd_single
#print axioms Aperture45.Readout.double_one
#print axioms Aperture45.Readout.half_pair
#print axioms Aperture45.Readout.necessity
#print axioms Aperture45.Readout.axis_of_cover
#print axioms Aperture45.Readout.diagonal
#print axioms Aperture45.Readout.hidden_lower
#print axioms Aperture45.Payload.Inverse.zero
#print axioms Aperture45.Payload.Inverse.twice
#print axioms Aperture45.Payload.Inverse.sum
#print axioms Aperture45.Payload.Inverse.square
#print axioms Aperture45.Payload.Inverse.faithful_iff
#print axioms Aperture45.Payload.Inverse.cover_iff
#print axioms Aperture45.Payload.Inverse.split
#print axioms Aperture45.Payload.Inverse.forward_inverse
#print axioms Aperture45.Payload.Inverse.inverse_forward
#print axioms Aperture45.Payload.representation
#print axioms Aperture45.Payload.full_representation
#print axioms Aperture45.Payload.binary_no
#print axioms Aperture45.Payload.binary_return
#print axioms Aperture45.Readout.normal_form
#print axioms Aperture45.Readout.all_single
#print axioms Aperture45.Row.paired
#print axioms Aperture45.Row.odd
#print axioms Aperture45.Support.no_dark
#print axioms Aperture45.Support.converse
#print axioms Aperture45.Support.reversed
#print axioms Aperture45.Support.no_fork
#print axioms Aperture45.Support.one
#print axioms Aperture45.Support.tag
#print axioms Aperture45.Finite.trit_ok
#print axioms Aperture45.Finite.trit_cut
#print axioms Aperture45.Finite.xor_lamp
#print axioms Aperture45.Finite.byte_no
#print axioms Aperture45.Byte.wide_properties
#print axioms Aperture45.Byte.wide_return
#print axioms Aperture45.Byte.wide_axis
#print axioms Aperture45.Byte.cyclic_tag
