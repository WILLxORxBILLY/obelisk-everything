import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags
namespace Joint54General

theorem stable (V : Type) [AddCommGroup V] (ker : V → Prop)
    (plus : ∀ x y, ker x → ker y → ker (x+y))
    (G : List (V → V))
    (add : ∀ g ∈ G, ∀ x y, g (x+y) = g x + g y)
    (sq : ∀ g ∈ G, ∀ x, g (g x) = x)
    (comm : ∀ g ∈ G, ∀ h ∈ G, ∀ x, h (g x) = g (h x))
    (keep : ∀ g ∈ G, ∀ x, ker x → ker (g x))
    (h2 : ∀ x : V, x+x=0)
    (start : ∃ x, ker x ∧ x ≠ 0) :
    ∃ x, ker x ∧ x ≠ 0 ∧ ∀ g ∈ G, g x = x := by
  induction G with
  | nil =>
    obtain ⟨x,h,w⟩ := start
    exact ⟨x,h,w,by simp⟩
  | cons g G ih =>
    have inc : ∀ h ∈ G, h ∈ g :: G := fun h k => List.mem_cons_of_mem g k
    have gm : g ∈ g :: G := by simp
    obtain ⟨x,k,ne,fix⟩ := ih (fun h m => add h (inc h m))
      (fun h m => sq h (inc h m))
      (fun u m h l => comm u (inc u m) h (inc h l))
      (fun h m => keep h (inc h m))
    by_cases e : g x = x
    · refine ⟨x,k,ne,?_⟩
      intro h mh
      rcases List.mem_cons.mp mh with rfl|r
      · exact e
      · exact fix h r
    · refine ⟨x+g x,plus x (g x) k (keep g gm x k),?_,?_⟩
      · intro z
        exact e (add_left_cancel (z.trans (h2 x).symm))
      · intro h mh
        rw [add h mh]
        rcases List.mem_cons.mp mh with rfl|r
        · rw [sq h mh,add_comm]
        · rw [comm g gm h mh,fix h r]
#print axioms stable
theorem noKernel (V : Type) [AddCommGroup V] (ker : V → Prop)
    (plus : ∀ x y, ker x → ker y → ker (x+y))
    (G : List (V → V))
    (add : ∀ g ∈ G, ∀ x y, g (x+y) = g x + g y)
    (sq : ∀ g ∈ G, ∀ x, g (g x) = x)
    (comm : ∀ g ∈ G, ∀ h ∈ G, ∀ x, h (g x) = g (h x))
    (keep : ∀ g ∈ G, ∀ x, ker x → ker (g x))
    (h2 : ∀ x : V, x+x=0)
    (fixed : ∀ x, ker x → (∀ g ∈ G, g x = x) → x = 0)
    (x : V) (hx : ker x) : x = 0 := by
  by_contra w
  obtain ⟨y,k,ne,f⟩ := stable V ker plus G add sq comm keep h2 ⟨x,hx,w⟩
  exact ne (fixed y k f)
#print axioms noKernel
end Joint54General

namespace Joint54General
abbrev B := ZMod 2
theorem stableWitness : (∃ x : B, True ∧ x ≠ 0 ∧ ∀ g ∈ [@id B], g x = x) :=
  stable B (fun _ => True) (by simp) [id] (by simp) (by simp) (by simp)
    (by simp) (by decide) ⟨1,trivial,one_ne_zero⟩
#print axioms stableWitness
theorem kernelWitness : ∀ x : B, x = 0 → x = 0 :=
  noKernel B (fun x => x = 0) (by simp) [id] (by simp) (by simp)
    (by simp) (by simp) (by decide) (by simp)
#print axioms kernelWitness
theorem distinctTriple (a b c d : B) : a+a+b+b+c+c+d+d=0 := by decide +revert
#print axioms distinctTriple
theorem sameTriple (a : B) : a+a+a=a := by decide +revert
#print axioms sameTriple

variable {V W : Type} [AddCommGroup V] [Module B V] [AddCommGroup W] [Module B W]
theorem conjugate (f : V ≃ₗ[B] W) (H : W → W → B)
    (sep : ∀ x y, (∀ z, H x z = H y z) → x = y)
    (M : V → V → V) (N : W → W → W)
    (e : ∀ x y z, H (f (M x y)) (f z) = H (N (f x) (f y)) (f z))
    (x y : V) : f (M x y) = N (f x) (f y) := by
  apply sep
  intro z
  obtain ⟨z,rfl⟩ := f.surjective z
  exact e x y z
#print axioms conjugate

theorem model : ∃ H : B → B → B, (∀ x y, (∀ z, H x z = H y z) → x = y) ∧
    ∀ x y z, H ((LinearEquiv.refl B B) (x*y)) z = H (x*y) z := by
  refine ⟨fun x z => x*z, ?_, by simp⟩
  intro x y h
  simpa using h 1
#print axioms model
end Joint54General
