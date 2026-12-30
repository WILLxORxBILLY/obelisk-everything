import PairFamily

namespace Passage.Promise.Tags
open Cap PairFamily
set_option autoImplicit false
variable {p n m : Nat}

def form (a : Word p) (b : Bool) : Input 0 1 :=
  sample (m:=0) a (fun _ => false) (fun _ => b)

def lastBit (p : Nat) (F : Input 0 1) :=
  panel 1 (F.val.drop p) 0

def D (e : Fin (n+1) ≃ Word p) (F G : Input 0 1) :=
  lastBit p F && decide (e.symm (panel p F.val) < e.symm (panel p G.val))

theorem supplied (a : Word p) (b : Bool) (y z : Word 1) :
    (Sat (form a b).val y z ↔ y = fun _ => b) ∧
    (form a b).val.length = p+1 ∧ answer (form a b) 0 = b :=
  ⟨sat_code .., size .., congrFun (sample_answer ..) 0⟩

theorem read (e : Fin (n+1) ≃ Word p) (i j : Fin (n+1)) (b h : Bool) :
    D e (form (e i) b) (form (e j) h) = (b && decide (i < j)) := by
  have unit (a : Word p) : lastBit p (form a b) = b := by
    unfold lastBit form sample code
    change panel 1 ((block (l:=1) (k:=0) a ++ _).drop p) 0 = b
    have x := List.drop_left (l₁:=block (l:=1) (k:=0) a)
      (l₂:=block (w:=0) (fun _ => false) ++ units (fun _ => b))
    have le : (block (l:=1) (k:=0) a).length = p := by simp [block]
    rw [le] at x
    rw [x]
    rfl
  rw [D,unit]
  simp only [form,sample,code,read_block,Equiv.symm_apply_apply]

theorem triangle (e : Fin (n+1) ≃ Word p) (i j : Fin n) :
    let col := form (e j.succ) false
    D e (form (e i.castSucc) true) col ≠ D e (form (e i.castSucc) false) col ↔ i ≤ j := by
  simp only [read,Bool.true_and,Bool.false_and,ne_eq,Bool.not_eq_false,decide_eq_true_eq]
  change i.val < j.val + 1 ↔ i.val ≤ j.val
  omega

def record (e : Fin (n+1) ≃ Word p) (a : Fin (m+1) → Fin (n+1)) (x : Alphabet m) :=
  fun i j => D e (form (e (a i)) (x i)) (form (e (a j)) (x j))
def relative (x : Alphabet m) := fun i j => x i ^^ x j

theorem tie (e : Fin (n+1) ≃ Word p) (i : Fin (n+1)) (x : Alphabet m) :
    record e (fun _ => i) x = fun _ _ => false := by
  funext a b
  simp [record,read]

theorem complements (x y : Alphabet m) :
    relative x = relative y ↔ ∃ b, y = shift x b := by
  rw [← same]
  constructor
  · intro h
    funext f
    exact congrFun (congrFun h (f 0)) (f 1)
  · intro h
    funext i j
    exact congrFun h (fun a => if a = 0 then i else j)

theorem gate (a b l : Bool) :
    (l ^^ ((a ^^ b) && (b ^^ l))) = (if a = b then l else b) := by
  decide +kernel +revert

#print axioms supplied
#print axioms read
#print axioms triangle
#print axioms tie
#print axioms complements
#print axioms gate
end Passage.Promise.Tags
