import Marginals
/-! One protected site and arbitrary other registers. Grant the observer
the entire state of every other register and the visible label of the
protected one. Contacts themselves read visible values only. No bound on
the number of sites or the length of an adaptive protocol. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X I O : Type}

theorem sent (m : Device X) (x : X) (v : V) :
    m.showV (send m x v) = m.showV x ^^^ v := by
  have z : ∀ u : V, u = u ^^^ 0 := by decide
  have c : ∀ j : V, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  rcases c v with rfl|rfl|rfl|rfl
  · exact z _
  · exact m.cover x 0
  · exact m.cover x 1
  · exact m.cover x 2

def inspect (m : Device X) (p : I) (x : I → X) : V × ({i // i ≠ p} → X) :=
  (m.showV (x p), fun i => x i.val)

theorem sameVisible (m : Device X) (p : I) (x y : I → X)
    (h : inspect m p x = inspect m p y) (i : I) : m.showV (x i) = m.showV (y i) := by
  by_cases b : i = p
  · subst i; exact congrArg Prod.fst h
  · exact congrArg m.showV (congrFun (congrArg Prod.snd h) ⟨i,b⟩)

theorem contact [DecidableEq I] (m : Device X) (p : I) (x y : I → X)
    (h : inspect m p x = inspect m p y) (w : Wire I) :
    inspect m p (gate m x w) = inspect m p (gate m y w) := by
  have a := sameVisible m p x y h
  refine Prod.ext ?_ ?_
  · change m.showV (gate m x w p) = m.showV (gate m y w p)
    by_cases b : p = w.d
    · simp only [gate,b,ite_true,sent,a]
    · simp only [gate,b,ite_false,a]
  · funext i
    have e : x i.val = y i.val := congrFun (congrArg Prod.snd h) i
    change gate m x w i.val = gate m y w i.val
    simp only [gate,e,a]

inductive Test (I X O : Type) (p : I) where
  | finish (answer : V × ({i // i ≠ p} → X) → O)
  | more (choose : V × ({i // i ≠ p} → X) → Wire I)
      (next : V × ({i // i ≠ p} → X) → Test I X O p)

variable [DecidableEq I] {p : I}
def ask (m : Device X) : Test I X O p → (I → X) → O
  | .finish f, x => f (inspect m p x)
  | .more a b, x => ask m (b (inspect m p x)) (gate m x (a (inspect m p x)))

theorem adaptive (m : Device X) (t : Test I X O p) (x y : I → X)
    (h : inspect m p x = inspect m p y) : ask m t x = ask m t y := by
  induction t generalizing x y with
  | finish f => simp only [ask,h]
  | more a b ih =>
    rw [ask,ask,h]
    exact ih _ _ _ (contact m p x y h _)

def put (p : I) (z : I → X) (x : X) (i : I) := if i = p then x else z i
theorem lifted (m : Device X) (p : I) (z : I → X) (x y : X) (h : m.showV x = m.showV y) :
    inspect m p (put p z x) = inspect m p (put p z y) := by
  refine Prod.ext ?_ ?_
  · simp [inspect,put,h]
  · funext i
    simp [inspect,put,i.property]

def allTests (p : I) (z : I → Big) (i : Input) (t : Test I Big Bool p) :=
  ask (enlarged 3) t (put p z (mix i.1 i.2))

theorem constant (p : I) (z : I → Big) (i j : Input) :
    allTests p z i = allTests p z j := by
  funext t
  exact adaptive _ t _ _ (lifted _ p z _ _ rfl)

theorem neither (p : I) (z : I → Big) :
    ¬ Decode (allTests p z) bit1 ∧ ¬ Decode (allTests p z) bit2 := by
  constructor <;> intro d <;>
    exact Bool.noConfusion ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d
      (false,0) (false,1) (constant p z _ _))

abbrev Trial := Bool × Bool × Bool
def old (p : I) (z : I → Big) (t : Test I Big Bool p) (u : Trial) :=
  ask (enlarged 3) t (put p z (encode u.1 u.2.1 u.2.2))
def hit (x y : Bool) := if x = y then 1 else 0
theorem half (p : I) (z : I → Big) (t : Test I Big Bool p) (x y c : Bool) :
    hit (old p z t (x,y,c)) x + hit (old p z t (!x,!y,c)) (!x) = 1 ∧
    hit (old p z t (x,y,c)) y + hit (old p z t (!x,!y,c)) (!y) = 1 := by
  have e : old p z t (x,y,c) = old p z t (!x,!y,c) :=
    adaptive _ t _ _ (lifted _ p z _ _ rfl)
  have g : ∀ a b, hit a b + hit a (!b) = 1 := by decide
  rw [← e]
  exact ⟨g _ _,g _ _⟩
end Participation
