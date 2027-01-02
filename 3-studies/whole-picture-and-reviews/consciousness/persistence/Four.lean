import Device
namespace Four
open Device
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
abbrev D := outside
def linked := plus D d
def old := plus j e
def bare : X → X
  | (a,b,c,f,_,_) => (a,b,c,f,false,false)
def original := [A,B,C,D]
def lift (q : X) := if q = D then linked else q
abbrev clean (x : X) := pair x d = false
def outsideBit (x : X) := pair x j
def past (x : X) := pair x old
def recorded (x : X) := pair x e

theorem two_paths :
    turn A A = A ∧ turn D (plus A D) = A ∧
    outsideBit A ≠ outsideBit (plus A D) ∧
    turn linked (plus A D) = plus A d := by decide +kernel

theorem single : ∀ q ∈ original, ∀ x : X, clean x →
    clean (turn (lift q) x) ∧
    bare (turn (lift q) x) = turn q (bare x) ∧
    past (turn (lift q) x) = past x := by decide +kernel

theorem formula : ∀ x : X, recorded x = (outsideBit x ^^ past x) := by decide +kernel

theorem all_words (w : List X) (h : ∀ q ∈ w, q ∈ original) (x : X) (hx : clean x) :
    clean (run (w.map lift) x) ∧
    bare (run (w.map lift) x) = run w (bare x) ∧
    past (run (w.map lift) x) = past x := by
  induction w generalizing x with
  | nil => exact ⟨hx,rfl,rfl⟩
  | cons q w ih =>
    obtain ⟨c,b,p⟩ := single q (h q (by simp)) x hx
    obtain ⟨cw,bw,pw⟩ := ih (fun r hr => h r (List.mem_cons_of_mem q hr)) _ c
    rw [b] at bw
    exact ⟨cw,bw,pw.trans p⟩

theorem hidden : ∀ x y : X, clean x → clean y → pair x y = pair (bare x) (bare y) := by
  decide +kernel
set_option synthInstance.maxHeartbeats 2000000 in
set_option synthInstance.maxSize 1000 in
theorem reader : ∀ q : X, (∀ x : X, clean x → pair x q = past x) ↔
    q = old ∨ q = plus old d := by decide +kernel

/-- Encode even subsets of eight sites modulo complement by making site 7 zero.
The tree edges are 01,02,03,04,45,56,67 in that order. -/
def edge : X → Bool
 | (a,b,c,f,g,h) =>
   let k := g ^^ f
   let n := [a ^^ b ^^ c ^^ f,a,b,c,f ^^ h,h ^^ k,k].count true
   decide (n = 2 ∨ n = 6)

def menu := [A,B,C,linked,e,d,old]
theorem keeps : ∀ q ∈ menu, ∀ x : X, edge (turn q x) = edge x := by decide +kernel

theorem never (w : List X) (h : ∀ q ∈ w, q ∈ menu) (x : X) :
    edge (run w x) = edge x := by
  induction w generalizing x with
  | nil => rfl
  | cons q w ih =>
    change edge (run w (turn q x)) = edge x
    rw [ih (fun r hr => h r (List.mem_cons_of_mem q hr)),keeps q (h q (by simp))]

theorem blocked (w : List X) (h : ∀ q ∈ w, q ∈ menu) :
    run w linked ≠ turn j linked := by
  have eq := never w h linked
  intro bad
  rw [bad] at eq
  revert eq
  decide +kernel

def nine := [linked,e,d,old,D,old,d,e,linked]
theorem enabled : ∀ x : X, run nine x = turn j x := by decide +kernel

#print axioms two_paths
#print axioms all_words
#print axioms formula
#print axioms hidden
#print axioms reader
#print axioms never
#print axioms blocked
#print axioms enabled
end Four
