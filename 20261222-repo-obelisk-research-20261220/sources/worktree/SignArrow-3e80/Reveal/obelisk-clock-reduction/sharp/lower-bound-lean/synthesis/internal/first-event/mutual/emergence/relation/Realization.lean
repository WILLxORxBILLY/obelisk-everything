open RelationLine Endpoint Dihedral Factor Twin Extension
theorem instanceInv : Return.involutions Line.pair := fun b => (Line.perfect b).1
theorem exampleTrack : infiniteTrack Line.pair instanceInv := by
  let g := rot Line.pair instanceInv
  have add (x : Line.X) : g x = (x.1+1,x.2) := Line.shift x
  have sub (x : Line.X) : g⁻¹ x = (x.1-1,x.2) := by
    apply g.injective;rw [show g (g⁻¹ x) = x from g.apply_symm_apply x,add,sub_add_cancel]
  have formula (i : ℤ) (x : Line.X) : (g ^ i) x = (x.1+i,x.2) := by
    induction i using Int.induction_on generalizing x with
    | zero => simp
    | succ i e =>
      rw [zpow_add,zpow_one,Equiv.Perm.mul_apply,e,add]
      apply Prod.ext
      · dsimp;omega
      · rfl
    | pred i e =>
      rw [sub_eq_add_neg,zpow_add,zpow_neg g 1,zpow_one,Equiv.Perm.mul_apply,e,sub]
      apply Prod.ext
      · dsimp;omega
      · rfl
  intro x a b e
  change (g ^ a) x = (g ^ b) x at e
  rw [formula,formula] at e
  exact add_left_cancel (Prod.mk.inj e).1
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
def record (p : Config X) := Boundary.read (code p)
def mark (p : Config X) := record p = 0
def display (p : Config X) : Registers := if record p = 0 then Register.hot else blank
def pulse (p : Config X) : Sensor.S := if record p = 1 then some false else none
def turn (p : Config X) := lift F true (lift F false p)
theorem coordinate (p : Config X) : code (turn F p) = code p + 1 := forward _
theorem tick (p : Config X) : record (turn F p) = record p - 1 := by
  rw [record,coordinate,Boundary.countdown];rfl
theorem monitors (p : Config X) : display (turn F p) = gate (pulse p) (display p) := by
  unfold display pulse
  rw [tick]
  by_cases u : record p = 0
  · rw [u];rfl
  by_cases t : record p = 1
  · rw [t];rfl
  rw [ite_eq_right (show record p - 1 ≠ 0 by omega),ite_eq_right u,ite_eq_right t];rfl
theorem first (p : Config X) (l : infiniteTrack F h) :
    (¬mark p ∧ mark (turn F p)) ↔ ∃ b, (view F h p).2 = F b (view F h p).1 := by
  rw [show (∃ b, (view F h p).2 = F b (view F h p).1) ↔ code p = 0 from
    contact F h l p.1 p.2.1 p.2.2,← Boundary.contact]
  unfold mark;rw [tick];unfold record;omega
theorem neverReset (p : Config X) : mark p → mark (turn F p) := by
  unfold mark;rw [tick];omega
theorem full (x : X) (w : List Bool) :
    descends Boundary.read (eval step inv w) ↔
    Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) w) := by
  rw [fibres];unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d p q e
    simp only [Function.comp_apply,record];rw [Endpoint.words F h,Endpoint.words F h];exact d _ _ e
  · intro d i j e
    have a := d (x,false,i) (x,false,j) e
    simp only [Function.comp_apply,record] at a;rw [Endpoint.words F h,Endpoint.words F h] at a
    exact a
theorem only (x : X) (w : List Bool) :
    Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) w) ↔
      ∃ k : ℤ, 0 ≤ k ∧ ∀ z, eval step inv w z = z+k :=
  (full F h x w).symm.trans (Boundary.anyWord w)
theorem generated (x : X) :
    ∃ p q : Config X, turn F p = q ∧
      record p = 1 ∧ record q = 0 ∧
      ¬Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) [false,true]) := by
  let p : Config X := (x,false,0)
  refine ⟨p,turn F p,rfl,rfl,by rw [tick];rfl,?_⟩
  rw [← full F h x,fibres]
  exact fun f => Boundary.forbidden.2 (f 1 2 Boundary.forbidden.1)
