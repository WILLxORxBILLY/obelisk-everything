/- Agent-written, 2026-12-26. What a state must keep for an open question: the law, proved in full for facts made by other.
F22: two states are one state when nothing that can still come tells them apart. Here a state is what it holds: the
questions it has answers to, closed under other. What can still come is also closed under other. A question is settled
when it is in what is held together with what came. Joined to Stop.lean (must_keep, may_go) and keep_checks.py, which
checked this law for all cases up to 3 outputs and many of 4, and found it exact. -/
import Init
set_option autoImplicit false
namespace Keep
/-- Questions made by other: a sum where each one is its own opposite -/
structure Xor (V : Type) where
  add : V → V → V
  zero : V
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  self : ∀ a, add a a = zero
variable {V : Type} (G : Xor V)
/-- What is held, or what can come: closed under other -/
def Closed (P : V → Prop) : Prop := P G.zero ∧ ∀ a b, P a → P b → P (G.add a b)
/-- q is settled by what is held, H, together with what came, F -/
def Settles (H F : V → Prop) (q : V) : Prop := ∃ h f, H h ∧ F f ∧ q = G.add h f
/-- Two states are one for q when every future made of what can come, C, settles q for both or for neither -/
def Same (C H K : V → Prop) (q : V) : Prop :=
  ∀ F : V → Prop, Closed G F → (∀ x, F x → C x) → (Settles G H F q ↔ Settles G K F q)
/-- **What to keep:** what is held that other can make from q and from what can come -/
def kept (C H : V → Prop) (q : V) : V → Prop := fun x => H x ∧ (C x ∨ C (G.add x q))

theorem cancel (a b : V) : G.add a (G.add a b) = b := by rw [← G.assoc, G.self, G.zero_add]
theorem cancel' (a b : V) : G.add (G.add a b) b = a := by rw [G.assoc, G.self, G.comm, G.zero_add]
/-- The future that is one answer, x, and nothing else -/
def one (x : V) : V → Prop := fun y => y = G.zero ∨ y = x
theorem one_closed (x : V) : Closed G (one G x) := by
  refine ⟨.inl rfl, ?_⟩
  rintro a b (rfl | rfl) (rfl | rfl)
  · exact .inl (G.zero_add _)
  · exact .inr (G.zero_add _)
  · exact .inr (by rw [G.comm, G.zero_add])
  · exact .inl (G.self _)

/-- **Keeping only that loses nothing.** For every future made of what can come -/
theorem safe (C H : V → Prop) (q : V) : Same G C H (kept G C H q) q := by
  intro F _ sub
  constructor
  · rintro ⟨h, f, hh, hf, e⟩
    refine ⟨h, f, ⟨hh, .inr ?_⟩, hf, e⟩
    have : G.add h q = f := by rw [e, cancel]
    rw [this]; exact sub f hf
  · rintro ⟨h, f, hh, hf, e⟩; exact ⟨h, f, hh.1, hf, e⟩

/-- **And it is the least.** Two states with q open, where q can still be had, are one state exactly when they keep the
same. Each thing kept is needed: some future settles q with it and not without it -/
theorem exact (C H K : V → Prop) (q : V) (hC : Closed G C) (hH : Closed G H) (hK : Closed G K)
    (oH : ¬ H q) (oK : ¬ K q) (rH : Settles G H C q) (rK : Settles G K C q) :
    Same G C H K q ↔ ∀ x, kept G C H q x ↔ kept G C K q x := by
  constructor
  · intro same
    -- one side: what one keeps, the other keeps
    have side : ∀ (A B : V → Prop), Closed G A → Closed G B → ¬ B q → Settles G A C q → Same G C A B q →
        ∀ x, kept G C A q x → kept G C B q x := by
      intro A B hA hB oB rA sAB
      -- first, a kept x with x + q in C
      have first : ∀ x, A x → C (G.add x q) → B x := by
        intro x ax cx
        have s : Settles G A (one G (G.add x q)) q := ⟨x, G.add x q, ax, .inr rfl, by rw [cancel]⟩
        have subF : ∀ y, one G (G.add x q) y → C y := by
          rintro y (rfl | rfl)
          · exact hC.1
          · exact cx
        obtain ⟨w, f, bw, hf, e⟩ := (sAB (one G (G.add x q)) (one_closed G _) subF).mp s
        rcases hf with rfl | rfl
        · exact absurd (by rw [e, G.comm, G.zero_add]; exact bw) oB
        · have h1 := congrArg (fun z => G.add z (G.add x q)) e
          simp only [cancel'] at h1
          rw [G.comm x q, cancel] at h1
          rw [h1]; exact bw
      intro x ⟨ax, cx⟩
      refine ⟨?_, cx⟩
      rcases cx with cx | cx
      · obtain ⟨v, c, av, cc, e⟩ := rA
        have vq : G.add v q = c := by rw [e, cancel]
        have bv : B v := first v av (vq ▸ cc)
        have yq : C (G.add (G.add v x) q) := by
          have : G.add (G.add v x) q = G.add c x := by rw [G.assoc, G.comm x q, ← G.assoc, vq]
          rw [this]; exact hC.2 _ _ cc cx
        have by_ : B (G.add v x) := first _ (hA.2 _ _ av ax) yq
        have : x = G.add v (G.add v x) := (cancel G v x).symm
        rw [this]; exact hB.2 _ _ bv by_
      · exact first x ax cx
    intro x
    exact ⟨side H K hH hK oK rH same x, side K H hK hH oH rK (fun F a b => (same F a b).symm) x⟩
  · intro e F a b
    rw [safe G C H q F a b, safe G C K q F a b]
    constructor <;> rintro ⟨h, f, hh, hf, eq⟩
    · exact ⟨h, f, (e h).mp hh, hf, eq⟩
    · exact ⟨h, f, (e h).mpr hh, hf, eq⟩

/-- The other classes. One that has q is never one with one that has not: the empty future tells them apart -/
theorem has_apart (C H K : V → Prop) (q : V) (hC : Closed G C) (hH : H q) (oK : ¬ K q) : ¬ Same G C H K q := by
  intro s
  have : Settles G H (one G G.zero) q := ⟨q, G.zero, hH, .inl rfl, by rw [G.comm, G.zero_add]⟩
  have subF : ∀ y, one G G.zero y → C y := by
    rintro y (rfl | rfl) <;> exact hC.1
  obtain ⟨w, f, kw, hf, e⟩ := (s (one G G.zero) (one_closed G _) subF).mp this
  rcases hf with rfl | rfl <;> exact oK (by rw [e, G.comm, G.zero_add]; exact kw)
/-- All in which q can never be had are one: no future settles it for any of them -/
theorem never_one (C H K : V → Prop) (q : V) (nH : ¬ Settles G H C q) (nK : ¬ Settles G K C q) : Same G C H K q := by
  intro F _ sub
  exact ⟨fun ⟨h, f, a, b, e⟩ => absurd ⟨h, f, a, sub f b, e⟩ nH, fun ⟨h, f, a, b, e⟩ => absurd ⟨h, f, a, sub f b, e⟩ nK⟩
end Keep
#print axioms Keep.safe
#print axioms Keep.exact
#print axioms Keep.has_apart
#print axioms Keep.never_one
