import Span

/-! A single representative word per observable class suffices to
determine all persistent binary comparisons. The representatives
need not have minimal length. The supplied class assignment must
be exact on histories from the start. -/
namespace ChangeQuestion.Edges
open Return Triangle Record Cut
set_option autoImplicit false
variable {Q S T : Type} (M : Machine Q S) (s : S)

structure Chart (Q T : Type) where
  start : T
  advance : T → Q → T
  representative : T → List Q

variable (C : Chart Q T)
def reach (t : T) : List Q → T
  | [] => t
  | i :: u => reach (C.advance t i) u

structure Exact : Prop where
  fits : ∀ u v, reach C C.start u = reach C C.start v ↔ Same M (go M s u) (go M s v)
  hit : ∀ t, reach C C.start (C.representative t) = t

def check (f : Q → Bool) :=
  ∀ t i, xor (parity f (C.representative t)) (f i) =
    parity f (C.representative (C.advance t i))

theorem snoc (u : List Q) (i : Q) (t : T) :
    reach C t (u ++ [i]) = C.advance (reach C t u) i := by
  induction u generalizing t with
  | nil => rfl
  | cons j u ih => exact ih _

theorem transport {f : Q → Bool} (h : check C f) (t : T) (w : List Q) :
    parity f (C.representative (reach C t w)) =
      xor (parity f (C.representative t)) (parity f w) := by
  induction w generalizing t with
  | nil => simp [reach,parity]
  | cons i u ih => rw [reach,ih,← h,parity,Bool.xor_assoc]

variable {M s C}
theorem readable_iff (ok : Exact M s C) (f : Q → Bool) : readable M s f ↔ check C f := by
  constructor
  · intro read t i
    have ends : reach C C.start (C.representative t ++ [i]) =
        reach C C.start (C.representative (C.advance t i)) := by
      rw [snoc,ok.hit,ok.hit]
    simpa [parity_append,parity] using read _ _ ((ok.fits _ _).mp ends)
  · intro h w v e
    have endpoints := (ok.fits w v).mpr e
    have eq := congrArg (fun t => parity f (C.representative t)) endpoints
    change parity f (C.representative (reach C C.start w)) =
        parity f (C.representative (reach C C.start v)) at eq
    rw [transport C h,transport C h] at eq
    exact Bool.xor_right_inj.mp eq

theorem certificate (ok : Exact M s C) (u v : List Q) :
    Linked M s u v ↔ ∀ f, check C f → parity f u = parity f v := by
  simp only [linked_iff,readable_iff ok]

/-- Once the chart is exact, replay can be tested without quantifying
over words. Distinct vertices must have distinct readable codes. -/
theorem criterion (ok : Exact M s C) :
    Separation.Replay M s ↔
    ∀ a b, (∀ f, check C f →
      parity f (C.representative a) = parity f (C.representative b)) → a = b := by
  rw [← Unbounded.equivalence]
  constructor
  · intro sep a b h
    have eq := (ok.fits _ _).mpr (sep _ _ ((certificate ok _ _).mpr h))
    rwa [ok.hit,ok.hit] at eq
  · intro tell u v linked
    apply (ok.fits _ _).mp
    apply tell
    intro f h
    rw [transport C h,transport C h,(certificate ok _ _).mp linked f h]

end ChangeQuestion.Edges
#print axioms ChangeQuestion.Edges.snoc
#print axioms ChangeQuestion.Edges.transport
#print axioms ChangeQuestion.Edges.readable_iff
#print axioms ChangeQuestion.Edges.certificate
#print axioms ChangeQuestion.Edges.criterion
