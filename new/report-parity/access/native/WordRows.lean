import WordCert

namespace WordRows
open Cert_Word ObeliskDictionary
set_option autoImplicit false
abbrev P := Fin 5 → Bool

def pack (m : P) := (List.finRange 5).foldl
  (fun a i => if m i then a + 2^i.val else a) 0

-- The old input x stays fixed. Only the target y moves.
def actor (x : P) : Nat → P
  | 0 => atomProfile 0
  | 1 => atomProfile 1
  | 2 => atomProfile 2
  | 3 => atomProfile 3
  | 4 => atomProfile 4
  | _ => x

def run (word : List Nat) (x : P) : P :=
  word.foldl (fun y i => turnProfile modelD (actor x i) y) (atomProfile 0)

-- A,B,C,D,E are 0..4. X is 5. Words are in time order.
theorem unrolled :
    case_tripleTargets = case_inputs.map (run [1,5,1,5,2,1,5,2,5,2]) ∧
    case_totalTargets = case_inputs.map (run [1,5,1,2,3,5,2,5,2,1,5]) ∧
    case_singleTargets = case_inputs.map (run [2,5,2,1,5,2,5,1,2,3,5,1]) ∧
    case_shortTargets = case_inputs.map (run [1,5,2,3,0,4,5,1,2,5]) ∧
    case_oddTargets = case_inputs.map (run [1,5,0,2,1,5,2,5]) ∧
    case_allFiveTargets = case_inputs.map (run [1,5,1,5,2,5,2,5,3,5]) :=
  by exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

def cut (is : List (Fin 5)) := case_inputs.map fun x =>
  (is.foldl (fun a i => a ^^ x i) false).toNat
def masks := case_inputs.map pack
def reached (s : P) (t : P) :=
  !pairD modelD s t || masks.contains (pack (produceProfile modelD s t))

theorem domain :
    masks = [1,2,4,8,16,3,5,9,17,6,10,18,12,20,24] ∧
    (case_inputs.all fun s => case_inputs.all (reached s)) = true ∧
    ((List.finRange 5).all fun i => (List.finRange 5).all fun j =>
      modelD i j == (i != j)) = true :=
  by decide +kernel

theorem reserved :
    read_single = cut [2] ∧ read_total = cut [0,1,2,3,4] ∧ read_triple = cut [0,3,4] :=
  by decide +kernel

theorem free :
    read_short = cut [2] ∧ read_allFive = cut [0,1,2,3,4] ∧ read_odd = cut [0,2,4] :=
  by decide +kernel

#print axioms unrolled
#print axioms domain
#print axioms reserved
#print axioms free
end WordRows
