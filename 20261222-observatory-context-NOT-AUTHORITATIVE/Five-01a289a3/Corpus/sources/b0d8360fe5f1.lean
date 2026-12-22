import Obelisk.Recovery
import Std

namespace Serial
variable {X Y Z I : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

theorem collision (r : X → Y) (t : X → Z) (p q : X)
    (same : r p = r q) (different : t p ≠ t q) : ¬ Recovers r t := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => different (h p q same)

-- Rows represented by vectors. The graph supplies present and doubled rows.
structure Graph (I : Type) where
  present : I → Prop
  double : I → Prop
  pos : I → I → Prop
  add : I → I → I

def Closed (g : Graph I) (x : I) :=
  ∀ u v, g.present u → g.present v → ¬g.pos x u → ¬g.pos x v →
    g.present (g.add u v)
def Anchor (g : Graph I) (x : I) := g.double x ∧ Closed g x
def Lone (g : Graph I) (x y : I) :=
  g.pos x y ∧ g.present y ∧ ¬g.double y ∧ ¬g.present (g.add x y)

-- Geometry obligations discharged in Serial.md. Zero is included.
structure Family (g : Graph I) (c a : I) : Prop where
  twice : g.double c
  complete : Closed g c
  witness : ∀ z, g.double z → z ≠ c →
    ∃ q, g.present q ∧ ¬g.pos z q ∧ ¬g.present (g.add z q)
  support : ∀ z, g.double z → g.present z
  alt : ∀ z, ¬g.pos z z
  lone : Lone g c a
  others : ∀ y, g.pos c y → g.present y → ¬g.double y → y ≠ a →
    g.present (g.add c y)

theorem unique (g : Graph I) (c a : I) (f : Family g c a)
    (z y : I) (hz : Anchor g z) (hy : Lone g z y) : (z,y) = (c,a) := by
  have h : z = c := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨q,hq,sq,absent⟩ := f.witness z hz.1 hn
    exact absent (hz.2 z q (f.support z hz.1) hq (f.alt z) sq)
  subst z
  have e : y = a := by
    apply Classical.byContradiction
    intro hn
    exact hy.2.2.2 (f.others y hy.1 hy.2.1 hy.2.2.1 hn)
  rw [e]

theorem recover (read : X → Graph I) (c a : X → I)
    (f : ∀ x, Family (read x) (c x) (a x)) :
    Recovers read (fun x => (c x,a x)) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have hz : Anchor (read x) (c x) := ⟨(f x).twice,(f x).complete⟩
  have hy := (f x).lone
  rw [h] at hz hy
  exact unique _ _ _ (f y) _ _ hz hy

-- Two carriers per external pair. True denotes b+q, false denotes a+q.
def Valid (s : I → Bool × Bool) := ∀ i, ((s i).1 || (s i).2) = true
def change (p : Bool × Bool) (right : Bool) :=
  if right then (p.1,!p.2) else (!p.1,p.2)
def enabled (p : Bool × Bool) (right : Bool) := if right then p.1 else p.2
theorem safe (p : Bool × Bool) (r : Bool) (h : enabled p r = true) :
    ((change p r).1 || (change p r).2) = true := by
  obtain ⟨x,y⟩ := p
  cases x <;> cases y <;> cases r <;> first | rfl | contradiction

inductive Reach (start : I → Bool × Bool) : (I → Bool × Bool) → Prop where
  | init : Reach start start
  | step {s t} (prev : Reach start s) (i : I) (r : Bool)
      (ok : enabled (s i) r = true) (atI : t i = change (s i) r)
      (rest : ∀ j, j ≠ i → t j = s j) : Reach start t

theorem prefixes {start s : I → Bool × Bool} (initial : Valid start)
    (history : Reach start s) : Valid s := by
  induction history with
  | init => exact initial
  | step prev i r ok atI rest ih =>
    intro j
    by_cases e : j = i
    · rw [e, atI]
      exact safe _ _ ok
    · rw [rest j e]
      exact ih j
end Serial
