import Obelisk
import Twins
import Project
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Named
variable {N : Type}
abbrev Lines (N : Type) := N → N → N → Prop
def oddSum (a b c : Lines N) : Lines N := fun i j k =>
  ((decide (a i j k) != decide (b i j k)) != decide (c i j k)) = true

theorem functional {T : Lines N} (s : Valid T) {i j x y : N}
    (a : T i j x) (b : T i j y) : x = y := by
  obtain ⟨_,_,_,_,_,_,_,inj,_,h⟩ := s
  exact inj (((h _ _ _).mp a).2.2.2.2.symm.trans ((h _ _ _).mp b).2.2.2.2)

variable [Fintype N]
def Breaks (G : N → N → ℤ) : Prop :=
  ∃ a b c : Lines N, Valid a ∧ Valid b ∧ Valid c ∧
    projected a = G ∧ projected b = G ∧ projected c = G ∧ ¬ Valid (oddSum a b c)

theorem tripleBreak {G : N → N → ℤ} {p x : N}
    (h : Obstruction G p x) (no : ¬ Fits G p x 2) : Breaks G := by
  have k := mt (h.2.2.2 2).mpr no
  obtain ⟨z,hz⟩ := card_pos.mp (show 0 < (common G p x).card by omega)
  have r := card_erase_of_mem hz
  obtain ⟨u,hu,v,hv,uv⟩ := one_lt_card.mp (show 1 < ((common G p x).erase z).card by omega)
  obtain ⟨uz,j⟩ := mem_erase.mp hu
  obtain ⟨vz,l⟩ := mem_erase.mp hv
  have get (y : N) (b : y ∈ common G p x) :
      ∃ T : Lines N, Valid T ∧ projected T = G ∧ T p x y := by
    obtain ⟨⟨⟨T,w⟩,s,d,i⟩,a⟩ := h.2.2.1 _ b
    change w = y at a
    exact ⟨T,s,d,a ▸ i⟩
  obtain ⟨A,a,g,i⟩ := get z hz
  obtain ⟨B,b,d,t⟩ := get u j
  obtain ⟨C,c,e,w⟩ := get v l
  have bu : ¬ B p x z := fun s => uz (functional b t s)
  have cv : ¬ C p x z := fun s => vz (functional c w s)
  have az : ¬ A p x u := fun s => uz (functional a s i)
  have cu : ¬ C p x u := fun s => uv (functional c s w)
  refine ⟨A,B,C,a,b,c,g,d,e,fun ok => uz (functional ok (i := p) (j := x) ?_ ?_)⟩
  · simp [oddSum,az,t,cu]
  simp [oddSum,i,bu,cv]

theorem nonAffine {I : Type} [Fintype I] (A : Table I) (m k : ℕ) (a : Minimum A m k)
    (big : 5 ≤ m) (L : Lines N) (give : Gives A.space A.H L) : Breaks (projected L) := by
  obtain ⟨C,ac,hc⟩ := chartOf A m k a
  rw [←ac,←hc] at give
  obtain ⟨f,inj,cover,named⟩ := give
  have edge (u v : N) : projected L u v = C.A.Full C.h (f u) (f v) := by
    have t := C.observe f cover L named u v
    unfold graphOf Chart.edge at t
    rw [projected,t]
    rcases (C.A.reg C.h).2.2.2 (f u) (f v) with w|⟨w,_⟩ <;> simp [w]
  obtain ⟨p,x,_,_,h,r⟩ := (ordinaryBudget A m k a C ac hc f inj cover edge).2
  apply tripleBreak h
  exact mt (r 1).mp (by omega)
end Orbit.Named
end
