import Retained

/-! The condition propagates along every legal positive history. -/
namespace Retained
open State Bit
set_option autoImplicit false
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
  {here : σ → Prop} {act : (V → σ) → V × V → V → σ}
  (R : Rules add B) (ad : Adds here add act)

include R in
theorem missing {P : V → Prop} {x y : V} (l : Local P add B)
    (hx : P x) (hy : P y) (p : B x y = true) (miss : ¬ P (add x y))
    (z : V) (hz : P z) (e : B x z = true) : z = y := by
  by_cases eq : z = y
  · exact eq
  · exact (miss (l z x y ⟨hz,hx,hy,(R.sym z x).trans e⟩ p eq)).elim

include R in
theorem stable {P : V → Prop} {x y : V} (l : Local P add B)
    (hx : P x) (hy : P y) (p : B x y = true) :
    Local (fun w => P w ∨ w = add x y) add B := by
  by_cases old : P (add x y)
  · have e : (fun w => P w ∨ w = add x y) = P := by
      funext w
      exact propext ⟨fun h => h.elim id (fun q => q.symm ▸ old),Or.inl⟩
    rw [e]
    exact l
  have q := (R.sym y x).trans p
  have rev : ¬ P (add y x) := by rwa [R.comm]
  have adj (z : V) (hz : P z) (e : B z (add x y) = true) : z = x ∨ z = y := by
    rw [R.addR] at e
    cases u : B z x with
    | true => exact .inr (missing R l hx hy p old z hz ((R.sym x z).trans u))
    | false =>
      rw [u,Bool.false_xor] at e
      exact .inl (missing R l hy hx q rev z hz ((R.sym y z).trans e))
  have fill (z : V) (hz : P z) (e : B z (add x y) = true) : P (add z (add x y)) := by
    rcases adj z hz e with rfl|rfl
    · rw [R.comm,R.comm z y,R.back]; exact hy
    · rw [R.comm,R.back]; exact hx
  intro u v w r vw ne
  obtain ⟨hu,hv,hw,uv⟩ := r
  rcases hv with hv|rfl
  · rcases hw with hw|rfl
    · rcases hu with hu|rfl
      · exact .inl (l u v w ⟨hu,hv,hw,uv⟩ vw ne)
      · rcases adj v hv ((R.sym _ _).trans uv) with rfl|rfl
        · have eq := missing R l hx hy p old w hw vw
          exact .inr (by rw [eq])
        · have eq := missing R l hy hx q rev w hw vw
          exact .inr (by rw [eq,R.comm])
    · exact .inl (fill _ hv vw)
  · rcases hw with hw|rfl
    · rw [R.comm (add x y) w]
      exact .inl (fill w hw ((R.sym _ _).trans vw))
    · rw [R.silent] at vw
      contradiction

include R ad in
theorem after (s : V → σ) (l : Local (Seen here s) add B) (t : List (V × V))
    (can : Can here B act s t) : Local (Seen here (go act s t)) add B := by
  induction t generalizing s with
  | nil => exact l
  | cons p t ih =>
    have eq : Seen here (act s p) = fun w => Seen here s w ∨ w = add p.1 p.2 := by
      funext w
      exact propext (ad s p w)
    have loc : Local (Seen here (act s p)) add B := by
      rw [eq]
      exact stable R l can.1.1 can.1.2.1 can.1.2.2
    exact ih _ loc can.2

include R ad in
theorem all_prefixes (s : V → σ) :
    (∀ t, Can here B act s t →
      Test here act add B (go act s t) (fun _ _ => True)) ↔ Local (Seen here s) add B := by
  constructor
  · exact fun h => (exact_test R ad s).1.mp (h [] trivial)
  · exact fun l t can => sufficient R ad (after R ad s l t can)

include R ad in
theorem three_seeds (s : V → σ) (x y a : V)
    (seed : ∀ z, here (s z) ↔ z = x ∨ z = y ∨ z = a)
    (p : B x y = true) (v : B y a = true) (u : B x a = false) (ne : x ≠ a) :
    ¬ SameState here B act (go act s (left add B x y a)) (go act s (right add B x y a)) := by
  have r : Ready (Seen here s) B x y a :=
    ⟨(seed x).mpr (.inl rfl),(seed y).mpr (.inr (.inl rfl)),(seed a).mpr (.inr (.inr rfl)),p⟩
  intro equal
  have got := (iff_sets R ad r).mp equal (add y a)
  have inL := got.mpr (.inl (.inr (turn_on ((R.sym _ _).trans v)).symm))
  have na : B a (add y a) = true := by rw [R.addR,R.sym a y,v,R.silent]; rfl
  have ny : B y (add y a) = true := by rw [R.addR,R.silent,v]; rfl
  rcases inL with (h|e)|e
  · rcases (seed _).mp h with g|g|g
    · rw [g,R.sym,u] at na; contradiction
    · rw [g,R.silent] at ny; contradiction
    · rw [g,R.silent] at na; contradiction
  · rw [turn_on ((R.sym _ _).trans p),R.comm y a] at e
    exact ne ((R.back x y).symm.trans (by rw [← e,R.back]))
  · rw [turn_on ((R.sym _ _).trans p),turn_on (by rw [R.addR,R.sym a x,R.sym a y,u,v]; rfl)] at e
    have g := ((R.back y a).symm.trans (congrArg (fun t => add t a) e)).trans (R.back (add x y) a)
    have t := congrArg (B y) g
    rw [R.silent,R.addR,R.sym y x,p,R.silent] at t
    contradiction

#print axioms missing
#print axioms stable
#print axioms after
#print axioms all_prefixes
#print axioms three_seeds
end Retained
