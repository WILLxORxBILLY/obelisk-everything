import Mathlib.Data.Nat.Basic
set_option autoImplicit false
namespace Repair

inductive Tree where
  | tip (c : Nat)
  | node (c : Nat) (l r : Tree)

def cap : Tree → Nat
  | .tip c | .node c _ _ => c

def size : Tree → Nat
  | .tip _ => 1
  | .node _ l r => size l + size r

def OK : Tree → Prop
  | .tip c => c ≤ 1
  | .node c l r => OK l ∧ OK r ∧ cap l + cap r ≤ c ∧ c ≤ size l + size r

def reserve (t : Tree) := size t - cap t

def address : Tree → List Bool → Option Nat
  | .tip c, [] => if c = 1 then some 0 else none
  | .node _ l _, false :: x => address l x
  | .node _ l r, true :: x => (address r x).map (cap l + ·)
  | _, _ => none

def lookup : Tree → Nat → Option (List Bool)
  | .tip c, i => if c = 1 ∧ i = 0 then some [] else none
  | .node _ l r, i =>
    if i < cap l then (lookup l i).map (false :: ·)
    else (lookup r (i - cap l)).map (true :: ·)

theorem roundTrip (t : Tree) (h : OK t) (x : List Bool) (i : Nat)
    (e : address t x = some i) : i < cap t ∧ lookup t i = some x := by
  induction t generalizing x i with
  | tip c =>
    cases x with
    | nil =>
      simp [address] at e
      obtain ⟨rfl,rfl⟩ := e
      simp [cap,lookup]
    | cons => simp [address] at e
  | node c l r il ir =>
    obtain ⟨hl,hr,below,_⟩ := h
    cases x with
    | nil => simp [address] at e
    | cons b xs =>
      cases b with
      | false =>
        obtain ⟨hi,he⟩ := il hl xs i e
        exact ⟨by simp only [cap]; omega,by simp [lookup,hi,he]⟩
      | true =>
        simp [address] at e
        obtain ⟨j,hj,rfl⟩ := e
        obtain ⟨hi,he⟩ := ir hr xs j hj
        exact ⟨by change cap l + j < c; omega,by simp [lookup,he]⟩

def freeLeaf : Tree → Nat → List Bool
  | .tip _, _ => []
  | .node _ l r, i =>
    if i < reserve l then false :: freeLeaf l i
    else true :: freeLeaf r (i - reserve l)

def index : Tree → List Bool → Nat
  | .node _ l _, false :: x => index l x
  | .node _ l r, true :: x => reserve l + index r x
  | _, _ => 0

theorem freeRoundTrip (t : Tree) (h : OK t) (i : Nat) (hi : i < reserve t) :
    index t (freeLeaf t i) = i ∧ address t (freeLeaf t i) = none := by
  induction t generalizing i with
  | tip c =>
    simp only [reserve,size,cap] at hi
    have h0 : c = 0 := by omega
    have h1 : i = 0 := by omega
    simp [freeLeaf,index,address,h0,h1]
  | node c l r il ir =>
    obtain ⟨hl,hr,below,_⟩ := h
    have hcap : reserve (.node c l r) ≤ reserve l + reserve r := by
      change size l + size r - c ≤ size l - cap l + (size r - cap r)
      omega
    by_cases he : i < reserve l
    · obtain ⟨a,b⟩ := il hl i he
      simp [freeLeaf,he,index,address,a,b]
    · have hm : i - reserve l < reserve r := by omega
      obtain ⟨a,b⟩ := ir hr (i-reserve l) hm
      simp [freeLeaf,he,index,address,a,b]
      omega

theorem relocate {i t u n : Nat} (ht : t ≤ i) (hu : i < u) (hn : u ≤ n) :
    i - t < n - t := by omega

theorem swaps {X : Type} (mate : X → Option X)
    (sym : ∀ x y, mate x = some y → mate y = some x)
    (x : X) : let move := fun z => (mate z).getD z
              move (move x) = x := by
  dsimp
  cases h : mate x with
  | none => simp [h]
  | some y => simp [sym x y h]

#print axioms roundTrip
#print axioms freeRoundTrip
#print axioms relocate
#print axioms swaps
end Repair
