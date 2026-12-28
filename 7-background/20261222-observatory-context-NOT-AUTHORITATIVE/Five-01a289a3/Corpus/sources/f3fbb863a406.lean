import Construct
import Pool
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
