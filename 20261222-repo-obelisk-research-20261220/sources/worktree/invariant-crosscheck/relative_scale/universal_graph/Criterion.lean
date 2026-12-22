import Stabilizer

namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {P V U : Type} {H : Op P} {G R T : Graph V} {J : Graph U}

def pinned (G : Graph V) (x : V) (u : V ≃ V) :=
  (∀ a b, G (u a) (u b) ↔ G a b) ∧ ∀ y, cell G x y → u y = y
def Thin (G : Graph V) :=
  ∀ x u v, pinned G x u → pinned G x v → u ≠ Equiv.refl V → v ≠ Equiv.refl V → u = v
def Exact (G : Graph V) :=
  ∀ R T, Represents G R → Represents G T → R = T

theorem back (e : V ≃ U) (g : ∀ x y, G x y ↔ J (e x) (e y)) (a b : U) :
    J a b ↔ G (e.symm a) (e.symm b) := by rw [g,e.apply_symm_apply,e.apply_symm_apply]

theorem pin_under (e : V ≃ U) (g : ∀ x y, G x y ↔ J (e x) (e y))
    {u : U ≃ U} {x : V} (p : pinned J (e x) u) :
    pinned G x ((e.trans u).trans e.symm) := by
  constructor
  · intro a b
    simp only [Equiv.trans_apply,g,Equiv.apply_symm_apply,p.1]
  · intro y hy
    have k := p.2 (e y) ((or_congr e.injective.eq_iff (g _ _).symm).mpr hy)
    simp only [Equiv.trans_apply,k,Equiv.symm_apply_apply]

theorem canonical_pin (h : Axiom H) (m : Room P) (e : V ≃ Act H)
    (g : ∀ x y, G x y ↔ OrderFree (e x) (e y)) (x : V) :
    pinned G x (conj e (turn h) x) ∧ conj e (turn h) x ≠ Equiv.refl _ := by
  refine ⟨pin_under e g ⟨permute_iso (acts h _),fun y => (turn_fixed h _ y).mpr⟩,?_⟩
  intro id
  obtain ⟨a,b,ab,t⟩ := (e x).property
  have eq : e x = pair H ab := Subtype.ext t
  obtain ⟨c,ac,bc⟩ := m a b ab
  obtain ⟨y,ey⟩ := e.surjective (pair H ac)
  have f := DFunLike.congr_fun id y
  change e.symm (turn h (e x) (e y)) = y at f
  rw [Equiv.symm_apply_eq,eq,ey,turn_fixed] at f
  rcases f with same|adj
  · exact ((shared h m _ _).mp (corner h m ab ac bc)).2 same
  · exact ac (((fixed h m ab a).mpr (.inl rfl)).symm.trans ((switch h m _ ac).mp adj))

theorem read_exact (h : Axiom H) (m : Room P) (e : V ≃ Act H)
    (g : ∀ x y, G x y ↔ OrderFree (e x) (e y)) (x y : V) :
    read G (conj e (turn h)) x y ↔ one (e x) (e y) := by
  rw [← turn_decoder h m]
  refine ⟨?_,read_under e g x y⟩
  intro hyp
  have t := read_under e.symm (back e g) (e x) (e y) (by simpa using hyp :
      read G (conj e (turn h)) (e.symm (e x)) (e.symm (e y)))
  have eq : conj e.symm (conj e (turn h)) = turn h := by
    funext a
    apply Equiv.ext
    intro b
    simp [conj]
  rwa [eq] at t

def select (G : Graph V) (x : V) : V ≃ V :=
  if h : ∃ u, pinned G x u ∧ u ≠ Equiv.refl V then choose h else Equiv.refl _
def decode (G : Graph V) := read G (select G)

