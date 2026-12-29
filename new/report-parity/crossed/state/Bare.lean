import Silent

/-! At the bare start all retained crossings agree, even with a silent
first comparison. The positive step, if any, fills a closed triangle. -/
namespace Bare
open State Start Bit Silent
set_option autoImplicit false
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
  {here : σ → Prop} {act : (V → σ) → V × V → V → σ}
  (R : Rules add B) (ad : Adds here add act)

include R ad in
theorem fill (s : V → σ)
    (h : Closed add B (Seen here s) ∨ AtMostTwo (Seen here s)) (p : V × V)
    (can : here (s p.1) ∧ here (s p.2) ∧ B p.1 p.2 = true) :
    Closed add B (Seen here (act s p)) := by
  obtain ⟨x,y⟩ := p
  obtain ⟨hx,hy,pos⟩ := can
  change B x y = true at pos
  have after (z : V) : Seen here (act s (x,y)) z ↔ Seen here s z ∨ z = add x y :=
    ad s (x,y) z
  rcases h with closed | two
  · have eq : Seen here (act s (x,y)) = Seen here s := by
      funext z
      apply propext
      rw [after]
      exact ⟨fun k => k.elim id (fun e => e.symm ▸ closed x y hx hy pos),Or.inl⟩
    rw [eq]
    exact closed
  · have ne : x ≠ y := by
      rintro rfl
      rw [R.silent] at pos
      contradiction
    have eq : Seen here (act s (x,y)) = three add x y := by
      funext z
      apply propext
      rw [after]
      constructor
      · rintro (old|new)
        · exact (two z x y old hx hy ne).elim Or.inl (fun k => .inr (.inl k))
        · exact .inr (.inr new)
      · rintro (rfl|rfl|new)
        · exact .inl hx
        · exact .inl hy
        · exact .inr new
    rw [eq]
    exact three_closed R x y

include R ad in
theorem future (s : V → σ) :
    (∀ t, Can here B act s t → Triples here act add B (go act s t) (fun _ _ => True)) ↔
      Closed add B (Seen here s) ∨ AtMostTwo (Seen here s) := by
  constructor
  · intro ok
    exact (Silent.exact_test R ad s).1.mp (ok [] trivial)
  · intro ok t can
    induction t generalizing s with
    | nil => exact (Silent.exact_test R ad s).1.mpr ok
    | cons p t ih => exact ih _ (.inl (fill R ad s ok p can.1)) can.2

include R ad in
theorem least (s : V → σ) (u v : V) (start : ∀ w, here (s w) ↔ Start.two u v w)
    (t : List (V × V)) (can : Can here B act s t) :
    Triples here act add B (go act s t) (fun _ _ => True) := by
  apply (future R ad s).mpr _ t can
  right
  intro x y z hx hy hz ne
  rcases (start y).mp hy with rfl|rfl <;> rcases (start z).mp hz with rfl|rfl
  · exact (ne rfl).elim
  · exact (start x).mp hx
  · exact ((start x).mp hx).symm
  · exact (ne rfl).elim

#print axioms fill
#print axioms future
#print axioms least
end Bare
