/-! A private direction of F18 turns and the price of evading the
single-turn parity test. The input is the alternating comparison,
the public port, and a specified actor. -/
set_option autoImplicit false
namespace PrivateTurn

structure Frame (V : Type) where
  add : V → V → V
  B : V → V → Bool
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  alt : ∀ x, B x x = false
  dist : ∀ x y z, B x (add y z) = xor (B x y) (B x z)

variable {V : Type} (F : Frame V)
def turn (u x : V) : V := if F.B u x then F.add x u else x
def act (x : V) (cmds : List V) := cmds.foldl (fun y u => turn F u y) x

theorem silent (x h u : V) (off : F.B u h = false) :
    turn F u (F.add x h) = F.add (turn F u x) h := by
  simp only [turn,F.dist,off,Bool.xor_false]
  split
  · rw [F.assoc,F.comm h u,← F.assoc]
  · rfl

theorem future (h : V) (cmds : List V) (off : ∀ u ∈ cmds, F.B u h = false) (x : V) :
    act F (F.add x h) cmds = F.add (act F x cmds) h := by
  induction cmds generalizing x with
  | nil => rfl
  | cons u rest ih =>
    change act F (turn F u (F.add x h)) rest = F.add (act F (turn F u x) rest) h
    rw [silent F x h u (off _ (by simp)), ih (fun v hv => off v (List.mem_cons_of_mem _ hv))]

theorem hidden (x h r : V) (cmds : List V) (off : ∀ u ∈ cmds, F.B u h = false)
    (probe : F.B r h = false) :
    F.B r (act F (F.add x h) cmds) = F.B r (act F x cmds) := by
  rw [future F h cmds off,F.dist,probe,Bool.xor_false]

/-- The public component of a fixed actor is a nonempty edit of
commuting star leaves. Its public pairing is false on a flat and
parity on every active word. -/
def works (flat live : V → Prop) (u : V) (parity : Bool) : Prop :=
  (∀ m, flat m → xor false (F.B u m) = false) ∧
  (∀ m, live m → xor parity (F.B u m) = true)

theorem separates (flat live : V → Prop) (u : V) :
    works F flat live u false ↔
      (∀ m, flat m → F.B u m = false) ∧
      (∀ m, live m → F.B u m = true) := by
  simp [works]

theorem shared (flat live : V → Prop) (u : V) (parity : Bool)
    (ok : works F flat live u parity) (overlap : ∃ m, flat m ∧ live m) :
    parity = true := by
  rcases overlap with ⟨m,a,b⟩
  have e := ok.1 m a
  have f := ok.2 m b
  simp only [Bool.false_xor] at e
  simpa [e] using f

theorem charged (flat live : V → Prop) (u m : V)
    (ok : works F flat live u false) (hm : live m) :
    F.B u m = true ∧ F.B u (F.add m u) = true ∧ u ≠ m := by
  have e := ((separates F flat live u).mp ok).2 m hm
  refine ⟨e, by rw [F.dist, e, F.alt]; rfl, ?_⟩
  intro eq
  subst m
  simp [F.alt] at e

#print axioms silent
#print axioms future
#print axioms hidden
#print axioms separates
#print axioms shared
#print axioms charged
/-- Parity of the public edit, with the actor given as a list of leaves. -/
def block (z : V) (ts : List V) : V := ts.foldr F.add z
def parity : List V → Bool
  | [] => false
  | _::ls => !(parity ls)

theorem star (x z : V) (ts : List V) (start : F.B x z = false)
    (pairs : ∀ u ∈ ts, F.B x u = true) :
    F.B x (block F z ts) = parity ts := by
  induction ts with
  | nil => exact start
  | cons u rest ih =>
    change F.B x (F.add u (block F z rest)) = !(parity rest)
    rw [F.dist,pairs u (by simp),ih (fun v hv => pairs v (List.mem_cons_of_mem _ hv))]
    cases parity rest <;> rfl

theorem inert (x z : V) (ts : List V) (start : F.B x z = false)
    (pairs : ∀ u ∈ ts, F.B x u = false) :
    F.B x (block F z ts) = false := by
  induction ts with
  | nil => exact start
  | cons u rest ih =>
    change F.B x (F.add u (block F z rest)) = false
    rw [F.dist,pairs u (by simp),ih (fun v hv => pairs v (List.mem_cons_of_mem _ hv))]
    rfl

#print axioms star
#print axioms inert
end PrivateTurn
