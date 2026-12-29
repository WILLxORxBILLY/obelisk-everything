import Std
set_option autoImplicit false
namespace Witness
variable {P X : Type}

inductive Tree (P : Type) where
  | name (p : P)
  | ask (p : P) (no yes : Tree P)

def depth : Tree P → Nat
  | .name _ => 0
  | .ask _ l r => 1 + max (depth l) (depth r)

def output (v : P → Bool) : Tree P → P
  | .name p => p
  | .ask p l r => if v p then output v r else output v l

def received (v : P → Bool) : Tree P → Bool
  | .name _ => false
  | .ask p l _ => v p || received v l

-- Include the final prediction only for the task of naming a pair.
def negative (predict : Bool) : Tree P → List P
  | .name p => if predict then [p] else []
  | .ask p l _ => p :: negative predict l

theorem bound (b : Bool) (t : Tree P) :
    (negative b t).length ≤ depth t + b.toNat := by
  induction t with
  | name p => cases b <;> simp [negative,depth,Bool.toNat]
  | ask p l r il _ =>
    simp only [negative,List.length_cons,depth]
    omega

theorem along (v : P → Bool) (b : Bool) (t : Tree P)
    (h : if b then v (output v t)=true else received v t=true) :
    ∃ p ∈ negative b t, v p=true := by
  induction t with
  | name p => cases b <;> simp_all [output,received,negative]
  | ask p l r il _ =>
    by_cases e : v p=true
    · exact ⟨p,by simp [negative],e⟩
    obtain ⟨q,m,y⟩ := il (by simpa [output,received,e] using h)
    exact ⟨q,List.mem_cons_of_mem _ m,y⟩

def scan (last : P) : List P → Tree P
  | [] => .name last
  | a::as => .ask a (scan last as) (.name a)

theorem length (last : P) (ps : List P) :
    depth (scan last ps)=ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [scan,depth,ih,Nat.add_comm]

theorem upper (v : P → Bool) (last : P) (ps : List P) :
    (received v (scan last ps)=true ↔ ∃ p ∈ ps, v p=true) ∧
    (v (output v (scan last ps))=true ↔ ∃ p ∈ last::ps, v p=true) := by
  induction ps with
  | nil => simp [scan,received,output]
  | cons p ps ih =>
    by_cases e : v p=true
    · simp [scan,received,output,e]
    · simp [scan,received,output,e,ih.1,ih.2]

#print axioms bound
#print axioms along
#print axioms length
#print axioms upper
end Witness
