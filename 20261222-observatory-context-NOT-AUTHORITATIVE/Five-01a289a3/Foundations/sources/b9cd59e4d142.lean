import SevenEditBoundary

/-! ## bound/Decode10 -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem decodeTen (size : (Fintype.card V : ℤ) = 256)
    (zero : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = 18)
    (few : triples (A.Full h) ≤ 160) :
    ∃ g, g A.z = 1 ∧ UnitS g ∧ A.Clean g ∧ dist h g ≤ 10 := by
  have u := A.upper h hu zero 16 (by norm_num) (by norm_num; exact size) (by norm_num; exact mass)
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  have c : reserve 10 10 (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size]
    norm_num
    omega
  exact A.decodeRadius h 10 10 (by decide) (by rw [size]; norm_num)
    ⟨128, by rw [size]; norm_num⟩ zero hu c
end QB.Space

/-! ## lean/Witness -/
open Finset
namespace QB
open Space
 theorem nineWitness : Attained 4 5 := by
  obtain ⟨U,ft,M,P,R,pc,rc,pg,rg,pp,pr,rr⟩ := pool 3 5 (by decide) (by decide)
  have bg : M.A.Base M.h (16:ℤ) := ⟨M.hzero,M.unit,M.law,M.mass⟩
  obtain ⟨h,u,z,mass,f⟩ := M.A.constructLaw _ _ bg 5 P R pc rc pg rg pp pr rr
  have sz : (Fintype.card U : ℤ) = (16:ℤ)^2 := by
    rw [M.size]; norm_num
  obtain ⟨g,b,d,t⟩ := f
  have e := (M.A.editLaw h 16 5 sz z u mass g b d).2.2.2.mpr t
  have out : M.A.Beyond h 16 5 := by
    intro v bv
    by_contra! short
    have same := M.A.uniqueBall 16 9 (by rw [sz]; norm_num) h v g bv b (by omega) (by omega)
    rw [same] at short
    omega
  let S : Sample U 4 := ⟨M.A,h,u,M.size,mass,z⟩
  refine ⟨S.X,inferInstance,S.table,S.rank,S.count,S.preservesBeyond 5 out,?_⟩
  rw [S.transfer]
  exact e
end QB

/-! ## Twist -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g : V → ℤ)

/-- A positive Walsh coefficient above two forces the full quadratic mass after twisting. -/
theorem cleanWalshCap (q : ℤ) (pos : 2 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g) (a : V) : A.W g a ≤ q := by
  let f := fun x => g x * A.b a x
  have u : UnitS f := by
    intro x
    rcases gu x with i|i <;> rcases A.unit a x with j|j <;> simp [f,i,j]
  have z : f A.z = 1 := by simp [f,gz,A.bz]
  have c : A.Clean f := by
    intro x y
    by_cases b : A.b x y = -1
    · have l : f (A.add x y) = -(f x * f y) := by
        unfold f
        rw [A.mul,A.law g gu cl _ _ b]
        ring
      rcases u x with i|i <;> rcases u y with j|j <;> simp [Bad,line,oddBit,b,l,i,j]
    · simp [Bad,line,oddBit,b]
  change (∑ x, f x) ≤ q
  by_cases m : 2 < ∑ x, f x
  · exact (A.cleanMass f z u c m q (by omega) size).2.le
  omega

theorem smallMassCost (size : (Fintype.card V : ℤ) = 256)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (h : V → ℤ) (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = 18)
    (near : dist h g ≤ 10) (low : ∑ x, g x ≤ 2) : 230 ≤ triples (A.Full h) := by
  obtain ⟨c,d,_⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  have i : 8 ≤ ∑ x, A.ins h g x := by omega
  have j : (∑ x, del h g x) ≤ 1 := by omega
  have v := binarySum g gu
  have b : 127 ≤ ∑ x, bits g x := by omega
  have w (x : V) (nx : x ≠ A.z) : A.W (bits g) x ≤ 8 := by
    have t := A.cleanWalshCap g 16 (by decide) (by norm_num;exact size) gz gu cl x
    have l (y : V) : 2 * (bits g y * A.b x y) = A.b x y + g y * A.b x y := by
      rcases gu y with e|e <;> simp [bits,e]; ring
    unfold W at *
    have e := sum_congr (s₁ := univ) rfl (fun y _ => l y)
    rw [←mul_sum,sum_add_distrib,A.orth x nx] at e
    omega
  have s (x : V) : -(∑ y, del h g y) ≤ A.W (del h g) x := by
    rw [←sum_neg_distrib]
    apply sum_le_sum
    intro y _
    rcases A.unit x y with e|e <;> unfold del <;> split <;> rw [e] <;> decide
  have p (x : V) : 115 * A.ins h g x ≤ A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x) := by
    unfold ins
    split
    · rename_i e
      have := w x e.1
      have := s x
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1
  omega
