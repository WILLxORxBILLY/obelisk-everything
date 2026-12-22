import Capacity
import Preserve
import Mathlib.Logic.Equiv.Fin.Basic

/-! Writing an answer while keeping the input differs from replacing
the input while leaving no other trace. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine Function
variable {P : Type} {H : Op P} {A : P → Prop} {i o e : P} {n : ℕ}

abbrev Cell (n : ℕ) := Wire Unit n
def init (i o e x : P) : Cell n → P := Wire.start i o e (fun _ => x)

def Unary (H : Op P) (F : P → P) :=
  ∃ t : Term P Unit, ∀ x, eval H t (fun _ => x) = F x

def Replace (H : Op P) (A : P → Prop) (i o e : P) (F : P → P) : Prop :=
  ∃ n, ∃ f : (Cell n → P) → (Cell n → P), Built H A f ∧
    ∀ x, f (init i o e x) = init i o e (F x)

theorem read_arg {f : (Cell n → P) → (Cell n → P)} (hf : Built H A f) (i o e : P) :
    Unary H (fun x => f (init i o e x) (.arg ())) := by
  let args := Wire.start (n:=n) (.fixed i : Term P Unit) (.fixed o) (.fixed e) Term.var
  have same (x : P) : (fun k => eval H (args k) (fun _ => x)) = init i o e x := by
    funext k
    cases k <;> rfl
  obtain ⟨out,hit⟩ := reify hf args
  exact ⟨out (.arg ()),fun x => by rw [hit,same]⟩

theorem necessary (h : Axiom H) {F : P → P} (ok : Replace H A i o e F) :
    Unary H F ∧ ∃ G, Unary H G ∧ LeftInverse G F := by
  obtain ⟨n,f,hf,run⟩ := ok
  obtain ⟨g,hg,l,_⟩ := reverse_built h hf
  obtain ⟨t,ht⟩ := read_arg hf i o e
  refine ⟨⟨t,fun x => ?_⟩,_,read_arg hg i o e,fun x => ?_⟩
  · simp only [ht,run]
    rfl
  · rw [← run,l]
    rfl

theorem swapped (i o e x y : P) :
    (fun j : Cell n => update (init i o e x) Wire.dst y
        (Equiv.swap (Wire.arg ()) Wire.dst j)) =
    update (init i o e y) (Wire.dst : Cell n) x := by
  funext j
  cases j with
  | arg a => cases a; simp [init,Wire.start]
  | dst => simp [init,Wire.start]
  | _ => simp [Equiv.swap_apply_def,init,Wire.start]

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

/-- The inverse expression is required only on the image of F. -/
theorem replace_iff (yes : ∃ a, A a) (F : P → P) :
    Replace H A i o e F ↔ Unary H F ∧ ∃ G, Unary H G ∧ LeftInverse G F := by
  refine ⟨necessary h,?_⟩
  rintro ⟨⟨t,ht⟩,G,⟨w,hw⟩,left⟩
  let n := max (slots t) (slots w)
  obtain ⟨f,hf,runf⟩ := with_space h io ie oe yes t (n:=n) (le_max_left _ _)
  obtain ⟨g,hg,rung⟩ := with_space h io ie oe yes w (n:=n) (le_max_right _ _)
  obtain ⟨undo,hu,l,_⟩ := reverse_built h hg
  let swap := Equiv.swap (Wire.arg ()) (Wire.dst : Cell n)
  refine ⟨n,_,.seq (.seq hf (.route swap)) hu,fun x => ?_⟩
  have first : f (init i o e x) = update (init i o e x) .dst (F x) := by
    unfold init
    rw [runf,ht]
  have second : g (init i o e (F x)) = update (init i o e (F x)) .dst x := by
    unfold init
    rw [rung,hw,left]
  simp only [comp_apply,first]
  have step := swapped (n:=n) i o e x (F x)
  exact (congrArg undo (step.trans second.symm)).trans (l _)

theorem partner_boundary (yes : ∃ a, A a) :
    Clean H A i o e (fun v : Unit → P => Obelisk.Composition.paired H i o e (v ())) ∧
    ¬Replace H A i o e (Obelisk.Composition.paired H i o e) := by
  constructor
  · apply (complete h io ie oe yes _).mpr
    exact ⟨.op (.var ()) (.op (.fixed i) (.fixed o)
      (.op (.fixed e) (.op (.fixed i) (.fixed o) (.fixed e)) (.var ()))) (.fixed o),rfl⟩
  · intro ok
    obtain ⟨_,_,inv⟩ := (necessary h ok).2
    obtain ⟨_,_,fo,fi,_⟩ := Obelisk.Composition.paired_split h io ie oe
    exact io (inv.injective (fi.trans fo.symm))

end Obelisk.Execution
#print axioms Obelisk.Execution.necessary
#print axioms Obelisk.Execution.replace_iff
#print axioms Obelisk.Execution.partner_boundary
