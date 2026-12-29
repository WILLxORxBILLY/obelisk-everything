import Recover
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}

def Space (U : P n → P n) (v : P n) := ∃ x, Row D v (delta U x)
def Fixed (U : P n → P n) (x : P n) := Row D (U x) x
local notation "W" => Space D
local notation "K" => Fixed D
def Rich (U : P n → P n) := ∃ u v, W U u ∧ W U v ∧ B u v = true
def EqualSpace (U V : P n → P n) := ∀ w, W U w ↔ W V w
def sub (U V : P n → P n) := ∀ w, W U w → W V w

-- An orientation query on positive pairs of displacements. The requested
-- value at (u,v) is B(u,x) for ANY x with displacement v.
def Agree (U V : P n → P n) := ∀ u x y, W U u → W V u →
  Row D (delta U x) (delta V y) → B u (delta U x) = true → B u x = B u y

theorem mem (U : P n → P n) (x) : W U (delta U x) := ⟨x,fun _ => rfl⟩

theorem transfer (e : Row D u v) (h : W U u) : W U v := by
  obtain ⟨x,w⟩ := h
  exact ⟨x,fun r => (e r).symm.trans (w r)⟩

theorem same_delta (e : Same D U V) (x) : Row D (delta U x) (delta V x) := by
  intro r; rw [delta,delta,Routing.addR,Routing.addR,e]

theorem same_space (e : Same D U V) : EqualSpace D U V := by
  intro w
  exact ⟨fun ⟨x,h⟩ => ⟨x,fun r => (h r).trans (same_delta D e x r)⟩,
    fun ⟨x,h⟩ => ⟨x,fun r => (h r).trans (same_delta D e x r).symm⟩⟩

theorem mix (u v t : P n) : (u +ₒ v) +ₒ (u +ₒ t) = v +ₒ t := by
  funext i
  simp only [otherProfile]
  cases u i <;> cases v i <;> cases t i <;> rfl

theorem back_delta (e : Row D (delta U x) (delta V x)) : Row D (U x) (V x) := by
  intro r
  have f := e r
  rw [delta,delta,Routing.addR,Routing.addR] at f
  exact Bool.xor_right_inj.mp f

include sym
theorem closed (k : Keeps D U) (h : W U u) (l : W U v) : W U (u +ₒ v) := by
  obtain ⟨x,i⟩ := h
  obtain ⟨y,j⟩ := l
  exact ⟨x +ₒ y,fun r => by rw [delta_add D sym k,Routing.addR,Routing.addR,i,j]⟩

theorem stable (k : Keeps D U) (h : W U u) (e : Row D (delta U x) (delta U y)) :
    B u x = B u y := by
  obtain ⟨t,l⟩ := h
  rw [side D sym l,side D sym l,transport D k,transport D k,e]

theorem split (k : Keeps D U) (x y : P n) :
    xor (B (delta U x) y) (B (delta U y) x) = B (delta U x) (delta U y) := by
  rw [delta,delta,Routing.add,Routing.add,Routing.add,Routing.addR,Routing.addR,
      k x y,pairD_symm D sym y x,pairD_symm D sym (U y) x]
  cases B x y <;> cases B (U x) y <;> cases B x (U y) <;> rfl

theorem kernel (k : Keeps D U) :
    K U x ↔ ∀ w, W U w → B w x = false := by
  constructor
  · rintro h _ ⟨y,e⟩
    rw [side D sym e,transport D k,delta,Routing.addR,h,Bool.xor_self]
  · intro h r
    obtain ⟨z,j⟩ := onto D k r
    have g := h _ (mem D U z)
    rw [transport D k,delta,Routing.addR] at g
    rw [side D sym j, side D sym j]
    cases i : B (U z) x <;> cases j : B (U z) (U x) <;> simp [i,j] at g ⊢

theorem zero (k : Keeps D U) : W U Z := by
  exact transfer D (by intro r; rw [Routing.addR,Bool.xor_self,zero_read]) (closed D sym k (mem D U Z) (mem D U Z))

-- Construct a separating probe by eliminating one silent constraint at a time.
theorem separate (k : Keeps D U) (xs : List (P n)) (xsW : ∀ w ∈ xs, W U w)
    (miss : ¬ W U a) : ∃ z, B a z = true ∧ ∀ w ∈ xs, B w z = false := by
  induction xs generalizing a with
  | nil =>
    have ne : ¬ Row D Z a := fun e => miss (transfer D e (zero D sym k))
    obtain ⟨z,e⟩ := Classical.not_forall.mp ne
    rw [zero_read,pairD_symm D sym z a] at e
    exact ⟨z,by cases i : B a z <;> simp [i] at e ⊢,by simp⟩
  | cons w t ih =>
    have i := xsW w List.mem_cons_self
    have j : ∀ y ∈ t, W U y := fun _ l => xsW _ (List.mem_cons_of_mem _ l)
    have m : ¬ W U (w +ₒ a) := by
      intro h
      have z := closed D sym k i h
      rw [Activity.cancel] at z
      exact miss z
    obtain ⟨r,p,g⟩ := ih j miss
    obtain ⟨s,q,f⟩ := ih j m
    rw [Routing.add] at q
    cases l : B w r with
    | false => exact ⟨r,p,by simpa using And.intro l g⟩
    | true =>
      cases v : B w s with
      | false => exact ⟨s,by simpa [v] using q,by simpa using And.intro v f⟩
      | true =>
        have e : B a s = false := by simpa [v] using q
        refine ⟨r +ₒ s,by rw [Routing.addR,p,e];rfl,?_⟩
        intro b z
        rcases List.mem_cons.mp z with rfl|z
        · rw [Routing.addR,l,v];rfl
        · rw [Routing.addR,g _ z,f _ z];rfl

theorem dual (k : Keeps D U) :
    ¬ W U a ↔ ∃ z, K U z ∧ B a z = true := by
  constructor
  · intro h
    obtain ⟨xs,all⟩ := all_profiles n
    obtain ⟨z,p,i⟩ := separate D sym k (xs.map (delta U))
      (by intro w j; obtain ⟨x,_,rfl⟩ := List.mem_map.mp j; exact mem D U x) h
    refine ⟨z,(kernel D sym k).mpr ?_,p⟩
    rintro w ⟨x,e⟩
    rw [side D sym e]
    exact i _ (List.mem_map.mpr ⟨x,all x,rfl⟩)
  · rintro ⟨z,f,p⟩ i
    rw [(kernel D sym k).mp f _ i] at p
    contradiction
end Ledger
#print axioms Ledger.mem
#print axioms Ledger.transfer
#print axioms Ledger.same_delta
#print axioms Ledger.same_space
#print axioms Ledger.mix
#print axioms Ledger.back_delta
#print axioms Ledger.closed
#print axioms Ledger.stable
#print axioms Ledger.split
#print axioms Ledger.kernel
#print axioms Ledger.zero
#print axioms Ledger.separate
#print axioms Ledger.dual
