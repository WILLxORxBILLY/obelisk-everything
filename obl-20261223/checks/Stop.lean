/- Agent-written, 2026-12-26. When can a side know that nothing more can come from those it shares a port with?
Joined to `Quiet`, `saturated` and `progress` in 3-studies/computation/odd-routing/local-return/Growth.lean: there, when
no offer is left on the whole board, all that could be settled is settled. Here: what one side must hear to know it. -/
import Init
set_option autoImplicit false
namespace Stop
variable {X : Type}
abbrev Question (X : Type) := X → Bool
def other (p q : Question X) : Question X := fun x => xor (p x) (q x)
/-- In the cases that are left, the question has one answer -/
def Settled (K : X → Prop) (q : Question X) : Prop := ∃ c, ∀ x, K x → q x = c
/-- The cases left when one more answer is known -/
def With (K : X → Prop) (l : Question X) (b : Bool) : X → Prop := fun x => K x ∧ l x = b

/-- For any question, and any two states. One question is enough: "if what I hold is so, is it settled?" It needs
`change`, and it shows what I hold -/
theorem given (a : Question X) (B : X → Prop) (q : Question X) :
    Settled (fun x => a x = true ∧ B x) q ↔ ∃ c, ∀ x, B x → (a x && xor (q x) c) = false := by
  constructor
  · rintro ⟨c, h⟩; refine ⟨c, fun x b => ?_⟩
    cases e : a x with
    | false => rfl
    | true => rw [h x ⟨e, b⟩]; simp
  · rintro ⟨c, h⟩; refine ⟨c, fun x ⟨e, b⟩ => ?_⟩
    have := h x b; rw [e] at this; revert this; cases q x <;> cases c <;> simp

-- From here on: questions that `other` alone can make. `three` is other of three cases
variable (three : X → X → X → X)
def Flat (q : Question X) : Prop := ∀ x y z, q (three x y z) = xor (xor (q x) (q y)) (q z)
def Closed (K : X → Prop) : Prop := ∀ x y z, K x → K y → K z → K (three x y z)
theorem flat_other {p q : Question X} (hp : Flat three p) (hq : Flat three q) : Flat three (other p q) := by
  intro x y z; simp only [other, hp x y z, hq x y z]
  cases p x <;> cases p y <;> cases p z <;> cases q x <;> cases q y <;> cases q z <;> rfl
theorem closed_with {K : X → Prop} {l : Question X} (b : Bool) (hK : Closed three K) (hl : Flat three l) :
    Closed three (With K l b) := by
  intro x y z hx hy hz
  refine ⟨hK x y z hx.1 hy.1 hz.1, ?_⟩
  rw [hl x y z, hx.2, hy.2, hz.2]; cases b <;> rfl

/-- One more answer settles q exactly when q was settled, or q turned by that answer was -/
theorem one_more {K : X → Prop} {q l : Question X} {b : Bool} (hK : Closed three K) (hq : Flat three q)
    (hl : Flat three l) (some : ∃ x, With K l b x) :
    Settled (With K l b) q ↔ Settled K q ∨ Settled K (other q l) := by
  constructor
  · rintro ⟨c, h⟩
    by_cases s : Settled K q
    · exact .inl s
    · right
      obtain ⟨o, ho⟩ := some
      have : ∃ y, K y ∧ q y ≠ c := Classical.byContradiction fun n =>
        s ⟨c, fun x k => Classical.byContradiction fun d => n ⟨x, k, d⟩⟩
      obtain ⟨y, ky, dy⟩ := this
      have ly : l y ≠ b := fun e => dy (h y ⟨ky, e⟩)
      refine ⟨xor c b, fun z kz => ?_⟩
      by_cases lz : l z = b
      · simp only [other, h z ⟨kz, lz⟩, lz]
      · have m : With K l b (three o y z) := ⟨hK _ _ _ ho.1 ky kz, by
          rw [hl, ho.2]; revert ly lz; cases l y <;> cases l z <;> cases b <;> simp⟩
        have e := h _ m
        rw [hq, h o ho] at e
        simp only [other]
        revert e dy ly lz
        cases q y <;> cases q z <;> cases l y <;> cases l z <;> cases b <;> cases c <;> simp
  · rintro (⟨c, h⟩ | ⟨c, h⟩)
    · exact ⟨c, fun x k => h x k.1⟩
    · refine ⟨xor c b, fun x k => ?_⟩
      have := h x k.1
      simp only [other, k.2] at this
      revert this; cases q x <;> cases b <;> cases c <;> simp

