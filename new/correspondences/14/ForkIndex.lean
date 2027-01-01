import Std
namespace ForkIndex
set_option maxHeartbeats 9000000

inductive Past where
 | source (literal : Bool)
 | join (left right : Past) (localPhase : Bool) (event : Nat)

def sign (f : Nat → Bool) : Past → Bool
 | .source b => b
 | .join l r c i => sign f l ^^ sign f r ^^ c ^^ f i

def residual (f : Nat → Bool) : Past → Bool
 | .source _ => false
 | .join l r _ i => residual f l ^^ residual f r ^^ f i

theorem addXor (a b c d e f : Bool) :
 ((a ^^ b) ^^ (c ^^ d) ^^ e ^^ f) = ((a ^^ c ^^ e) ^^ (b ^^ d ^^ f)) :=
 by decide +revert +kernel

theorem ancestry (f : Nat → Bool) (p : Past) :
    sign f p = (sign (fun _ => false) p ^^ residual f p) := by
  induction p with
  | source => simp [sign,residual]
  | join l r c i ih jh =>
    simp only [sign,residual,ih,jh,Bool.xor_false]
    exact addXor _ _ _ _ _ _

theorem preFork (s p u d w : Bool) :
 (((s ^^ u) ^^ p ^^ w) ^^ ((s ^^ u ^^ d) ^^ p)) = (d ^^ w) :=
 by decide +revert +kernel

theorem pullback (d fault odd : Bool) :
 ((d ^^ (fault && odd)) ^^ (fault && odd)) = d :=
 by decide +revert +kernel

-- A checked receiver must be constant on any permitted collision.
theorem receiver {X Y Z : Type} (see : X → Y) (want : X → Z) (z : Z) :
 (∃ g : Y → Z, ∀ x, g (see x) = want x) ↔
 (∀ u v, see u = see v → want u = want v) := by
  constructor
  · rintro ⟨g, h⟩ u v e
    rw [← h u, ← h v, e]
  · intro h
    classical
    refine ⟨fun y => if p : ∃ u, see u = y then want (Classical.choose p) else z, ?_⟩
    intro x
    have p : ∃ u, see u = see x := ⟨x,rfl⟩
    simp only [dif_pos p]
    exact h _ _ (Classical.choose_spec p)

-- Distinct names of one merged grade cannot reuse a rollback code.
theorem label (α β γ : Type) (decode : γ → α × β)
    (pack : α → β → γ) (ok : ∀ a b, decode (pack a b) = (a,b))
    {a c : α} {b d : β} (same : pack a b = pack c d) :
    a = c ∧ b = d := by
  have h := congrArg decode same
  simpa [ok] using h

theorem disjoint (o n i u j : Nat) (h : o+n ≤ u) (hi : i < n) :
    o+i ≠ u+j := by omega
theorem unpack (o i : Nat) : o+i-o=i := by omega

-- A terminal relation sees one bit from each fault in its support.
theorem split (a b c d : Bool) :
 (a ^^ b = c ^^ d) ↔ (a ^^ c = b ^^ d) := by decide +revert +kernel
theorem equal_signed (x y : Bool) :
 ((x ^^ y) ^^ (x ^^ y)) = false := by decide +revert +kernel

-- Quintuple: after translation to the empty set, two distinct weight-four
-- words on five places differ in exactly two places.
def weightFour (a i : Fin 5) := decide (i ≠ a)
def dist (a b : Fin 5) := ([0,1,2,3,4] : List (Fin 5)).countP (fun i => weightFour a i ^^ weightFour b i)
theorem short (a b : Fin 5) : dist a b < 4 := by decide +revert +kernel

-- Directed leg implications and a request charge do separate a split.
theorem together (r a x w : Prop) (ra : r → a) (ax : a → x)
    (xw : x → w) (wr : w → r) (any : r ∨ a ∨ x ∨ w) :
    r ∧ a ∧ x ∧ w := by
  have yes : r := by
    rcases any with h|h|h|h
    · exact h
    · exact wr (xw (ax h))
    · exact wr (xw h)
    · exact wr h
  exact ⟨yes,ra yes,ax (ra yes),xw (ax (ra yes))⟩
theorem insufficient (x : Bool) : ¬ (x = true ∧ x = false) := by simp
#print axioms ancestry
#print axioms preFork
#print axioms pullback
#print axioms receiver
#print axioms label
#print axioms disjoint
#print axioms unpack
#print axioms split
#print axioms equal_signed
#print axioms short
#print axioms together
#print axioms insufficient
end ForkIndex

-- Two independent relation columns give a combination with a=1 and X=0.
theorem linearPair {V : Type} (plus : V → V → V) (a x : V → Bool)
    (ha : ∀ u v, a (plus u v) = (a u ^^ a v))
    (hx : ∀ u v, x (plus u v) = (x u ^^ x v))
    (safe : ∀ u, a u = true → x u = true) :
    (∀ u, a u = false) ∨ a = x := by
  by_cases h : ∃ u, a u = true
  · right
    obtain ⟨u,hu⟩ := h
    have hv := safe u hu
    funext v
    have t := safe (plus u v)
    rw [ha,hx,hu,hv] at t
    have w := safe v
    cases e : a v <;> cases f : x v <;> simp_all
  · left
    intro u
    cases e : a u
    · rfl
    · exact False.elim (h ⟨u,e⟩)
#print axioms linearPair

-- Closed-loop client. No strategy can expose a component ignored by step.
def observe {S A Y : Type} (step : S → A → Y × S)
    (client : List Y → A) (s : S) (history : List Y) : Nat → List Y
  | 0 => history
  | n+1 =>
    let r := step s (client history)
    observe step client r.2 (r.1 :: history) n

theorem hidden {S A Y H : Type} (step : S → A → Y × S)
    (privateStep : H → S → A → H) (client : List Y → A)
    (n : Nat) (s : S) (h : H) (ys : List Y) :
    observe (fun z : S × H => fun a =>
      ((step z.1 a).1, ((step z.1 a).2, privateStep z.2 z.1 a)))
      client (s,h) ys n = observe step client s ys n := by
  induction n generalizing s h ys with
  | zero => rfl
  | succ n ih =>
    simp only [observe]
    exact ih _ _ _
#print axioms hidden
