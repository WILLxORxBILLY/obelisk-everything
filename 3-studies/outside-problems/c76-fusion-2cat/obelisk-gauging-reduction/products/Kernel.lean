import Obelisk.Recovery
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
noncomputable section
namespace Lift
abbrev K := ZMod 2
abbrev V (n : ℕ) := Fin n → K
variable {n : ℕ}
structure Z (n : ℕ) where
  f : V n → V n → K
  left : ∀ x, f 0 x = 0
  right : ∀ x, f x 0 = 0
  co : ∀ x y z, f x y + f (x+y) z = f y z + f x (y+z)

def q (a : Z n) (x : V n) := a.f x x
def b (a : Z n) (x y : V n) := a.f x y - a.f y x
def Same (a d : Z n) := ∃ s : V n → K, s 0 = 0 ∧
  ∀ x y, a.f x y - d.f x y = s (x+y) - (s x + s y)
def prod (a : Z n) (x y : V n × K) := (x.1+y.1, x.2+y.2+a.f x.1 y.1)
theorem double (x : V n) : x+x = 0 := by ext i; exact CharTwo.add_self_eq_zero _
theorem square (a : Z n) (x : V n) (i : K) :
    prod a (x,i) (x,i) = (0,q a x) := by simp [prod,q,double,CharTwo.add_self_eq_zero]
theorem law (a : Z n) :
    (∀ x, prod a (0,0) x = x ∧ prod a x (0,0) = x) ∧
    (∀ x y z, prod a (prod a x y) z = prod a x (prod a y z)) ∧
    (∀ x, ∃ y, prod a x y = (0,0) ∧ prod a y x = (0,0)) := by
  refine ⟨fun x => by simp [prod,a.left,a.right],?_,?_⟩
  · rintro ⟨x,i⟩ ⟨y,j⟩ ⟨z,k⟩
    refine Prod.ext (add_assoc _ _ _) ?_
    change i+j+a.f x y+k+a.f (x+y) z = i+(j+k+a.f y z)+a.f x (y+z)
    linear_combination a.co x y z
  · rintro ⟨x,i⟩
    refine ⟨(x,-i-a.f x x),?_,?_⟩ <;> simp only [prod,double,Prod.mk.injEq,true_and] <;> abel

theorem naming (a d : Z n) : Same a d ↔ ∃ s : V n → K, s 0 = 0 ∧
    ∀ x y, (let r := fun u : V n × K => (u.1,u.2-s u.1)
            r (prod a x y) = prod d (r x) (r y)) := by
  constructor
  · rintro ⟨s,s0,h⟩
    refine ⟨s,s0,?_⟩
    rintro ⟨x,i⟩ ⟨y,j⟩
    simp only [prod,Prod.mk.injEq,true_and]
    linear_combination h x y
  · rintro ⟨s,s0,h⟩
    refine ⟨s,s0,fun x y => ?_⟩
    have t := h (x,0) (y,0)
    simp only [prod,Prod.mk.injEq,true_and] at t
    linear_combination t

theorem polar (a : Z n) (x y : V n) : q a (x+y) = q a x + q a y + b a x y := by
  have c := a.co x y (x+y)
  have d := a.co y x y
  have r := a.co x y y
  rw [← add_assoc,add_comm y x,add_assoc,double,add_zero] at c
  rw [add_comm y x] at d
  rw [double,a.right] at r
  unfold q b
  linear_combination c - d + r + CharTwo.add_self_eq_zero (a.f y x) -
    2 * CharTwo.add_self_eq_zero (a.f x y)
theorem bi (a : Z n) (x y z : V n) : b a (x+y) z = b a x z + b a y z := by
  have t := a.co x z y
  rw [add_comm x z,add_comm z y] at t
  unfold b
  linear_combination a.co x y z + a.co z x y - t

def diff (a d : Z n) : Z n where
  f x y := a.f x y - d.f x y
  left x := by simp [a.left,d.left]
  right x := by simp [a.right,d.right]
  co x y z := by linear_combination a.co x y z - d.co x y z

-- When every square vanishes the extension itself is a vector space.
structure Ext (a : Z n) where
  v : V n
  k : K
