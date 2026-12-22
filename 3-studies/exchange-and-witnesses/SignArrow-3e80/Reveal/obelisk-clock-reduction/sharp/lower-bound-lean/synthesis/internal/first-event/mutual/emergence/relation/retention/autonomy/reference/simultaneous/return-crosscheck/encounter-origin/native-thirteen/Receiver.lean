import Ancestor

namespace Receiver
open BoundaryFoundation EncounterOrigin OriginInterval Relational Catalog
open CommonOnly (aa bb abab I)
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000
set_option synthInstance.maxSize 1900

-- The two bits of each entry give the responses to A and B, respectively.
abbrev D := Fin 4
structure Rule where
  e : D
  o : D
  s : D
  E : D
  O : D
  S : D
  deriving DecidableEq
def first : Rule := ⟨1,2,3,3,3,3⟩
def second : Rule := ⟨2,3,0,0,2,0⟩
abbrev Point := Q × Bool
def home : Point := (0,false)
def odd (q : Q) : Bool := q==1 || q==2 || q==5 || q==6
def pair (r : Rule) (m p s : Bool) : D :=
  if m then (if p then r.O else if s then r.S else r.E)
  else (if p then r.o else if s then r.s else r.e)
def send (d : D) (c : Bool) : Bool := if c then d.val.testBit 1 else d.val.testBit 0
def response (r : Rule) (z : Point) (c : Bool) := send (pair r z.2 (odd z.1) (z.1==4)) c
def shift (q : Q) (c : Bool) : Q := match q.val with
  | 0 => if c then 2 else 1
  | 1 => if c then 3 else 4
  | 2 => if c then 4 else 7
  | 3 => if c then 5 else 2
  | 4 => if c then 6 else 5
  | 5 => if c then 7 else 0
  | 6 => if c then 0 else 3
  | _ => if c then 1 else 6
theorem multiplication : ∀ q c, shift q c=mul q (gen c) := by decide +kernel
def move (r : Rule) (z : Point) (c : Bool) : Point := (shift z.1 c,response r z c)
def atWord (r : Rule) (w : W) := w.foldl (move r) home
theorem snoc (r : Rule) (w : W) (c : Bool) : atWord r (w++[c])=move r (atWord r w) c := by
  simp only [atWord,List.foldl_append,List.foldl_cons,List.foldl_nil]
theorem product (r : Rule) (w : W) : (atWord r w).1=code w := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [snoc,BoundaryFoundation.join]
    simp only [move,multiplication,ih,BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]

theorem predicts (r : Rule) (u v : W) :
    Future (atWord r) u=Future (atWord r) v ↔ atWord r u=atWord r v := by
  refine ⟨BoundaryFoundation.now,fun e => ?_⟩
  funext t
  simp only [Future,atWord,List.foldl_append,show u.foldl (move r) home=v.foldl (move r) home from e]

def Square (r : Rule) := ∀ w, atWord r (w++aa)=atWord r (w++bb)
def Active (r : Rule) := ∃ b : Bool, (∃ u, atWord r u=(0,b)) ∧ (∃ v, atWord r v=(4,b)) ∧
  response r (0,b) true ≠ response r (4,b) true
def Class (r : Rule) := r=first ∨ r=second
def probes : List W := [[],[false],[true],aa,[false,true],[true,false],
  [false,false,false],[false,false,true],[false,true,false],[true,false,true]]
def tests (r : Rule) := probes.all fun w =>
  let z := atWord r w
  response r (move r z false) false == response r (move r z true) true
theorem tested (r : Rule) (h : Square r) : tests r=true := by
  apply List.all_eq_true.mpr
  intro w _
  have eq := congrArg Prod.snd (h w)
  simp only [aa,bb,atWord,List.foldl_append,List.foldl_cons,List.foldl_nil] at eq
  exact beq_iff_eq.mpr eq
def sensitive (r : Rule) (m : Bool) := response r (0,m) true != response r (4,m) true
def member (k : Nat) (z : Point) := k.testBit (2*z.1.val + z.2.toNat)
def Safe (r : Rule) (k : Nat) := member k home=true ∧
  (∀ q : Q, ∀ b : Bool, member k (q,b)=true → ∀ c, member k (move r (q,b) c)=true) ∧
  (∀ b : Bool, member k (0,b)=true → member k (4,b)=true → sensitive r b=false)
theorem guard {r : Rule} {k : Nat} (safe : Safe r k) : ¬ Active r := by
  have mem (w : W) : member k (atWord r w)=true := by
    induction w using List.reverseRecOn with
    | nil => exact safe.1
    | append_singleton w c ih =>
      rw [snoc]
      exact safe.2.1 _ _ ih c
  rintro ⟨b,⟨u,hu⟩,⟨v,hv⟩,neq⟩
  have mu:=mem u
  have mv:=mem v
  rw [hu] at mu
  rw [hv] at mv
  exact (by decide : true ≠ false) (
    (show sensitive r b=true from bne_iff_ne.mpr neq).symm.trans     (safe.2.2 b mu mv))
end Receiver
