import BackAction

/-! Remove the single-bit budget. A separate reversible four-state
device can retain the missing information without any coupling to the
fields. Three states do not suffice for this independence. -/
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {x : X}

abbrev Pair := Bool × Bool
def total (D : Pair → Pair → Rat) :=
  D (false,false) (false,false) + D (false,true) (false,true) +
  D (true,false) (true,false) + D (true,true) (true,true)
def fourth (d : Rule Pair) (w : Path) (q : Pair) :=
  scan d w (scan d w (scan d w (scan d w q)))

theorem four_cycle (t : Bool) (s : Send) (w : Path) (q : Pair) :
    fourth (pairRule t s) w q = q := by
  have shape (u : Path) : ∃ a : Bool, ∃ f : Bool → Bool, ∀ x : Pair,
      scan (pairRule t s) u x = (x.1 ^^ a,x.2 ^^ f x.1) := by
    induction u with
    | nil => exact ⟨false,fun _ => false,fun x => by simp [scan]⟩
    | cons i u ih =>
      obtain ⟨a,f,h⟩ := ih
      exact ⟨a ^^ parity (code t s) (mark i),fun r => f r ^^ toggle t s i (r ^^ a),
        fun x => by simp only [scan,h,pairRule,Bool.xor_assoc]⟩
  obtain ⟨a,f,h⟩ := shape w
  simp only [fourth,h]
  rcases q with ⟨q,r⟩
  cases a <;> cases q <;> cases r <;> cases h₀ : f false <;> cases h₁ : f true <;>
    simp [h₀,h₁]

-- Trace out the auxiliary after a product input. Output coordinates
-- are pulled back along the field permutation.
def independentOutput (d : Rule Pair) (w : Path) (Y : Matrix X) (D : Matrix Pair) : Matrix X :=
  fun i j => total (fun q r => Y i j * D (scan d (w ++ w ++ w) q) (scan d (w ++ w ++ w) r))

theorem preserved (t : Bool) (s : Send) (w : Path) (Y : Matrix X) (D : Matrix Pair)
    (norm : total D = 1) : independentOutput (pairRule t s) w Y D = Y := by
  have step (i : Key) (K : Matrix Pair) :
      total (fun q r => K (pairRule t s i q) (pairRule t s i r)) = total K := by
    unfold total pairRule
    cases ha : parity (code t s) (mark i) <;> cases hb : toggle t s i false <;>
      cases hc : toggle t s i true <;> simp [hb,hc] <;> grind
  have anyWord (v : Path) (K : Matrix Pair) :
      total (fun q r => K (scan (pairRule t s) v q) (scan (pairRule t s) v r)) = total K := by
    induction v generalizing K with
    | nil => rfl
    | cons i v ih =>
      exact (ih (fun q r => K (pairRule t s i q) (pairRule t s i r))).trans (step i K)
  funext i j
  have h := anyWord (w ++ w ++ w) (fun q r => Y i j * D q r)
  refine h.trans ?_
  unfold total at norm ⊢
  rw [← Rat.mul_add,← Rat.mul_add,← Rat.mul_add,norm,Rat.mul_one]

theorem cost (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    (∀ (Y : Type) (enc : Y → R), (∀ i j, enc i = enc j → i = j) →
      ∀ (d : Rule Y) y, ¬ Resolved m x c (fun w => scan d w y)) ∧
    ∃ d : Rule Pair, Resolved m x c (fun w => scan d w (false,false)) ∧
      (∀ w q, fourth d w q = q) ∧
      ∀ w Y D, total D = 1 → independentOutput d w Y D = Y := by
  obtain ⟨u,v,e,n,h⟩ := collision p a bad ok x
  exact ⟨fun Y enc inj d y res => n (res u v e (h Y enc inj d y)),
    pairRule t s,four_states p ok x,four_cycle t s,preserved t s⟩
#print axioms four_cycle
#print axioms preserved
#print axioms cost
end TwistStudy.Memory.Auxiliary.Back
