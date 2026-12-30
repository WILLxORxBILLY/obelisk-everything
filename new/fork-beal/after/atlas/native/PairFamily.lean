import Local

/- A fixed finite family at every positive list length. The panel is a
   total syntactic question on the whole promise, including the padded inputs.
   Label recovery claims are restricted to the indicated subfamily. -/
namespace Passage.Promise.PairFamily
open Cap Packet
set_option autoImplicit false

variable {m : Nat}

def F (b : Bool) : Input 0 1 :=
  sample (w:=0) (m:=0) (fun _ => false) (fun _ => false) (fun _ => b)
def G (b : Bool) : Input 0 1 :=
  sample (w:=1) (m:=0) (fun _ => false) (fun _ => false) (fun _ => b)

def signed (x : Alphabet m) : Batch m := ⟨1, F ∘ x⟩
def padded (x : Alphabet m) : Batch m := ⟨1, G ∘ x⟩
def first {l : Nat} (x : Input 0 l) : Bool := panel 1 x.val 0
def pair (x : Batch 1) := first (x.2 0) ^^ first (x.2 1)
def anchored (x : Batch m) := (observe pair x,first (x.2 0) ^^ first (F false))

theorem solutions (b : Bool) (u z : Word 1) :
    (Sat (F b).val u z ↔ u = fun _ => b) ∧
    (Sat (G b).val u z ↔ u = fun _ => b) :=
  ⟨sat_code ..,sat_code ..⟩

theorem targets (x : Alphabet m) : bits (signed x) = x ∧ bits (padded x) = x := by
  constructor <;> funext i <;> simp [bits, signed, padded, F, G, sample_answer]

theorem signed_pair (x : Alphabet m) (f : Fin 2 → Fin (m+1)) :
    observe pair (signed x) f = (x (f 0) ^^ x (f 1)) := rfl

theorem padded_pair (x : Alphabet m) (f : Fin 2 → Fin (m+1)) :
    observe pair (padded x) f = false := rfl

def shift (x : Alphabet m) (d : Bool) : Alphabet m := fun i => x i ^^ d

theorem same (x y : Alphabet m) :
    observe pair (signed x) = observe pair (signed y) ↔ ∃ d, y = shift x d := by
  constructor
  · intro h
    refine ⟨x 0 ^^ y 0,?_⟩
    funext i
    have e := congrFun h (fun j => if j = 0 then i else 0)
    change (x i ^^ x 0) = (y i ^^ y 0) at e
    have p (a b c d : Bool) : (a ^^ b) = (c ^^ d) → c = (a ^^ (b ^^ d)) := by
      decide +kernel +revert
    exact p _ _ _ _ e
  · rintro ⟨d,rfl⟩
    funext f
    have p (a b c : Bool) : (a ^^ b) = ((a ^^ c) ^^ (b ^^ c)) := by
      decide +kernel +revert
    exact p _ _ d

theorem distinct (x : Alphabet m) : Function.Injective (shift x) := by
  intro d e h
  have p (a b c : Bool) : (a ^^ b) = (a ^^ c) → b = c := by decide +kernel +revert
  exact p (x 0) d e (congrFun h 0)

theorem singleton (m : Nat) :
    Function.Injective (fun x : Alphabet m => anchored (signed x)) := by
  intro x y e
  obtain ⟨d,rfl⟩ := (same x y).mp (congrArg Prod.fst e)
  have z := congrArg Prod.snd e
  change (x 0 ^^ false) = ((x 0 ^^ d) ^^ false) at z
  have p (a b : Bool) : (a ^^ false) = ((a ^^ b) ^^ false) → b = false := by decide +kernel +revert
  have eq := p _ _ z
  funext i
  simp [eq,shift]

theorem full_even_with_anchor (m : Nat) :
    Full (fun x : Alphabet m => anchored (padded x)) (fun x => bits (padded x)) :=
  ⟨(fun _ => false,false),fun x => ⟨x,rfl,(targets x).2⟩⟩

#print axioms solutions
#print axioms targets
#print axioms signed_pair
#print axioms padded_pair
#print axioms same
#print axioms distinct
#print axioms singleton
#print axioms full_even_with_anchor
end Passage.Promise.PairFamily
