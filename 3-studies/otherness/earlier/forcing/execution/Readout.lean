import Replacement

/-! Only one visible answer is required. The original input and all other
registers may end anywhere, including in input-dependent states. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine Function
open Obelisk.Composition Obelisk.Recursion

variable {P I : Type} [DecidableEq I] {H : Op P} {A : P → Prop} {i o e : P}

def Readout (H : Op P) (A : P → Prop) (i o e : P) (F : P → P) : Prop :=
  ∃ n, ∃ f : (Cell n → P) → (Cell n → P), Built H A f ∧
    ∃ out, ∀ x, f (init i o e x) out = F x

theorem from_clean {F : P → P} (c : Clean H A i o e (fun v : Unit → P => F (v ()))) :
    Readout H A i o e F := by
  obtain ⟨n,f,hf,run⟩ := c
  refine ⟨n,f,hf,.dst,fun x => ?_⟩
  unfold init
  rw [run,update_self]

theorem read_term {F : P → P} (ok : Readout H A i o e F) : Unary H F := by
  obtain ⟨n,f,hf,out,run⟩ := ok
  let args := Wire.start (n:=n) (.fixed i : Term P Unit) (.fixed o) (.fixed e) Term.var
  have same (x : P) : (fun k => eval H (args k) (fun _ => x)) = init i o e x := by
    funext k
    cases k <;> rfl
  obtain ⟨r,hr⟩ := reify hf args
  exact ⟨r out,fun x => by rw [hr,same,run]⟩

/-- This direction works on an arbitrary register layout and with
arbitrary fixed initial values away from the unique input register. -/
theorem fixed_path (h : Axiom H) (no : ¬∃ a, A a) {f : (I → P) → (I → P)}
    (hf : Built H A f) (source out : I) (load : P → I → P)
    (read : ∀ x, load x source = x) (rest : ∀ j, j ≠ source → ∀ x y, load x j = load y j) :
    Uniform (fun x => f (load x) out) := by
  obtain ⟨d,paths⟩ := Obelisk.Duplication.Machine.trace hf no
  obtain ⟨word,hw⟩ := paths out
  have perm (w : List (P × P)) : Injective (Linear.run (s H) w) := by
    induction w with
    | nil => exact injective_id
    | cons p w ih =>
      obtain ⟨a,b⟩ := p
      exact (show Involutive (s H a b) from ((axiom_iff H).mp h).twice a b).injective.comp ih
  by_cases same : d out = source
  · left
    simp only [hw,same,read]
    exact perm word
  · by_cases some : Nonempty P
    · obtain ⟨p⟩ := some
      exact .inr ⟨f (load p) out,fun x => by simp only [hw,rest _ same x p]⟩
    · exact .inl fun x => (some ⟨x⟩).elim

theorem no_partial (h : Axiom H) (no : ¬∃ a, A a) {F : P → P} (ok : Readout H A i o e F) :
    Uniform F := by
  obtain ⟨n,f,hf,out,run⟩ := ok
  rw [← show (fun x => f (init i o e x) out) = F from funext run]
  apply fixed_path h no hf (.arg ()) out _ (fun _ => rfl)
  intro j ne x y
  cases j with
  | arg a => cases a; contradiction
  | _ => rfl

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem readout_iff (yes : ∃ a, A a) (F : P → P) :
    Readout H A i o e F ↔ Unary H F := by
  refine ⟨read_term,?_⟩
  rintro ⟨t,run⟩
  apply from_clean
  apply (complete h io ie oe yes _).mpr
  refine ⟨t,?_⟩
  funext v
  have eq : (fun _ : Unit => v ()) = v := by funext x; cases x; rfl
  exact (congrArg (eval H t) eq.symm).trans (run _)

/-- A single specified one-output experiment detects full term capability.
No requirement to preserve the input appears in the hypothesis. -/
theorem partner_iff :
    Readout H A i o e (paired H i o e) ↔ ∃ a, A a := by
  constructor
  · intro ok
    by_contra no
    obtain ⟨_,_,fo,fi,fe,_⟩ := paired_split h io ie oe
    rcases no_partial h no ok with inj|⟨p,all⟩
    · exact io (inj (fi.trans fo.symm))
    · exact io (fe.symm.trans ((all e).trans ((all o).symm.trans fo)))
  · exact fun yes => from_clean (partner_boundary h io ie oe yes).1

theorem partial_iff :
    (∃ F, Readout H A i o e F ∧ ¬Uniform F) ↔
      ∀ t : Term P Unit, Clean H A i o e (eval H t) := by
  rw [universal_iff h io ie oe]
  constructor
  · rintro ⟨F,ok,mixed⟩
    exact by_contra fun no => mixed (no_partial h no ok)
  · intro yes
    refine ⟨_,(partner_iff h io ie oe).mpr yes,?_⟩
    obtain ⟨_,_,fo,fi,fe,_⟩ := paired_split h io ie oe
    rintro (inj|⟨p,all⟩)
    · exact io (inj (fi.trans fo.symm))
    · exact io (fe.symm.trans ((all e).trans ((all o).symm.trans fo)))

theorem reply_iff_copy :
    Readout H A i o e (paired H i o e) ↔ Copies H A i o e :=
  (partner_iff h io ie oe).trans (threshold h io ie oe).symm

end Obelisk.Execution
#print axioms Obelisk.Execution.fixed_path
#print axioms Obelisk.Execution.readout_iff
#print axioms Obelisk.Execution.partner_iff
#print axioms Obelisk.Execution.partial_iff
#print axioms Obelisk.Execution.reply_iff_copy
