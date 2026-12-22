import CausalLaw
#print axioms Obelisk.recovery_iff_constant_on_fibres

section
namespace RelationLine
open Dihedral
-- The only coordinates are integers parametrising reduced words.
def idx (c : Bool) (z : ℤ) : ℤ := if c then 1+2*z else -2*z
def step (b : Bool) (z : ℤ) : ℤ := if b then -z else -1-z
theorem inv : Return.involutions step := by
  intro b z;cases b <;> simp [step]
def face (c b : Bool) := if b then c else !c
theorem flip (b c : Bool) (z : ℤ) :
    idx c (step b z) = 2*(if face c b then 1 else 0) - idx c z := by
  cases b <;> cases c <;> simp [idx,step,face] <;> omega
theorem indexUnique {c d : Bool} {z t : ℤ} (e : idx c z = idx d t) : c=d ∧ z=t := by
  cases c <;> cases d <;> simp [idx] at * <;> omega
theorem indexFull (r : ℤ) : ∃ c z, idx c z = r := by
  by_cases h : r%2=0
  · exact ⟨false,-(r/2),by simp [idx];omega⟩
  · exact ⟨true,r/2,by simp [idx];omega⟩
def depth (z : ℤ) : ℕ := if z < 0 then (-2*z-1).toNat else (2*z).toNat
theorem levels (z : ℤ) :
    (depth z : ℤ) = if z < 0 then -2*z-1 else 2*z := by
  unfold depth;split <;> omega
theorem decode (n : ℕ) : ∃! z, depth z = n := by
  have ex : ∃ z, depth z = n := by
    by_cases h : n%2=0
    · refine ⟨(n:ℤ)/2,?_⟩;have := levels ((n:ℤ)/2);split at this <;> omega
    · refine ⟨-((n:ℤ)/2)-1,?_⟩;have := levels (-((n:ℤ)/2)-1);split at this <;> omega
  obtain ⟨z,r⟩ := ex
  refine ⟨z,r,fun y t => ?_⟩
  have a := levels z;have b := levels y;split at a <;> split at b <;> omega
theorem root (z : ℤ) : depth z = 0 ↔ z=0 := by
  have a := levels z;split at a <;> omega
theorem geometry (z : ℤ) :
    (depth (step false z) = depth z + 1 ↔ 0 ≤ z) ∧
    (depth (step true z) = depth z + 1 ↔ z < 0) ∧
    (depth (step true z) = depth z ↔ z=0) ∧
    (depth z % 2 = 0 ↔ 0 ≤ z) := by
  simp only [step, Bool.false_eq_true, ite_false, ite_true]
  have a := levels z;have b := levels (-1-z);have c := levels (-z)
  split at a <;> split at b <;> split at c <;> omega
theorem forward (z : ℤ) : rot step inv z = z+1 := by
  change -(-1-z) = _;omega
theorem power (k z : ℤ) : (rot step inv ^ k) z = z+k := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i h =>
    rw [add_comm (i:ℤ) 1,zpow_add,zpow_one,Equiv.Perm.mul_apply,h,forward];omega
  | pred i h =>
    apply (rot step inv).injective
    have law (t : ℤ) : rot step inv * rot step inv ^ t = rot step inv ^ (1+t) := by
      rw [zpow_add,zpow_one]
    rw [← Equiv.Perm.mul_apply,law]
    rw [show 1+(-(i:ℤ)-1) = -(i:ℤ) by omega,forward,h];omega
theorem reflectionAction (i z : ℤ) : odd step inv i z = i-1-z := by
  rw [odd,Equiv.Perm.mul_apply,power];change -1-z+i = _;omega
#print axioms inv
#print axioms flip
#print axioms indexUnique
#print axioms indexFull
#print axioms levels
#print axioms decode
#print axioms root
#print axioms geometry
#print axioms forward
#print axioms power
#print axioms reflectionAction
end RelationLine
end

section
namespace Endpoint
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
#print axioms exchange
#print axioms unique
#print axioms adjacent
#print axioms contact
#print axioms conjugate
#print axioms sync
#print axioms swapInv
#print axioms swapMate
#print axioms natural
#print axioms embedded
#print axioms honest
#print axioms liftInv
#print axioms perfect
#print axioms words
end Endpoint
end

