import Partner

/- Global missing-name rule and a single preimage of the marked reply are incompatible. -/
namespace ExchangeAudit
open Obelisk.One

/-- The four names are numbered o=0, i=1, e=2, d=3.
An output of three distinct names is different from all three. -/
def ok (a b x y : Fin 4) : Bool :=
  (a == b || a == x || b == x) || (y != a && y != b && y != x)

theorem impossible : ∀ a b c : Fin 4,
    ok 2 3 a b → ok 2 3 b a → ok 1 0 b c → ok 1 0 c b →
    ok 0 2 a c → ok 1 3 a c → False := by decide

variable {P : Type} {H : Op P} {i o e : P}

theorem no_marked_reply (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (w : P → Fin 4) (wo : w o = 0) (wi : w i = 1) (we : w e = 2)
    (rule : ∀ a b t : P, ok (w a) (w b) (w t) (w (s H a b t)))
    (x : P) : s H x (J H i o e x) o ≠ e := by
  intro hit
  let j := J H i o e
  let d := s H i o e
  let y := s H e d x
  have wd : w d = 3 := by
    have r : ok (w i) (w o) (w e) (w d) := rule i o e
    rw [wi,wo,we] at r
    exact (show ∀ u : Fin 4, ok 1 0 2 u → u = 3 from by decide) _ r
  have k := (axiom_iff H).mp h
  let L := k.exchange (of_triple io ie oe)
  have distinct : x ≠ j x := (h.no_fixed io ie oe x).symm
  have id' : i ≠ d := (h.fourth i o e io ie oe).1.symm
  have xe : s H o e x = j x := L.reciprocal distinct oe hit
  have paired : s H x (j x) i = d := by
    have commute : j (s H x (j x) o) = s H x (j x) (j o) :=
      (h.incident io ie oe distinct).mpr rfl o
    obtain ⟨_,jo,je,_⟩ := h.original io ie oe
    change j o = i at jo
    change j e = d at je
    change s H x (j x) o = e at hit
    rwa [hit,jo,je,eq_comm] at commute
  have xd : s H i d x = j x := L.reciprocal distinct id' paired
  apply impossible (w x) (w y) (w (j x))
  · simpa only [we,wd] using rule e d x
  · have hy : s H e d y = x := k.twice e d x
    simpa only [we,wd,hy] using rule e d y
  · have hx : s H i o y = j x := rfl
    simpa only [wi,wo,hx] using rule i o y
  · have hz : s H i o (j x) = y := k.twice i o y
    simpa only [wi,wo,hz] using rule i o (j x)
  · simpa only [wo,we,xe] using rule o e x
  · simpa only [wi,wd,xd] using rule i d x

#print axioms ExchangeAudit.no_marked_reply
end ExchangeAudit