theorem thin_decodes (q : Thin G) (r : Represents G R) : decode G = R := by
  obtain ⟨_,_,h,m,_,e,g,i⟩ := r
  have eq : select G = conj e (turn h) := by
    funext x
    have u := canonical_pin h m e g x
    have ex : ∃ t, pinned G x t ∧ t ≠ Equiv.refl V := ⟨_,u⟩
    rw [select,dite_eq_left ex]
    exact q x _ _ (choose_spec ex).1 u.1 (choose_spec ex).2 u.2
  funext x y
  apply propext
  rw [decode,eq,read_exact h m e g,i]

def rename (R : Graph V) (u : V ≃ V) : Graph V := fun x y => R (u x) (u y)
theorem renamed (r : Represents G R) {x : V} {u : V ≃ V} (p : pinned G x u) :
    Represents G (rename R u) := by
  obtain ⟨P,H,h,m,n,e,g,i⟩ := r
  exact ⟨P,H,h,m,n,u.trans e,fun a b => (p.1 a b).symm.trans (g _ _),fun _ _ => i _ _⟩

theorem only_turn [Nontrivial P] (h : Axiom H) (m : Room P) (e : V ≃ Act H)
    (g : ∀ x y, G x y ↔ OrderFree (e x) (e y)) (i : ∀ x y, R x y ↔ one (e x) (e y))
    {x : V} {u : V ≃ V} (p : pinned G x u) (ne : u ≠ Equiv.refl V) (a : rename R u = R) :
    u = conj e (turn h) x := by
  let v := (e.symm.trans u).trans e
  have f : pinned OrderFree (e x) v := pin_under e.symm (back e g) (by simpa using p)
  have pres : Preserves v := by
    intro s t
    obtain ⟨y,rfl⟩ := e.surjective s
    obtain ⟨z,rfl⟩ := e.surjective t
    change one (v (e y)) (v (e z)) ↔ one (e y) (e z)
    simp only [v,Equiv.trans_apply,Equiv.symm_apply_apply,← i]
    exact iff_of_eq (congrFun (congrFun a y) z)
  have eq : (e.trans v).trans e.symm = u := by ext y; simp [v]
  rcases pointwise h m _ v f.1 pres f.2 with d|d
  · apply (ne _).elim
    rw [← eq,d]
    ext y
    simp
  rw [← eq,d]
  rfl

theorem pinned_test (r : Represents G R) :
    Thin G ↔ ∀ x u, pinned G x u → rename R u = R := by
  constructor
  · intro thin x u p
    exact (thin_decodes thin (renamed r p)).symm.trans (thin_decodes thin r)
  intro k
  obtain ⟨_,_,h,m,n,e,g,i⟩ := r
  let _ := n
  intro x u v pu pv nu nv
  exact (only_turn h m e g i pu nu (k _ _ pu)).trans (only_turn h m e g i pv nv (k _ _ pv)).symm

theorem criterion (r : Represents G R) : Exact G ↔ Thin G := by
  rw [pinned_test r]
  constructor
  · exact fun a _ _ p => a _ _ (renamed r p) r
  intro f _ _ a b
  have t := (pinned_test r).mpr f
  exact (thin_decodes t a).symm.trans (thin_decodes t b)

theorem single_obstruction (r : Represents G R) (t : Represents G T) (ne : R ≠ T) :
    ∃ x u, pinned G x u ∧ Represents G (rename R u) ∧ rename R u ≠ R := by
  by_contra no
  exact ne ((criterion r).mpr ((pinned_test r).mpr
    (fun x u p => not_not.mp (fun d => no ⟨x,u,p,renamed r p,d⟩))) _ _ r t)
end
end Blind
-- AUDIT
#print axioms Blind.back
#print axioms Blind.pin_under
#print axioms Blind.canonical_pin
#print axioms Blind.read_exact
#print axioms Blind.thin_decodes
#print axioms Blind.renamed
#print axioms Blind.only_turn
#print axioms Blind.pinned_test
#print axioms Blind.criterion
#print axioms Blind.single_obstruction