end QB.Space

/-! ## Nine -/
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem nineBoundary (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 7 < dist T.H g) :
    160 ≤ triples (T.space.Full T.H) ∧
    (triples (T.space.Full T.H) = 160 ↔ T.space.Optimal T.H 16 5) ∧ Attained 4 5 := by
  have size := T.size (m := 4) rank
  have mass := T.onePastMass 4 rank c
  norm_num at size mass
  have back (o : T.space.Optimal T.H 16 5) : triples (T.space.Full T.H) = 160 := by
    obtain ⟨g,b,d,e⟩ := o
    have t := (T.space.editLaw T.H 16 5 size T.h0 T.hu mass g b d).2.2.2.mpr e
    norm_num [threshold] at t
    omega
  by_cases few : triples (T.space.Full T.H) ≤ 160
  · obtain ⟨g,z,u,cl,d⟩ := T.space.decodeTen T.H size T.h0 T.hu mass few
    have high : 2 < ∑ x, g x := by
      by_contra! low
      have := T.space.smallMassCost g size z u cl T.H T.h0 T.hu mass d low
      omega
    obtain ⟨p,m⟩ := T.space.cleanMass g z u cl high 16 (by decide) size
    have b : T.space.Base g 16 := ⟨z,u,p,m⟩
    obtain ⟨i,j,_⟩ := T.space.counts T.H g T.hu u T.h0
    have e : bits g T.space.z = 1 := by simp [bits,z]
    have lo := out g b
    have r : dist T.H g = 2*((5:ℕ):ℤ)-1 := by omega
    obtain ⟨_,_,l,t⟩ := T.space.editLaw T.H 16 5 size T.h0 T.hu mass g b r
    norm_num [threshold] at l t
    exact ⟨by omega,⟨fun _ => ⟨g,b,r,t.mp (by omega)⟩,back⟩,nineWitness⟩
  exact ⟨by omega,⟨fun _ => by omega,back⟩,nineWitness⟩
end QB.Table

/-! ## Cost -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g h : V → ℤ)

theorem lowCost (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (near : dist h g ≤ q+3) (low : ∑ x, g x ≤ 2) :
    q*(q^2-2*q+8) < 16*triples (A.Full h) := by
  obtain ⟨c,d,nn⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  let a := ∑ x, A.ins h g x
  let b := ∑ x, del h g x
  have i : q ≤ 2*a := by unfold a; omega
  have j : 2*b ≤ 2*a-q := by unfold a b; omega
  have l : a ≤ q+3 := by unfold a; omega
  have v := binarySum g gu
  have w (x : V) (nx : x ≠ A.z) : 2 * A.W (bits g) x ≤ q := by
    have t := A.cleanWalshCap g q (by omega) size gz gu cl x
    have e (y : V) : 2 * (bits g y * A.b x y) = A.b x y + g y * A.b x y := by
      rcases gu y with s|s <;> simp [bits,s]; ring
    unfold W at *
    have r := sum_congr (s₁ := univ) rfl (fun y _ => e y)
    rw [←mul_sum,sum_add_distrib,A.orth x nx] at r
    omega
  have s (x : V) : -b ≤ A.W (del h g) x := by
    unfold b
    rw [←sum_neg_distrib]
    apply sum_le_sum
    intro y _
    rcases A.unit x y with e|e <;> unfold del <;> split <;> rw [e] <;> decide
  let L := q^2+2+3*q-8*a
  have p (x : V) : L * A.ins h g x ≤ 2 * (A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x)) := by
    unfold ins
    split
    · rename_i e
      have wx := w x e.1
      have sx := s x
      unfold L a
      unfold a b at j
      unfold b at sx
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1
  have step : 0 ≤ q^2+2-q-8*a := by nlinarith
  have t' : L*a ≤ 8*triples (A.Full h) := by unfold a; omega
  unfold L at t'
  nlinarith only [t',mul_nonneg (sub_nonneg.mpr i) step,
    mul_pos (show 0 < q by omega) (show 0 < q-6 by omega)]
