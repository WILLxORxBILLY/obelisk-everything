/-! # Going is an act of the link. Core Lean 4.15.0. Agent-written, Jan 2, 2027. (CHAIN step 398)
A start with one start thing for each place. Two places are other if they are next to each other. What x and y make means x + y, and it can be made if om x y, that is, if they are other. Twice the same is nothing: x + x = 0. The link of p and q is p + q. A thing at p of the kind k means p + k; kinds are silent to places.
1. `only_the_link`     what makes q out of p in one act means the link p + q, and nothing else does.
2. `along_links_only`  that act can be made just if p and q are next to each other.
3. `kind_stays`        the link takes a thing of any kind from p to q, and the kind stays.
4. `track`             a row of links takes a thing along the row. So the links that a thing went along are in its making.
5. `no_place_left`     two things at one place act on each other if their kinds are other. But what they make has no place. -/
namespace Going
variable {M : Type} (add : M → M → M) (zero : M) (comm : ∀ x y, add x y = add y x) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (twice : ∀ x, add x x = zero) (none : ∀ x, add x zero = x)
variable (om : M → M → Bool) (adds : ∀ u v w, om (add u v) w = xor (om u w) (om v w)) (adds2 : ∀ u v w, om u (add v w) = xor (om u v) (om u w)) (self : ∀ u, om u u = false)
section
include comm assoc twice none
theorem only_the_link (p q x : M) : add p x = q ↔ x = add p q := by
  constructor
  · intro h; rw [← h, ← assoc, twice, comm, none]
  · intro h; rw [h, ← assoc, twice, comm, none]
theorem moves (p q k : M) : add (add p k) (add p q) = add q k := by
  rw [comm p k, assoc, ← assoc p p q, twice, comm zero q, none, comm]
theorem track (k : M) : ∀ (p : M) (l : List M), (l.foldl (fun (s : M × M) q => (q, add s.2 (add s.1 q))) (p, add p k)) = (l.getLastD p, add (l.getLastD p) k)
  | p, [] => rfl
  | p, q :: l => by rw [List.foldl_cons, List.getLastD_cons]; show List.foldl _ (q, add (add p k) (add p q)) l = _; rw [moves add zero comm assoc twice none]; exact track k q l
end
section
include adds2 self
theorem along_links_only (p q : M) : om p (add p q) = om p q := by rw [adds2, self]; cases om p q <;> rfl
include adds
theorem can_go (p q k : M) (kp : om k p = false) (kq : om k q = false) : om (add p k) (add p q) = om p q := by rw [adds, adds2, adds2, self, kp, kq]; cases om p q <;> rfl
theorem kind_stays (comm : ∀ x y, add x y = add y x) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (twice : ∀ x, add x x = zero) (none : ∀ x, add x zero = x) (p q k : M) (kp : om k p = false) (kq : om k q = false) :
    om (add p k) (add p q) = om p q ∧ add (add p k) (add p q) = add q k := ⟨can_go add om adds adds2 self p q k kp kq, moves add zero comm assoc twice none p q k⟩
theorem no_place_left (comm : ∀ x y, add x y = add y x) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (twice : ∀ x, add x x = zero) (none : ∀ x, add x zero = x) (q k l : M) (kq : om k q = false) (ql : om q l = false) :
    om (add q k) (add q l) = om k l ∧ add (add q k) (add q l) = add k l :=
  ⟨by rw [adds, adds2, adds2, self, ql, kq]; cases om k l <;> rfl, by rw [moves add zero comm assoc twice none q l k, comm]⟩
end
end Going
#print axioms Going.only_the_link
#print axioms Going.along_links_only
#print axioms Going.kind_stays
#print axioms Going.track
#print axioms Going.no_place_left