theorem physical :
    (∀ b, Function.Involutive (lift Line.pair b) ∧ ∀ p, lift Line.pair b p ≠ p) ∧
    Function.Injective (view Line.pair instanceInv) ∧
    (∀ b p, view Line.pair instanceInv (lift Line.pair b p) =
      (Line.pair (face p.2.1 b) (view Line.pair instanceInv p).1,
       Line.pair (face p.2.1 b) (view Line.pair instanceInv p).2)) :=
  ⟨fun b => ⟨liftInv Line.pair instanceInv b,perfect Line.pair (fun a => (Line.perfect a).2) b⟩,
   embedded _ _ exampleTrack,honest _ _⟩
-- The order of the two primitive operations costs one bit at contact.
def bothOrders (b : Bool) (z : ℤ) := step (!b) (step b z)
theorem orders (z : ℤ) :
    bothOrders false z = z+1 ∧ bothOrders true z = z-1 := by
  unfold bothOrders;change -(-1-z) = _ ∧ -1- -z = _;omega
theorem selection (b : Bool) : step b 0 ≠ 0 ↔ b=false := by cases b <;> decide +kernel
theorem timing {K : Type} (r : Bool → K) :
    Return.solve (fun b => (Boundary.read 0,r b)) (fun b => Boundary.read (bothOrders b 0)) ↔
      r false ≠ r true := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f e;exact (by decide +kernel : Boundary.read (bothOrders false 0) ≠
      Boundary.read (bothOrders true 0)) (f _ _ (Prod.ext rfl e))
  · intro ne a b e
    have t := (Prod.mk.inj e).2
    have g : a=b := by cases a <;> cases b <;> first | rfl | exact (ne t).elim | exact (ne t.symm).elim
    rw [g]
theorem orderBit :
    Return.solve (fun b => (Boundary.read 0,b)) (fun b => Boundary.read (bothOrders b 0)) :=
  (timing id).mpr (by decide +kernel)
-- Stability of the domain of states alone never excludes the reverse path.
inductive Path {W : Type} (U : Bool → W → W) (P : W → Prop) : W → W → Prop where
  | nil (x) : P x → Path U P x x
  | edge (b) (x) : P x → P (U b x) → Path U P x (U b x)
  | join {x y z} : Path U P x y → Path U P y z → Path U P x z
theorem symmetric {W : Type} (U : Bool → W → W) (j : Return.involutions U) (P : W → Prop)
    {x y : W} (p : Path U P x y) : Path U P y x := by
  induction p with
  | nil x e => exact .nil x e
  | edge b x a c =>
    have t := Path.edge (U:=U) (P:=P) b (U b x) c (by rwa [j b x])
    rwa [j b x] at t
  | join _ _ i k => exact .join k i
-- Every nonconstant change of relationship in a reversible atomic selector
-- has the same order when the first selector must move direct contact.
theorem blockUnique (f g : ℤ → ℤ) (a : Selection.picks f) (b : Selection.picks g)
    (p : Function.Bijective f) (q : Function.Bijective g)
    (start : f 0 ≠ 0) (distinct : f ≠ g) : ∀ z, g (f z) = z+1 := by
  have firstChoice : f = step false := (Selection.dichotomy f a p).resolve_right
    (fun e => start (by rw [e];rfl))
  have secondChoice : g = step true := (Selection.dichotomy g b q).resolve_left
    (fun e => distinct (firstChoice.trans e.symm))
  rw [firstChoice,secondChoice]
  exact forward
theorem strict (x : X) (l : infiniteTrack F h) :
    ∃ p : Config X, (∃ b, (view F h p).2 = F b (view F h p).1) ∧
      display p = blank ∧ display (turn F p) = Register.hot ∧
      (∀ n : ℕ, mark ((turn F)^[n] (turn F p))) ∧
      ¬Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) [false,true]) := by
  obtain ⟨p,r,rfl,a,b,c⟩ := generated F h x
  have t : mark (turn F p) := b
  refine ⟨p,(first F h p l).mp ⟨fun u => by unfold mark at u;omega,t⟩,
    by unfold display;rw [a];rfl,by unfold display;rw [b];rfl,?_,c⟩
  exact fun n => Direction.powers mark (neverReset F) n _ t
