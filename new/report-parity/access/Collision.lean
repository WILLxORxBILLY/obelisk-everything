import Symmetry
namespace Collision
open Orbit Envelope Symmetry
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V] {f : Form V} {e : A → V}
variable {a b : V} {l : V → Bool}

/-- Every point silent to a shares a positive neighbour with a. -/
theorem neighbour (c : Connected f e) (ha : S f e a) (hb : S f e b)
    (ab : f.B a b = true) {x : V} (hx : S f e x) (xa : f.B x a = false) :
    ∃ t, S f e t ∧ f.B t a = true ∧ f.B t x = true := by
  induction graph c ha hx with
  | here => exact ⟨b,hb,(f.sym b a).trans ab,(f.sym b a).trans ab⟩
  | @next u v _ k ih =>
    obtain ⟨hu,_,uv⟩ := k
    cases p : f.B u a with
    | true => exact ⟨u,hu,p,uv⟩
    | false =>
      obtain ⟨t,ht,m,n⟩ := ih hu p
      cases h : f.B t v with
      | true => exact ⟨t,ht,m,h⟩
      | false =>
        exact ⟨t+u,.fire ht hu n,by rw [f.linear,m,p];rfl,by rw [f.linear,h,uv];rfl⟩

/-- Fitting the label on the common positive neighbourhood already forces
a linear comparison on the whole space. -/
theorem rigid (c : Connected f e) (span : Spans e)
    (ha : S f e a) (hb : S f e b) (ab : f.B a b = true)
    (m : Additive l)
    (h : ∀ x, S f e x → f.B x a = true → f.B x b = true → l x = l (a+b)) :
    ∀ x, l x = ((f.B x a && l b) ^^ (f.B x b && l a)) := by
  let t := fun x => (f.B x a && l b) ^^ (f.B x b && l a)
  have n : Additive t := by
    intro u v
    unfold t
    rw [f.linear,f.linear]
    cases l a <;> cases l b <;> simp
    cases f.B u a <;> cases f.B v a <;> cases f.B u b <;> cases f.B v b <;> rfl
  have on (x) (hx : S f e x) (xa : f.B x a = true) : l x = t x := by
    cases xb : f.B x b with
    | true => rw [h x hx xa xb,m];simp [t,xa,xb,Bool.xor_comm]
    | false =>
      have y := h (x+a) (.fire hx ha xa)
        (by rw [f.linear,xa,f.diag];rfl) (by rw [f.linear,xb,ab];rfl)
      rw [m,m] at y
      simp [t,xa,xb]
      rw [Bool.xor_comm (l a),Bool.xor_left_inj] at y
      exact y
  have all (x) (hx : S f e x) : l x = t x := by
    cases p : f.B x a with
    | true => exact on x hx p
    | false =>
      obtain ⟨u,hu,ua,ux⟩ := neighbour c ha hb ab hx p
      have y := on (u+x) (.fire hu hx ux) (by rw [f.linear,ua,p];rfl)
      rw [m,n,on u hu ua] at y
      exact Bool.xor_right_inj.mp y
  intro x
  change l x = t x
  obtain ⟨w,rfl⟩ := span x
  induction w with
  | nil =>
    have z := m 0 0
    rw [f.zero,Bool.xor_self] at z
    simp [total,t,z,empty f]
  | cons i w ih => rw [total,m,n,all _ (.start i),ih]

theorem opposite (c : Connected f e) (span : Spans e) (ha : S f e a)
    (hb : S f e b) (ab : f.B a b = true) (label : Extra f e l) :
    ∃ x, S f e x ∧ f.B x a = true ∧ f.B x b = true ∧ l x ≠ l (a+b) := by
  apply Classical.byContradiction
  intro no
  have r := rigid c span ha hb ab label.1 (fun x hx xa xb =>
    Classical.byContradiction fun ne => no ⟨x,hx,xa,xb,ne⟩)
  apply label.2.2
  apply (on_queries f span label.1).mpr
  intro v h
  simp [r v,h a,h b]

#print axioms neighbour
#print axioms rigid
#print axioms opposite
end Collision
