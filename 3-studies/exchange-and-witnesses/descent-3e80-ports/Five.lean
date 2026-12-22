import Std
import Obelisk.Recovery
namespace Five
abbrev V := Fin 5
abbrev E := Fin 5
abbrev B := Bool × Bool × Bool × Bool
abbrev X := V × B
-- The minority position and the four majority high bits in increasing site order.
-- Complementing all four bits is a change of frame.
def lo (e : E) : V := if e = 4 then 2 else e
def hi (e : E) : V := if e = 4 then 4 else Fin.ofNat 5 (e.val + 1)
def legal (tri : Bool) (x : V) (e : E) : Bool :=
  (tri || e != 4) && (x == lo e || x == hi e)
def dest (x : V) (e : E) := if x = lo e then hi e else lo e
def bit (x : X) := xor x.2.1 x.2.2.1
def read (x : X) := x.1.val ≥ 2 && !(bit x)
def move (x : X) (e : E) : X :=
  let (p,a,b,c,d) := x
  let flip := p == lo e
  let data : B := match e.val with
    | 0 => (xor a flip,b,c,d)
    | 1 => (a,xor b flip,c,d)
    | 2 => (a,b,xor c flip,d)
    | 3 => (a,b,c,xor d flip)
    | _ => if flip then (a,b,!d,c) else (a,b,d,c)
  (dest p e,data)
def tag (x : X) := (x.1,bit x)
def push (s : V × Bool) (e : E) := (dest s.1 e,xor s.2 (s.1 == lo e && e.val < 2))
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000
theorem transport : ∀ p : V, ∀ a b c d : Bool, ∀ e : E,
    legal true p e = true →
    tag (move (p,a,b,c,d) e) = push (tag (p,a,b,c,d)) e := by decide +kernel
theorem stars : ∀ tri : Bool, ∀ x y : V,
    (∀ e : E, legal tri x e = legal tri y e) → x = y := by decide +kernel
def path : V → List E := fun p => if p = 0 then [0,1] else if p = 1 then [1] else []
def ask (tri : Bool) (x : X) : List E → Option Bool
| [] => some (read x)
| e::w => if legal tri x.1 e then ask tri (move x e) w else none
theorem probe : ∀ tri : Bool, ∀ p : V, ∀ a b c d : Bool,
    ask tri (p,a,b,c,d) (path p) = some (xor (!(xor a b)) (p == 1)) := by decide +kernel
theorem equiv (tri : Bool) (x y : X) :
    (∀ w, ask tri x w = ask tri y w) ↔ tag x = tag y := by
  constructor
  · intro h
    have eq : x.1 = y.1 := by
      apply stars tri
      intro e
      have he := h [e]
      cases hx : legal tri x.1 e <;> cases hy : legal tri y.1 e <;>
        simp_all only [ask,Bool.false_eq_true,↓reduceIte,reduceCtorEq]
    rcases x with ⟨p,a,b,c,d⟩
    rcases y with ⟨q,u,v,s,t⟩
    change p = q at eq
    subst q
    have hw := h (path p)
    rw [probe,probe] at hw
    change (p,xor a b) = (p,xor u v)
    cases a <;> cases b <;> cases u <;> cases v <;> cases hp : (p == 1) <;> simp_all
  · intro h w
    induction w generalizing x y with
    | nil =>
      have he : x.1 = y.1 := congrArg (fun s : V × Bool => s.1) h
      have hb : bit x = bit y := congrArg Prod.snd h
      simp only [ask,read,he,hb]
    | cons e w ih =>
      have he : x.1 = y.1 := congrArg (fun s : V × Bool => s.1) h
      simp only [ask,he]
      split
      · rename_i a
        apply ih
        have le : legal true y.1 e = true := by
          unfold legal at *
          exact (Bool.and_eq_true _ _).mpr ⟨rfl,((Bool.and_eq_true _ _).mp a).2⟩
        have lx : legal true x.1 e = true := by rw [he]; exact le
        exact (transport _ _ _ _ _ _ lx).trans ((congrArg (fun s => push s e) h).trans
          (transport _ _ _ _ _ _ le).symm)
      · rfl
theorem onto (p : V) (b : Bool) : ∃ x, tag x = (p,b) := by
  exact ⟨(p,false,b,false,false),by cases b <;> rfl⟩
theorem decoder (tri : Bool) :
    ∃ d : {y // ∃ x, ask tri x = y} → V × Bool, ∀ x, d ⟨ask tri x,x,rfl⟩ = tag x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y h => (equiv tri x y).mp (congrFun h)
end Five
#print axioms Five.equiv
#print axioms Five.onto
#print axioms Five.decoder
