import LowerGate
open Preservation ObeliskDictionary
namespace Price
variable {n : Nat} {ι : Type}
local notation "Z" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

variable {L K V : List (P n)} {a b : Wire n} {d : P n}
variable {S : Bank n} {o : ι → Wire n}

-- One comparison or a growing OR of them. The implementation below
-- uses XOR, AND and sharing, without an input constant.
def flag (a : Wire n) : List (Wire n) → Wire n
  | [] => a
  | b::w => flag (fun x => a x || b x) w

def masked (q b : Wire n) : Wire n := fun x => q x && b x

theorem ORstep (l : Free S a) (r : Free S b) :
    Free (extend S a b) (fun x => a x || b x) := by
  have e : (fun x => a x || b x) =
      (fun x => (a x ^^ b x) ^^ (a x && b x)) := by
    funext x; cases a x <;> cases b x <;> rfl
  rw [e]
  exact .sum (.sum (liftFree l) (liftFree r)) (.given (.inr rfl))

theorem masks {q : Wire n} (h : Free S q) (v : List (Wire n))
    (g : ∀ a ∈ v, Free S a)
    (goal : ∀ i, Free S (o i) ∨ ∃ a ∈ v, o i = masked q a) :
    Program S v.length o := by
  induction v generalizing S with
  | nil =>
    exact .out fun i => (goal i).resolve_right (by simp)
  | cons a v ih =>
    have f := g a List.mem_cons_self
    refine .pay h f (ih (liftFree h) (fun y m => liftFree (g y (List.mem_cons_of_mem _ m))) ?_)
    intro i
    rcases goal i with k|⟨b,j,e⟩
    · exact .inl (liftFree k)
    rcases List.mem_cons.mp j with rfl|l
    · exact .inl (.given (.inr e))
    · exact .inr ⟨b,l,e⟩

theorem upper (a : Wire n) (u v : List (Wire n)) (h : Free S a)
    (f : ∀ b ∈ u, Free S b) (g : ∀ b ∈ v, Free S b)
    (goal : ∀ i, Free S (o i) ∨ ∃ b ∈ v, o i = masked (flag a u) b) :
    Program S (u.length + v.length) o := by
  induction u generalizing S a with
  | nil => rw [List.length_nil,Nat.zero_add];exact masks h v g goal
  | cons b u ih =>
    have r := f b List.mem_cons_self
    rw [List.length_cons,Nat.succ_add]
    refine .pay h r (ih _ (ORstep h r) (fun i j => liftFree (f i (List.mem_cons_of_mem _ j)))
      (fun i j => liftFree (g i j)) ?_)
    intro i
    exact (goal i).imp liftFree id

theorem flag_zero (x : P n) (a : Wire n) (u : List (Wire n)) :
    flag a u x = false ↔ ∀ b ∈ a::u, b x = false := by
  induction u generalizing a with
  | nil => simp [flag]
  | cons b u ih => simp [flag,ih,and_assoc]

def Match (u : List (Wire n)) (x y : P n) := ∀ f ∈ u, f x = f y

theorem mask_exact (x y : P n) (a : Wire n) (u v : List (Wire n)) :
    Match ((a::u) ++ v.map (masked (flag a u))) x y ↔
      (flag a u x = false ∧ flag a u y = false) ∨ Match ((a::u) ++ v) x y := by
  have eq (e : Match (a::u) x y) : flag a u x = flag a u y := by
    have l : flag a u x = false ↔ flag a u y = false := by
      rw [flag_zero,flag_zero]
      exact forall_congr' fun f => forall_congr' fun h => by rw [e f h]
    cases s : flag a u x <;> cases t : flag a u y <;> simp_all
  have split (w) : Match ((a::u) ++ w) x y ↔ Match (a::u) x y ∧ Match w x y := by
    simp only [Match,List.forall_mem_append]
  rw [split,split]
  constructor
  · rintro ⟨l,r⟩
    cases g : flag a u x with
    | false => exact .inl ⟨rfl,(eq l).symm.trans g⟩
    | true =>
      refine .inr ⟨l,fun f h => ?_⟩
      have k := r (masked (flag a u) f) (List.mem_map.mpr ⟨_,h,rfl⟩)
      simpa only [masked,← eq l,g,Bool.true_and] using k
  · rintro (⟨h,k⟩|⟨l,r⟩)
    · refine ⟨fun f m => ((flag_zero _ _ _).mp h f m).trans ((flag_zero _ _ _).mp k f m).symm,?_⟩
      intro g m
      obtain ⟨f,_,rfl⟩ := List.mem_map.mp m
      simp [masked,h,k]
    · refine ⟨l,?_⟩
      intro g m
      obtain ⟨f,t,rfl⟩ := List.mem_map.mp m
      simp [masked,eq l,r f t]

end Price
#print axioms Price.ORstep
#print axioms Price.masks
#print axioms Price.upper
#print axioms Price.flag_zero
#print axioms Price.mask_exact
