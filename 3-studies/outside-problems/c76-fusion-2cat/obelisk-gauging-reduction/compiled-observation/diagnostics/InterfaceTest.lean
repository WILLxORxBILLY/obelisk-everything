import Obelisk
namespace Three
abbrev S := Fin 4
abbrev J := Fin 512

variable (dummy : Nat)
def amp (p : Bool) (_s : S) (t : Bool) (j : J) : Int := if p=t ∧ j.val=1 then 1 else 0
def expected (p t : Bool) (j : J) := amp p 0 t j
def packed : Int := 1
def atKey (_ _ : Nat) := 0
def digit (_ _ : Nat) : Int := 1
theorem middle : ∀ (s : S) (t : Bool), digit packed.toNat (atKey 16 (2*s.val+t.toNat)) ≠ 0 := by decide +kernel
theorem actual (p : Bool) (s : S) (t : Bool) (j : J) : amp p s t j = expected p t j := rfl
theorem excludes (p : Bool) (s : S) (t : Bool) : (∃ j, amp p s t j ≠ 0) ↔ p=t := by
  cases p <;> cases t <;> simp [amp] <;> exact ⟨1,rfl⟩
end Three

namespace Ground
open Three
def scaled (w p e r b : Int) :=
  4*(8*w+e+p)-2*r*p-b*(2*(e+p)-r*p)

theorem correction (w p e r b : Int) :
    scaled w p e r b = 32*w + (2-b)*(2*e+(2-r)*p) := by
  unfold scaled
  grind

def measured (s : S) (t : Bool) :=
  digit packed.toNat (atKey 16 (2*s.val+t.toNat))

-- No detailed assumption on the remaining middle amplitudes is necessary.
def last (s : S) (t : Bool) (e : J → Int) (k₆ k₉ : Bool) :=
  ∃ (r b : Int) (j : J), (r = 2 ∨ (k₆ = false ∧ r = 1)) ∧
    (b = 2 ∨ (k₉ = false ∧ b = 1)) ∧
    scaled (amp false s t j) (amp true s t j) (e j) r b ≠ 0

theorem final_support (s : S) (t : Bool) (e : J → Int) (he : e 0 = measured s t)
    (k₆ k₉ : Bool) :
    last s t e k₆ k₉ ↔ t = false ∨ k₉ = false := by
  constructor
  · rintro ⟨r,b,j,_,hb,h⟩
    rcases hb with rfl|hk
    · rw [correction] at h
      have nz : amp false s t j ≠ 0 := by intro x; rw [x] at h; simp at h
      exact .inl ((excludes false s t).mp ⟨j,nz⟩).symm
    exact .inr hk.1
  · rintro (rfl|h)
    · obtain ⟨j,nz⟩ := (excludes false s false).mpr rfl
      refine ⟨2,2,j,.inl rfl,.inl rfl,?_⟩
      rw [correction]
      simp only [Int.sub_self,Int.zero_mul,Int.add_zero]
      omega
    · refine ⟨2,1,0,.inl rfl,.inr ⟨h,rfl⟩,?_⟩
      have a : amp false s t 0 = 0 := by rw [actual]; cases t <;> rfl
      have m : e 0 ≠ 0 := he ▸ middle s t
      rw [correction,a]
      simp only [show (2:Int)-1=1 by rfl,Int.sub_self,Int.zero_mul,Int.one_mul,
        Int.add_zero,Int.mul_zero,Int.zero_add]
      omega

def path (o c₆ p₆ c₉ p₉ : Bool) := (o && c₆ && p₆) && (c₉ && p₉)
def raw (s : S) (t : Bool) (e : J → Int) (o c₆ p₆ c₉ p₉ k₆ k₉ : Bool) :=
  path o c₆ p₆ c₉ p₉ = true ∧ last s t e k₆ k₉

theorem composition (s : S) (e : Bool → J → Int)
    (he : ∀ t, e t 0 = measured s t) (o c₆ p₆ c₉ p₉ k₆ k₉ : Bool) :
    let finalHit := fun t => raw s t (e t) o c₆ p₆ c₉ p₉ k₆ k₉
    ((finalHit false ∧ ¬finalHit true) ↔ (path o c₆ p₆ c₉ p₉ && k₉) = true) ∧
    ((o = true ∧ ∃ j, amp true s true j ≠ 0) ↔ o = true) ∧
    ¬(∃ j, amp true s false j ≠ 0) := by
  simp only [raw,final_support s _ _ (he _),excludes]
  cases path o c₆ p₆ c₉ p₉ <;> cases k₉ <;> simp
#print axioms correction
#print axioms final_support
#print axioms composition
end Ground
