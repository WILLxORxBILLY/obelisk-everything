import Signs
open Eight
namespace Rail

def H : List G := [36,96,67,99,100]
def z : G := 63
def d (u : Bool) : G := if u then 97 else 94
def turn (a x : G) := if B a x then x ^^^ a else x
def shifted (x : G) (b : Bool) := if b then x ^^^ z else x
def mask (u : Bool) (y : G) :=
  let f := turn (d u) y
  f ^^^ turn z f
def unpack (u : Bool) (y : G) := y ^^^ mask u y

-- The affine span, generated with no length bound or guard restriction.
inductive Coset : G → Prop where
  | base : Coset 128
  | add {x h : G} : Coset x → h ∈ H → Coset (x ^^^ h)

theorem left (a b x : G) : B (a ^^^ b) x = (B a x ^^ B b x) := by
  simp only [B, BitVec.getElem_xor, Bool.and_xor_distrib_right]
  have step (i j k l m : Bool) (e : i = (j ^^ k)) :
      (i ^^ (l ^^ m)) = (j ^^ l ^^ (k ^^ m)) := by rw [e,shuffle]
  repeat apply step
  rfl

theorem right (a x y : G) : B a (x ^^^ y) = (B a x ^^ B a y) := by
  simp only [B, lin, Bool.and_xor_distrib_left]
  have step (i j k l m : Bool) (e : i = (j ^^ k)) :
      (i ^^ (l ^^ m)) = (j ^^ l ^^ (k ^^ m)) := by rw [e,shuffle]
  repeat apply step
  rfl

theorem constants (u : Bool) :
    B z z = false ∧ B z (d u) = true ∧ B (d u) z = true ∧
    B z 128 = false ∧ B 128 z = false ∧ B (d u) 128 = false := by
  cases u <;> decide +kernel

theorem axis (u : Bool) {h : G} (a : h ∈ H) :
    B z h = false ∧ B h z = false ∧ B (d u) h = false := by
  simp only [H,List.mem_cons,List.not_mem_nil,or_false] at a
  rcases a with rfl|rfl|rfl|rfl|rfl <;> cases u <;> decide +kernel

theorem zero (u : Bool) {x : G} (hx : Coset x) :
    B z x = false ∧ B x z = false ∧ B (d u) x = false := by
  induction hx with
  | base => exact (constants u).2.2.2
  | add _ a ih =>
    obtain ⟨p,q,r⟩ := ih
    obtain ⟨i,j,k⟩ := axis u a
    simp [right,left,p,q,r,i,j,k]

theorem decoder (u b : Bool) {x : G} (hx : Coset x) :
    B (d u) (shifted x b) = b ∧
    mask u (shifted x b) = (if b then z else 0) ∧
    unpack u (shifted x b) = x := by
  obtain ⟨i,_,k⟩ := zero u hx
  obtain ⟨p,q,r,_⟩ := constants u
  cases b <;> simp [unpack,mask,shifted,turn,right,i,k,p,q,r]
  rw [← BitVec.xor_assoc _ _ z, BitVec.xor_self,BitVec.zero_xor]
  simp [BitVec.xor_assoc]

theorem hit (b : Bool) {x h : G} (hx : Coset x) (a : h ∈ H) :
    B (h ^^^ z) (shifted x b) = B h x ∧
    B (shifted x b) (h ^^^ z) = B x h := by
  obtain ⟨i,j,_⟩ := zero false hx
  obtain ⟨k,l,_⟩ := axis false a
  have p := (constants false).1
  cases b <;> simp [shifted,left,right,i,j,k,l,p]

theorem step (b : Bool) {x h : G} (hx : Coset x) (a : h ∈ H) :
    Coset (turn h x) ∧
    turn (h ^^^ z) (shifted x b) = shifted (turn h x) (b ^^ B h x) := by
  unfold turn
  rw [(hit b hx a).1]
  cases he : B h x <;> cases b <;>
    simp [shifted,hx,Coset.add hx a,BitVec.xor_assoc]
  rw [← BitVec.xor_assoc z h z,BitVec.xor_comm z h]
  simp [BitVec.xor_assoc]

theorem simulate (u b : Bool) {x h : G} (hx : Coset x) (a : h ∈ H) :
    unpack u (turn (h ^^^ z) (shifted x b)) = turn h x := by
  rw [(step b hx a).2]
  exact (decoder u _ (step b hx a).1).2.2
end Rail
#print axioms Rail.left
#print axioms Rail.right
#print axioms Rail.constants
#print axioms Rail.axis
#print axioms Rail.zero
#print axioms Rail.decoder
#print axioms Rail.hit
#print axioms Rail.step
#print axioms Rail.simulate

namespace Rail
def schedule (u : Bool) : List (Nat × Nat) :=
  if u then [(1,0),(4,2),(2,6),(6,3),(3,0),(3,5)]
  else [(0,1),(1,3),(4,3),(3,6),(6,2),(2,1),(1,5)]
def roots (u : Bool) : List G :=
  if u then [14,13,11,7,16,32,64,128] else [1,2,4,8,16,32,64,128]
def get (v : List G) (i : Nat) : G := v[i]?.getD 0
def install (v : List G) : List (Nat × Nat) → Option (List G)
  | [] => some v
  | (i,j) :: w =>
    if i < v.length && j < v.length && i != j && B (get v i) (get v j)
    then install (v.set j (turn (get v i) (get v j))) w
    else none

def wired (u : Bool) (v : List G) :=
  let a := (if u then [2,0,5,3,6] else [3,2,5,1,6]).map (get v)
  let ds := (if u then [1,4,5] else [0,2]).map (get v)
  a == H.map (fun h => h ^^^ z) && a.foldl (· ^^^ ·) 0 == z &&
    ds.foldl (· ^^^ ·) 0 == d u && get v 7 == 128 && get v 4 == 16

theorem rails (u : Bool) :
    (install (roots u) (schedule u)).map (wired u) = some true := by
  cases u <;> decide +kernel

theorem arbitrary (u b : Bool) {x : G} (hx : Coset x) (w : List G) (hw : ∀ h ∈ w, h ∈ H) :
    unpack u (w.foldl (fun y h => turn (h ^^^ z) y) (shifted x b)) =
      w.foldl (fun y h => turn h y) x := by
  induction w generalizing x b with
  | nil => exact (decoder u b hx).2.2
  | cons h w ih =>
    have a := hw h (List.mem_cons_self)
    simp only [List.foldl_cons,(step b hx a).2]
    exact ih _ (step b hx a).1 (fun j m => hw j (List.mem_cons_of_mem _ m))
end Rail
#print axioms Rail.rails
#print axioms Rail.arbitrary
