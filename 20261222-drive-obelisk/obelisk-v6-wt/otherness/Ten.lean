import Square

/-! Upper bound even when endpoint labels have arbitrary cardinality.
A zero means equal. Two rows with a common zero have the same label. -/
namespace Otherness.Nine.Ten
open Otherness.Nine

def compatibleRows (u v : Row) : Prop := u = v ∨
  ((u.a || v.a) = true ∧ (u.b || v.b) = true ∧ (u.c || v.c) = true)

instance (u v : Row) : Decidable (compatibleRows u v) := by
  unfold compatibleRows
  infer_instance

def legal (g : Grid) : Prop :=
  compatibleRows g.a g.b ∧ compatibleRows g.a g.c ∧ compatibleRows g.b g.c

variable {A : Type} [DecidableEq A]
def makeRow (x a b c : A) : Row := ⟨decide (x ≠ a),decide (x ≠ b),decide (x ≠ c)⟩

theorem fromLabels (x y a b c : A) : compatibleRows (makeRow x a b c) (makeRow y a b c) := by
  by_cases h : x = y
  · subst y; exact Or.inl rfl
  · have aux : ∀ z : A, x ≠ z ∨ y ≠ z := by
      intro z
      by_cases e : x = z
      · subst z; exact Or.inr (Ne.symm h)
      · exact Or.inl e
    right
    simpa only [makeRow, Bool.or_eq_true, decide_eq_true_eq] using
      And.intro (aux a) (And.intro (aux b) (aux c))

def comparison (x y z a b c : A) : Grid :=
  ⟨makeRow x a b c,makeRow y a b c,makeRow z a b c⟩

theorem allowed (x y z a b c : A) : legal (comparison x y z a b c) :=
  ⟨fromLabels x y a b c, fromLabels x z a b c, fromLabels y z a b c⟩

/-- Index the row's exceptional bit position. A constant row is handled separately. -/
def idx (u : Row) : Nat := if u.a == u.b then 2 else if u.a == u.c then 1 else 0
def uniform (u : Row) : Bool := (u.a == u.b) && (u.a == u.c)

def pack (u v : Row) : Nat :=
  if parity u then
    if uniform u then (if uniform v then 0 else 1+idx v)
    else if uniform v then 4+idx u else 7+idx u
  else if uniform u then 0 else 1+3*idx u+idx v

def special (p : Bool) (i : Nat) : Row :=
  ⟨if i = 0 then p else !p,if i = 1 then p else !p,if i = 2 then p else !p⟩

def unpack (p : Bool) (i : Nat) : Row × Row :=
  if i = 0 then (const p,const p)
  else if p then
    if i < 4 then (const p, special p (i-1))
    else if i < 7 then (special p (i-4),const p)
    else (special p (i-7),special p (i-7))
  else (special p ((i-1)/3),special p ((i-1)%3))

theorem pack_ok (u v : Row) (eq : parity u = parity v) (hc : compatibleRows u v) :
    pack u v < 10 ∧ unpack (parity u) (pack u v) = (u,v) := by
  obtain ⟨a,b,c⟩ := u
  obtain ⟨d,e,f⟩ := v
  decide +revert

def chosen (g : Grid) : Row × Row :=
  if parity g.a = parity g.b then (g.a,g.b)
  else if parity g.a = parity g.c then (g.a,g.c) else (g.b,g.c)

theorem chosen_ok (g : Grid) (h : legal g) :
    parity (chosen g).1 = parity (chosen g).2 ∧ compatibleRows (chosen g).1 (chosen g).2 := by
  unfold chosen
  split
  · exact ⟨by assumption,h.1⟩
  · split
    · exact ⟨by assumption,h.2.1⟩
    · refine ⟨?_,h.2.2⟩
      change parity g.b = parity g.c
      have pigeon : ∀ a b c : Bool, a ≠ b → a ≠ c → b = c := by decide
      exact pigeon (parity g.a) _ _ (by assumption) (by assumption)

def unpackGrid (s : Row × Row) (i : Nat) : Grid :=
  let r := s.1
  if r.a = r.b then
    let uv := unpack r.a i
    ⟨uv.1, uv.2, add (add uv.1 uv.2) s.2⟩
  else if r.a = r.c then
    let uv := unpack r.a i
    ⟨uv.1, add (add uv.1 uv.2) s.2, uv.2⟩
  else
    let uv := unpack r.b i
    ⟨add (add uv.1 uv.2) s.2, uv.1, uv.2⟩

theorem third (a b c : Row) :
    add (add a b) (add (add a b) c) = c ∧
    add (add a c) (add (add a b) c) = b ∧
    add (add b c) (add (add a b) c) = a := by
  obtain ⟨p,q,r⟩ := a
  obtain ⟨s,t,u⟩ := b
  obtain ⟨v,w,x⟩ := c
  set_option maxRecDepth 4000 in
    set_option maxHeartbeats 1400000 in
      decide +revert

def code (g : Grid) := pack (chosen g).1 (chosen g).2

theorem reconstruct (g : Grid) (h : legal g) :
    code g < 10 ∧ unpackGrid (record g) (code g) = g := by
  have hpack := pack_ok _ _ (chosen_ok g h).1 (chosen_ok g h).2
  refine ⟨hpack.1,?_⟩
  have recover := hpack.2
  have ht := third g.a g.b g.c
  by_cases x : parity g.a = parity g.b
  · simp only [chosen,ite_eq_left x] at recover
    simp only [unpackGrid,code,record,rows,cols,chosen,ite_eq_left x]
    simp only [recover,ht.1]
  · by_cases y : parity g.a = parity g.c
    · simp only [chosen,ite_eq_right x,ite_eq_left y] at recover
      simp only [unpackGrid,code,record,rows,cols,chosen,ite_eq_right x,ite_eq_left y]
      simp only [recover,ht.2.1]
    · simp only [chosen,ite_eq_right x,ite_eq_right y] at recover
      simp only [unpackGrid,code,record,rows,cols,chosen,ite_eq_right x,ite_eq_right y]
      simp only [recover,ht.2.2]

theorem atMostTen (s : Row × Row) :
    ∃ f : {g : Grid // legal g ∧ record g = s} → Fin 10, Function.Injective f := by
  refine ⟨fun g => ⟨code g.val,(reconstruct g.val g.property.1).1⟩, ?_⟩
  intro g h eq
  have e : code g.val = code h.val := congrArg Fin.val eq
  have a := (reconstruct g.val g.property.1).2
  have b := (reconstruct h.val h.property.1).2
  rw [g.property.2, e] at a
  rw [h.property.2] at b
  exact Subtype.ext (a.symm.trans b)

end Otherness.Nine.Ten
#print axioms Otherness.Nine.Ten.allowed
#print axioms Otherness.Nine.Ten.pack_ok
#print axioms Otherness.Nine.Ten.chosen_ok
#print axioms Otherness.Nine.Ten.third
#print axioms Otherness.Nine.Ten.reconstruct
#print axioms Otherness.Nine.Ten.atMostTen
