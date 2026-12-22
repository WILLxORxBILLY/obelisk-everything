open Dihedral RelationLine
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
def infiniteTrack := ∀ x : X, Function.Injective (fun n : ℤ => (rot F h ^ n) x)
def mate (x : X) (c : Bool) (z : ℤ) := odd F h (idx c z) x
theorem exchange (x : X) (c : Bool) (z : ℤ) : mate F h (mate F h x c z) c z = x :=
  oddInvolution F h _ x
theorem unique (p : infiniteTrack F h) {x : X} {c d : Bool} {z t : ℤ}
    (e : mate F h x c z = mate F h x d t) : c=d ∧ z=t :=
  indexUnique (p (F false x) e)
theorem adjacent (x : X) (c : Bool) : mate F h x c 0 = F c x := by
  change _ = port F h c x
  rw [Flow.express];cases c <;> simp [mate,idx,odd]
theorem contact (p : infiniteTrack F h) (x : X) (c : Bool) (z : ℤ) :
    (∃ b, mate F h x c z = F b x) ↔ z=0 := by
  constructor
  · rintro ⟨b,q⟩;exact (unique F h p (q.trans (adjacent F h x b).symm)).2
  · rintro rfl;exact ⟨c,adjacent F h x c⟩
theorem conjugate (b : Bool) (r : ℤ) :
    port F h b * odd F h r = odd F h (2*(if b then 1 else 0)-r) * port F h b := by
  rw [odd,odd,← mul_assoc,reflection,Flow.express F h b]
  let i : ℤ := if b then 1 else 0
  let g := rot F h
  let a := port F h false
  change g ^ (-r) * (g ^ i * a) * a = g ^ (2*i-r) * a * (g ^ i * a)
  have h₁ : a*a = 1 := invol F h false
  have h₂ : a * g ^ i = g ^ (-i) * a := reflection F h false i
  rw [mul_assoc,mul_assoc,h₁,mul_one,← zpow_add,mul_assoc,← mul_assoc a,h₂,
      mul_assoc,h₁,mul_one,← zpow_add]
  congr 1;omega
theorem sync (x : X) (c b : Bool) (z : ℤ) :
    F (face c b) (mate F h x c z) = mate F h (F (face c b) x) c (step b z) := by
  unfold mate;rw [RelationLine.flip];exact DFunLike.congr_fun (conjugate F h (face c b) (idx c z)) x
def swap (b : Bool) := F (!b)
include h in
theorem swapInv : Return.involutions (swap F) := fun b => h (!b)
theorem swapMate (c : Bool) (z : ℤ) (x : X) :
    mate (swap F) (swapInv F h) x (!c) z = mate F h x c z := by
  have e : rot (swap F) (swapInv F h) = (rot F h)⁻¹ := by
    apply Equiv.ext;intro y;rfl
  have a : port (swap F) (swapInv F h) false = rot F h * port F h false := by
    apply Equiv.ext;intro y
    change F true y = F true (F false (F false y))
    rw [h false y]
  unfold mate odd
  rw [e,a,inv_zpow,← zpow_neg,← mul_assoc]
  have j (i : ℤ) : rot F h ^ i * rot F h = rot F h ^ (i+1) := by rw [zpow_add,zpow_one]
  rw [j,show -idx (!c) z + 1 = idx c z by cases c <;> simp [idx]; omega]
theorem natural (u : X → X) (l : ∀ b x, u (F b x) = F b (u x))
    (x : X) (c : Bool) (z : ℤ) : u (mate F h x c z) = mate F h (u x) c z := by
  have j (i : ℤ) (a : X) : u ((rot F h ^ i) a) = (rot F h ^ i) (u a) := by
    induction i using Int.induction_on generalizing a with
    | zero => simp
    | succ n ih =>
      rw [zpow_add,zpow_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,ih]
      have g : u (rot F h a) = rot F h (u a) := (l _ _).trans (congrArg (F true) (l _ _))
      rw [g]
    | pred n ih =>
      rw [sub_eq_add_neg,zpow_add,zpow_neg (rot F h) 1,zpow_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,ih]
      have g : u ((rot F h)⁻¹ a) = (rot F h)⁻¹ (u a) := (l _ _).trans (congrArg (F false) (l _ _))
      rw [g]
  unfold mate odd
  rw [Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,j]
  exact congrArg (⇑(rot F h ^ idx c z)) (l false _)
abbrev Config (Y : Type) := Y × Bool × ℤ
def view (p : Config X) := (p.1,mate F h p.1 p.2.1 p.2.2)
def lift (b : Bool) (p : Config X) : Config X :=
  (F (face p.2.1 b) p.1,p.2.1,step b p.2.2)
theorem embedded (p : infiniteTrack F h) : Function.Injective (view F h) := by
  rintro ⟨x,c,z⟩ ⟨y,d,w⟩ s
  obtain ⟨e,t⟩ := Prod.mk.inj s
  change x=y at e
  subst y
  obtain ⟨rfl,rfl⟩ := unique F h p (x:=x) (c:=c) (d:=d) (z:=z) (t:=w) t
  rfl
theorem honest (b : Bool) (p : Config X) :
    view F h (lift F b p) = (F (face p.2.1 b) (view F h p).1,F (face p.2.1 b) (view F h p).2) :=
  Prod.ext rfl (sync F h p.1 p.2.1 b p.2.2).symm
include h in
theorem liftInv : Return.involutions (lift F) := by
  rintro b ⟨x,c,z⟩
  exact Prod.ext (h (face c b) x) (Prod.ext rfl (inv b z))
theorem perfect (free : ∀ b x, F b x ≠ x) (b : Bool) (p : Config X) : lift F b p ≠ p :=
  fun e => free (face p.2.1 b) _ (congrArg Prod.fst e)
def code (p : Config X) := p.2.2
theorem words (p : Config X) (w : List Bool) :
    code (eval (lift F) (liftInv F h) w p) = eval step inv w (code p) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change step b (code (eval (lift F) (liftInv F h) w p)) = step b (eval step inv w (code p))
    rw [ih]
