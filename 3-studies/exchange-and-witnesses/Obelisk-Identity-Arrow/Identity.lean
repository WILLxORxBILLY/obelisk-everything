import Mathlib.Data.Fintype.Card
namespace Observer
variable {X T R I : Type}
def shared (r : T → X → R) (i : X → I) :=
  ∀ t x y, r t x = r t y → i x = i y

inductive Linked (r : T → X → R) : X → X → Prop
  | refl (x : X) : Linked r x x
  | step {x y z : X} (h : Linked r x y) (t : T) (e : r t y = r t z) : Linked r x z

theorem constantOn {r : T → X → R} {i : X → I} (s : shared r i)
    {x y : X} (l : Linked r x y) : i x = i y := by
  induction l with
  | refl => rfl
  | step _ t e ih => exact ih.trans (s t _ _ e)

def component (r : T → X → R) (x : X) := fun z => Linked r z x

theorem readable (r : T → X → R) : shared r (component r) := by
  intro t x y e
  funext z
  exact propext ⟨fun h => Linked.step h t e, fun h => Linked.step h t e.symm⟩

theorem maximal {r : T → X → R} {i : X → I} (s : shared r i)
    {x y : X} (h : component r x = component r y) : i x = i y := by
  have hx : component r x x := Linked.refl x
  rw [h] at hx
  exact constantOn s hx

structure World where
  a : Bool
  b : Bool
  c : Bool
  d : Bool

def tick (x : World) : World := ⟨x.b,x.d,xor (xor x.a x.c) x.d,x.a⟩
def key (x : World) := xor (xor x.a x.b) x.c
def report (t : Fin 3) (x : World) : Bool × Bool × Bool :=
  if t = 0 then (x.a,x.b,x.c) else if t = 1 then
  (x.b,x.d,(tick x).c) else (x.d,x.a,(tick (tick x)).c)

theorem period (x : World) : tick (tick (tick x)) = x := by
  obtain ⟨a,b,c,d⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem parity (x : World) : key (tick x) = key x := by
  obtain ⟨a,b,c,d⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

def read (p : Bool × Bool × Bool) := xor (xor p.1 p.2.1) p.2.2
theorem stable : shared report key := by
  have dec (t : Fin 3) (x : World) : read (report t x) = key x := by
    match t with
    | 0 => rfl
    | 1 => exact parity x
    | 2 => exact (parity (tick x)).trans (parity x)
  intro t x y e
  rw [← dec t x, ← dec t y, e]

def pack (p a b d : Bool) : World := ⟨a,b,xor (xor p a) b,d⟩
theorem norm (x : World) : pack (key x) x.a x.b x.d = x := by
  obtain ⟨a,b,c,d⟩ := x
  cases a <;> cases b <;> cases c <;> rfl

theorem uniqueKey {i : World → I} (s : shared report i) (x y : World)
    (e : key x = key y) : i x = i y := by
  have change (p a b d u v w : Bool) :
      i (pack p a b d) = i (pack p u v w) := by
    calc
      i (pack p a b d) = i (pack p a b w) := s 0 (pack p a b d) (pack p a b w) rfl
      _ = i (pack p u b w) := by
        apply s 1
        cases p <;> cases a <;> cases b <;> cases u <;> rfl
      _ = i (pack p u v w) := by
        apply s 2
        cases p <;> cases u <;> cases b <;> cases v <;> cases w <;> rfl
  exact (congrArg i (norm x)).symm.trans ((change (key x) x.a x.b x.d y.a y.b y.d).trans
    (congrArg i (by rw [e,norm])))
#print axioms maximal
#print axioms readable
#print axioms uniqueKey
#print axioms stable
#print axioms period
end Observer

namespace Observer
def extra (x : World) : World := ⟨x.a,x.b,xor x.c x.d,x.d⟩
theorem undoExtra (x : World) : extra (extra x) = x := by
  obtain ⟨a,b,c,d⟩ := x
  cases c <;> cases d <;> rfl
theorem noKey {I : Type} {i : World → I} (s : shared report i)
    (fourth : ∀ x y, report 0 (extra x) = report 0 (extra y) → i x = i y)
    (x y : World) : i x = i y := by
  let w := fun p : Bool => World.mk false false p p
  have link (z : World) : i z = i (w (key z)) := by
    apply uniqueKey s
    cases h : key z <;> rfl
  exact (link x).trans ((fourth (w (key x)) (w (key y)) (by
    cases key x <;> cases key y <;> rfl)).trans (link y).symm)

theorem clockFree {I : Type} {i : World → I} (s : shared report i)
    (x : World) : i (tick x) = i x := uniqueKey s _ _ (parity x)
#print axioms undoExtra
#print axioms noKey
#print axioms clockFree
end Observer

namespace Observer
theorem challenge {X A R Q : Type} (old : X → A) (now : X → R)
    (test : A → Q → Bool)
    (sep : ∀ u v, (∀ q, test u q = test v q) → u = v)
    (answer : ∀ q x y, now x = now y → test (old x) q = test (old y) q)
    (x y : X) (h : now x = now y) : old x = old y :=
  sep _ _ (fun q => answer q x y h)
#print axioms challenge
end Observer
