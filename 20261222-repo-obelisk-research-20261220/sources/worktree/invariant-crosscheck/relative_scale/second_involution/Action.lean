import Lines

namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {V P : Type} {H : Op P} {G : Graph V}

abbrev View (G : Graph V) := {R // Represents G R}
def spin (r : View G) : V → Equiv.Perm V := choose (canonical_turns r.property).exists

theorem cert (r : View G) : Certifies G r.val (spin r) :=
  choose_spec (canonical_turns r.property).exists

theorem spin_rule [Nontrivial P] (h : Axiom H) (m : Room P) (r : View G) (e : V ≃ Act H)
    (g : ∀ x y, G x y ↔ OrderFree (e x) (e y))
    (i : ∀ x y, r.val x y ↔ one (e x) (e y)) : spin r = conj e (Anonymous.turn h) :=
  funext (fun x => only_turn h m e g i (cert r x).1 (cert r x).2.1 (cert r x).2.2)

theorem mirror (r : View G) (x : V) : IsMirror G x (spin r x) := by
  obtain ⟨_,_,h,m,n,e,g,i⟩ := r.property
  let _ := n
  rw [spin_rule h m r e g i]
  exact is_turn h e g x

theorem invol (r : View G) (x y : V) : spin r x (spin r x y) = y :=
  (mirror r x).2.1 y

theorem self (r : View G) (x : V) : spin r x x = x :=
  (mirror r x).2.2 x |>.mpr (.inl rfl)

theorem faithful {r s : View G} (e : spin r = spin s) : r = s := by
  have f := reads_turns r.property (cert r)
  rw [e] at f
  exact Subtype.ext (f.symm.trans (reads_turns s.property (cert s)))

theorem rigid_coloring {B : Type} (r : View G) (f : V → B) (k : ∀ x y, G x y → f x = f y)
    (x y : V) : f x = f y := by
  obtain ⟨_,_,h,m,_,e,g,_⟩ := r.property
  have eq := connected h m (fun a => f (e.symm a)) (fun _ _ t =>
    k _ _ ((back e g _ _).mp t)) (e x) (e y)
  simpa only [Equiv.symm_apply_apply] using eq

theorem meet_coloring {B : Type} (r : View G) (f : V → B) (k : ∀ x y, r.val x y → f x = f y)
    (x y : V) : f x = f y := by
  obtain ⟨_,_,h,m,_,e,_,i⟩ := r.property
  have eq := relate h m (fun a => f (e.symm a)) (fun _ _ t =>
    k _ _ ((back e i _ _).mp t)) (e x) (e y)
  simpa only [Equiv.symm_apply_apply] using eq

theorem chain (r : View G) {x y : V} (xy : r.val x y) (n : ℕ) (pos : 0 < n) :
    ∃ u : ℕ → V, u 0 = x ∧ u n = y ∧ ∀ j, spin r (u (j+1)) (u j) = u (j+2) := by
  obtain ⟨_,_,h,m,nt,e,g,i⟩ := r.property
  let _ := nt
  obtain ⟨v,a,b,t⟩ := subdivide h m _ _ ((i _ _).mp xy) n pos
  exact ⟨fun j => e.symm (v j),by simp [a],by simp [b],fun j => by
    simp only [spin_rule h m r e g i,conj,Equiv.trans_apply,Equiv.apply_symm_apply,t]⟩

/- An arbitrary graph permutation generally changes the entire answer.
   This is the induced action on all answers, without invariance. -/
def pull (u : Equiv.Perm V) (g : Aut G u) (s : View G) : View G :=
  ⟨rename s.val u,by
    obtain ⟨P,H,h,m,n,e,p,i⟩ := s.property
    exact ⟨P,H,h,m,n,u.trans e,fun x y => (g x y).symm.trans (p _ _),fun _ _ => i _ _⟩⟩

theorem pull_val (u : Equiv.Perm V) (g : Aut G u) (s : View G) (x y : V) :
    (pull u g s).val x y = s.val (u x) (u y) := rfl

theorem spin_pull (u : Equiv.Perm V) (g : Aut G u) (s : View G) (x y : V) :
    spin (pull u g s) x y = u.symm (spin s (u x) (u y)) := by
  obtain ⟨_,_,h,m,nt,e,p,i⟩ := s.property
  let _ := nt
  rw [spin_rule h m s e p i,spin_rule h m (pull u g s) (u.trans e)
    (fun a b => (g a b).symm.trans (p _ _)) (fun _ _ => i _ _)]
  rfl

def reflect (r : View G) (x : V) : Equiv.Perm (View G) :=
  Function.Involutive.toPerm (f := pull (spin r x) (mirror r x).1) (by
    intro s
    apply Subtype.ext
    funext a b
    rw [pull_val,pull_val,invol,invol])

theorem value (r s : View G) (x a b : V) :
    (reflect r x s).val a b = s.val (spin r x a) (spin r x b) := rfl

theorem own (r : View G) (x : V) : reflect r x r = r :=
  Subtype.ext (cert r x).2.2

theorem acts_on (r s : View G) (x y w : V) :
    spin (reflect r x s) y w = spin r x (spin s (spin r x y) (spin r x w)) := by
  have k := spin_pull (spin r x) (mirror r x).1 s y w
  rw [show (spin r x).symm = spin r x from Equiv.ext (fun z =>
    (Equiv.symm_apply_eq _).mpr (invol r x z).symm)] at k
  exact k

theorem reflection (r : View G) (x y w : V) :
    spin r (spin r x y) w = spin r x (spin r y (spin r x w)) := by
  have k := acts_on r r x (spin r x y) w
  rwa [own,invol] at k

theorem bounce (r : View G) (x y : V) :
    reflect r (spin r x y) = reflect r x * reflect r y * reflect r x := by
  apply Equiv.ext
  intro s
  apply Subtype.ext
  funext a b
  simp only [Equiv.Perm.mul_apply,value,reflection]

theorem cancel (r : View G) (x : V) : reflect r x * reflect r x = 1 := by
  apply Equiv.ext
  intro s
  apply Subtype.ext
  funext a b
  simp only [Equiv.Perm.mul_apply,Equiv.Perm.one_apply,value,invol]
end
end Second
-- AUDIT
#print axioms Second.cert
#print axioms Second.spin_rule
#print axioms Second.mirror
#print axioms Second.invol
#print axioms Second.self
#print axioms Second.faithful
#print axioms Second.rigid_coloring
#print axioms Second.meet_coloring
#print axioms Second.chain
#print axioms Second.pull_val
#print axioms Second.spin_pull
#print axioms Second.value
#print axioms Second.own
#print axioms Second.acts_on
#print axioms Second.reflection
#print axioms Second.bounce
#print axioms Second.cancel