/-- What one side holds: questions with their answers -/
def Both (K : X → Prop) : List (Question X × Bool) → X → Prop
  | [] => K
  | h :: t => With (Both K t) h.1 h.2
/-- The versions of q: q turned by each combination of what is held -/
def versions (q : Question X) : List (Question X × Bool) → List (Question X)
  | [] => [q]
  | h :: t => versions q t ++ versions (other q h.1) t

/-- Together they have it exactly when the other side has one of the versions. So: every version came back "free" is
the same as: even if all were told, it would be free -/
theorem enough {K : X → Prop} (held : List (Question X × Bool)) (hK : Closed three K)
    (hh : ∀ h, h ∈ held → Flat three h.1) (some : ∃ x, Both K held x) (q : Question X) (hq : Flat three q) :
    Settled (Both K held) q ↔ ∃ v, v ∈ versions q held ∧ Settled K v := by
  induction held generalizing q with
  | nil => simp [Both, versions]
  | cons h t ih =>
    have ht : ∀ a, a ∈ t → Flat three a.1 := fun a m => hh a (List.mem_cons_of_mem _ m)
    have h1 : Flat three h.1 := hh h (List.mem_cons_self ..)
    have cl : Closed three (Both K t) := by
      clear ih some hh
      induction t with
      | nil => exact hK
      | cons a t iht => exact closed_with three a.2 (iht fun b m => ht b (List.mem_cons_of_mem _ m)) (ht a (List.mem_cons_self ..))
    have st : ∃ x, Both K t x := by obtain ⟨x, k⟩ := some; exact ⟨x, k.1⟩
    show Settled (With (Both K t) h.1 h.2) q ↔ _
    rw [one_more three cl hq h1 some, ih ht st q hq, ih ht st _ (flat_other three hq h1)]
    simp only [versions, List.mem_append]
    constructor
    · rintro (⟨v, m, s⟩ | ⟨v, m, s⟩)
      · exact ⟨v, .inl m, s⟩
      · exact ⟨v, .inr m, s⟩
    · rintro ⟨v, m | m, s⟩
      · exact .inl ⟨v, m, s⟩
      · exact .inr ⟨v, m, s⟩
/-- Each thing kept back doubles the versions -/
theorem count (q : Question X) (held : List (Question X × Bool)) : (versions q held).length = 2 ^ held.length := by
  induction held generalizing q with
  | nil => rfl
  | cons h t ih => simp only [versions, List.length_append, ih, List.length_cons, Nat.pow_succ]; omega
/-- One who holds only v has no other question than v itself, or v turned round. So no version can be left out -/
theorem only_this {v w : Question X} (c : Bool) (hv : Flat three v) (hw : Flat three w) (some : ∃ x, v x = c)
    (s : Settled (With (fun _ => True) v c) w) : Settled (fun _ => True) w ∨ Settled (fun _ => True) (other w v) :=
  (one_more three (fun _ _ _ _ _ _ => trivial) hw hv (by obtain ⟨x, e⟩ := some; exact ⟨x, trivial, e⟩)).mp s
/-- Two "free" are not enough: A holds r, B holds how p and r compare -/
theorem split : ∃ (A B : Bool × Bool → Prop) (p : Question (Bool × Bool)),
    ¬ Settled A p ∧ ¬ Settled B p ∧ Settled (fun x => A x ∧ B x) p := by
  refine ⟨fun x => x.2 = true, fun x => xor x.1 x.2 = true, fun x => x.1, ?_, ?_, ⟨false, ?_⟩⟩
  · rintro ⟨c, h⟩; have a := h (true, true) rfl; have b := h (false, true) rfl; exact absurd (a.trans b.symm) (by decide)
  · rintro ⟨c, h⟩; have a := h (true, false) rfl; have b := h (false, true) rfl; exact absurd (a.trans b.symm) (by decide)
  · rintro ⟨x, y⟩ ⟨a, b⟩; revert a b; cases x <;> cases y <;> simp
end Stop
#print axioms Stop.given
#print axioms Stop.one_more
#print axioms Stop.enough
#print axioms Stop.count
#print axioms Stop.only_this
#print axioms Stop.split
