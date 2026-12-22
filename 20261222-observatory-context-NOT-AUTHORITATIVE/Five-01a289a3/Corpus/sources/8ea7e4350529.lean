import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
namespace Five
abbrev V := Fin 5
def edge (i : V) (a b : V) : Prop := a ≠ b ∧ (a.val + b.val) % 5 = (2*i.val)%5
instance (i a b : V) : Decidable (edge i a b) := by unfold edge; infer_instance
def sees (i : V) (s : BitVec 5) : Bool :=
  ((List.finRange 5).all fun a => (List.finRange 5).all fun b =>
    !(decide (edge i a b)) || (s.getLsbD a.val == s.getLsbD b.val))
theorem spread : ∀ s : BitVec 5, ((List.finRange 5).filter fun i => sees i s).length =
    if s = 0 ∨ s = 31 then 5 else 1 := by decide +kernel
theorem ownership : ∀ a b : V, a ≠ b →
    ((List.finRange 5).filter fun i => decide (edge i a b)).length = 1 := by decide +kernel
theorem lower : ∀ k : Fin 5, k.val * 255 < 1023 := by decide +kernel
variable {E R C : Type}
def Test (cut : C → E → Prop) (f : R → E → Bool) :=
  ∀ c (p : E → Bool), ∃ r, ∀ e, cut c e → f r e = p e

def Agree (showing : V → E → Prop) (f : V → R → E → Bool) :=
  ∀ i j e, showing i e → showing j e → ∀ r, f i r e = f j r e

theorem glue (cut : C → E → Prop) (showing : V → E → Prop)
    (owner : E → V) (known : ∀ e, showing (owner e) e)
    (cover : ∀ c, ∃ i, ∀ e, cut c e → showing i e) :
    (∃ f : R → E → Bool, Test cut f) ↔
    ∃ L : V → R → E → Bool, Agree showing L ∧
      ∀ i c, (∀ e, cut c e → showing i e) →
      ∀ p : E → Bool, ∃ r, ∀ e, cut c e → L i r e = p e := by
  constructor
  · rintro ⟨f,h⟩
    exact ⟨fun _ => f, fun _ _ _ _ _ _ => rfl, fun _ c _ => h c⟩
  · rintro ⟨L,a,h⟩
    refine ⟨fun r e => L (owner e) r e,?_⟩
    intro c p
    obtain ⟨i,hi⟩ := cover c
    obtain ⟨r,hr⟩ := h i c hi p
    exact ⟨r,fun e he => (a _ i e (known e) (hi e he) r).trans (hr e he)⟩

-- Opposite parities at one specified pattern.
def read (hit : R → Bool) (b : Bool) (r : R) := if hit r then some b else none
def Recovery (hit : R → Bool) :=
  ∃ d : {y // ∃ b, read hit b = y} → Bool, ∀ b, d ⟨read hit b,b,rfl⟩ = b

theorem pair (hit : R → Bool) : Recovery hit ↔ ∃ r, hit r = true := by
  unfold Recovery
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro miss
    have same : read hit false = read hit true := by
      funext r
      have e : hit r ≠ true := fun t => miss ⟨r,t⟩
      simp [read,e]
    exact Bool.false_ne_true (h _ _ same)
  · rintro ⟨r,e⟩ x y eq
    have z := congrFun eq r
    simpa [read,e] using z

theorem minimum (hit : R → Bool) (miss : ∀ r, hit r = false) :
    ¬Recovery hit ∧ Recovery (Option.elim · true hit) := by
  constructor
  · intro h
    obtain ⟨r,e⟩ := (pair hit).mp h
    rw [miss] at e
    contradiction
  · exact (pair _).mpr ⟨none,rfl⟩
end Five
#print axioms Five.spread
#print axioms Five.ownership
#print axioms Five.lower
#print axioms Five.glue
#print axioms Five.pair
#print axioms Five.minimum

namespace Five
abbrev N := BitVec 4
def par (a : N) : Bool :=
  (a.getLsbD 0 ^^ a.getLsbD 1) ^^ (a.getLsbD 2 ^^ a.getLsbD 3)
def kills (a b c y : N) : Bool :=
  (par (a &&& y)).toNat + (par (b &&& y)).toNat + (par (c &&& y)).toNat == 2
def p : List N := [2,3,5,7,8,10,11,13]
def q : List N := [2,4,6,8,9,10,11,12,13]
set_option maxHeartbeats 12000000 in
theorem stuck : ∀ a b c : N,
    ((p.all (kills a b c)) || (q.all (kills a b c))) = true →
    par a = false ∧ par b = false ∧ par c = false := by
  decide +kernel

theorem both_halves {X A B : Type} (f : X → A) (g : X → B) (h : X → Bool)
    (left : ∀ x y, f x = f y → h x = h y)
    (right : ∀ x y, g x = g y → h x = h y)
    (mix : ∀ a b, ∃ x, f x = a ∧ g x = b) :
    ∀ x y, h x = h y := by
  intro x y
  obtain ⟨z,e,d⟩ := mix (f x) (g y)
  exact (left x z e.symm).trans (right z y d)
end Five
#print axioms Five.stuck
#print axioms Five.both_halves

namespace Five
-- Values of one column at one anchor row, compared along a cycle.
def link (a b : V) := (a.val+1)%5 = b.val ∨ (b.val+1)%5 = a.val
instance (a b : V) : Decidable (link a b) := by unfold link; infer_instance
def vis (i : V) (x : Fin 6) := i.val ≠ x.val
instance (i : V) (x : Fin 6) : Decidable (vis i x) := by unfold vis; infer_instance
set_option maxHeartbeats 5000000 in
theorem cycle : ∀ (x : Fin 6) (w : BitVec 5),
    (∀ i j : V, vis i x → vis j x → link i j →
      w.getLsbD i.val = w.getLsbD j.val) →
    ∀ i j : V, vis i x → vis j x →
      w.getLsbD i.val = w.getLsbD j.val := by
  decide +kernel
end Five
#print axioms Five.cycle
