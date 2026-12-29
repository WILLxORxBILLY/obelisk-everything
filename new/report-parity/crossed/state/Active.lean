import Persistence

/-! One legal firing, then only commuting squares with four positive steps,
already decides the complete criterion. A firing can repeat a meaning. -/
namespace Retained
open State Bit
set_option autoImplicit false
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
  {here : σ → Prop} {act : (V → σ) → V × V → V → σ}
  (R : Rules add B) (ad : Adds here add act)

def Squares (here : σ → Prop) (act : (V → σ) → V × V → V → σ)
    (add : V → V → V) (B : V → V → Bool) (s : V → σ) :=
  ∀ y a c, Ready (Seen here s) B y a c → B y c = true → B a c = false →
    SameState here B act (go act s (left add B y a c)) (go act s (right add B y a c))

include R ad in
theorem need_mid {s : V → σ} (ok : Squares here act add B s) {y a c : V}
    (r : Ready (Seen here s) B y a c) (yc : B y c = true)
    (ac : B a c = false) (ne : a ≠ c) : here (s (add y a)) := by
  have p := (R.sym a y).trans r.2.2.2
  have q := (R.sym c y).trans yc
  have v := (R.sym c a).trans ac
  have u : B c (add y a) = true := by rw [R.addR,q,v]; rfl
  have eq := (iff_sets R ad r).mp (ok y a c r yc ac) (add y a)
  rw [turn_on p,turn_on q,turn_off v,turn_on u] at eq
  rcases eq.mp (.inl (.inr rfl)) with ((old|same)|same)|same
  · exact old
  · apply False.elim
    apply ne
    rw [R.comm y a,R.comm y c] at same
    exact ((R.back a y).symm.trans (congrArg (fun t => add t y) same)).trans (R.back c y)
  · have f := congrArg (B a) same
    rw [R.addR,p,R.silent] at f
    contradiction
  · have e := congrArg (B (add y a)) same
    rw [R.silent,R.addR,R.silent,R.sym _ c,u] at e
    contradiction

include R ad in
theorem one_step (s : V → σ) :
    (∀ p : V × V, Can here B act s [p] → Squares here act add B (act s p)) ↔
      Local (Seen here s) add B := by
  constructor
  · intro all x y a r v ne
    obtain ⟨hx,hy,ha,p⟩ := r
    have q := (R.sym y x).trans p
    have ok := all (x,y) ⟨⟨hx,hy,p⟩,trivial⟩
    let t := act s (x,y)
    have holds (w : V) : here (t w) ↔ here (s w) ∨ w = add x y := ad s (x,y) w
    have y' := (holds y).mpr (.inl hy)
    have a' := (holds a).mpr (.inl ha)
    have keep : here (s (add y a)) ∨ add y a = add x y := by
      apply (holds _).mp
      cases u : B a x with
      | false =>
        exact need_mid R ad ok (y := y) (a := a) (c := x)
          ⟨y',a',(holds x).mpr (.inl hx),v⟩ q u (Ne.symm ne)
      | true =>
        by_cases e : a = add x y
        · have g : add y a = x := by rw [R.comm,e,R.back]
          exact (holds _).mpr (.inl (g.symm ▸ hx))
        have f : B y (add x y) = true := by rw [R.addR,q,R.silent]; rfl
        have g : B a (add x y) = false := by rw [R.addR,u,R.sym a y,v]; rfl
        exact need_mid R ad ok (y := y) (a := a) (c := add x y)
          ⟨y',a',(holds _).mpr (.inr rfl),v⟩ f g e
    apply keep.resolve_right
    intro same
    rw [R.comm y a] at same
    exact ne (((R.back a y).symm.trans (congrArg (fun t => add t y) same)).trans
      (R.back x y)).symm
  · intro h p hp x y a r _ _
    exact (all_prefixes R ad s).mpr h [p] hp x y a r trivial

#print axioms need_mid
#print axioms one_step
end Retained
