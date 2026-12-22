import Origin
import Span

/-! Keep a finite list of probes fixed. Compare the profile they identify
with the distinct question of its membership in the original set. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {s : List W}

def Fixes (s : List W) (f : W → W) := ∀ a ∈ s, f a = a

theorem silent_flip {v : W} (h : B.Silent s v) : Fixes s (B.flipAt v) := by
  intro a ha
  simp [flipAt,h a ha]

theorem fixes_span {f : W → W} (iso : B.IsAuto f) (fix : Fixes s f)
    {x : W} (span : B.InSpan s x) : f x = x := by
  apply span (fun y => f y = y) _ fix
  · intro y z hy hz
    rw [B.respects iso,hy,hz]
  · intro y silent
    apply B.sep
    intro u
    obtain ⟨t,rfl⟩ := iso.1 u
    rw [iso.2,silent,silent]

theorem determined (s : List W) (x : W) :
    (∀ f, B.IsAuto f → Fixes s f → f x = x) ↔ B.InSpan s x := by
  constructor
  · intro all
    apply (B.double_perp s x).mp
    intro u hu
    cases e : B.test x u with
    | false => rfl
    | true =>
      have eq : B.join x u = x := by
        simpa [flipAt,e] using all _ (B.flip_auto u) (B.silent_flip hu)
      have a := congrArg (fun t => B.test x t) eq
      change B.test x (B.join x u) = B.test x x at a
      rw [B.second,B.diag,e] at a
      contradiction
  · intro h f iso fix
    exact B.fixes_span iso fix h

theorem off_orbit {x y : W} (hx : ¬B.InSpan s x) (hy : ¬B.InSpan s y) :
    (∃ f, B.IsAuto f ∧ Fixes s f ∧ f x = y) ↔
    (∀ a ∈ s, B.test a x = B.test a y) := by
  constructor
  · rintro ⟨f,h,fix,rfl⟩ a ha
    exact (h.2 a x).symm.trans (by rw [fix a ha])
  · intro agree
    have sum : B.Silent s (B.join x y) := by
      intro k hk
      rw [B.second,agree k hk]
      cases B.test k y <;> rfl
    cases e : B.test x y with
    | true => exact ⟨_,B.flip_auto _,B.silent_flip sum,B.edge_exchange e⟩
    | false =>
      have closed : ∀ a b, B.Silent s a → B.Silent s b → B.Silent s (B.join a b) := by
        intro a b ha hb k hk
        rw [B.second,ha k hk,hb k hk]; rfl
      obtain ⟨u,hu,xu,yu⟩ := B.common closed (B.witness_outside hx) (B.witness_outside hy)
      have next : B.Silent s (B.join (B.join x u) y) := by
        intro k hk
        rw [B.second,B.second,hu k hk,agree k hk]
        cases B.test k y <;> rfl
      have pos : B.test (B.join x u) y = true := by
        rw [B.law,e,B.sym u y,yu]; rfl
      refine ⟨_,B.both (B.flip_auto u) (B.flip_auto (B.join (B.join x u) y)),?_,?_⟩
      · intro k hk
        change B.flipAt _ (B.flipAt u k) = k
        rw [B.silent_flip hu k hk,B.silent_flip next k hk]
      · have h : B.flipAt u x = B.join x u := by simp [flipAt,xu]
        rw [h]
        exact B.edge_exchange pos
end Response.Algebra
#print axioms Response.Algebra.determined
#print axioms Response.Algebra.off_orbit
