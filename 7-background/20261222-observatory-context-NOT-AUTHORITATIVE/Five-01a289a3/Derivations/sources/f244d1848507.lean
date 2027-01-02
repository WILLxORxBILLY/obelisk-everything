import FiveEditBoundary

/-! ## Decode -/
open Finset
namespace QB.Space
open scoped Classical

/-- At j edits left, use a quadratic reserve. The fixed radius r is odd. -/
def reserve (r j : ℕ) (N D : ℤ) :=
  4*D ≤ ((j:ℤ)+1)*N - 4*(j:ℤ)^2 - 4*(r:ℤ) - 2

theorem descent (r j : ℕ) (jr : j+1 ≤ r) (N D d : ℤ)
    (sz : 12*(r:ℤ)+4 ≤ N) (even : ∃ w : ℤ, N = 2*w)
    (cost : reserve r (j+1) N D) (high : N+8 ≤ 6*d)
    (cut : d*(N+4-2*d) ≤ 8*D)
    (E : ℤ) (flip : 4*E = 4*D+N-4*d) : reserve r j N E := by
  unfold reserve at *
  push_cast at *
  have t : (j:ℤ)+1 ≤ r := by omega
  have l : 2*d > N-4*((j:ℤ)+1) := by
    by_contra! h
    have a : 0 ≤ d - 2 - 2*((j:ℤ)+1) := by omega
    have b : 0 ≤ N-4*((j:ℤ)+1)-2*d := by omega
    nlinarith only [t,cost,cut,mul_nonneg a b]
  obtain ⟨w,e⟩ := even
  have k : N-4*((j:ℤ)+1)+2 ≤ 2*d := by omega
  nlinarith only [cost,k,flip]

variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem decodeRadius (r n : ℕ) (small : n ≤ r)
    (sz : 12*(r:ℤ)+4 ≤ (Fintype.card V : ℤ))
    (even : ∃ w : ℤ, (Fintype.card V : ℤ) = 2*w)
    (zero : h A.z = 1) (hu : ∀ x, h x = 1 ∨ h x = -1)
    (cost : reserve r n (Fintype.card V) (triples (A.Bad h))) :
    ∃ g, g A.z = 1 ∧ (∀ x, g x = 1 ∨ g x = -1) ∧ A.Clean g ∧ dist h g ≤ n := by
  induction n generalizing h with
  | zero =>
    refine ⟨h,zero,hu,?_,by simp [dist]⟩
    intro x y
    rcases (A.reg h).1.2.2 x y with t|⟨t,_⟩
    · exact t
    have l := A.sparsity h hu x y t
    rw [A.six _ (A.reg h).1] at l
    unfold reserve at cost; simp at cost; omega
  | succ n ih =>
    by_cases cl : A.Clean h
    · exact ⟨h,zero,hu,cl,by simp [dist]; omega⟩
    obtain ⟨p,np,u⟩ := A.high h hu cl
    have v := descent r n small _ _ _ sz even cost u (A.cut h hu p np) _
      (A.turnCost h hu p np)
    have units (x : V) : turn h p x = 1 ∨ turn h p x = -1 := by
      have := hu x; unfold turn; split <;> omega
    obtain ⟨g,z,w,c,d⟩ := ih _ (by omega) (by simp [turn,np,zero]) units v
    refine ⟨g,z,w,c,?_⟩
    have k (x : V) : (if h x = g x then (0:ℤ) else 1) ≤
        (if turn h p x = g x then 0 else 1) + (if p = x then 1 else 0) := by
      unfold turn; split_ifs <;> grind
    have l := sum_le_sum (s := univ) (fun x _ => k x)
    simp only [sum_add_distrib,sum_ite_eq,mem_univ,ite_true] at l
    unfold dist at *
    push_cast
    omega

def threshold (q : ℤ) (k : ℕ) : ℤ := k*(q^2+2*q-8*((k:ℤ)-1))
def radius (k : ℕ) := 2*k-1
def Beyond (q : ℤ) (k : ℕ) := ∀ g, A.Base g q → 2*(k:ℤ)-3 < dist h g
def Optimal (q : ℤ) (k : ℕ) := ∃ g, A.Base g q ∧ dist h g = 2*(k:ℤ)-1 ∧ A.ExactEdits h g