end QB.Space

/-! ## Half -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)

theorem halfLocate (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (even : ∃ w : ℤ, q^2 = 2*w) (hz : h A.z = 1) (hu : UnitS h)
    (mass : ∑ x, h x = q+2) (few : 16*triples (A.Full h) ≤ q*(q^2-2*q+8)) :
    ∃ g, A.Base g q ∧ dist h g ≤ q+3 := by
  let r := (q+3).toNat
  have er : (r:ℤ) = q+3 := by unfold r; omega
  have u := A.upper h hu hz q (by omega) size mass
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  have cost : reserve r r (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size,er]
    nlinarith only [u,few,hq,sq_nonneg (q-16)]
  have sz : 12*(r:ℤ)+4 ≤ (Fintype.card V : ℤ) := by rw [size,er]; nlinarith
  rw [←size] at even
  obtain ⟨g,z,w,c,d⟩ := A.decodeRadius h r r le_rfl sz even hz hu cost
  rw [er] at d
  have high : 2 < ∑ x, g x := by
    by_contra! low
    exact (not_lt.mpr few) (A.lowCost g h q hq size z w c hz hu mass d low)
  obtain ⟨p,m⟩ := A.cleanMass g z w c high q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩

theorem halfClose (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  unfold threshold at few
  have top : 16*triples (A.Full h) ≤ q*(q^2-2*q+8) := by
    have t : 0 ≤ q^2-2*q+8-8*(k:ℤ) := by nlinarith
    nlinarith only [few,mul_nonneg (sub_nonneg.mpr big) t]
  obtain ⟨g,b,d⟩ := A.halfLocate h q hq size even hz hu mass top
  refine ⟨g,b,?_⟩
  obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
  rw [b.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,b.1]
  have l := (A.simpleBound h g q b hu).1
  rw [size] at l
  let a := ∑ x, A.ins h g x
  have e : (∑ x, del h g x) = a-1 := by unfold a; omega
  rw [e] at l
  have r : 2*a ≤ q+4 := by unfold a at *; omega
  have s : 0 < q^2+2*q+8-8*(a+k) := by nlinarith
  have y : a ≤ k := by
    by_contra! no
    change a * _ ≤ _ at l
    nlinarith only [mul_pos (sub_pos.mpr no) s,l,few]
  unfold a at *
  omega
end QB.Space

/-! ## Extension -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)
theorem halfSeparated (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) : 4*(2*(k:ℤ)-1) < (Fintype.card V : ℤ) := by
  nlinarith
theorem halfSharp (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (hz : h A.z = 1)
    (hu : UnitS h) (mass : ∑ x, h x = q+2) (opt : A.Optimal h q k) :
    A.Beyond h q k ∧ 8*triples (A.Full h) = threshold q k ∧
      ∃! g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  obtain ⟨g,b,d,t⟩ := opt
  have l := halfSeparated (V := V) q k hq big size
  have u (f : V → ℤ) (bf : A.Base f q) (r : dist h f ≤ 2*(k:ℤ)-1) : f = g :=
    A.uniqueBall q _ l h f g bf b r d.le
  refine ⟨?_,(A.editLaw h q k size hz hu mass g b d).2.2.2.mpr t,
    ⟨g,⟨b,d.le⟩,fun f v => u f v.1 v.2⟩⟩
  intro f bf
  by_contra! no
  rw [u f bf (by omega)] at no
  omega

theorem halfMinimum (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (out : A.Beyond h q k) :
    threshold q k ≤ 8*triples (A.Full h) ∧
      (8*triples (A.Full h) = threshold q k ↔ A.Optimal h q k) := by
  have v (f : A.Optimal h q k) := (A.halfSharp h q k hq big size hz hu mass f).2.1
  by_cases few : 8*triples (A.Full h) ≤ threshold q k
  · obtain ⟨g,b,d⟩ := A.halfClose h q k hq big size even hz hu mass few
    obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
    rw [b.2.2.2] at i
    have z : bits g A.z = 1 := by simp [bits,b.1]
    have u := out g b
    have r : dist h g = 2*(k:ℤ)-1 := by omega
    obtain ⟨_,_,a,t⟩ := A.editLaw h q k size hz hu mass g b r
    exact ⟨a,fun e => ⟨g,b,r,t.mp e⟩,v⟩
  exact ⟨by omega,fun e => by omega,v⟩
end QB.Space

namespace QB
open Space
theorem halfWitnesses (m k : ℕ) (pos : 1 ≤ k) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) ≤ 2^m) : Attained m k := by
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
    obtain ⟨o,e,_⟩ := M.A.halfSharp h _ k hq big sz z u mass f
    let S : Sample _ (n+1) := ⟨M.A,h,u,M.size,mass,z⟩
    refine ⟨S.X,inferInstance,S.table,S.rank,S.count,S.preservesBeyond k o,?_⟩
    rw [S.transfer]
    exact e
end QB
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem halfLaw (m k : ℕ) (pos : 1 ≤ k) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) ≤ 2^m) (rank : T.Rank (2*m))
    (c : T.profiles.card = limit m + 1) (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k ≤ 8*triples (T.space.Full T.H) ∧
      (8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k ↔
        T.space.Optimal T.H ((2:ℤ)^m) k) ∧ Attained m k := by
  have even : ∃ w : ℤ, ((2:ℤ)^m)^2 = 2*w := by
    cases m with
    | zero => norm_num at big; omega
    | succ n => exact ⟨2*((2:ℤ)^n)^2,by rw [pow_succ];ring⟩
  obtain ⟨l,e⟩ := T.space.halfMinimum T.H _ k hq big (T.size rank) even T.h0 T.hu
    (T.onePastMass m rank c) out
  exact ⟨l,e,halfWitnesses m k pos hq big⟩

theorem halfIntrinsic (m k : ℕ) (pos : 1 ≤ k) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) ≤ 2^m) (rank : T.Rank (2*m))
    (c : T.profiles.card = limit m + 1) (out : T.space.Beyond T.H ((2:ℤ)^m) k)
    (eq : 8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k) :
    ∃! g, T.space.Base g ((2:ℤ)^m) ∧ T.space.Split g m univ ∧ dist T.H g = 2*(k:ℤ)-1 ∧
      T.space.ExactEdits T.H g ∧ (∑ x, T.space.ins T.H g x) = k ∧
      (∑ x, del T.H g x) = (k:ℤ)-1 := by
  obtain ⟨g,b,d,t⟩ := (T.halfLaw m k pos hq big rank c out).2.1.mp eq
  have p : T.space.Split g m univ :=
    (T.space.arfCriterion g b.2.2.1 b.2.1 b.1 m _
      ⟨mem_univ _,fun _ _ _ _ => mem_univ _⟩ (by rw [card_univ,T.size rank])).mpr b.2.2.2
  have l := halfSeparated _ k hq big (T.size rank)
  obtain ⟨i,j,_⟩ := T.space.editLaw T.H _ k (T.size rank) T.h0 T.hu (T.onePastMass m rank c) g b d
  exact ⟨g,⟨b,p,d,t,i,j⟩,fun f h => T.space.uniqueBall _ _ l T.H f g h.1 b h.2.2.1.le d.le⟩

end QB.Table

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.decodeTen
#print axioms QB.nineWitness
#print axioms QB.Space.cleanWalshCap
#print axioms QB.Space.smallMassCost
#print axioms QB.Table.nineBoundary
#print axioms QB.Space.lowCost
#print axioms QB.Space.halfLocate
#print axioms QB.Space.halfClose
#print axioms QB.Space.halfSeparated
#print axioms QB.Space.halfSharp
#print axioms QB.Space.halfMinimum
#print axioms QB.halfWitnesses
#print axioms QB.Table.halfLaw
#print axioms QB.Table.halfIntrinsic
