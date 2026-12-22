import Copy
import Linear
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
Registers are an interpretation of the port language. Every fixed-anchor
exchange can act on any wire. A set A specifies which fixed references
may be paired with a second live register to update a target in place.
-/
namespace Obelisk.Duplication.Machine
open Obelisk.One Function Obelisk.Recursion
noncomputable section
variable {P I : Type} [DecidableEq I]

def gate (H : Op P) (a : P) (r t : I) (v : I → P) (j : I) : P :=
  if j = t then s H a (v r) (v t) else v j

inductive Built (H : Op P) (A : P → Prop) : ((I → P) → (I → P)) → Prop
  | route (d : Equiv.Perm I) : Built H A (fun v j => v (d j))
  | fixed (a b : I → P) : Built H A (fun v j => s H (a j) (b j) (v j))
  | live (a : P) (ha : A a) (r t : I) (ne : r ≠ t) : Built H A (gate H a r t)
  | seq {f g} : Built H A f → Built H A g → Built H A (g ∘ f)

variable {H : Op P} {A : P → Prop} {i o e : P}

theorem gate_twice (h : Axiom H) (a : P) {r t : I} (ne : r ≠ t) :
    Involutive (gate H a r t) := by
  intro v
  funext j
  by_cases eq : j = t
  · simp [gate,eq,ne,((axiom_iff H).mp h).twice]
  · simp [gate,eq]

theorem invertible (h : Axiom H) {f : (I → P) → (I → P)} (hf : Built H A f) :
    Bijective f := by
  induction hf with
  | route d =>
    refine bijective_iff_has_inverse.mpr ⟨fun v j => v (d.symm j),?_,?_⟩ <;>
      intro v <;> funext j <;> simp
  | fixed a b =>
    apply Involutive.bijective
    intro v
    funext j
    exact ((axiom_iff H).mp h).twice _ _ _
  | live a _ _ _ ne => exact (gate_twice h a ne).bijective
  | seq _ _ m n => exact n.comp m

/-- Without a live control, tracing a wire backwards gives a probe word. -/
theorem trace {f : (I → P) → (I → P)} (hf : Built H A f) (no : ¬ ∃ a, A a) :
    ∃ d : Equiv.Perm I, ∀ j, ∃ l, ∀ v, f v j = Linear.run (s H) l (v (d j)) := by
  have append (p q : List (P × P)) (x : P) :
      Linear.run (s H) (p ++ q) x = Linear.run (s H) p (Linear.run (s H) q x) := by
    induction p with
    | nil => rfl
    | cons a p ih => cases a; simp only [List.cons_append,Linear.run,ih]
  induction hf with
  | route d => exact ⟨d, fun _ => ⟨[],fun _ => rfl⟩⟩
  | fixed a b => exact ⟨Equiv.refl _,fun j => ⟨[(a j,b j)],fun _ => rfl⟩⟩
  | live a ha _ _ _ => exact (no ⟨a,ha⟩).elim
  | seq _ _ m n =>
    obtain ⟨d,hd⟩ := m
    obtain ⟨c,hc⟩ := n
    refine ⟨c.trans d,fun j => ?_⟩
    obtain ⟨p,hp⟩ := hc j
    obtain ⟨q,hq⟩ := hd (c j)
    exact ⟨p ++ q,fun v => by rw [comp_apply,hp,hq,append];rfl⟩

/-- One controlled reference suffices for every controlled reference. -/
theorem all_controls (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (yes : ∃ a, A a) (b : P) (r t : I) (ne : r ≠ t) : Built H A (gate H b r t) := by
  obtain ⟨a,ha⟩ := yes
  by_cases ab : a = b
  · exact .live b (ab ▸ ha) r t ne
  let k := (axiom_iff H).mp h
  obtain ⟨u,au,bu⟩ := of_triple io ie oe a b ab
  let L := k.exchange (of_triple io ie oe)
  obtain ⟨v,⟨_,hit⟩,_⟩ := L.center au bu
  let g := fun (w : I → P) j => s H u v (w j)
  have build : Built H A g := .fixed (fun _ => u) (fun _ => v)
  have ok : Built H A (g ∘ gate H a r t ∘ g) := .seq (.seq build (.live a ha r t ne)) build
  have eq : g ∘ gate H a r t ∘ g = gate H b r t := by
    funext w j
    change s H u v (if j = t then s H a (s H u v (w r)) (s H u v (w t)) else s H u v (w j)) = _
    have hv : s H u v a = b := hit
    by_cases jt : j = t
    · simp only [gate,jt,ite_true]
      rw [k.carry,hv,k.twice,k.twice]
    · simp [gate,jt,k.twice]
  exact eq ▸ ok

abbrev Bus (P : Type) := Fin 5 → P

def program (H : Op P) (i o e : P) : Bus P → Bus P :=
  gate H o 0 2 ∘ gate H i 2 1 ∘ gate H i 2 3 ∘ gate H o 3 4 ∘ gate H o 0 4 ∘
  gate H e 4 1 ∘ gate H o 0 4 ∘ gate H o 3 4 ∘ gate H i 2 3 ∘ gate H o 0 2

def pack (v : Registers P) : Bus P := ![v.1,v.2.1,v.2.2.1,v.2.2.2.1,v.2.2.2.2]

theorem pack_eq (i o e : P) (v : Registers P) :
    program H i o e (pack v) = pack (circuit H i o e v) := by
  obtain ⟨x,z,c,y,d⟩ := v
  funext j
  fin_cases j <;> rfl

def Copies (H : Op P) (A : P → Prop) (i o e : P) : Prop :=
  ∃ f : Bus P → Bus P, Built H A f ∧ ∀ x, f ![x,o,i,o,e] = ![x,x,i,o,e]

theorem threshold (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Copies H A i o e ↔ ∃ a, A a := by
  constructor
  · rintro ⟨f,hf,hout⟩
    by_contra no
    obtain ⟨d,hd⟩ := trace hf no
    have must (j : Fin 5) (hj : j = 0 ∨ j = 1) : d j = 0 := by
      obtain ⟨p,hp⟩ := hd j
      by_contra ne
      have agree : ![i,o,i,o,e] (d j) = ![o,o,i,o,e] (d j) := by
        generalize d j = k at ne ⊢
        fin_cases k <;> first | rfl | contradiction
      have eq : f ![i,o,i,o,e] j = f ![o,o,i,o,e] j := by rw [hp,hp,agree]
      rw [hout,hout] at eq
      rcases hj with rfl|rfl <;> exact io eq
    exact (by decide : (0 : Fin 5) ≠ 1) (d.injective ((must 0 (.inl rfl)).trans
      (must 1 (.inr rfl)).symm))
  · intro yes
    refine ⟨program H i o e,?_,fun x => ?_⟩
    · have use := all_controls (I:=Fin 5) h io ie oe yes
      unfold program
      repeat' first | apply Built.seq | apply use; decide
    · change program H i o e (pack (x,o,i,o,e)) = pack (x,x,i,o,e)
      rw [pack_eq,copy h io ie oe]

end
end Obelisk.Duplication.Machine
#print axioms Obelisk.Duplication.Machine.invertible
#print axioms Obelisk.Duplication.Machine.trace
#print axioms Obelisk.Duplication.Machine.all_controls
#print axioms Obelisk.Duplication.Machine.pack_eq
#print axioms Obelisk.Duplication.Machine.threshold
