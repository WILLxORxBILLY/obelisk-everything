import Half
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
