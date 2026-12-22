import Obelisk.Recovery

namespace Renewal
variable {G : Type} (op : G → G → G) (neg : G → G)
variable (assoc : ∀ a b c, op (op a b) c = op a (op b c))
variable (central : ∀ a b, op (neg a) b = neg (op a b))
variable (twice : ∀ a, neg (neg a) = a)

include assoc in
theorem reliablePair (a b c d : G) (link : op a b = op c d)
    (silent : op c d = op d c) (square : op (op c c) d = neg d) : op (op a b) c = neg d := by
  rw [link, assoc, ← silent, ← assoc, square]

include assoc central twice in
theorem oppositePair (a b c d : G) (link : op a b = neg (op c d))
    (silent : op c d = op d c) (square : op (op c c) d = neg d) : op (op a b) c = d := by
  rw [link, central, assoc, ← silent, ← assoc, square, twice]

-- A product of signs is encoded by xor.
theorem odd (u v w c : Bool) :
    (((u ^^ c) ^^ (v ^^ c)) ^^ (w ^^ c)) = ((u ^^ v ^^ w) ^^ c) := by
  cases u <;> cases v <;> cases w <;> cases c <;> rfl

theorem even (u v c : Bool) : ((u ^^ c) ^^ (v ^^ c)) = (u ^^ v) := by
  cases u <;> cases v <;> cases c <;> rfl

theorem erased {R : Type} (seen : Bool → R) (h : seen false = seen true) :
    ¬ ∃ f : {r // ∃ c, seen c = r} → Bool, ∀ c, f ⟨seen c,c,rfl⟩ = c := by
  intro hex
  have bad := (Obelisk.recovery_iff_constant_on_fibres seen (fun c => c)).mp hex false true h
  contradiction

theorem rebuildRelation {I : Type} (old fresh : I → G)
    (step : ∀ x, fresh x = old x) (a b c : I) :
    op (fresh a) (fresh b) = fresh c ↔ op (old a) (old b) = old c := by
  rw [step, step, step]

-- All triangles can be absent as stored triples. Only rule incidences are given.
inductive Generated {I : Type} (seed : I → Prop) (rule : I → I → I → I → Prop) : I → Prop where
  | start {x} : seed x → Generated seed rule x
  | next {a b c x} : rule a b c x → Generated seed rule a → Generated seed rule b →
      Generated seed rule c → Generated seed rule x

theorem uniqueOnClosure {I : Type} (seed : I → Prop) (rule : I → I → I → I → Prop)
    (old fresh : I → G) (initial : ∀ x, seed x → fresh x = old x)
    (law : ∀ a b c x, rule a b c x → op (op (old a) (old b)) (old c) = old x)
    (run : ∀ a b c x, rule a b c x → op (op (fresh a) (fresh b)) (fresh c) = fresh x)
    (x : I) (hx : Generated seed rule x) : fresh x = old x := by
  induction hx with
  | start h => exact initial _ h
  | next h _ _ _ ha hb hc =>
    rw [← run _ _ _ _ h, ha, hb, hc, law _ _ _ _ h]
end Renewal
#print axioms Renewal.reliablePair
#print axioms Renewal.oppositePair
#print axioms Renewal.odd
#print axioms Renewal.even
#print axioms Renewal.erased
#print axioms Renewal.rebuildRelation
#print axioms Renewal.uniqueOnClosure