section
namespace Selection
open RelationLine
-- All bijective choices of a common atomic pairing at each relational class.
def picks (f : ℤ → ℤ) := ∀ z, f z = step false z ∨ f z = step true z
theorem dichotomy (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    f = step false ∨ f = step true := by
  have next (z : ℤ) : f z = -z ↔ f (z+1) = -(z+1) := by
    constructor
    · intro h
      obtain ⟨t,e⟩ := b.2 (-z-1)
      rcases p t with j|j
      · change f t = -1-t at j
        have : t=z := by omega
        subst t;omega
      · change f t = -t at j
        have : t=z+1 := by omega
        rw [← this];exact j
    · intro h
      rcases p z with a|a
      · change f z = -1-z at a
        have := b.1 (show f z = f (z+1) by omega)
        omega
      · exact a
  have fixed (z : ℤ) : f z = -z ↔ f 0 = -0 := by
    induction z using Int.induction_on with
    | zero => rfl
    | succ n h => exact (next n).symm.trans h
    | pred n h =>
      have j := next (-(n:ℤ)-1)
      rw [sub_add_cancel] at j;exact j.trans h
  by_cases q : f 0 = -0
  · exact Or.inr (funext fun z => (fixed z).mpr q)
  · exact Or.inl (funext fun z => (p z).resolve_right (mt (fixed z).mp q))
theorem onlyFree (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    (∀ z, f z ≠ z) ↔ f = step false := by
  constructor
  · intro a;exact (dichotomy f p b).resolve_right (fun h => a 0 (by rw [h];rfl))
  · rintro rfl z;change -1-z ≠ z;omega
theorem backtrack (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    Function.Involutive f := by
  rcases dichotomy f p b with rfl|rfl
  · exact inv false
  · exact inv true
#print axioms dichotomy
#print axioms onlyFree
#print axioms backtrack
end Selection
end

section
namespace Factor
open Dihedral Direction RelationLine
variable {Y : Type} (R : ℤ → Y)
def descends (u : ℤ → ℤ) := Return.solve R (R ∘ u)
theorem fibres (u : ℤ → ℤ) :
    descends R u ↔ ∀ x y, R x = R y → R (u x) = R (u y) :=
  Obelisk.recovery_iff_constant_on_fibres _ _
def shift (i : ℤ) (x : ℤ) := x+i
def forwardOnly := descends R (shift 1) ∧ ¬descends R (shift (-1))
def broken (a b : ℤ) := a < b ∧ R a ≠ R b ∧ R (a+1) = R (b+1)
theorem collision :
    ¬descends R (shift (-1)) ↔ ∃ a b, broken R a b := by
  rw [fibres]
  constructor
  · intro t
    push Not at t
    obtain ⟨x,y,e,f⟩ := t
    by_cases h : x<y
    · exact ⟨x+ -1,y+ -1,by omega,f,by simp [e]⟩
    · have k : x ≠ y := fun l => f (congrArg _ (congrArg _ l))
      exact ⟨y+ -1,x+ -1,by omega,Ne.symm f,by simp [e]⟩
  · rintro ⟨a,b,_,ne,e⟩ h
    apply ne;simpa [shift] using h _ _ e
theorem carry (h : descends R (shift 1)) {x y : ℤ} (e : R x = R y)
    (t : ℤ) (p : 0 ≤ t) : R (x+t) = R (y+t) := by
  have go (n : ℕ) : R (x+n) = R (y+n) := by
    induction n with
    | zero => simpa using e
    | succ n ih =>
      rw [Nat.cast_succ,← add_assoc,← add_assoc]
      exact (fibres _ _).mp h _ _ ih
  simpa [Int.toNat_of_nonneg p] using go t.toNat
theorem moves (h : forwardOnly R) (k : ℤ) : descends R (shift k) ↔ 0 ≤ k := by
  constructor
  · intro d;by_contra! neg
    apply h.2;rw [fibres]
    intro x y e
    have a := carry R h.1 ((fibres _ _).mp d x y e) (-1-k) (by omega)
    change R (x+k+(-1-k)) = R (y+k+(-1-k)) at a
    rwa [show x+k+(-1-k)=shift (-1) x by unfold shift;omega,
      show y+k+(-1-k)=shift (-1) y by unfold shift;omega] at a
  · exact fun a => (fibres _ _).mpr fun _ _ e => carry R h.1 e k a
theorem menu (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k := by
  have p (k : ℤ) : ⇑(rot step inv ^ k) = shift k := funext (power k)
  constructor
  · intro d
    rcases normal step inv w with ⟨k,e⟩|⟨k,e⟩
    · rw [e,p] at d;exact ⟨k,(moves R h k).mp d,e⟩
    · rw [e,fibres] at d
      exfalso;apply h.2;rw [fibres]
      intro x y a
      have u := d _ _ ((fibres _ _).mp h.1 _ _ (d _ _ a))
      simp only [shift,reflectionAction] at u ⊢
      rwa [show k-1-(k-1-x+1)=x+ -1 by omega,
           show k-1-(k-1-y+1)=y+ -1 by omega] at u
  · rintro ⟨k,a,e⟩;rw [e,p];exact (moves R h k).mpr a
-- A collision repeats forever to its right. Earlier collisions with different predecessors are impossible.
theorem tail (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {s t : ℤ} (u : a < s) (v : a < t) (e : R (s+1) = R (t+1)) : R s = R t := by
  have r (x : ℤ) (l : a < x) : R x = R (x+1+(b-a-1)) := by
    have q := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+1+(b-a-1) by omega] at q
  rw [r s u,r t v]
  exact carry R h e _ (by have := j.1;omega)
theorem oneMerge (h : descends R (shift 1)) {a b s t : ℤ}
    (j : broken R a b) (k : broken R s t) : a=s ∧ R b = R t := by
  have n : ¬a<s := fun f => k.2.1 (tail R h j f (lt_trans f k.1) k.2.2)
  have m : ¬s<a := fun f => j.2.1 (tail R h k f (lt_trans f j.1) j.2.2)
  have eq : a=s := by omega
  subst s
  exact ⟨rfl,tail R h j j.1 k.1 (j.2.2.symm.trans k.2.2)⟩
theorem split (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x y : ℤ) (e : R (x+1) = R (y+1)) (ne : R x ≠ R y) :
    (x=a ∧ R y = R b) ∨ (y=a ∧ R x = R b) := by
  rcases lt_trichotomy x y with p|p|p
  · exact Or.inl (oneMerge R h ⟨p,ne,e⟩ j)
  · exact (ne (congrArg R p)).elim
  · exact Or.inr (oneMerge R h ⟨p,Ne.symm ne,e.symm⟩ j)
theorem repairIff (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {L : Type} (tag : Y → L) :
    Return.solve (fun x => (R (x+1),tag (R x))) R ↔ tag (R a) ≠ tag (R b) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => j.2.1 (f a b (Prod.ext j.2.2 e))
  · intro n x y eq
    obtain ⟨p,q⟩ := Prod.mk.inj eq
    by_contra ne
    rcases split R h j x y p ne with ⟨rfl,g⟩|⟨rfl,g⟩
    · exact n (q.trans (congrArg _ g))
    · exact n (q.symm.trans (congrArg _ g))
theorem oneBit (h : forwardOnly R) :
    (¬Return.solve (fun x => R (x+1)) R) ∧
      ∃ tag : Y → Bool, Return.solve (fun x => (R (x+1),tag (R x))) R := by
  classical
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  constructor
  · unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun e => j.2.1 (e a b j.2.2)
  · refine ⟨fun y => decide (y=R b), (repairIff R h.1 j (fun y => decide (y=R b))).mpr ?_⟩
    simp [j.2.1]
-- Recurrence is stated using only equality of the record along future completions.
def recurrent (x : ℤ) := ∃ d : ℤ, 0 < d ∧ R x = R (x+d)
theorem start (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x : ℤ) : recurrent R x ↔ a < x := by
  constructor
  · rintro ⟨d,p,e⟩
    by_contra! v
    have u (s : ℤ) (l : x ≤ s) : R s = R (s+d) := by
      have g := carry R h e (s-x) (by omega)
      rwa [show x+(s-x)=s by omega,show x+d+(s-x)=s+d by omega] at g
    have r := carry R h j.2.2 (d-1) (by omega)
    rw [show a+1+(d-1)=a+d by omega,show b+1+(d-1)=b+d by omega] at r
    exact j.2.1 ((u a v).trans (r.trans (u b (le_trans v j.1.le)).symm))
  · intro l
    refine ⟨b-a,by have := j.1;omega,?_⟩
    have e := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+(b-a) by omega] at e
theorem readable (h : descends R (shift 1)) : Return.solve R (recurrent R) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact propext ⟨fun ⟨d,p,u⟩ => ⟨d,p,e.symm.trans (u.trans (carry R h e d p.le))⟩,
    fun ⟨d,p,u⟩ => ⟨d,p,e.trans (u.trans (carry R h e.symm d p.le))⟩⟩
theorem endogenous (h : forwardOnly R) :
    Return.solve R (recurrent R) ∧ arrow (recurrent R) (shift 1) ∧
    ∃! a, ¬recurrent R a ∧ recurrent R (a+1) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have t := start R h.1 j
  refine ⟨readable R h.1,⟨fun x => ?_,a,?_,?_⟩,a,?_,?_⟩
  · rw [t,t];unfold shift;omega
  · rw [t];omega
  · rw [t];unfold shift;omega
  · change ¬recurrent R a ∧ recurrent R (a+1);rw [t,t];omega
  · intro x e;change ¬recurrent R x ∧ recurrent R (x+1) at e;rw [t,t] at e;omega
theorem zeroReset (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w) := by
  have q : arrow (recurrent R) (rot step inv) := by
    rw [show ⇑(rot step inv) = shift 1 from funext forward]
    exact (endogenous R h).2.1
  rw [menu R h,exactMenu step inv _ q]
theorem unbounded (h : forwardOnly R) :
    ∃ f : ℕ → ℤ, Function.Injective (R ∘ f) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  refine ⟨fun n => a-(n:ℤ),?_⟩
  have sep (s t : ℤ) (u : s ≤ a) (v : s < t) (e : R s = R t) : False := by
    apply (not_lt.mpr u) ((start R h.1 j s).mp _)
    exact ⟨t-s,by omega,by rwa [show s+(t-s)=t by omega]⟩
  intro m n e
  change R (a-(m:ℤ)) = R (a-(n:ℤ)) at e
  rcases lt_trichotomy m n with p|p|p
  · exact (sep _ _ (by omega) (by omega) e.symm).elim
  · exact p
  · exact (sep _ _ (by omega) (by omega) e).elim
theorem finiteImpossible [Finite Y] : ¬forwardOnly R := by
  intro h;obtain ⟨f,t⟩ := unbounded R h
  have : Finite ℕ := Finite.of_injective _ t
  exact not_finite ℕ
-- A refinement allowing both directions must retain the full relation.
def orbitProfile (x : ℤ) (i : ℤ) := R (x+i)
theorem separates (h : forwardOnly R) : Function.Injective (orbitProfile R) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have p (x y : ℤ) (e : orbitProfile R x = orbitProfile R y) : y ≤ x := by
    by_contra! l
    have s : R (x+(a-x)) = R (y+(a-x)) := congrFun e (a-x)
    rw [show x+(a-x)=a by omega,show y+(a-x)=a+(y-x) by omega] at s
    exact lt_irrefl a ((start R h.1 j a).mp ⟨y-x,by omega,s⟩)
  exact fun _ _ e => le_antisymm (p _ _ e.symm) (p _ _ e)
theorem complete (h : forwardOnly R) {L : Type} (read : ℤ → L) :
    Return.solve read (orbitProfile R) ↔ Function.Injective read := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun t _ _ e => separates R h (t _ _ e),fun t _ _ e => congrArg _ (t e)⟩
#print axioms fibres
#print axioms collision
#print axioms carry
#print axioms moves
#print axioms menu
#print axioms tail
#print axioms oneMerge
#print axioms split
#print axioms repairIff
#print axioms oneBit
#print axioms start
#print axioms readable
#print axioms endogenous
#print axioms zeroReset
#print axioms unbounded
#print axioms finiteImpossible
#print axioms separates
#print axioms complete
end Factor
end

section
namespace Boundary
open Direction Dihedral RelationLine Factor
-- Static read made directly from the unlabeled relational depth.
def read (z : ℤ) : ℕ := (1-z).toNat
def byDepth (d : ℕ) : ℕ := if d=0 then 1 else if d%2 = 0 then 0 else d/2+2
def asks (z : ℤ) (n : ℕ) := z+n=0
theorem static (z : ℤ) : byDepth (depth z) = read z := by
  have a := levels z;unfold byDepth read;split at a <;> split_ifs <;> omega
theorem profile (x y : ℤ) : read x = read y ↔ asks x = asks y := by
  unfold read asks
  constructor
  · intro e;funext i;apply propext;omega
  · intro t
    have a := iff_of_eq (congrFun t (-x).toNat)
    have b := iff_of_eq (congrFun t (-y).toNat)
    omega
theorem contact (z : ℤ) : read z = 1 ↔ z = 0 := by unfold read;omega
theorem countdown (z : ℤ) : read (z+1) = read z - 1 := by unfold read;omega
theorem induced : forwardOnly read := by
  refine ⟨(fibres _ _).mpr ?_, (collision _).mpr ⟨0,1,by unfold broken read;omega⟩⟩
  intro x y e;unfold shift;rw [countdown,countdown,e]
theorem permanent (z : ℤ) : recurrent read z ↔ read z = 0 := by
  have j : broken read 0 1 := by unfold broken read;omega
  rw [start read induced.1 j];unfold read;omega
theorem lost (z : ℤ) :
    (read z = 0 ↔ ∀ i : ℕ, ¬asks z i) ∧ (read z = 0 ↔ 0 < z) := by
  unfold read asks
  refine ⟨⟨fun a i => by omega,fun a => ?_⟩,by omega⟩
  have := a (-z).toNat;omega
theorem forbidden : read 1 = read 2 ∧ read (1-1) ≠ read (2-1) := by decide +kernel
theorem reverse : ¬Return.solve read (fun z => read (z-1)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => forbidden.2 (h 1 2 forbidden.1)
theorem anyWord (w : List Bool) :
    descends read (eval step inv w) ↔ ∃ i : ℤ, 0 ≤ i ∧ ∀ z, eval step inv w z = z+i := by
  rw [menu _ induced]
  exact ⟨fun ⟨i,p,e⟩ => ⟨i,p,fun z => by rw [e,power]⟩,
    fun ⟨i,p,e⟩ => ⟨i,p,Equiv.ext fun z => (e z).trans (power i z).symm⟩⟩
variable {Y : Type} (R : ℤ → Y)
def knows := Return.solve R (fun z => z=0)
theorem least :
    Return.solve R read ↔ Return.solve R asks := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (profile x y).mp (h x y e),fun h x y e => (profile x y).mpr (h x y e)⟩
theorem minimal (p : knows R) (d : descends R (shift 1)) : Return.solve R read := by
  unfold knows Return.solve at p;rw [Obelisk.recovery_iff_constant_on_fibres] at p
  rw [least];unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;funext i
  exact p _ _ (carry R d e i (by omega))
theorem both (p : knows R) (d : descends R (shift 1)) :
    descends R (shift (-1)) ↔ Function.Injective R := by
  constructor
  · intro b
    have q := minimal R p d
    unfold Return.solve at q;rw [Obelisk.recovery_iff_constant_on_fibres] at q
    have eq (x y : ℤ) (e : R x = R y) (n : ℕ) : R (x-n) = R (y-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (fibres R _).mp b _ _ ih
    intro x y e
    have a := q _ _ (eq x y e (max x y).toNat)
    unfold read at a;omega
  · exact fun i => (fibres _ _).mpr fun _ _ e => congrArg (fun z => R (shift (-1) z)) (i e)
theorem forced (p : knows R) (d : descends R (shift 1)) (loss : ¬Function.Injective R) :
    (∃! a, ¬recurrent R a ∧ recurrent R (a+1)) ∧
    (∀ w, descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w)) ∧
    (∀ w, descends R (eval step inv w) ↔ descends read (eval step inv w)) := by
  have h : forwardOnly R := ⟨d,mt (both R p d).mp loss⟩
  exact ⟨(endogenous R h).2.2,zeroReset R h,fun w => (menu R h w).trans (menu read induced w).symm⟩
-- The opposite order admits an equally small mirror reading.
def opposite (z : ℤ) := read (-z)
theorem twin :
    knows read ∧ knows opposite ∧ descends opposite (shift (-1)) ∧
    ¬descends opposite (shift 1) ∧ Function.Injective (fun z => (read z,opposite z)) := by
  unfold knows Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
    fibres,fibres]
  unfold opposite read shift
  refine ⟨fun _ _ e => propext (by omega),fun _ _ e => propext (by omega),
    fun _ _ e => by omega,fun h => ?_,fun x y e => ?_⟩
  · have := h (-1) (-2) (by decide +kernel);omega
  · obtain ⟨a,b⟩ := Prod.mk.inj e;omega
theorem allFinite [Finite Y] (p : knows R) : ¬descends R (shift 1) := by
  intro d
  have j : Function.Injective R := (both R p d).mp (by
    by_contra n;exact finiteImpossible R ⟨d,n⟩)
  have : Finite ℤ := Finite.of_injective _ j
  exact not_finite ℤ
-- An invariant state constraint on a complete path cannot forbid its own retracing.
theorem retrace {X : Type} (F : Bool → X → X) (q : Return.involutions F)
    (u v : X) (w : List Bool) (e : eval F q w u = v) : eval F q w.reverse v = u := by
  subst v;exact Anonymity.inv F q w u
#print axioms static
#print axioms profile
#print axioms contact
#print axioms countdown
#print axioms induced
#print axioms permanent
#print axioms lost
#print axioms forbidden
#print axioms reverse
#print axioms anyWord
#print axioms least
#print axioms minimal
#print axioms both
#print axioms forced
#print axioms twin
#print axioms allFinite
#print axioms retrace
end Boundary
end

section
namespace Budget
open Boundary
abbrev Window (n : ℕ) := {k : ℤ // -(n:ℤ) ≤ k}
def requests (n : ℕ) (z : ℤ) (k : Window n) := Boundary.read (z+k.1)
def tag (n : ℕ) (z : ℤ) : Fin (n+1) :=
  ⟨min (z-1).toNat n,by omega⟩
def sample {n : ℕ} (i : Fin (n+1)) := (i.val : ℤ)+1
def atLimit (n : ℕ) : Window n := ⟨-(n:ℤ),le_rfl⟩
theorem same {n : ℕ} (i : Fin (n+1)) : Boundary.read (sample i) = 0 := by
  unfold Boundary.read sample;omega
theorem separate {n : ℕ} (i j : Fin (n+1)) (e : requests n (sample i) = requests n (sample j)) :
    i=j := by
  have a := congrFun e (atLimit n)
  simp only [requests,atLimit,sample,Boundary.read] at a
  apply Fin.ext;omega
theorem lower {n : ℕ} {Y : Type} (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    Function.Injective (fun i : Fin (n+1) => r (sample i)) := by
  unfold Return.solve at h;rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro i j e
  exact separate i j (h _ _ (Prod.ext ((same i).trans (same j).symm) e))
theorem cost {n : ℕ} {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    n+1 ≤ Fintype.card Y := by simpa using Fintype.card_le_of_injective _ (lower r h)
theorem exact (n : ℕ) :
    Return.solve (fun z => (Boundary.read z,tag n z)) (requests n) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨a,b⟩ := Prod.mk.inj e
  have v := congrArg Fin.val b
  simp only [tag] at v
  funext k;have := k.property
  unfold requests Boundary.read;unfold Boundary.read at a
  omega
-- The binary tests ask whether there is direct contact after j backward turns.
def question {n : ℕ} (i : Fin (n+1)) (j : Fin (n+1)) := decide (sample i - (j.val:ℤ) = 0)
theorem distinguish {n : ℕ} (i j : Fin (n+1)) (a : i ≠ j) :
    ∃ k, question i k ≠ question j k := by
  have ne : i.val ≠ j.val := mt Fin.ext a
  rcases lt_or_gt_of_ne ne with h|h
  · refine ⟨⟨i.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
  · refine ⟨⟨j.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
theorem faithful (n : ℕ) (z : ℤ) (v : Boundary.read z = 0) (j : Fin (n+1)) :
    question (tag n z) j = true ↔ z-(j.val:ℤ)=0 := by
  simp [question,sample,tag]
  unfold Boundary.read at v;omega
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum {n : ℕ} [FiniteDimensional ℂ Y] {rho : Fin (n+1) → T → Y}
    {D : Fin (n+1) → Bool → Y →ₗ[ℂ] Z} (h : Seven.Readable question rho D) :
    n+1 ≤ finrank ℂ Y := by
  simpa using Seven.dimension h distinguish
theorem attains (n : ℕ) :
    Seven.Readable (question (n:=n)) Seven.basis (Seven.mask question) ∧
      finrank ℂ (EuclideanSpace ℂ (Fin (n+1))) = n+1 :=
  ⟨Seven.attains _,by simp⟩
#print axioms same
#print axioms separate
#print axioms lower
#print axioms cost
#print axioms exact
#print axioms distinguish
#print axioms faithful
#print axioms quantum
#print axioms attains
end Budget
end

section
namespace Realization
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
#print axioms instanceInv
#print axioms exampleTrack
#print axioms coordinate
#print axioms tick
#print axioms monitors
#print axioms first
#print axioms neverReset
#print axioms full
#print axioms only
#print axioms generated
#print axioms physical
#print axioms orders
#print axioms selection
#print axioms timing
#print axioms orderBit
#print axioms symmetric
#print axioms blockUnique
#print axioms strict
end Realization
end
