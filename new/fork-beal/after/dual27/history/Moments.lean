import Protected
namespace ForkBeal.Moments
set_option maxRecDepth 6000
set_option maxHeartbeats 2000000
def S (A : List Int) (j : Nat) := (A.map (fun a => a^j)).sum
def delta (A B : List Int) (j : Nat) : Int :=
  (B.length : Int)*S A j - (A.length : Int)*S B j

def splitAt (A B : List Int) (j : Nat) (d : Int) : Bool :=
  (List.range j).all (fun k => delta A B k == 0) && delta A B j == d && d != 0

theorem split4 : splitAt [0,1,2,3,4] [0,2,2,4] 4 (-24) = true := by decide +kernel

theorem split5 : splitAt [0,0,5,5,10] [-1,-1,1,1,3,3,3,4,7,8,10,10] 5 18360 = true := by
  decide +kernel

theorem split6 : splitAt [1,2,3,4,5,6,7] [1,1,2,2,2,4,4,4,4,4,6,6,6,7,7] 6 720 = true := by
  decide +kernel

theorem split7 : splitAt [0,0,14,21,42,42,56]
    [-7,-1,0,0,2,2,3,3,3,3,3,6,6,6,11,12,14,15,29,29,29,29,29,29,32,33,33,41,42,44,44,48,50,53,53,53,53,53,53,60]
    7 80647358400 = true := by decide +kernel

theorem split8 : splitAt [-14,-7,-7,0,7,7,14]
    [-16,-14,-14,-12,-12,-12,-9,-9,-8,-8,-8,-8,-8,-6,-6,-2,0,0,0,0,0,0,0,2,6,6,8,8,8,8,8,9,9,12,12,12,14,14,16]
    8 (-5926757760) = true := by decide +kernel

variable {X I J K : Type}
def bank (f : I → Wire X) : Bank X := fun u => ∃ i, f i = u

theorem unary {f : I → Wire X} (i : I) (g : Bool → Bool) :
    Free (bank f) (fun x => g (f i x)) := by
  have hu : Free (bank f) (f i) := .raw ⟨i,rfl⟩
  have he : (fun x => g (f i x)) =
      fun x => g false ^^ (if (g false ^^ g true) then f i x else false) := by
    funext x
    cases f i x <;> cases h : g false <;> cases h' : g true <;> decide
  rw [he]
  refine Free.other (.bit _) ?_
  cases h : (g false ^^ g true)
  · exact .bit _
  · exact hu

theorem lift {f : I → Wire X} {g : J → Wire X} {n : Nat} {O : K → Wire X}
    (each : ∀ i, ∃ j, ∃ b : Bool → Bool, ∀ x, f i x = b (g j x))
    (h : Can (bank f) n O) : Can (bank g) n O := by
  apply h.sub id id
  rintro _ ⟨i,rfl⟩
  obtain ⟨j,b,hb⟩ := each i
  change Free (bank g) (f i)
  rw [funext hb]
  exact unary j b

theorem price {f : I → Wire X} {g : J → Wire X} (n : Nat) (O : K → Wire X)
    (encode : ∀ j, ∃ i, ∃ b : Bool → Bool, ∀ x, g j x = b (f i x))
    (decode : ∀ i, ∃ j, ∃ b : Bool → Bool, ∀ x, f i x = b (g j x)) :
    Can (bank f) n O ↔ Can (bank g) n O :=
  ⟨lift decode, lift encode⟩

#print axioms split4
#print axioms split5
#print axioms split6
#print axioms split7
#print axioms split8
#print axioms unary
#print axioms lift
#print axioms price
end ForkBeal.Moments