theorem radiusSize (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q) :
    12*(radius k:ℤ)+4 ≤ q^2 ∧ 2*(radius k:ℤ)*q + 4*(radius k:ℤ)+4 ≤ q^2 := by
  have e : (radius k:ℤ) = 2*(k:ℤ)-1 := by unfold radius; omega
  rw [e]
  constructor
  · nlinarith [show (1:ℤ) ≤ k by omega]
  nlinarith only [mul_nonneg (show 0 ≤ q-4*(k:ℤ) by omega) (show 0 ≤ q+2 by omega)]

theorem radiusClose (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (zero : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  have u := A.upper h hu zero q (by omega) size mass
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  obtain ⟨sz,sl⟩ := radiusSize q k pos big
  have e : (radius k:ℤ) = 2*(k:ℤ)-1 := by unfold radius; omega
  have cost : reserve (radius k) (radius k) (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size,e]
    rw [e] at sl
    unfold threshold at few
    nlinarith only [u,few,sl]
  rw [← size] at sz even
  obtain ⟨g,z,w,c,d⟩ := A.decodeRadius h (radius k) (radius k) le_rfl sz even zero hu cost
  rw [e] at d
  have a (x : V) : h x ≤ g x + 2*(if h x = g x then (0:ℤ) else 1) := by
    have := hu x; have := w x; split <;> omega
  have l := sum_le_sum (s := univ) (fun x _ => a x)
  rw [sum_add_distrib,←mul_sum,mass] at l
  unfold dist at d
  obtain ⟨p,m⟩ := A.cleanMass g z w c (by omega) q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩
end QB.Space

/-! ## Law -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V)
theorem uniqueBall (q R : ℤ) (large : 4*R < (Fintype.card V : ℤ)) (h g f : V → ℤ)
    (bg : A.Base g q) (bf : A.Base f q) (dg : dist h g ≤ R) (df : dist h f ≤ R) :
    g = f := by
  let u := fun x => g x * f x
  have unit (x : V) : u x = 1 ∨ u x = -1 := by
    rcases bg.2.1 x with i|i <;> rcases bf.2.1 x with j|j <;> simp [u,i,j]
  have l (x : V) : 1 ≤ u x + 2*(if h x = g x then (0:ℤ) else 1) +
      2*(if h x = f x then 0 else 1) := by
    rcases bg.2.1 x with i|i <;> rcases bf.2.1 x with j|j <;>
      unfold u <;> split_ifs <;> grind
  have m := sum_le_sum (s := univ) (fun x _ => l x)
  rw [sum_const,card_univ,nsmul_eq_mul,mul_one,sum_add_distrib,sum_add_distrib,
    ←mul_sum,←mul_sum] at m
  unfold dist at dg df
  funext x
  obtain ⟨y,i,j⟩ := A.positivePair u (by omega) unit x
  unfold u at i j
  rw [bg.2.2.1 x y,bf.2.2.1 x y] at j
  have t : g x*f x = 1 := by
    have b : A.b x y ^ 2 = 1 := by rcases A.unit x y with e|e <;> rw [e] <;> decide
    calc
      _ = (g x*f x)*(g y*f y)*A.b x y^2 := by rw [b,i]; ring
      _ = _ := by convert j using 1; ring
  rcases bg.2.1 x with a|a <;> rcases bf.2.1 x with b|b <;> simp [a,b] at t ⊢

variable (h : V → ℤ)
theorem editLaw (q : ℤ) (k : ℕ) (size : (Fintype.card V : ℤ) = q^2)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2) (g : V → ℤ)
    (bg : A.Base g q) (d : dist h g = 2*(k:ℤ)-1) :
    (∑ x, A.ins h g x) = k ∧ (∑ x, del h g x) = (k:ℤ)-1 ∧
    threshold q k ≤ 8*triples (A.Full h) ∧
    (8*triples (A.Full h) = threshold q k ↔ A.ExactEdits h g) := by
  obtain ⟨i,j,_⟩ := A.counts h g hu bg.2.1 hz
  rw [bg.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,bg.1]
  have p : ∑ x, A.ins h g x = k := by omega
  have r : ∑ x, del h g x = (k:ℤ)-1 := by omega
  have l := A.simpleBound h g q bg hu
  simp only [p,r,size] at l
  exact ⟨p,r,l.1,eq_comm.trans l.2⟩

theorem separated (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) : 4*(2*(k:ℤ)-1) < (Fintype.card V : ℤ) := by
  have a := (radiusSize q k pos big).1
  unfold radius at a
  omega

theorem sharpLaw (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (hz : h A.z = 1)
    (hu : UnitS h) (mass : ∑ x, h x = q+2) (opt : A.Optimal h q k) :
    A.Beyond h q k ∧ 8*triples (A.Full h) = threshold q k ∧
      ∃! g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  obtain ⟨g,b,d,t⟩ := opt
  have l := separated (V := V) q k pos big size
  have u (f : V → ℤ) (bf : A.Base f q) (r : dist h f ≤ 2*(k:ℤ)-1) : f = g :=
    A.uniqueBall q _ l h f g bf b r d.le
  refine ⟨?_,(A.editLaw h q k size hz hu mass g b d).2.2.2.mpr t,
    ⟨g,⟨b,d.le⟩,fun f v => u f v.1 v.2⟩⟩
  intro f bf
  by_contra! no
  rw [u f bf (by omega)] at no
  omega

theorem minimumLaw (q : ℤ) (k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (out : A.Beyond h q k) :
    threshold q k ≤ 8*triples (A.Full h) ∧
      (8*triples (A.Full h) = threshold q k ↔ A.Optimal h q k) := by
  have v (f : A.Optimal h q k) := (A.sharpLaw h q k pos big size hz hu mass f).2.1
  by_cases few : 8*triples (A.Full h) ≤ threshold q k
  · obtain ⟨g,b,d⟩ := A.radiusClose h q k pos big size even hz hu mass few
    obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
    rw [b.2.2.2] at i
    have z : bits g A.z = 1 := by simp [bits,b.1]
    have u := out g b
    have r : dist h g = 2*(k:ℤ)-1 := by omega
    obtain ⟨_,_,a,t⟩ := A.editLaw h q k size hz hu mass g b r
    exact ⟨a,fun e => ⟨g,b,r,t.mp e⟩,v⟩
  exact ⟨by omega,fun e => by omega,v⟩
end QB.Space

/-! ## Construct -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V)
theorem constructLaw (g : V → ℤ) (q : ℤ) (bg : A.Base g q)
    (k : ℕ) (P R : Finset V) (pc : P.card = k) (rc : R.card + 1 = k)
    (pg : ∀ x ∈ P, g x = -1) (rg : ∀ y ∈ R, y ≠ A.z ∧ g y = 1)
    (pp : ∀ x ∈ P, ∀ y ∈ P, A.b x y = 1)
    (pr : ∀ x ∈ P, ∀ y ∈ R, A.b x y = -1)
    (rr : ∀ x ∈ R, ∀ y ∈ R, A.b x y = 1) :
    ∃ h, UnitS h ∧ h A.z = 1 ∧ (∑ x, h x) = q+2 ∧ A.Optimal h q k := by
  let h := fun x => g x + (if x ∈ P then 2 else 0) - (if x ∈ R then 2 else 0)
  have z := bg.1
  have u := bg.2.1
  have hu : UnitS h := by
    intro x; specialize pg x; specialize rg x; specialize u x
    unfold h; split_ifs <;> grind
  have hz : h A.z = 1 := by
    specialize pg A.z; specialize rg A.z; unfold h; split_ifs <;> grind
  have hm : ∑ x, h x = q+2 := by
    simp [h,sum_sub_distrib,sum_add_distrib,bg.2.2.2,pc]; omega
  have i (x : V) : A.ins h g x = 1 ↔ x ∈ P := by
    specialize pg x; specialize rg x; specialize u x
    simp only [ins,h]; split_ifs <;> grind
  have j (x : V) : del h g x = 1 ↔ x ∈ R := by
    specialize pg x; specialize rg x; specialize u x
    simp only [del,h]; split_ifs <;> grind
  have d : dist h g = 2*(k:ℤ)-1 := by
    have l (x : V) : (if h x = g x then (0:ℤ) else 1) =
        (if x ∈ P then 1 else 0) + (if x ∈ R then 1 else 0) := by
      specialize pg x; specialize rg x
      unfold h; split_ifs <;> grind
    simp [dist,l,sum_add_distrib,pc]; omega
  refine ⟨h,hu,hz,hm,g,bg,d,fun x y a b => pr x ((i x).mp a) y ((j y).mp b),?_,?_⟩
  · rintro x y _ e ⟨a,b⟩
    have l := rr _ ((j _).mp a) _ ((j _).mp b)
    rw [A.comm,A.radd,A.sym,e] at l; contradiction
  · rintro x y t e ⟨a,_⟩
    have l := pp _ ((i _).mp t) _ ((i _).mp a)
    omega
end QB.Space

namespace QB.Sample
open Space
variable {V : Type} [Fintype V] {m : ℕ} (M : Sample V m)
theorem preservesBeyond (k : ℕ) (out : M.A.Beyond M.h ((2:ℤ)^m) k) :
    M.table.space.Beyond M.table.H ((2:ℤ)^m) k := by
  intro g bg
  let f := fun x => g (M.embed x)
  have e : M.embed M.A.z = M.table.space.z := by
    apply Subtype.ext
    change M.code M.A.z = fun _ => false
    funext i; unfold code; rw [M.A.sym,M.A.bz]; decide
  have b : M.A.Base f ((2:ℤ)^m) := by
    refine ⟨by unfold f;rw [e,bg.1],fun x => bg.2.1 _,?_,?_⟩
    · intro x y
      have t : M.embed (M.A.add x y) = M.table.space.add (M.embed x) (M.embed y) :=
        Subtype.ext (M.addCode x y)
      unfold f; rw [t,bg.2.2.1 _ _,M.pairing]
    · exact (Equiv.sum_comp M.equiv g).trans bg.2.2.2
  specialize out f b
  unfold dist at *
  rw [← Equiv.sum_comp M.equiv]
  change 2*(k:ℤ)-3 < ∑ x, if M.table.H (M.embed x) = g (M.embed x) then (0:ℤ) else 1
  simp only [M.label]; exact out
end QB.Sample

/-! ## Pool -/
open Finset
namespace QB
open scoped Classical

theorem isotropicPool (n : ℕ) :
    ∃ V : Type, ∃ _ : Fintype V, ∃ M : Model V n, ∃ S : Finset V,
    S.card = 2^n ∧ (∀ x ∈ S, M.h x = 1) ∧
    (∀ x ∈ S, ∀ y ∈ S, M.A.b x y = 1) := by
  induction n with
  | zero =>
    obtain ⟨V,ft,⟨M⟩⟩ := models 0
    exact ⟨V,ft,M,{M.A.z},by simp,by simp [M.hzero],by simp [M.A.alt]⟩
  | succ n ih =>
    obtain ⟨V,ft,M,S,c,h,b⟩ := ih
    let D : Finset (Bool × Bool) := {(true,false),(false,false)}
    refine ⟨(Bool × Bool) × V,inferInstance,larger M,D ×ˢ S,?_,?_,?_⟩
    · rw [card_product,c,show D.card=2 by decide +revert,pow_succ,Nat.mul_comm]
    · rintro ⟨p,x⟩ hx
      obtain ⟨hp,k⟩ := mem_product.mp hx
      simp only [D,mem_insert,mem_singleton] at hp
      rcases hp with rfl|rfl <;> simp [larger,planeQ,sign,h x k]
    · rintro ⟨p,x⟩ hx ⟨q,y⟩ hy
      obtain ⟨hp,k⟩ := mem_product.mp hx
      obtain ⟨hq,l⟩ := mem_product.mp hy
      simp only [D,mem_insert,mem_singleton] at hp hq
      rcases hp with rfl|rfl <;> rcases hq with rfl|rfl <;>
        simp [larger,grow,planeB,sign,b x k y l]

theorem pool (n : ℕ) (k : ℕ) (hk : 1 ≤ k) (cap : k ≤ 2^n) :
    ∃ V : Type, ∃ _ : Fintype V, ∃ M : Model V (n+1), ∃ P R : Finset V,
    P.card = k ∧ R.card + 1 = k ∧ (∀ x ∈ P, M.h x = -1) ∧
    (∀ y ∈ R, y ≠ M.A.z ∧ M.h y = 1) ∧
    (∀ x ∈ P, ∀ y ∈ P, M.A.b x y = 1) ∧
    (∀ x ∈ P, ∀ y ∈ R, M.A.b x y = -1) ∧
    (∀ x ∈ R, ∀ y ∈ R, M.A.b x y = 1) := by
  obtain ⟨V,ft,M,S,c,h,b⟩ := isotropicPool n
  obtain ⟨P,p,pc⟩ := exists_subset_card_eq (show k ≤ S.card by omega)
  obtain ⟨R,r,rc⟩ := exists_subset_card_eq (show k-1 ≤ S.card by omega)
  refine ⟨(Bool × Bool) × V,inferInstance,larger M,
    {(true,true)} ×ˢ P,{(true,false)} ×ˢ R,?_,?_,?_,?_,?_,?_,?_⟩
  · simp [pc]
  · simp [rc,hk]
  · rintro ⟨a,x⟩ hx
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain rfl := mem_singleton.mp u
    simp [larger,planeQ,sign,h x (p v)]
  · rintro ⟨a,x⟩ hx
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain rfl := mem_singleton.mp u
    simp [larger,grow,planeQ,sign,h x (r v)]
  all_goals
    rintro ⟨a,x⟩ hx ⟨d,y⟩ hy
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain ⟨w,t⟩ := mem_product.mp hy
    obtain rfl := mem_singleton.mp u
    obtain rfl := mem_singleton.mp w
    have e := b x (by first | exact p v | exact r v) y (by first | exact p t | exact r t)
    simp [larger,grow,planeB,sign,e]
end QB

/-! ## Answer -/
open Finset
namespace QB
open Space
def Attained (m k : ℕ) := ∃ I : Type, ∃ _ : Fintype I, ∃ T : Table I,
    T.Rank (2*m) ∧ T.profiles.card = Table.limit m + 1 ∧
    T.space.Beyond T.H ((2:ℤ)^m) k ∧ 8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k

theorem witnesses (m k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ 2^m) : Attained m k := by
  cases m with
  | zero => norm_num at big; omega
  | succ n =>
    have cap : k ≤ 2^n := by
      rw [pow_succ] at big
      have z : (k:ℤ) ≤ 2^n := by omega
      exact_mod_cast z
    obtain ⟨U,ft,M,P,R,pc,rc,pg,rg,pp,pr,rr⟩ := pool n k pos cap
    have bg : M.A.Base M.h ((2:ℤ)^(n+1)) := ⟨M.hzero,M.unit,M.law,M.mass⟩
    obtain ⟨h,u,z,mass,f⟩ := M.A.constructLaw _ _ bg k P R pc rc pg rg pp pr rr
    have sz : (Fintype.card U : ℤ) = ((2:ℤ)^(n+1))^2 := by
      rw [M.size,Nat.mul_comm 2 (n+1),pow_mul]; push_cast; rfl
    obtain ⟨o,e,_⟩ := M.A.sharpLaw h _ k pos big sz z u mass f
    let S : Sample _ (n+1) := ⟨M.A,h,u,M.size,mass,z⟩
    refine ⟨S.X,inferInstance,S.table,S.rank,S.count,S.preservesBeyond k o,?_⟩
    rw [S.transfer]
    exact e
end QB
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem allK (m k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ 2^m) (rank : T.Rank (2*m))
    (c : T.profiles.card = limit m + 1) (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k ≤ 8*triples (T.space.Full T.H) ∧
      (8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k ↔
        T.space.Optimal T.H ((2:ℤ)^m) k) ∧ Attained m k := by
  have even : ∃ w : ℤ, ((2:ℤ)^m)^2 = 2*w := by
    cases m with
    | zero => norm_num at big; omega
    | succ n => exact ⟨2*((2:ℤ)^n)^2,by rw [pow_succ];ring⟩
  obtain ⟨l,e⟩ := T.space.minimumLaw T.H _ k pos big (T.size rank) even T.h0 T.hu
    (T.onePastMass m rank c) out
  exact ⟨l,e,witnesses m k pos big⟩

theorem intrinsicLaw (m k : ℕ) (pos : 1 ≤ k) (big : 4*(k:ℤ) ≤ 2^m) (rank : T.Rank (2*m))
    (c : T.profiles.card = limit m + 1) (out : T.space.Beyond T.H ((2:ℤ)^m) k)
    (eq : 8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k) :
    ∃! g, T.space.Base g ((2:ℤ)^m) ∧ T.space.Split g m univ ∧ dist T.H g = 2*(k:ℤ)-1 ∧
      T.space.ExactEdits T.H g ∧ (∑ x, T.space.ins T.H g x) = k ∧
      (∑ x, del T.H g x) = (k:ℤ)-1 := by
  obtain ⟨g,b,d,t⟩ := (T.allK m k pos big rank c out).2.1.mp eq
  have p : T.space.Split g m univ :=
    (T.space.arfCriterion g b.2.2.1 b.2.1 b.1 m _
      ⟨mem_univ _,fun _ _ _ _ => mem_univ _⟩ (by rw [card_univ,T.size rank])).mpr b.2.2.2
  have l := separated _ k pos big (T.size rank)
  obtain ⟨i,j,_⟩ := T.space.editLaw T.H _ k (T.size rank) T.h0 T.hu (T.onePastMass m rank c) g b d
  exact ⟨g,⟨b,p,d,t,i,j⟩,fun f h => T.space.uniqueBall _ _ l T.H f g h.1 b h.2.2.1.le d.le⟩

theorem sevenEditBoundary (m : ℕ) (hm : 4 ≤ m) (rank : T.Rank (2*m))
    (c : T.profiles.card = limit m + 1)
    (out : ∀ g, T.space.Base g ((2:ℤ)^m) → 5 < dist T.H g) :
    (2:ℤ)^m*(2^m+2)-24 ≤ 2*triples (T.space.Full T.H) ∧
    (2*triples (T.space.Full T.H) = (2:ℤ)^m*(2^m+2)-24 ↔
      T.space.Optimal T.H ((2:ℤ)^m) 4) ∧ Attained m 4 := by
  have big : 4*((4:ℕ):ℤ) ≤ 2^m := pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 2) hm
  have o : T.space.Beyond T.H ((2:ℤ)^m) 4 := by norm_num [Beyond]; exact out
  obtain ⟨a,b,d⟩ := T.allK m 4 (by decide) big rank c o
  have p : threshold ((2:ℤ)^m) 4 = 4*((2:ℤ)^m*(2^m+2)-24) := by unfold threshold; push_cast; ring
  rw [p] at a b
  exact ⟨by omega,(show 2*triples (T.space.Full T.H) = (2:ℤ)^m*(2^m+2)-24 ↔
    8*triples (T.space.Full T.H) = 4*((2:ℤ)^m*(2^m+2)-24) by omega).trans b,d⟩
end QB.Table

/-! ## Fibre -/
namespace QB
/-- Information cost on the fourteen excess labels, with fixed q and radius. -/
def excessRecovery {Z : Type} (extra : Fin 14 → Z) :=
  ∃ d : {y // ∃ i, ((7:ℕ), extra i) = y} → Fin 14, ∀ i, d ⟨(7,extra i),i,rfl⟩ = i

theorem excessCriterion {Z : Type} (extra : Fin 14 → Z) :
    excessRecovery extra ↔ Function.Injective extra := by
  unfold excessRecovery
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ (Prod.ext rfl e), fun h _ _ e => h (congrArg Prod.snd e)⟩

theorem excessBits (b : ℕ) : (∃ extra : Fin 14 → Fin (2^b), excessRecovery extra) ↔ 4 ≤ b := by
  constructor
  · rintro ⟨extra,h⟩
    have t := Fintype.card_le_of_injective extra ((excessCriterion extra).mp h)
    simp only [Fintype.card_fin] at t
    by_contra! l
    have p : 2^b ≤ (2:ℕ)^3 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · intro h
    have p : 14 ≤ 2^b := le_trans (by decide : 14 ≤ (2:ℕ)^4) (Nat.pow_le_pow_right (by decide) h)
    exact ⟨Fin.castLE p,(excessCriterion _).mpr (fun _ _ e => Fin.ext (congrArg (fun x : Fin (2^b) => x.val) e))⟩
end QB

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Table.onePast
#print axioms QB.Space.descent
#print axioms QB.Space.decodeRadius
#print axioms QB.Space.radiusSize
#print axioms QB.Space.radiusClose
#print axioms QB.Space.uniqueBall
#print axioms QB.Space.editLaw
#print axioms QB.Space.separated
#print axioms QB.Space.sharpLaw
#print axioms QB.Space.minimumLaw
#print axioms QB.Space.constructLaw
#print axioms QB.Sample.preservesBeyond
#print axioms QB.isotropicPool
#print axioms QB.pool
#print axioms QB.witnesses
#print axioms QB.Table.allK
#print axioms QB.Table.intrinsicLaw
#print axioms QB.Table.sevenEditBoundary
#print axioms QB.excessCriterion
#print axioms QB.excessBits
