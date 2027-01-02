/-
Enact.lean -- F22's open claim: does every query built by otherness enact itself as a trace?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
The bit used here is the Parity Theorem of `3-studies/otherness/parity-from-otherness 2/README.md`.
What is added is the step to F22: whatever the law of performing is.
-/
set_option maxRecDepth 100000
namespace Enact

/-! ## 1. The parity of an expression: how many marks, plus how many positive pairs among them (odd = true). Any table D. -/
section Any
variable {I : Type} (D : I → I → Bool)
/-- comparison of a mark with an expression, and of two expressions (F8) -/
def cmp1 (i : I) : List I → Bool | [] => false | j :: s => xor (D i j) (cmp1 i s)
def cmp : List I → List I → Bool | [], _ => false | i :: s, t => xor (cmp1 D i t) (cmp s t)
def Par : List I → Bool | [] => false | i :: s => xor (xor true (cmp1 D i s)) (Par s)
theorem cmp1_append (i : I) : ∀ s t, cmp1 D i (s ++ t) = xor (cmp1 D i s) (cmp1 D i t)
  | [], t => by simp [cmp1]
  | j :: s, t => by
      show xor (D i j) (cmp1 D i (s ++ t)) = xor (xor (D i j) (cmp1 D i s)) (cmp1 D i t)
      rw [cmp1_append i s t, Bool.xor_assoc]
theorem par_append : ∀ s t, Par D (s ++ t) = xor (xor (Par D s) (Par D t)) (cmp D s t)
  | [], t => by simp [Par, cmp]
  | i :: s, t => by
      show xor (xor true (cmp1 D i (s ++ t))) (Par D (s ++ t)) = xor (xor (xor (xor true (cmp1 D i s)) (Par D s)) (Par D t)) (xor (cmp1 D i t) (cmp D s t))
      rw [par_append s t, cmp1_append]
      cases cmp1 D i s <;> cases cmp1 D i t <;> cases Par D s <;> cases Par D t <;> cases cmp D s t <;> rfl
/-- a derivation: a start mark, or an act of one derivation on another -/
inductive T (I : Type) | mark (i : I) | act (a x : T I)
/-- its expression: the start marks it is made of (F13) -/
def expr : T I → List I | .mark i => [i] | .act a x => expr a ++ expr x
/-- every act in it was a positive comparison. A law may choose any of these acts, by any rule whatever. -/
def Performed : T I → Prop | .mark _ => True | .act a x => Performed a ∧ Performed x ∧ cmp D (expr a) (expr x) = true
/-- **Whatever the law, everything ever made is odd.** -/
theorem made_is_odd : ∀ t : T I, Performed D t → Par D (expr t) = true
  | .mark i, _ => by simp [expr, Par, cmp1]
  | .act a x, h => by show Par D (expr a ++ expr x) = true; rw [par_append, made_is_odd a h.1, made_is_odd x h.2.1, h.2.2]; rfl
/-- two silent marks together are even -/
theorem silent_two_even (a c : I) (h : D a c = false) : Par D [a, c] = false := by simp [Par, cmp1, h]
/-- **So [a, c], with a and c silent, never enacts itself**, whenever parity can be read off the meaning
(the Descent Theorem of the same study: true as soon as no start mark is a sum of others). -/
theorem silent_pair_never {V : Type} (mean : List I → V) (descends : ∀ s t, mean s = mean t → Par D s = Par D t)
    (a c : I) (h : D a c = false) (t : T I) (p : Performed D t) : mean (expr t) ≠ mean [a, c] := by
  intro e; have := descends _ _ e; rw [made_is_odd D t p, silent_two_even D a c h] at this; cases this
end Any

/-! ## 2. The smallest case: two silent pairs a, b and c, d. Meanings are 0..15 (bits a b c d), read off exactly. -/
def bit (w i : Nat) : Bool := (w / 2 ^ i) % 2 == 1
def B (u v : Fin 16) : Bool := xor (xor (bit u.val 0 && bit v.val 1) (bit u.val 1 && bit v.val 0)) (xor (bit u.val 2 && bit v.val 3) (bit u.val 3 && bit v.val 2))
def add (u v : Fin 16) : Fin 16 := ⟨(u.val ^^^ v.val) % 16, Nat.mod_lt _ (by decide)⟩
/-- marks plus positive pairs among them -/
def q (u : Fin 16) : Bool := xor (xor (xor (xor (bit u.val 0) (bit u.val 1)) (xor (bit u.val 2) (bit u.val 3))) (bit u.val 0 && bit u.val 1)) (bit u.val 2 && bit u.val 3)
theorem q_adds : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v) := by decide
/-- a history: any law, any order, any repeats, keeping or replacing the target. At each step one present thing turns another. -/
inductive Hist : List (Fin 16) → Prop
  | start : Hist [1, 2, 4, 8]
  | keep (X) (a x) : Hist X → a ∈ X → x ∈ X → B a x = true → Hist (add a x :: X)
  | replace (X) (a x) : Hist X → a ∈ X → x ∈ X → B a x = true → Hist (add a x :: X.erase x)
theorem always_odd (X : List (Fin 16)) (h : Hist X) : ∀ u ∈ X, q u = true := by
  induction h with
  | start => decide
  | keep X a x _ ha hx p ih =>
      intro u hu; rcases List.mem_cons.mp hu with rfl | hu
      · rw [q_adds, ih a ha, ih x hx, p]; rfl
      · exact ih u hu
  | replace X a x _ ha hx p ih =>
      intro u hu; rcases List.mem_cons.mp hu with rfl | hu
      · rw [q_adds, ih a ha, ih x hx, p]; rfl
      · exact ih u (List.mem_of_mem_erase hu)
/-- [a, c] is a query (F4) and is never the meaning of anything in any history -/
theorem a_c_never (X : List (Fin 16)) (h : Hist X) : add 1 4 ∉ X := fun m => absurd (always_odd X h _ m) (by decide)
/-- how many of the 15 real queries can ever be enacted from this start -/
theorem at_most_six : ((List.finRange 16).filter q).length = 6 := by decide

#print axioms par_append
#print axioms made_is_odd
#print axioms silent_pair_never
#print axioms always_odd
#print axioms a_c_never
end Enact