instance (a : Z n) : Zero (Ext a) := ⟨⟨0,0⟩⟩
instance (a : Z n) : Add (Ext a) := ⟨fun x y => ⟨x.v+y.v,x.k+y.k+a.f x.v y.v⟩⟩
instance (a : Z n) : Neg (Ext a) := ⟨id⟩
@[instance_reducible] def splitGroup (a : Z n) (zero : ∀ x, q a x = 0) : AddCommGroup (Ext a) where
  nsmul := nsmulRec
  zsmul := zsmulRec
  zero_add x := by change Ext.mk (a:=a) (0+x.v) (0+x.k+a.f 0 x.v) = x; simp [a.left]
  add_zero x := by change Ext.mk (a:=a) (x.v+0) (x.k+0+a.f x.v 0) = x; simp [a.right]
  neg_add_cancel x := by
    change Ext.mk (a:=a) (x.v+x.v) (x.k+x.k+a.f x.v x.v) = ⟨0,0⟩
    simp [double,CharTwo.add_self_eq_zero,show a.f x.v x.v = 0 from zero x.v]
  add_assoc x y z := by
    apply (show ∀ r s : Ext a, r.v = s.v ∧ r.k = s.k → r = s from by rintro ⟨_,_⟩ ⟨_,_⟩ h; simp_all only)
    exact ⟨add_assoc _ _ _,by change x.k+y.k+a.f x.v y.v+z.k+a.f (x.v+y.v) z.v = x.k+(y.k+z.k+a.f y.v z.v)+a.f x.v (y.v+z.v); linear_combination a.co x.v y.v z.v⟩
  add_comm x y := by
    have h := polar a x.v y.v
    simp only [zero,b,zero_add,eq_comm (a := (0 : K)),sub_eq_zero] at h
    apply (show ∀ r s : Ext a, r.v = s.v ∧ r.k = s.k → r = s from by rintro ⟨_,_⟩ ⟨_,_⟩ h; simp_all only)
    exact ⟨add_comm _ _,by change x.k+y.k+a.f x.v y.v = y.k+x.k+a.f y.v x.v; rw [add_comm x.k,h]⟩

theorem split (a : Z n) (zero : ∀ x, q a x = 0) :
    ∃ s : V n → K, s 0 = 0 ∧ ∀ x y, a.f x y = s (x+y) - (s x + s y) := by
  let := splitGroup a zero
  let : Module K (Ext a) := AddCommGroup.zmodModule (fun x => by
    rw [two_smul]
    exact neg_add_cancel x)
  let p : Ext a →ₗ[K] V n := AddMonoidHom.toZModLinearMap 2
    { toFun := Ext.v, map_zero' := rfl, map_add' := fun _ _ => rfl }
  obtain ⟨s,hs⟩ := LinearMap.exists_rightInverse_of_surjective p
    (LinearMap.range_eq_top.mpr fun v => ⟨⟨v,0⟩,rfl⟩)
  have hv (x) : (s x).v = x := LinearMap.congr_fun hs x
  refine ⟨fun x => (s x).k,by dsimp only; rw [map_zero]; rfl,fun x y => ?_⟩
  dsimp only
  rw [map_add]
  change a.f x y = (s x).k+(s y).k+a.f (s x).v (s y).v - _
  rw [hv,hv]
  abel

theorem complete (a d : Z n) : Same a d ↔ q a = q d := by
  constructor
  · rintro ⟨s,s0,h⟩
    funext x
    exact sub_eq_zero.mp (by simpa [q,double,s0,CharTwo.add_self_eq_zero] using h x x)
  · intro h
    apply split (diff a d)
    intro x
    exact sub_eq_zero.mpr (congrFun h x)

