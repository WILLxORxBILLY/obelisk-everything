import Std

namespace Transfer

-- For one returned class, the public dictionary orders its occupied
-- incoming edges. Each edge fixes a predecessor and its actual symbol.
-- Its width is the number of decorated copies at that predecessor.
def off : List Nat → Nat → Nat
  | [], _ => 0
  | _::_, 0 => 0
  | n::xs, e+1 => n + off xs e

-- Arguments are the installed widths and the one returned integer.
-- Neither previous state nor symbol is passed to this function.
def decode : List Nat → Nat → Option (Nat × Nat)
  | [], _ => none
  | n::xs, j =>
    if j < n then some (0,j) else
      (decode xs (j-n)).map fun v => (v.1+1,v.2)

def valid (xs : List Nat) (e i : Nat) := ∃ n, xs[e]? = some n ∧ i < n

theorem encodeDecode {xs : List Nat} {e i : Nat} (ok : valid xs e i) :
    off xs e + i < xs.sum ∧ decode xs (off xs e + i) = some (e,i) := by
  induction xs generalizing e with
  | nil => simp [valid] at ok
  | cons n xs ih =>
    cases e with
    | zero =>
      have h : i < n := by simpa [valid] using ok
      constructor
      · simp [off]; omega
      · simp [decode, off, h]
    | succ e =>
      have t : valid xs e i := by simpa [valid] using ok
      obtain ⟨bound,h⟩ := ih t
      have a : ¬ n + off xs e + i < n := by omega
      have b : n + off xs e + i - n = off xs e + i := by omega
      constructor
      · simp [off]; omega
      · simp [decode,off,a,b,h]

theorem decodeEncode {xs : List Nat} {j : Nat} (h : j < xs.sum) :
    ∃ e i, valid xs e i ∧ decode xs j = some (e,i) ∧ off xs e + i = j := by
  induction xs generalizing j with
  | nil => simp at h
  | cons n xs ih =>
    by_cases t : j < n
    · exact ⟨0,j,⟨n,by simp,t⟩,by simp [decode,t],by simp [off]⟩
    · simp only [List.sum_cons] at h
      obtain ⟨e,i,ok,p,q⟩ := ih (j := j-n) (by omega)
      exact ⟨e+1,i,by simpa [valid] using ok,by simp [decode,t,p],by simp [off]; omega⟩

theorem uniqueInverse {xs : List Nat} {e i f j : Nat}
    (a : valid xs e i) (b : valid xs f j)
    (same : off xs e + i = off xs f + j) : e = f ∧ i = j := by
  have ca := (encodeDecode a).2
  rw [same,(encodeDecode b).2] at ca
  simp at ca
  exact ⟨ca.1.symm,ca.2.symm⟩

-- The very same construction packs the decorated classes on each
-- visible grade. Both partitions permit inverse lookup without a label.
theorem nested {ws : List Nat} {table : Nat → List Nat} {q e i : Nat}
    (link : ws[q]? = some (table q).sum) (ok : valid (table q) e i) :
    let j := off (table q) e + i
    let s := off ws q + j
    s < ws.sum ∧ decode ws s = some (q,j) ∧ decode (table q) j = some (e,i) := by
  obtain ⟨b,d⟩ := encodeDecode ok
  obtain ⟨t,k⟩ := encodeDecode (xs := ws) (e := q) (i := off (table q) e + i) ⟨_,link,b⟩
  exact ⟨t,k,d⟩

-- Iteration of a deterministic inverse recovers the full prefix.
-- "none" marks the initial state. The answer is newest first.
def peel {Q A : Type} (back : Q → Option (A × Q)) (q : Q) : Nat → List A
  | 0 => []
  | n+1 => match back q with
    | none => []
    | some (a,p) => a :: peel back p n

theorem anyCover {Q A : Type} (enc : List A → Q) (back : Q → Option (A × Q))
    (legal : List A → Prop)
    (root : back (enc []) = none)
    (step : ∀ a p, legal (a::p) → back (enc (a::p)) = some (a,enc p) ∧ legal p)
    (p : List A) (n : Nat) (h : p.length ≤ n) (ok : legal p) : peel back (enc p) n = p := by
  induction n generalizing p with
  | zero =>
    have : p = [] := by simpa using h
    simp [this,peel]
  | succ n ih =>
    cases p with
    | nil => simp [peel,root]
    | cons a p =>
      obtain ⟨x,t⟩ := step a p ok
      simp [peel,x,ih p (by simpa using h) t]

-- Per-payload lower bound, independent of the chosen data structure.
theorem price {A : Type} {m : Nat} (xs : List A) (unique : xs.Nodup)
    (enc : A → Fin m) (recover : Fin m → A)
    (ok : ∀ x ∈ xs, recover (enc x) = x) : xs.length ≤ m := by
  have inj (x y : A) (hx : x ∈ xs) (hy : y ∈ xs) (hne : x ≠ y) : enc x ≠ enc y := by
    intro h
    apply hne
    rw [← ok x hx, ← ok y hy,h]
  have d : (xs.map enc).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp_of_mem (fun {x y} => inj x y) unique
  have le := d.length_le_of_subset (l₂ := List.finRange m) (fun {_} _ => List.mem_finRange _)
  simpa using le

end Transfer
#print axioms Transfer.encodeDecode
#print axioms Transfer.decodeEncode
#print axioms Transfer.uniqueInverse
#print axioms Transfer.nested
#print axioms Transfer.anyCover
#print axioms Transfer.price
