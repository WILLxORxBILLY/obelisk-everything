import Orientation
import Obelisk.Recovery

/-! Two allowed components, serial gluing, and existential loop closure.
No summary alphabet, register, or update law is postulated. -/
namespace TwistStudy.Memory
open Bond Context
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
abbrev E := Fin 8
abbrev Word := List Bool
def part (b : Bool) : Rel := if b then square 1 else slip markBit
def net : Word → Rel
  | [] => Bond.graph id
  | b::w => join (part b) (net w)
def Shut (w : Word) := ∃ x, net w x x

-- Index i+4e represents r^i M^e, in traversal order. r = MS.
def prod (t : Bool) (a b : E) : E :=
  let i := a.val % 4
  let j := b.val % 4
  let p := a.val / 4
  let q := b.val / 4
  ⟨((i + (if p = 0 then j else 4-j) + (if t then 2*p*q else 0)) % 4 +
    4*((p+q)%2))%8, Nat.mod_lt _ (by decide)⟩
abbrev D := prod false
abbrev H := prod true
def word (a : E) : Word :=
  (List.replicate (a.val%4) [false,true]).flatten ++ (if a.val < 4 then [] else [false])
def letter (b : Bool) : E := if b then 7 else 4
def code : Word → E
  | [] => 0
  | b::w => D (letter b) (code w)
theorem words : ∀ a, code (word a) = a := by decide +kernel
theorem assoc : ∀ t a b c, prod t (prod t a b) c = prod t a (prod t b c) := by decide +kernel
theorem concat (u v : Word) : code (u++v) = D (code u) (code v) := by
  induction u with
  | nil => exact (by decide : ∀ a, a = D 0 a) _
  | cons b u ih => simp only [List.cons_append,code,ih,D,assoc]

def act (a : E) (v : Rec) : Rec :=
  let u := (List.replicate (a.val%4) true).foldl
    (fun x _ => shear true (plusR x markBit)) v
  if a.val < 4 then u else plusR u markBit

theorem actual (w : Word) (u v : Rec) : net w u v ↔ v = act (code w) u := by
  induction w generalizing u with
  | nil => rfl
  | cons b w ih =>
    have step : ∀ b a x y, act a (if b then shear true (x,y) else plusR (x,y) markBit) =
        act (D (letter b) a) (x,y) := by decide +kernel
    cases b <;> simp [net,part,join,slip_law,square_law,ih,code]
    · exact iff_of_eq (congrArg (fun x => v = x) (step false (code w) u.1 u.2))
    · exact iff_of_eq (congrArg (fun x => v = x) (step true (code w) u.1 u.2))

theorem central_sign (u : Rec) :
    net [false,true,false,true] u = fun v => v = plusR u signBit := by
  funext v; apply propext; rw [actual]
  have h : ∀ x y, act (code [false,true,false,true]) (x,y) = plusR (x,y) signBit := by decide
  rw [h]

def yes (a : E) := (a == 0 || a == 5 || a == 7)
def ask (a c : E) := yes (D a c)
theorem closure (w : Word) : Shut w ↔ yes (code w) = true := by
  simp only [Shut,actual,Prod.exists]
  exact (by decide +kernel : ∀ a, (∃ x y, (x,y) = act a (x,y)) ↔ yes a = true) _
theorem context (l u r : Word) :
    Shut (l++u++r) ↔ ask (code u) (D (code r) (code l)) = true := by
  rw [closure,concat,concat]
  exact (by decide +kernel : ∀ a b c, yes (D (D a b) c) = true ↔ ask b (D c a) = true) _ _ _

def Same (u v : Word) := ∀ l r, Shut (l++u++r) ↔ Shut (l++v++r)
theorem distinguish : ∀ a b, (∀ c, ask a c = true ↔ ask b c = true) → a = b := by decide +kernel
theorem quotient (u v : Word) : Same u v ↔ code u = code v := by
  constructor
  · intro h
    apply distinguish; intro c
    have e := h [] (word c)
    rwa [context,context,words,code,show D c 0 = c from (by decide : ∀ x, D x 0 = x) c] at e
  · intro e l r; rw [context,context,e]

def Enough {A : Type} (read : Word → A) := ∀ u v, read u = read v → Same u v
theorem minimum {A : Type} (read : Word → A) :
    Enough read ↔ ∃ decode : {y // ∃ w, read w = y} → E,
      ∀ w, decode ⟨read w,w,rfl⟩ = code w := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [Enough,quotient]
theorem eight {A : Type} (read : Word → A) (h : Enough read) :
    ∀ a b, read (word a) = read (word b) → a = b := by
  intro a b e
  simpa only [words] using (quotient _ _).mp (h _ _ e)
theorem attained : Enough code := fun u v => (quotient u v).mpr

#print axioms actual
#print axioms central_sign
#print axioms quotient
#print axioms minimum
#print axioms eight
#print axioms attained
end TwistStudy.Memory