abbrev I (n : ℕ) := {p : Fin n × Fin n // p.1 ≤ p.2}
abbrev Code (n : ℕ) := I n → K
def E (i : Fin n) : V n := Pi.single i 1
def read (a : Z n) (p : I n) :=
  if p.val.1 = p.val.2 then q a (E p.val.1) else b a (E p.val.1) (E p.val.2)
theorem on_basis (f : V n → K) (ha : ∀ x y, f (x+y) = f x + f y)
    (hz : ∀ i, f (E i) = 0) : ∀ x, f x = 0 := by
  let t : V n →ₗ[K] K := AddMonoidHom.toZModLinearMap 2
    (AddMonoidHom.mk' f ha)
  have z : t = 0 := (Pi.basisFun K (Fin n)).ext fun i => by
    rw [Pi.basisFun_apply]
    exact hz i
  exact fun x => LinearMap.congr_fun z x

theorem antisymm (a : Z n) (x y : V n) : b a x y = -b a y x := by unfold b; abel
theorem coordinates (a d : Z n) : read a = read d ↔ Same a d := by
  rw [complete]
  constructor
  · intro h
    have diag (i : Fin n) : q a (E i) = q d (E i) := by
      simpa [read] using congrFun h ⟨(i,i),le_rfl⟩
    have up (i j : Fin n) (ij : i < j) : b a (E i) (E j) = b d (E i) (E j) := by
      simpa [read,ij.ne] using congrFun h ⟨(i,j),ij.le⟩
    have both (i j : Fin n) : b a (E i) (E j) = b d (E i) (E j) := by
      rcases lt_trichotomy i j with t|t|t
      · exact up i j t
      · simp [b,t]
      · rw [antisymm a,antisymm d,up j i t]
    have aux (y : V n) (z : ∀ i, b a (E i) y = b d (E i) y) (x : V n) :
        b a x y = b d x y := by
      apply sub_eq_zero.mp
      exact on_basis (fun u => b a u y - b d u y)
        (fun u v => by rw [bi,bi]; abel) (fun i => sub_eq_zero.mpr (z i)) x
    have eq (x y : V n) : b a x y = b d x y := by
      apply aux
      intro i
      rw [antisymm a,antisymm d,aux (E i) (fun j => both j i)]
    funext x
    apply sub_eq_zero.mp
    exact on_basis (fun u => q a u - q d u)
      (fun u v => by rw [polar,polar,eq]; abel) (fun i => sub_eq_zero.mpr (diag i)) x
  · intro h
    have eq (x y : V n) : b a x y = b d x y := by
      have r := polar a x y
      rw [h,polar d] at r
      exact add_left_cancel r.symm
    funext p
    simp only [read,h,eq]

def entry (u : Code n) (i j : Fin n) : K :=
  if h : i ≤ j then u ⟨(i,j),h⟩ else 0
def tri (u : Code n) (x y : V n) := ∑ i, ∑ j, entry u i j * x i * y j
def realize (u : Code n) : Z n where
  f := tri u
  left x := by simp [tri]
  right x := by simp [tri]
  co x y z := by
    simp only [tri,Pi.add_apply,mul_add,add_mul,Finset.sum_add_distrib]
    abel
theorem value (u : Code n) (i j : Fin n) :
    (realize u).f (E i) (E j) = entry u i j := by
  simp [realize,tri,E,Pi.single_apply,mul_ite]
theorem attain (u : Code n) : read (realize u) = u := by
  funext p
  obtain ⟨⟨i,j⟩,h⟩ := p
  change i ≤ j at h
  by_cases t : i = j
  · subst j; simp [read,q,value,entry]
  · simp [read,t,b,value,entry,h,not_le.mpr (lt_of_le_of_ne h t)]

def Rec {X Y T : Type} (r : X → Y) (t : X → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem minimum (n : ℕ) :
    Rec (read (n:=n)) q ∧ ∀ m (r : Z n → Fin m → K), Rec r q → Fintype.card (I n) ≤ m := by
  constructor
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      fun x y e => (complete x y).mp ((coordinates x y).mp e)
  · intro m r ok
    have hi : Function.Injective (fun u : Code n => r (realize u)) := by
      intro u v h
      have t := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok _ _ h
      simpa only [attain] using (coordinates _ _).mpr ((complete _ _).mpr t)
    have c := Fintype.card_le_of_injective _ hi
    simp only [Code,Fintype.card_fun,Fintype.card_fin,K,ZMod.card] at c
    exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp c

theorem six : Fintype.card (I 3) = 6 := by decide +kernel

theorem char_unique (χ : K →+ K) (nontriv : χ ≠ 0) : ∀ k, χ k = k := by
  have cases2 : ∀ k : K, k = 0 ∨ k = 1 := by decide +kernel
  have one : χ 1 = 1 := by
    rcases cases2 (χ 1) with t|t
    · exfalso
      apply nontriv
      ext k
      rcases cases2 k with h|h <;> rw [h] <;> simp [t]
    · exact t
  intro k
  rcases cases2 k with h|h <;> rw [h] <;> simp [one]

theorem raw_iff (x y : V n) :
    (∀ s : V n → K, s 0 = 0 → s (x+y) - (s x + s y) = 0) ↔
      x = 0 ∨ y = 0 ∨ x = y := by
  constructor
  · intro h
    by_contra! ne
    obtain ⟨hx,hy,d⟩ := ne
    have z : x+y ≠ 0 := fun p => d (add_right_cancel (p.trans (double y).symm))
    have l : x ≠ x+y := fun p => hy (add_left_cancel (p.symm.trans (add_zero _).symm))
    have r : y ≠ x+y := fun p => hx (add_right_cancel (p.symm.trans (zero_add _).symm))
    have t := h (fun a => if a = x+y then 1 else 0) (by simp [z.symm])
    simp [l,r] at t
  · rintro (h|h|h) s s0 <;> simp [h,s0,double,CharTwo.add_self_eq_zero]

def changeLift (a : Z n) (s : V n → K) (h : s 0 = 0) : Z n where
  f x y := a.f x y + (s (x+y) - (s x+s y))
  left x := by simp [h,a.left]
  right x := by simp [h,a.right]
  co x y z := by rw [add_assoc x y z]; linear_combination a.co x y z

theorem unmarked (a : Z n) (s : V n → K) (h : s 0 = 0) :
    read (changeLift a s h) = read a := by
  apply (coordinates _ _).mpr
  exact ⟨s,h,fun x y => by simp [changeLift]⟩

def Free (n : ℕ) := {x : V n // x ≠ 0 ∧ ∀ i, x ≠ E i}
instance (n : ℕ) : Fintype (Free n) := by unfold Free; infer_instance
def fill (t : Free n → K) (x : V n) :=
  if h : x ≠ 0 ∧ ∀ i, x ≠ E i then t ⟨x,h⟩ else 0
theorem fill_zero (t : Free n → K) : fill t 0 = 0 := by simp [fill]
theorem fill_basis (t : Free n → K) (i : Fin n) : fill t (E i) = 0 := by simp [fill]
def pack (p : Code n × (Free n → K)) :=
  changeLift (realize p.1) (fill p.2) (fill_zero p.2)
theorem unpack (p : Code n × (Free n → K)) : read (pack p) = p.1 := by
  rw [pack,unmarked,attain]
theorem exact_count (n : ℕ) : Function.Bijective (pack (n:=n)) := by
  constructor
  · rintro ⟨u,s⟩ ⟨v,t⟩ h
    have uv := congrArg read h
    rw [unpack,unpack] at uv
    change u = v at uv
    subst v
    have eq (x y : V n) := congrArg (fun a : Z n => a.f x y) h
    have add (x y : V n) : fill s (x+y)-fill t (x+y) =
        (fill s x-fill t x)+(fill s y-fill t y) := by
      have a := eq x y
      simp only [pack,changeLift] at a
      linear_combination a
    have z := on_basis (fun x => fill s x-fill t x) add (fun i => by simp [fill_basis])
    refine Prod.ext rfl (funext fun x => ?_)
    have w := sub_eq_zero.mp (z x.val)
    unfold fill at w
    rw [dite_eq_left x.property,dite_eq_left x.property] at w
    exact w
  · intro a
    let c := read a
    obtain ⟨s,h0,hs⟩ := (coordinates a (realize c)).mp (attain c).symm
    let f := (Pi.basisFun K (Fin n)).constr K (fun i => s (E i))
    let t := fun x : Free n => s x.val - f x.val
    have fill_eq (x : V n) : fill t x = s x - f x := by
      unfold fill
      split
      · rfl
      · rename_i bad
        by_cases hx : x = 0
        · simp [hx,h0]
        · obtain ⟨i,rfl⟩ := not_forall.mp (fun h => bad ⟨hx,h⟩) |>.imp fun i e => not_not.mp e
          have fe : f (E i) = s (E i) := by
            have w := Module.Basis.constr_basis (Pi.basisFun K (Fin n)) K (fun j => s (E j)) i
            rw [Pi.basisFun_apply] at w
            exact w
          rw [fe,sub_self]
    refine ⟨(c,t),?_⟩
    have he : (pack (c,t)).f = a.f := by
      funext x y
      simp only [pack,changeLift,fill_eq,map_add]
      linear_combination -(hs x y)
    exact (show ∀ r w : Z n, r.f = w.f → r = w from by
      rintro ⟨_,_,_,_⟩ ⟨_,_,_,_⟩ r; cases r; rfl) _ _ he

theorem four : Fintype.card (Free 3) = 4 := by decide +kernel
theorem all_laws : Nat.card (Z 3) = 1024 := by
  classical
  rw [← Nat.card_congr (Equiv.ofBijective _ (exact_count 3)), Nat.card_eq_fintype_card,
      Fintype.card_prod, Fintype.card_fun, Fintype.card_fun, six, four, ZMod.card]
  decide +kernel

theorem ten_lower {m : ℕ} (r : Z 3 → Fin m → K) (h : Rec r id) : 10 ≤ m := by
  have hi : Function.Injective r := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have c := Nat.card_le_card_of_injective r hi
  rw [all_laws,Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin,ZMod.card] at c
  exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp c

def rival (t : K) : Z 3 where
  f x y := (x 0 + x 1)*y 0 + t*x 1*y 1
  left x := by simp
  right x := by simp
  co x y z := by simp only [Pi.add_apply]; ring

theorem one_sign (t : K) (s : V 3 → K) (h : s 0 = 0) (i : K)
    (χ : K →+ K) (ne : χ ≠ 0) :
    χ (prod (changeLift (rival t) s h) (E 1,i) (E 1,i)).2 = t := by
  rw [square,char_unique χ ne,(complete _ _).mp ((coordinates _ _).mp (unmarked _ _ _))]
  simp [q,rival,E]

theorem rivals_separate : ¬ Same (rival 0) (rival 1) := by
  intro h
  have t := congrFun ((complete _ _).mp h) (E 1)
  simp [q,rival,E] at t

theorem transport_collision : ¬ Rec (fun _ : Z 3 => fun x y : V 3 => x + y) q := by
  intro h
  exact rivals_separate ((complete _ _).mpr
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ rfl))

theorem invisible_lift : ∃ a d : Z 3, Same a d ∧ a.f ≠ d.f := by
  let s := fun x : V 3 => x 0 * x 1
  have hz : s 0 = 0 := by simp [s]
  refine ⟨changeLift (rival 0) s hz,rival 0,(coordinates _ _).mp (unmarked _ _ _),?_⟩
  intro h
  have k := congrFun (congrFun h (E 0)) (E 1)
  simp [changeLift,s,E] at k

theorem two_points : ∀ i j : K, i ≠ j → i = j + 1 := by decide +kernel
theorem flip (f : K → K) (h : Function.Injective f) (i : K) : f i = i + f 0 := by
  rcases (show ∀ x : K, x = 0 ∨ x = 1 by decide +kernel) i with t|t
  · simp [t]
  · rw [t,add_comm]
    exact two_points _ _ (h.ne one_ne_zero)

-- The full set of fibre permutations fixing the unit is already covered by s.
theorem all_renamings (r : V n × K → V n × K) (inj : Function.Injective r)
    (vis : ∀ x, (r x).1 = x.1) (unit : r (0,0) = (0,0)) :
    ∃ s : V n → K, s 0 = 0 ∧ ∀ x, r x = (x.1,x.2 - s x.1) := by
  refine ⟨fun x => -(r (x,0)).2,by simp [unit],?_⟩
  rintro ⟨x,i⟩
  refine Prod.ext (vis _) ?_
  simp only [sub_neg_eq_add]
  apply flip (fun k => (r (x,k)).2) _ i
  intro u v h
  exact congrArg Prod.snd (inj (Prod.ext ((vis (x,u)).trans (vis (x,v)).symm) h))

theorem law_shape (m : V n × K → V n × K → V n × K)
    (vis : ∀ x y, (m x y).1 = x.1+y.1)
    (left : ∀ x, m (0,0) x = x) (right : ∀ x, m x (0,0) = x)
    (assoc : ∀ x y z, m (m x y) z = m x (m y z))
    (lc : ∀ x, Function.Injective (m x)) (rc : ∀ y, Function.Injective (fun x => m x y)) :
    ∃! a : Z n, prod a = m := by
  let f := fun x y : V n => (m (x,0) (y,0)).2
  have step (x y : V n) (i j : K) : m (x,i) (y,j) = (x+y,i+j+f x y) := by
    have l : Function.Injective (fun u : K => (m (x,u) (y,j)).2) := by
      intro u v h
      exact congrArg Prod.snd (rc (y,j) (a₁:=(x,u)) (a₂:=(x,v))
        (Prod.ext ((vis (x,u) (y,j)).trans (vis (x,v) (y,j)).symm) h))
    have r : Function.Injective (fun u : K => (m (x,0) (y,u)).2) := by
      intro u v h
      exact congrArg Prod.snd (lc (x,0) (a₁:=(y,u)) (a₂:=(y,v))
        (Prod.ext ((vis (x,0) (y,u)).trans (vis (x,0) (y,v)).symm) h))
    refine Prod.ext (vis _ _) ?_
    have t := flip _ l i
    have u := flip _ r j
    exact t.trans ((congrArg (i+·) u).trans (add_assoc _ _ _).symm)
  have co (x y z : V n) : f x y + f (x+y) z = f y z + f x (y+z) := by
    have t := assoc (x,0) (y,0) (z,0)
    simpa only [step,zero_add,add_zero,Prod.mk.injEq,add_assoc,true_and] using t
  let a : Z n := ⟨f,fun x => by simp [f,left],fun x => by simp [f,right],co⟩
  refine ⟨a,?_,?_⟩
  · funext ⟨x,i⟩ ⟨y,j⟩
    exact (step x y i j).symm
  · intro d hd
    have he : d.f = a.f := by
      funext x y
      change d.f x y = (m (x,0) (y,0)).2
      rw [← hd]
      simp [prod]
    exact (show ∀ r w : Z n, r.f = w.f → r = w from by
      rintro ⟨_,_,_,_⟩ ⟨_,_,_,_⟩ r; cases r; rfl) _ _ he

theorem six_squares (a d : Z n) :
    Same a d ↔ (∀ i, q a (E i) = q d (E i)) ∧
      (∀ i j, i < j → q a (E i + E j) = q d (E i + E j)) := by
  constructor
  · intro h
    rw [(complete a d).mp h]
    simp
  · rintro ⟨h,u⟩
    apply (coordinates _ _).mp
    funext p
    obtain ⟨⟨i,j⟩,ij⟩ := p
    change i ≤ j at ij
    rcases eq_or_lt_of_le ij with eq|lt
    · simp [read,eq,h]
    · have t := u i j lt
      rw [polar,polar,h,h] at t
      simpa [read,lt.ne] using add_left_cancel t

-- Kernel signs versus scalar comparison phases.
variable {P : Type} [AddCommGroup P]
def Phase (ι : K →+ P) (a d : Z n) :=
  ∃ s : V n → P, s 0 = 0 ∧ ∀ x y, ι (a.f x y - d.f x y) = s (x+y) - (s x + s y)

theorem scalar (ι : K →+ P) (hi : Function.Injective ι)
    (quarter : P) (four : quarter + quarter = ι 1)
    (a d : Z n) : Phase ι a d ↔ b a = b d := by
  constructor
  · rintro ⟨s,_,h⟩
    funext x y
    have e : ι (a.f x y - d.f x y) = ι (a.f y x - d.f y x) := by
      rw [h,h,add_comm x y,add_comm (s x)]
    unfold b
    linear_combination hi e
  · intro h
    let w := fun x => q a x - q d x
    have add (x y) : w (x+y) = w x + w y := by
      dsimp [w]
      rw [polar,polar,h]
      abel
    have w0 : w 0 = 0 := by simp [w,q,a.left,d.left]
    let l : Z n := {
      f := fun x y => w x * w y
      left := by simp [w0]
      right := by simp [w0]
      co := by intro x y z; rw [add,add]; ring }
    have e : Same (diff a d) l := by
      apply (complete _ _).mpr
      funext x
      exact (show ∀ k : K, k = k*k by decide +kernel) (w x)
    obtain ⟨s,s0,hs⟩ := e
    let r := fun k : K => if k = 0 then (0 : P) else quarter
    have bin : ∀ k : K, k = 0 ∨ k = 1 := by decide +kernel
    have rr (i j : K) : r i + r j - r (i+j) = ι (i*j) := by
      rcases bin i with rfl|rfl <;> rcases bin j with rfl|rfl <;>
        simp [r,CharTwo.add_self_eq_zero,four]
    refine ⟨fun x => ι (s x) - r (w x),by simp [s0,w0,r],fun x y => ?_⟩
    have t := congrArg ι (hs x y)
    simp only [diff,l,map_sub,map_add] at t
    dsimp only
    rw [add]
    rw [← rr] at t
    have k := sub_eq_iff_eq_add.mp t
    rw [map_sub,k]
    abel

theorem phase_collision (ι : K →+ P) (hi : Function.Injective ι)
    (quarter : P) (four : quarter + quarter = ι 1) :
    Phase ι (rival 0) (rival 1) ∧ ¬ Same (rival 0) (rival 1) := by
  refine ⟨(scalar ι hi quarter four _ _).mpr ?_,rivals_separate⟩
  funext x y
  simp only [b,rival]
  ring

theorem global_sign (a : Z n) :
    (∃ χ : V n × K → K, (∀ i, χ (0,i) = i) ∧
      ∀ x y, χ (prod a x y) = χ x + χ y) ↔ ∀ x, q a x = 0 := by
  constructor
  · rintro ⟨χ,h,add⟩ x
    have z := add (x,0) (x,0)
    rw [square,h,CharTwo.add_self_eq_zero] at z
    exact z
  · intro h
    obtain ⟨s,s0,hs⟩ := split a h
    refine ⟨fun x => x.2 - s x.1,fun i => by simp [s0],?_⟩
    rintro ⟨x,i⟩ ⟨y,j⟩
    simp only [prod,hs]
    abel

abbrev Off (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}
def mixed (a : Z n) (p : Off n) := b a (E p.val.1) (E p.val.2)
theorem mixed_complete (a d : Z n) : mixed a = mixed d ↔ b a = b d := by
  constructor
  · intro t
    have up (i j : Fin n) (ij : i < j) : b a (E i) (E j) = b d (E i) (E j) :=
      congrFun t ⟨(i,j),ij⟩
    have both (i j : Fin n) : b a (E i) (E j) = b d (E i) (E j) := by
      rcases lt_trichotomy i j with t|t|t
      · exact up i j t
      · simp [b,t]
      · rw [antisymm a,antisymm d,up j i t]
    have aux (y : V n) (z : ∀ i, b a (E i) y = b d (E i) y) (x : V n) :
        b a x y = b d x y := by
      apply sub_eq_zero.mp
      exact on_basis (fun u => b a u y - b d u y)
        (fun u v => by rw [bi,bi]; abel) (fun i => sub_eq_zero.mpr (z i)) x
    have eq (x y : V n) : b a x y = b d x y := by
      apply aux
      intro i
      rw [antisymm a,antisymm d,aux (E i) (fun j => both j i)]
    exact funext fun x => funext (eq x)
  · intro h
    funext p
    simp only [mixed,h]

def fromMixed (u : Off n → K) := realize (n:=n)
  (fun p => if h : p.val.1 < p.val.2 then u ⟨p.val,h⟩ else 0)
theorem getMixed (u : Off n → K) : mixed (fromMixed u) = u := by
  funext p
  obtain ⟨⟨i,j⟩,h⟩ := p
  change i < j at h
  simp [mixed,fromMixed,b,value,entry,h.le,h,not_le.mpr h]

theorem scalar_minimum (n : ℕ) :
    Rec (mixed (n:=n)) b ∧
      ∀ m (r : Z n → Fin m → K), Rec r b → Fintype.card (Off n) ≤ m := by
  constructor
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun x y h =>
      (mixed_complete x y).mp h
  · intro m r hr
    have hi : Function.Injective (fun u : Off n → K => r (fromMixed u)) := by
      intro x y h
      have t := (Obelisk.recovery_iff_constant_on_fibres _ _).mp hr _ _ h
      simpa only [getMixed] using (mixed_complete _ _).mpr t
    have c := Fintype.card_le_of_injective _ hi
    simp only [Fintype.card_fun,Fintype.card_fin,K,ZMod.card] at c
    exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp c
theorem three : Fintype.card (Off 3) = 3 := by decide +kernel

def diag (a : Z n) (i : Fin n) := q a (E i)
def combine (w : Off n → K) (u : V n) := realize (n:=n)
  (fun p => if h : p.val.1 < p.val.2 then w ⟨p.val,h⟩ else u p.val.1)
theorem independent (w : Off n → K) (u : V n) :
    mixed (combine w u) = w ∧ diag (combine w u) = u := by
  constructor
  · funext p
    obtain ⟨⟨i,j⟩,h⟩ := p
    change i < j at h
    simp [mixed,combine,b,value,entry,h.le,h,not_le.mpr h]
  · funext i
    simp [diag,q,combine,value,entry]

theorem repair (n : ℕ) :
    Rec (fun a : Z n => (mixed a,diag a)) q ∧
    ∀ (w : Off n → K) m (r : Z n → Fin m → K),
      (∀ x y, mixed x = w → mixed y = w → r x = r y → q x = q y) → n ≤ m := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have t := (mixed_complete x y).mp (congrArg Prod.fst e)
    have d : diag x = diag y := congrArg Prod.snd e
    have z (i) : q x (E i) = q y (E i) := congrFun d i
    apply (complete _ _).mp
    refine (six_squares _ _).mpr ⟨z,fun i j _ => ?_⟩
    rw [polar,polar,z,z,t]
  · intro w m r ok
    have inj : Function.Injective (fun u => r (combine w u)) := by
      intro u v h
      have t := ok _ _ (independent w u).1 (independent w v).1 h
      have d : diag (combine w u) = diag (combine w v) := by
        funext i; rw [diag,diag,t]
      rw [(independent _ _).2,(independent _ _).2] at d
      exact d
    have c := Fintype.card_le_of_injective _ inj
    simp only [V,Fintype.card_fun,Fintype.card_fin,K,ZMod.card] at c
    exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp c

def sign4 : K →+ ZMod 4 where
  toFun i := if i = 0 then 0 else 2
  map_zero' := rfl
  map_add' := by decide +kernel

theorem quarter_witness : Phase sign4 (rival 0) (rival 1) := by
  exact (phase_collision sign4
    (show ∀ ⦃x y : K⦄, sign4 x = sign4 y → x = y by decide +kernel)
    1 (by decide +kernel)).1
end Lift
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Lift.double
#print axioms Lift.square
#print axioms Lift.law
#print axioms Lift.naming
#print axioms Lift.polar
#print axioms Lift.bi
#print axioms Lift.split
#print axioms Lift.complete
#print axioms Lift.on_basis
#print axioms Lift.antisymm
#print axioms Lift.coordinates
#print axioms Lift.value
#print axioms Lift.attain
#print axioms Lift.minimum
#print axioms Lift.six
#print axioms Lift.char_unique
#print axioms Lift.raw_iff
#print axioms Lift.unmarked
#print axioms Lift.fill_zero
#print axioms Lift.fill_basis
#print axioms Lift.unpack
#print axioms Lift.exact_count
#print axioms Lift.four
#print axioms Lift.all_laws
#print axioms Lift.ten_lower
#print axioms Lift.one_sign
#print axioms Lift.rivals_separate
#print axioms Lift.transport_collision
#print axioms Lift.invisible_lift
#print axioms Lift.two_points
#print axioms Lift.flip
#print axioms Lift.all_renamings
#print axioms Lift.law_shape
#print axioms Lift.six_squares
#print axioms Lift.scalar
#print axioms Lift.phase_collision
#print axioms Lift.global_sign
#print axioms Lift.mixed_complete
#print axioms Lift.getMixed
#print axioms Lift.scalar_minimum
#print axioms Lift.three
#print axioms Lift.independent
#print axioms Lift.repair
#print axioms Lift.quarter_witness
