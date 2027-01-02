import FirstContact
#print axioms Obelisk.recovery_iff_constant_on_fibres

section
namespace Direction
variable {X : Type} (P : X → Prop)
def safe (g : X → X) := ∀ x, P x → P (g x)
def writes (g : X → X) := ∃ x, ¬P x ∧ P (g x)
def arrow (g : X → X) := safe P g ∧ writes P g
def resets (j : X → X) (x : X) := P x ∧ ¬P (j x)
lemma powers {g : X → X} (h : safe P g) (n : ℕ) : safe P (g^[n]) := by
  induction n with
  | zero => exact fun _ p => p
  | succ n ih =>
    intro x e
    rw [Function.iterate_succ_apply'];exact h _ (ih x e)
lemma free (g : X → X) (bij : Function.Bijective g) (y : X)
    (np : ∀ n : ℕ, 0 < n → g^[n] y ≠ y) :
    Function.Injective (fun n : ℕ => g^[n] y) := by
  have e (i k : ℕ) (a : i < k) : g^[i] y ≠ g^[k] y := by
    intro h
    apply np (k-i) (by omega)
    apply bij.1.iterate i
    rw [← Function.iterate_add_apply,show i+(k-i)=k by omega,h]
  intro i k h
  exact le_antisymm (le_of_not_gt (fun a => e k i a h.symm))
    (le_of_not_gt (fun a => e i k a h))
-- The obstruction is uniform over every reversor, including both atomic pairings.
theorem infinity (g J : X → X) (bij : Function.Bijective g)
    (inv : Function.Involutive J) (mirror : ∀ x, g (J (g x)) = J x)
    (a : arrow P g) :
    ∃ y, Function.Injective (fun n : ℕ => g^[n] y) ∧
      ∀ n : ℕ, resets P J (g^[n] y) := by
  obtain ⟨h,x,old,new⟩ := a
  have flip (n : ℕ) (u : X) : g^[n] (J (g^[n] u)) = J u := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply',mirror,ih]
  have used (n : ℕ) (pos : 0 < n) : P (g^[n] x) := by
    cases n with
    | zero => omega
    | succ i => rw [Function.iterate_succ_apply];exact powers P h i _ new
  have once (n : ℕ) (pos : 0 < n) : g^[n] x ≠ x := fun e => old (e ▸ used n pos)
  by_cases v : P (J x)
  · refine ⟨J x,free g bij _ ?_,?_⟩
    · intro n hn r
      have k := flip n (J x)
      rw [r,inv] at k;exact once n hn k
    · intro n
      refine ⟨powers P h n _ v,?_⟩
      intro b
      have q := powers P h n _ b
      rw [flip,inv] at q;exact old q
  · refine ⟨g x,free g bij _ ?_,?_⟩
    · intro n hn r
      apply once n hn
      apply bij.1
      rw [← Function.iterate_succ_apply' (f:=g),Function.iterate_succ_apply,r]
    · intro n
      rw [← Function.iterate_succ_apply]
      refine ⟨used _ (by omega),?_⟩
      intro b
      have q := powers P h (n+1) _ b
      rw [flip] at q;exact v q
theorem pairings (F : Bool → X → X) (h : Return.involutions F)
    (a : arrow P (Encounter.turn F)) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, resets P (F b) ((Encounter.turn F)^[n] y) :=
  infinity P _ _ (Encounter.bijective F h) (h b) (fun x => Encounter.reflect F h x b) a
-- No reset as a consequence of robustness against a declared set of continuations.
variable (A : (X → X) → Prop)
def core (x : X) := ∀ f, A f → P (f x)
theorem invariant (close : ∀ f g, A f → A g → A (f ∘ g)) (u : X → X) (h : A u) :
    safe (core P A) u :=
  fun _ a f b => a _ (close f u b h)
theorem largest (has : A id) (Q : X → Prop) (contained : ∀ x, Q x → P x)
    (keep : ∀ f, A f → safe Q f) :
    (∀ x, Q x → core P A x) ∧ (∀ x, core P A x → P x) :=
  ⟨fun x a f b => contained _ (keep f b x a),fun _ a => a id has⟩
theorem asymmetric (close : ∀ f g, A f → A g → A (f ∘ g)) (has : A id)
    (f : X → X) (_hf : A f) (x : X) :
    (∃ Q, (∀ g, A g → safe Q g) ∧ ¬Q x ∧ Q (f x)) ↔
      ¬∃ g, A g ∧ g (f x) = x := by
  constructor
  · rintro ⟨Q,h,b,c⟩ ⟨g,a,e⟩
    exact b (e ▸ h g a _ c)
  · intro ne
    let Q (z : X) := ∃ g, A g ∧ g (f x) = z
    refine ⟨Q,?_,ne,⟨id,has,rfl⟩⟩
    rintro g a z ⟨k,b,rfl⟩
    exact ⟨g ∘ k,close _ _ a b,rfl⟩
#print axioms powers
#print axioms free
#print axioms infinity
#print axioms pairings
#print axioms invariant
#print axioms largest
#print axioms asymmetric
end Direction
end

section
namespace Dihedral
open Direction
variable {X : Type}
abbrev Perm (X : Type) := Equiv.Perm X
def holds (P : X → Prop) (g : Perm X) (k : ℤ) := safe P ⇑(g^k)
lemma identity (P : X → Prop) (g : Perm X) : holds P g 0 := by
  unfold holds;rw [zpow_zero];exact fun _ p => p
lemma add {P : X → Prop} {g : Perm X} {a b : ℤ}
    (ha : holds P g a) (hb : holds P g b) : holds P g (a+b) := by
  unfold holds;rw [zpow_add]
  exact fun _ h => ha _ (hb _ h)
lemma scale {P : X → Prop} {g : Perm X} {k : ℤ} (h : holds P g k) (n : ℕ) :
    holds P g ((n:ℤ)*k) := by
  induction n with
  | zero => simpa using identity P g
  | succ n ih => rw [Nat.cast_succ,add_mul,one_mul];exact add ih h
theorem signed {P : X → Prop} {g : Perm X} {k d : ℤ} (a : holds P g k)
    (w : writes P ⇑(g^k)) (b : holds P g d) (opposite : k*d < 0) : False := by
  have back : holds P g (-k) := by
    by_cases pos : 0 < k
    · have m : d < 0 := lt_of_not_ge (fun e => (not_lt_of_ge (mul_nonneg pos.le e)) opposite)
      have t := add (scale a (-d-1).toNat) (scale b k.toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ -d-1),Int.toNat_of_nonneg pos.le,
        show (-d-1)*k+k*d = -k by ring] at t
      exact t
    · have m : 0 < d := lt_of_not_ge (fun e => (not_lt_of_ge
        (mul_nonneg_of_nonpos_of_nonpos (le_of_not_gt pos) e)) opposite)
      have t := add (scale a (d-1).toNat) (scale b (-k).toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ d-1),Int.toNat_of_nonneg (by omega : 0 ≤ -k),
        show (d-1)*k+-k*d = -k by ring] at t
      exact t
  obtain ⟨x,l,r⟩ := w
  have q := back _ r
  rw [zpow_neg] at q
  change P ((g ^ k).symm ((g ^ k) x)) at q
  rw [Equiv.symm_apply_apply] at q
  exact l q
theorem positive {P : X → Prop} {g : Perm X} (h : arrow P g) (k : ℤ) :
    holds P g k ↔ 0 ≤ k := by
  have e : holds P g 1 := by unfold holds;rw [zpow_one];exact h.1
  constructor
  · intro a;by_contra! b
    exact signed e (by rw [zpow_one];exact h.2) a (by simpa using b)
  · intro a;simpa [Int.toNat_of_nonneg a] using scale e k.toNat
def port (F : Bool → X → X) (h : Return.involutions F) (b : Bool) : Perm X :=
  ⟨F b,F b,h b,h b⟩
variable (F : Bool → X → X) (h : Return.involutions F)
def rot := port F h true * port F h false
def odd (k : ℤ) := (rot F h)^k * port F h false
def eval : List Bool → Perm X
  | [] => 1
  | b::w => port F h b * eval w
lemma reflection (b : Bool) (k : ℤ) :
    port F h b * rot F h ^ k = rot F h ^ (-k) * port F h b := by
  have e : SemiconjBy (port F h b) (rot F h) (rot F h)⁻¹ := by
    apply Equiv.ext;intro x
    change F b (F true (F false x)) = F false (F true (F b x))
    cases b <;> simp [h true _]
  rw [zpow_neg,← inv_zpow];exact e.zpow_right k
lemma invol (b : Bool) : port F h b * port F h b = 1 := Equiv.ext (h b)
lemma normal (w : List Bool) : (∃ k : ℤ, eval F h w = rot F h ^ k) ∨
    (∃ k, eval F h w = odd F h k) := by
  induction w with
  | nil => left;exact ⟨0,by rw [eval,zpow_zero]⟩
  | cons b w ih =>
    have head : ∃ d : ℤ, port F h b = rot F h ^ d * port F h false := by
      cases b
      · exact ⟨0,by rw [zpow_zero,one_mul]⟩
      · exact ⟨1,by rw [zpow_one,rot,mul_assoc,invol,mul_one]⟩
    obtain ⟨d,t⟩ := head
    rcases ih with ⟨k,hk⟩|⟨k,hk⟩
    · right;refine ⟨d + -k,?_⟩
      rw [eval,hk,t,mul_assoc,reflection,← mul_assoc,← zpow_add];rfl
    · left;refine ⟨d + -k,?_⟩
      rw [eval,hk,odd,t,← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
        mul_assoc,invol,mul_one,zpow_add]
theorem oddInvolution (k : ℤ) : Function.Involutive (odd F h k) := by
  have eq : odd F h k * odd F h k = 1 := by
    unfold odd
    rw [← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
      mul_assoc,invol,mul_one,← zpow_add,add_neg_cancel,zpow_zero]
  exact fun u => DFunLike.congr_fun eq u
lemma reverses (k z : ℤ) (x : X) :
    (rot F h ^ z) (odd F h k ((rot F h ^ z) x)) = odd F h k x := by
  have eq : rot F h ^ z * odd F h k * rot F h ^ z = odd F h k := by
    unfold odd
    rw [mul_assoc, mul_assoc,reflection,← mul_assoc,← mul_assoc,← zpow_add,← zpow_add,
      show z+k+ -z=k by omega]
  exact DFunLike.congr_fun eq x
theorem everyReflection (P : X → Prop) (z : ℤ) (a : arrow P ⇑(rot F h ^ z)) (k : ℤ) :
    ∃ y, Function.Injective (fun n : ℕ => (⇑(rot F h ^ z))^[n] y) ∧
      ∀ n, resets P (odd F h k) ((⇑(rot F h ^ z))^[n] y) :=
  infinity P _ _ (rot F h ^ z).bijective (oddInvolution F h k) (reverses F h k z) a
theorem exactMenu (P : X → Prop) (a : arrow P (rot F h)) (w : List Bool) :
    safe P (eval F h w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval F h w = rot F h ^ k := by
  constructor
  · intro p
    rcases normal F h w with ⟨k,e⟩ | ⟨k,e⟩
    · rw [e] at p;exact ⟨k,(positive a k).mp p,e⟩
    · obtain ⟨y,_,reset⟩ := everyReflection F h P 1 (by rw [zpow_one];exact a) k
      rw [e] at p
      exact ((reset 0).2 (p _ (reset 0).1)).elim
  · rintro ⟨k,e,t⟩;rw [t];exact (positive a k).mpr e
#print axioms identity
#print axioms add
#print axioms scale
#print axioms signed
#print axioms positive
#print axioms reflection
#print axioms invol
#print axioms normal
#print axioms oddInvolution
#print axioms reverses
#print axioms everyReflection
#print axioms exactMenu
end Dihedral
end

section
namespace Register
open Twin Extension
abbrev H := Line.X
abbrev State := H × Registers
def hot : Registers := (1,1)
lemma distinct : hot ≠ blank := by decide +kernel
def J (b : Bool) (p : State) : State :=
  if p.2 = blank then (Line.pair b p.1,p.2) else (Line.flip p.1,p.2)
theorem perfect (b : Bool) : Function.Involutive (J b) ∧ ∀ p, J b p ≠ p := by
  constructor
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).1 _]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).2 z]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
def shift (k : ℤ) (z : H) : H := (z.1+k,z.2)
def move (k : ℤ) (p : State) : State :=
  if p.2 = blank then (shift k p.1,p.2) else p
theorem zero (x : State) : move 0 x = x := by simp [move,shift]
theorem sum (k j : ℤ) (x : State) : move (k+j) x = move j (move k x) := by
  by_cases e : x.2 = blank
  · simp [move,shift,e,add_assoc]
  · simp [move,e]
theorem motion (x : State) : Encounter.turn J x = move 1 x := by
  by_cases e : x.2 = blank
  · have a := Line.shift x.1
    unfold Line.roll at a
    simp [Encounter.turn,J,e,move,a,shift]
  · simp [Encounter.turn,J,move,e,Line.flip]
def rotor : Equiv.Perm State := Dihedral.rot J (fun b => (perfect b).1)
theorem physical (k : ℤ) (x : State) : (rotor ^ k) x = move k x := by
  have pos (n : ℕ) (u : State) : (rotor ^ n) u = move n u := by
    induction n with
    | zero => simp [zero]
    | succ n ih =>
      rw [pow_succ',Equiv.Perm.mul_apply,ih,Nat.cast_succ,sum]
      exact motion _
  cases k with
  | ofNat n => exact (congrArg (fun r : Equiv.Perm State => r x) (zpow_natCast rotor n)).trans (pos _ _)
  | negSucc n =>
    rw [zpow_negSucc]
    apply (rotor ^ (n+1 : ℕ)).injective
    change (rotor^(n+1 : ℕ)) ((rotor^(n+1 : ℕ)).symm x) = _
    rw [Equiv.apply_symm_apply,pos,← sum,show Int.negSucc n+((n+1:ℕ):ℤ)=0 by omega,zero]
def ink (S : ℤ → Prop) [DecidablePred S] (z : H) :=
  if S z.1 then hot else blank
def chart (S : ℤ → Prop) [DecidablePred S] (p : State) : State :=
  (p.1,if S p.1.1 then Equiv.swap blank hot p.2 else p.2)
variable (S : ℤ → Prop) [DecidablePred S]
theorem twice : Function.Involutive (chart S) := by
  intro p;by_cases s : S p.1.1 <;> simp [chart,s]
lemma moving (z : H) : chart S (z,blank) = (z,ink S z) := by simp [chart,ink]
def run (k : ℤ) (p : State) := chart S (move k (chart S p))
theorem actual (k : ℤ) (p : State) : run S k p = chart S ((rotor ^ k) (chart S p)) := by
  rw [physical];rfl
theorem reversible (k : ℤ) : Function.Bijective (run S k) := by
  have rev : Function.LeftInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,add_neg_cancel,zero,twice S _]
  have r : Function.RightInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,neg_add_cancel,zero,twice S _]
  exact ⟨rev.injective,r.surjective⟩
theorem onLine (k : ℤ) (z : H) :
    run S k (z,ink S z) = (shift k z,ink S (shift k z)) := by
  rw [← moving,run,twice S _]
  have m : move k (z,blank) = (shift k z,blank) := by simp [move]
  rw [m,moving]
theorem still (k : ℤ) (p : State) (h : p.2 ≠ ink S p.1) : run S k p = p := by
  have e : (chart S p).2 ≠ blank := by
    intro a
    have g : chart S p = (p.1,blank) := Prod.ext rfl a
    have t := congrArg (chart S) g
    rw [twice S _,moving] at t
    exact h (congrArg Prod.snd t)
  rw [run,move,ite_eq_right e,twice S _]
def closed (k : ℤ) := ∀ t, S t → S (t+k)
def safe (k : ℤ) := ∀ p, (run S k p).2 = blank → p.2 = blank
def native (k : ℤ) := ∀ p, ∃ s, (run S k p).2 = gate s p.2
theorem safeIff (k : ℤ) : safe S k ↔ closed S k := by
  constructor
  · intro a t h
    by_contra e
    have bad := a ((t,false),ink S (t,false)) (by rw [onLine];simp [ink,shift,e])
    simp [ink,h,distinct] at bad
  · intro c p h
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : (run S k (z,ink S z)).2 = blank → ink S z = blank := by
        rw [onLine];by_cases g : S z.1
        · simp [ink,shift,g,c _ g,distinct]
        · simp [ink,g]
      exact a.trans (f _ (by simpa only [← eq] using h))
    · rwa [still S k p a] at h
theorem nativeIff (k : ℤ) : native S k ↔ closed S k := by
  constructor
  · intro n;apply (safeIff S k).mp
    intro p e
    obtain ⟨s,h⟩ := n p
    rw [h] at e
    exact Prod.ext (blankPreimage _ _ (Prod.mk.inj e).1).1 (blankPreimage _ _ (Prod.mk.inj e).2).1
  · intro c p
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : ∃ s, (run S k (z,ink S z)).2 = gate s (ink S z) := by
        rw [onLine]
        by_cases h : S z.1
        · exact ⟨none,by simp [ink,h,shift,c _ h];rfl⟩
        by_cases v : S (z.1+k)
        · exact ⟨some false,by simp [ink,h,shift,v];rfl⟩
        · exact ⟨none,by simp [ink,h,shift,v];rfl⟩
      rw [eq];exact f _
    · exact ⟨none,by rw [still S k p a];rfl⟩
#print axioms distinct
#print axioms perfect
#print axioms zero
#print axioms sum
#print axioms motion
#print axioms physical
#print axioms twice
#print axioms moving
#print axioms actual
#print axioms reversible
#print axioms onLine
#print axioms still
#print axioms safeIff
#print axioms nativeIff
end Register
end

section
namespace Spectrum
open Register Extension
variable (S : ℤ → Prop) [DecidablePred S]
def F (k : ℤ) := baseMap (run S k)
theorem stopped (k : ℤ) (z : H) (s : S z.1) :
    run S k (z,blank) = (z,blank) :=
  still S k _ (by simp [ink,s,Ne.symm distinct])
theorem moved (k : ℤ) (z : H) (s : ¬S z.1) :
    run S k (z,blank) = (shift k z,ink S (shift k z)) := by
  simpa only [show ink S z = blank by simp [ink,s]] using onLine S k z
theorem project (k : ℤ) (z : H) :
    F S k z = if S z.1 then z else shift k z := by
  unfold F baseMap
  by_cases s : S z.1
  · rw [stopped S k z s,ite_eq_left s]
  · rw [moved S k z s,ite_eq_right s]
theorem event (k : ℤ) (z : H) :
    marked (run S k) z ↔ ¬ S z.1 ∧ S (z.1+k) := by
  unfold marked;by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,distinct]
-- A collision detects a write even on a boundary where resets elsewhere are possible.
theorem clash (k : ℤ) :
    ¬Function.Injective (F S k) ↔ ∃ t, ¬ S t ∧ S (t+k) := by
  constructor
  · intro ne
    by_contra! a
    apply ne
    intro z w e
    rw [project,project] at e
    split at e <;> split at e
    · exact e
    · rename_i h n
      subst z;exact (a _ n h).elim
    · rename_i h n
      subst w;exact (a _ h n).elim
    · rcases z with ⟨x,b⟩;rcases w with ⟨y,c⟩;simpa [shift] using e
  · rintro ⟨t,h,s⟩ inj
    have e : F S k (t,false) = F S k (t+k,false) := by simp [project,shift,h,s]
    have q : t = t+k := (Prod.mk.inj (inj e)).1
    exact h (q.symm ▸ s)
theorem balance (k : ℤ) : safe S k ↔ Function.Injective (F S (-k)) := by
  rw [safeIff,(show Function.Injective (F S (-k)) ↔ ¬¬Function.Injective (F S (-k)) from not_not.symm),clash]
  constructor
  · rintro a ⟨t,h,e⟩
    exact h (by simpa using a _ e)
  · intro h t a;by_contra e
    exact h ⟨t+k,e,by simpa using a⟩
def bit (k : ℤ) (z : H) := decide ((run S k (z,blank)).2.1 ≠ 0)
theorem bitIff (k : ℤ) (z : H) : bit S k z = true ↔ marked (run S k) z := by
  rw [event,bit]
  by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,hot,blank]
theorem repair (k : ℤ) :
    Return.solve (fun z => (F S k z,bit S k z)) id ∧
    (Return.solve (F S k) id ↔ safe S (-k)) := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
      balance,neg_neg]
  refine ⟨?_,Iff.rfl⟩
  intro x y same
  obtain ⟨e,h⟩ := Prod.mk.inj same
  have sep (z : H) :
      (run S k (z,blank)).2 = if bit S k z then hot else blank := by
    simp only [bitIff,event]
    by_cases s : S z.1
    · rw [stopped S k z s];simp [s]
    · rw [moved S k z s];by_cases d : S (z.1+k) <;> simp [ink,shift,s,d]
  have a : run S k (x,blank) = run S k (y,blank) := Prod.ext e (by rw [sep,sep,h])
  exact (Prod.mk.inj ((reversible S k).1 a)).1
structure Additive (K : ℤ → Prop) : Prop where
  zero : K 0
  add : ∀ {i j}, K i → K j → K (i+j)
theorem realise (h : Additive S) (k : ℤ) :
    (safe S k ↔ S k) ∧ (native S k ↔ S k) ∧
    (Function.Injective (F S k) ↔ S (-k)) := by
  have t (d : ℤ) : closed S d ↔ S d :=
    ⟨fun q => by simpa using q 0 h.zero,fun a _ b => h.add b a⟩
  refine ⟨(safeIff S k).trans (t k),(nativeIff S k).trans (t k),?_⟩
  have b := balance S (-k)
  rw [neg_neg] at b
  exact b.symm.trans ((safeIff _ _).trans (t _))
theorem universal {X : Type} (P : X → Prop) (g : Dihedral.Perm X) :
    Additive (Dihedral.holds P g) :=
  ⟨Dihedral.identity P g,fun a b => Dihedral.add a b⟩
-- Same physical initial state, first encounter and hidden collision for every one-sided K.
def z (t : ℤ) : H := (t,false)
theorem sameFirst (h : S 0) (n : ¬ S (-1)) :
    chart S (z (-1),blank) = (z (-1),blank) ∧
    run S 1 (z (-1),blank) = (z 0,hot) ∧
    run S 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F S 1) id := by
  have eq : run S 1 (z (-1),blank) = (z 0,hot) := by
    rw [moved S 1 _ n];simp [shift,z,ink,h]
  have b := stopped S 1 (z 0) h
  refine ⟨by rw [moving];simp [ink,z,n],eq,b,?_⟩
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a
  have bad := a (z (-1)) (z 0) (by unfold F baseMap;rw [eq,b])
  simp [z] at bad
-- The entire classification, on a fixed pair of physical perfect matchings.
theorem classification :
    (∃ P : State → Prop, ∀ k : ℤ, Dihedral.holds P rotor k ↔ S k) ↔ Additive S := by
  constructor
  · rintro ⟨P,e⟩
    have c := universal P rotor
    exact ⟨(e 0).mp c.zero,fun {i j} a b => (e _).mp (c.add ((e i).mpr a) ((e j).mpr b))⟩
  · intro h
    let P (p : State) := (chart S p).2 ≠ blank
    refine ⟨P,fun k => ?_⟩
    rw [← (realise S h k).1]
    constructor
    · intro d p b
      by_contra e
      have u : P (chart S p) := by unfold P;rw [twice S p];exact e
      have j := d _ u
      rw [actual] at b
      exact j b
    · intro d p b c
      have y : (run S k (chart S p)).2 = blank := by
        rw [actual,twice S p];exact c
      exact b (d _ y)
#print axioms stopped
#print axioms moved
#print axioms project
#print axioms event
#print axioms clash
#print axioms balance
#print axioms bitIff
#print axioms repair
#print axioms realise
#print axioms universal
#print axioms sameFirst
#print axioms classification
end Spectrum
end

section
namespace Freedom
open Register Spectrum Extension
abbrev Vector (m : ℕ) := Fin m → Bool
variable {m : ℕ}
def slot (i : Fin m) : ℤ := m+1+(i.val : ℤ)
def K (v : Vector m) (t : ℤ) :=
  t = 0 ∨ 2*(m:ℤ)+1 ≤ t ∨ ∃ i : Fin m, t = slot i ∧ v i = true
instance (v : Vector m) : DecidablePred (K v) := by intro t;unfold K;infer_instance
lemma rangeK (v : Vector m) (t : ℤ) (h : K v t) : t = 0 ∨ (m:ℤ)+1 ≤ t := by
  rcases h with e|e|⟨i,rfl,_⟩
  · exact Or.inl e
  · omega
  · unfold slot;omega
theorem monoid (v : Vector m) : Spectrum.Additive (K v) := by
  refine ⟨Or.inl rfl,?_⟩
  intro a b h g
  rcases rangeK v a h with rfl|u
  · simpa using g
  rcases rangeK v b g with rfl|j
  · simpa using h
  exact Or.inr (Or.inl (by omega))
lemma atSlot (v : Vector m) (i : Fin m) : K v (slot i) ↔ v i = true := by
  constructor
  · rintro (a|a|⟨j,e,h⟩)
    · unfold slot at a;omega
    · unfold slot at a;omega
    · have eq : i = j := by apply Fin.ext;unfold slot at e;omega
      exact eq.symm ▸ h
  · exact fun h => Or.inr (Or.inr ⟨i,rfl,h⟩)
theorem first (v : Vector m) :
    run (K v) 1 (z (-1),blank) = (z 0,hot) ∧
    run (K v) 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F (K v) 1) id :=
  (sameFirst (K v) (monoid v).zero (fun e => by have := rangeK v _ e;omega)).2
theorem fixedCollisions (v : Vector m) (k : ℤ) (pos : 0 < k) :
    ¬Return.solve (F (K v) k) id ∧
      Return.solve (fun y => (F (K v) k y,bit (K v) k y)) id := by
  have j := repair (K v) k
  rw [j.2,(realise _ (monoid v) _).1]
  exact ⟨fun a => by have := rangeK v _ a;omega,j.1⟩
theorem choice (v : Vector m) (i : Fin m) :
    (native (K v) (slot i) ↔ v i = true) ∧
    (safe (K v) (slot i) ↔ v i = true) :=
  ⟨(realise _ (monoid v) _).2.1.trans (atSlot v i),(realise _ (monoid v) _).1.trans (atSlot v i)⟩
def snapshot (v : Vector m) (k : ℤ) := run (K v) k (z (-1),blank)
lemma path (v : Vector m) (k : ℤ) :
    snapshot v k = (z (k-1),if K v (k-1) then hot else blank) := by
  have h : ¬K v (-1) := fun a => by have := rangeK v _ a;omega
  rw [snapshot,moved _ _ _ h]
  simp [ink,shift,z,show -1+k=k-1 by omega]
def Outside (m : ℕ) := {k : ℤ // k ≤ (m:ℤ)+1 ∨ 2*(m:ℤ)+2 ≤ k}
def visible (v : Vector m) (k : Outside m) := snapshot v k.val
theorem agreement (v w : Vector m) : visible v = visible w := by
  funext k
  have e (u : Vector m) : K u (k.val-1) ↔ k.val-1=0 ∨ 2*(m:ℤ)+1 ≤ k.val-1 := by
    have t := k.property
    constructor
    · rintro (h|h|⟨i,h,_⟩)
      · exact Or.inl h
      · exact Or.inr h
      · unfold slot at h;omega
    · rintro (h|h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
  unfold visible;rw [path,path];simp only [e]
def profile (v : Vector m) (k : ℤ) := native (K v) k
theorem different : Function.Injective (profile (m:=m)) := by
  intro v w eq;funext i
  exact Bool.eq_iff_iff.mpr (((choice v i).1).symm.trans
    ((iff_of_eq (congrFun eq (slot i))).trans (choice w i).1))
theorem cost {Y : Type} (tag : Vector m → Y) :
    Return.solve (fun v => (visible v,tag v)) profile ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => different (h a b (Prod.ext (agreement a b) e)),
    fun h a b e => congrArg profile (h (Prod.mk.inj e).2)⟩
theorem bound {Y : Type} [Fintype Y] (tag : Vector m → Y)
    (h : Return.solve (fun v => (visible v,tag v)) profile) : 2^m ≤ Fintype.card Y := by
  simpa [Vector] using Fintype.card_le_of_injective _ ((cost tag).mp h)
theorem exactCost (m : ℕ) : Fintype.card (Vector m) = 2^m ∧
    Return.solve (fun v : Vector m => (visible v,v)) profile :=
  ⟨by simp [Vector],(cost id).mpr Function.injective_id⟩
def answer (v : Vector m) (k : ℤ) := decide (K v k)
theorem answers (v : Vector m) (k : ℤ) : answer v k = true ↔ profile v k := by
  rw [answer,decide_eq_true_eq,profile,(realise _ (monoid v) _).2.1]
theorem separating (a b : Vector m) (ne : a ≠ b) : ∃ k, answer a k ≠ answer b k := by
  by_contra! h
  exact ne (different (by funext k;exact propext ((answers a k).symm.trans
    ((iff_of_eq (congrArg (fun t => t=true) (h k))).trans (answers b k)))))
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum [FiniteDimensional ℂ Y] {rho : Vector m → T → Y} {D : ℤ → Bool → Y →ₗ[ℂ] Z}
    (h : Seven.Readable answer rho D) : 2^m ≤ finrank ℂ Y := by
  simpa [Vector] using Seven.dimension h separating
theorem quantumAttain (m : ℕ) :
    Seven.Readable (answer (m:=m)) Seven.basis (Seven.mask answer) ∧
      finrank ℂ (EuclideanSpace ℂ (Vector m)) = 2^m :=
  ⟨Seven.attains _,by simp [Vector]⟩
#print axioms rangeK
#print axioms monoid
#print axioms atSlot
#print axioms first
#print axioms fixedCollisions
#print axioms choice
#print axioms path
#print axioms agreement
#print axioms different
#print axioms cost
#print axioms bound
#print axioms exactCost
#print axioms answers
#print axioms separating
#print axioms quantum
#print axioms quantumAttain
end Freedom
end

section
namespace Cut
open Register Spectrum Extension
variable (S : ℤ → Prop)
def tight := ∀ a b c : ℤ, a ≤ b → b ≤ c → (S a ↔ S c) → (S a ↔ S b)
def up := ∀ a b : ℤ, a ≤ b → S a → S b
def down := ∀ a b : ℤ, a ≤ b → S b → S a
def nontrivial := ∃ x y, S x ∧ ¬S y
-- Unit variation on a binary label, with no preferred direction.
noncomputable def distance (a b : Prop) : ℕ := by classical exact if a ↔ b then 0 else 1
theorem triangle (a b c : Prop) :
    distance a c = distance a b + distance b c ↔ ((a ↔ c) → (a ↔ b)) := by
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;> simp [distance,ha,hb,hc]
theorem cost :
    (∀ a b c : ℤ, a ≤ b → b ≤ c →
      distance (S a) (S c) = distance (S a) (S b) + distance (S b) (S c)) ↔ tight S := by
  simp only [triangle,tight]
theorem straight : tight S ↔ up S ∨ down S := by
  constructor
  · intro h
    by_cases a : up S
    · exact Or.inl a
    right
    unfold up at a
    push Not at a
    obtain ⟨i,j,le,u,v⟩ := a
    intro r s b e
    by_contra d
    by_cases k : r ≤ i
    · by_cases l : j ≤ s
      · exact v ((h i j s le l (iff_of_true u e)).mp u)
      · exact d ((h r i j k le (iff_of_false d v)).mpr u)
    · by_cases l : s ≤ j
      · exact d ((h i r s (by omega) b (iff_of_true u e)).mp u)
      · exact v ((h i j s le (by omega) (iff_of_true u e)).mp u)
  · rintro (a|a) i j k l r e
    · exact ⟨a i j l,fun g => e.mpr (a j k r g)⟩
    · exact ⟨fun g => a j k r (e.mp g),a i j l⟩
theorem ascend : up S ↔ closed S 1 := by
  constructor
  · exact fun a t => a t _ (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (i+n) := by
      induction n with
      | zero => simpa using p
      | succ n ih => rw [Nat.cast_succ,← add_assoc];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
theorem descend : down S ↔ closed S (-1) := by
  constructor
  · exact fun a t => a _ t (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (j-n) := by
      induction n with
      | zero => simpa using p
      | succ n ih =>
        rw [Nat.cast_succ,show j-((n:ℤ)+1)=j-n+ -1 by omega];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
variable [DecidablePred S]
theorem derive :
    tight S ↔ safe S 1 ∨ safe S (-1) := by
  rw [straight,ascend,descend,safeIff,safeIff]
theorem forced (u : tight S) (v : nontrivial S) :
    (native S 1 ∧ ¬Return.solve (F S 1) id ∧ Function.Injective (F S (-1))) ∨
    (native S (-1) ∧ ¬Return.solve (F S (-1)) id ∧ Function.Injective (F S 1)) := by
  obtain ⟨i,j,a,b⟩ := v
  have ne (p : up S) (q : down S) : False := by
    rcases le_total i j with e|e
    · exact b (p i j e a)
    · exact b (q j i e a)
  have t := balance S (-1)
  rw [neg_neg] at t
  rw [(repair _ _).2,(repair _ (-1)).2,neg_neg,nativeIff,nativeIff,← t,
      ← balance S 1,safeIff,safeIff,← ascend,← descend]
  rcases (straight S).mp u with p|q
  · exact Or.inl ⟨p,ne p,p⟩
  · exact Or.inr ⟨q,fun p => ne p q,q⟩
omit [DecidablePred S] in
theorem unique (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) :
    ∀ t, S t ↔ x ≤ t := by
  have a : up S := ((straight S).mp h).resolve_right (fun d => l (d _ _ (by omega) r))
  exact fun t => ⟨fun e => by exact le_of_not_gt (fun n => l (a t _ (by omega) e)), fun q => a x t q r⟩
theorem allDelays (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) (k : ℤ) :
    (native S k ↔ 0 ≤ k) ∧ (safe S k ↔ 0 ≤ k) ∧
    (Function.Injective (F S k) ↔ k ≤ 0) := by
  have c (d : ℤ) : closed S d ↔ 0 ≤ d := by
    constructor
    · intro a;have := (unique S h x l r _).mp (a _ r);omega
    · intro e t p;rw [unique S h x l r] at p ⊢;omega
  have j := balance S (-k)
  rw [neg_neg] at j
  rw [nativeIff,← j,safeIff,safeIff,c,c]
  simp
-- Two individual observations at infinity need not determine the position of the cut.
def ray (a : ℤ) (t : ℤ) := a ≤ t
instance (a : ℤ) : DecidablePred (ray a) := fun t => inferInstanceAs (Decidable (a ≤ t))
theorem minimal (a : ℤ) : tight (ray a) ∧ nontrivial (ray a) :=
  ⟨(straight _).mpr (Or.inl (by unfold up ray;intros;omega)),
    ⟨a,a-1,le_rfl,by unfold ray;omega⟩⟩
theorem phase {Y : Type} (tag : ℤ → Y) :
    Return.solve (fun a => (J,tag a)) ray ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have u := h i j (Prod.ext rfl e)
    have k := congrFun u i
    have t := congrFun u j
    exact le_antisymm ((iff_of_eq t).mpr le_rfl) ((iff_of_eq k).mp le_rfl)
  · exact fun h _ _ e => congrArg _ (h (Prod.mk.inj e).2)
theorem timeless :
    safe (fun _ => False) 1 ∧ Function.Injective (F (fun _ => False) 1) ∧
    ¬∃ y, marked (run (fun _ => False) 1) y := by
  have s (k) : safe (fun _ => False) k := (safeIff _ _).mpr fun _ a => a
  have h := (balance _ (-1)).mp (s (-1));rw [neg_neg] at h
  exact ⟨s _,h,by rintro ⟨z,e⟩;exact ((event _ _ _).mp e).2⟩
theorem blink : ¬safe (fun t => t=0) 1 ∧
    run (fun t => t=0) 1 (z (-1),blank) = (z 0,hot) ∧
    ¬Return.solve (F (fun t => t=0) 1) id := by
  have g := sameFirst (fun t => t=0) rfl (by decide +kernel)
  refine ⟨?_,g.2.1,g.2.2.2⟩
  intro h;exact (by decide +kernel : (0:ℤ)+1≠0) ((safeIff _ _).mp h 0 rfl)
#print axioms triangle
#print axioms cost
#print axioms straight
#print axioms ascend
#print axioms descend
#print axioms derive
#print axioms forced
#print axioms unique
#print axioms allDelays
#print axioms minimal
#print axioms phase
#print axioms timeless
#print axioms blink
end Cut
end

section
namespace Flow
open Dihedral Direction
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma express (b : Bool) : port F h b = rot F h ^ (if b then (1:ℤ) else 0) * port F h false := by
  cases b
  · simp
  · simp only [ite_true,zpow_one,rot,mul_assoc,invol,mul_one]
include free in
theorem noOddFixed (k : ℤ) (x : X) : odd F h k x ≠ x := by
  have par : ∃ (m : ℤ) (b : Bool), k = m+m+(if b then 1 else 0) := by
    by_cases e : k%2=0
    · exact ⟨k/2,false,by simp;omega⟩
    · exact ⟨k/2,true,by simp;omega⟩
  obtain ⟨m,b,e⟩ := par
  have eq : odd F h k * rot F h ^ m = rot F h ^ m * port F h b := by
    rw [odd,mul_assoc,reflection,← mul_assoc,← zpow_add,express F h b,← mul_assoc,← zpow_add,
      show k + -m = m + (if b then 1 else 0) by omega]
  intro bad
  obtain ⟨y,rfl⟩ := (rot F h ^ m).surjective x
  have a : odd F h k ((rot F h ^ m) y) = (rot F h ^ m) (F b y) := DFunLike.congr_fun eq y
  exact free b y ((rot F h ^ m).injective (a.symm.trans bad))
def track (z x : X) := ∃ k : ℤ, (rot F h ^ k) z = x
lemma shift (z x : X) (j : ℤ) : track F h z ((rot F h ^ j) x) ↔ track F h z x := by
  constructor
  · rintro ⟨k,e⟩
    refine ⟨-j+k,?_⟩
    rw [zpow_add,Equiv.Perm.mul_apply,e,← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  · rintro ⟨k,rfl⟩
    exact ⟨j+k,by rw [zpow_add];rfl⟩
lemma cross (z x : X) (b : Bool) : track F h z (F b x) ↔ track F h z (F false x) := by
  change track F h z (port F h b x) ↔ _
  rw [express F h b,Equiv.Perm.mul_apply,shift];rfl
include free in
lemma separate (z x : X) (s : track F h z x) : ¬track F h z (F false x) := by
  rintro ⟨k,e⟩
  obtain ⟨i,rfl⟩ := s
  apply noOddFixed F h free (-k + -i) z
  -- The opposite sheet would give a reflection fixing z.
  have a : (rot F h ^ (-i)) (F false z) = (rot F h ^ k) z :=
    (DFunLike.congr_fun (reflection F h false i).symm z).trans e.symm
  have t := congrArg (⇑(rot F h ^ (-k))) a
  simp only [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero,Equiv.Perm.one_apply] at t
  exact t
noncomputable def slide (z : X) (i : ℤ) (x : X) : X := by
  classical
  exact if track F h z x then (rot F h ^ i) x
    else if track F h z (F false x) then (rot F h ^ (-i)) x else x
lemma reflectApply (b : Bool) (x : X) (i : ℤ) :
    F b ((rot F h ^ i) x) = (rot F h ^ (-i)) (F b x) :=
  DFunLike.congr_fun (reflection F h b i) x
lemma undo (z : X) (i : ℤ) (x : X) : slide F h z (-i) (slide F h z i x) = x := by
  classical
  by_cases a : track F h z x
  · simp only [slide,a,ite_true,shift]
    rw [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  by_cases b : track F h z (F false x)
  · simp only [slide,a,ite_false,b,ite_true,shift,reflectApply,neg_neg]
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero];rfl
  · simp [slide,a,b]
include free in
theorem symmetry (z : X) (i : ℤ) :
    Function.Bijective (slide F h z i) ∧ ∀ b x, slide F h z i (F b x) = F b (slide F h z i x) := by
  classical
  have left : Function.LeftInverse (slide F h z (-i)) (slide F h z i) := undo F h z i
  have right : Function.RightInverse (slide F h z (-i)) (slide F h z i) :=
    fun x => by simpa using undo F h z (-i) x
  refine ⟨⟨left.injective,right.surjective⟩,?_⟩
  intro b x
  have t : track F h z (F false (F b x)) ↔ track F h z x :=
    (cross F h z (F b x) b).symm.trans (by rw [h b _])
  by_cases a : track F h z x
  · have d := separate F h free z x a
    simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply]
  · by_cases d : track F h z (F false x) <;>
      simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply,neg_neg]
def intrinsic (P : X → Prop) := ∀ u : X → X, Function.Bijective u →
  (∀ b x, u (F b x) = F b (u x)) → ∀ x, P (u x) ↔ P x
include free
theorem blind (P : X → Prop) (p : intrinsic F P) (z : X) (i : ℤ) :
    P ((rot F h ^ i) z) ↔ P z := by
  have a := symmetry F h free z i
  have t : track F h z z := ⟨0,by rw [zpow_zero];rfl⟩
  simpa [slide,t] using p _ a.1 a.2 z
theorem impossible (P : X → Prop) (p : intrinsic F P) (w : List Bool) :
    ¬arrow P (eval F h w) := by
  rintro ⟨ok,x,a,b⟩
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at b;exact a ((blind F h free P p x k).mp b)
  · have v := ok _ b
    rw [e,oddInvolution F h k x] at v;exact a v
#print axioms express
#print axioms noOddFixed
#print axioms shift
#print axioms cross
#print axioms separate
#print axioms reflectApply
#print axioms undo
#print axioms symmetry
#print axioms blind
#print axioms impossible
end Flow
end

section
namespace Anonymity
open Dihedral Flow
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma join (w v : List Bool) (x : X) :
    eval F h (w++v) x = eval F h w (eval F h v x) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change F b (eval F h (w++v) x) = F b (eval F h w (eval F h v x))
    rw [ih]
lemma inv (w : List Bool) (x : X) :
    eval F h w.reverse (eval F h w x) = x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [List.reverse_cons,join]
    change eval F h w.reverse (F b (F b (eval F h w x))) = x
    rw [h b _,ih]
include free in
theorem stabilizer (w : List Bool) (z : X) (a : eval F h w z = z) (b : Bool) :
    eval F h w (F b z) = F b z := by
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at a ⊢
    have t := reflectApply F h b z k
    rw [a] at t
    have u := congrArg (⇑(rot F h ^ k)) t
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero] at u
    exact u
  · rw [e] at a
    exact (noOddFixed F h free k z a).elim
def link (z : X) (b : Bool) (x y : X) :=
  ∃ w : List Bool, eval F h w z = x ∧ eval F h w (F b z) = y
lemma swap (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b y x := by
  obtain ⟨w,rfl,rfl⟩ := a
  refine ⟨w++[b],join F h w [b] z,?_⟩
  rw [join]
  change eval F h w (F b (F b z)) = _
  rw [h b _]
lemma carry (z : X) (b c : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b (F c x) (F c y) := by
  obtain ⟨w,rfl,rfl⟩ := a
  exact ⟨c::w,rfl,rfl⟩
include free in
lemma single (z : X) (b : Bool) {x y u : X} (a : link F h z b x y) (j : link F h z b x u) :
    y = u := by
  obtain ⟨w,rfl,rfl⟩ := a
  obtain ⟨v,t,rfl⟩ := j
  have r : eval F h (v.reverse++w) z = z := by rw [join,← t,inv]
  have e := stabilizer F h free _ _ r b
  rw [join] at e
  apply (eval F h v.reverse).injective
  rw [e,inv]
noncomputable def exchange (z : X) (b : Bool) (x : X) : X := by
  classical
  exact if a : ∃ y, link F h z b x y then Classical.choose a else x
lemma outside (z : X) (b : Bool) (x : X) (a : ¬∃ y, link F h z b x y) :
    exchange F h z b x = x := by simp [exchange,a]
include free
lemma inside (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    exchange F h z b x = y := by
  have e : ∃ y, link F h z b x y := ⟨y,a⟩
  unfold exchange
  simp only [e,↓reduceDIte]
  exact single F h free _ _ (Classical.choose_spec e) a
theorem symmetry (z : X) (b : Bool) :
    Function.Involutive (exchange F h z b) ∧
    (∀ c x, exchange F h z b (F c x) = F c (exchange F h z b x)) ∧
    exchange F h z b z = F b z := by
  refine ⟨?_,?_,inside F h free _ _ ⟨[],rfl,rfl⟩⟩
  · intro x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (swap F h _ _ t)]
    · rw [outside F h z b x a,outside F h z b x a]
  · intro c x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (carry F h _ _ c t)]
    · rw [outside F h z b x a]
      apply outside
      rintro ⟨y,e⟩
      have k := carry F h _ _ c e
      rw [h c _] at k;exact a ⟨_,k⟩
theorem constant (P : X → Prop) (p : intrinsic F P) (w : List Bool) (x : X) :
    P (eval F h w x) ↔ P x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    obtain ⟨a,e,t⟩ := symmetry F h free (eval F h w x) b
    have s := p _ a.bijective e (eval F h w x)
    rw [t] at s
    exact s.trans ih
theorem adaptive (P : X → Prop) (p : intrinsic F P) (T : X → X)
    (reachable : ∀ x, ∃ w, eval F h w x = T x) (x : X) : P (T x) ↔ P x := by
  obtain ⟨w,u⟩ := reachable x
  rw [← u];exact constant F h free P p w x
#print axioms join
#print axioms inv
#print axioms stabilizer
#print axioms swap
#print axioms carry
#print axioms single
#print axioms outside
#print axioms inside
#print axioms symmetry
#print axioms constant
#print axioms adaptive
end Anonymity
end

section
namespace Rigidity
open Twin Extension Dihedral
variable {H : Type} (F : Bool → H × Registers → H × Registers)
  (h : Return.involutions F) (free : ∀ b x, F b x ≠ x)
def empty (x : H × Registers) := x.2 = blank
-- With any choice of finite path per state, no intrinsic blank can be lost.
include free in
theorem noBoundary (T : H × Registers → H × Registers)
    (r : Function.Bijective T) (reach : ∀ x, ∃ w, eval F h w x = T x)
    (intr : Flow.intrinsic F empty) :
    (∀ p, (T p).2 = blank ↔ p.2 = blank) ∧
    (¬∃ z, marked T z) ∧ Function.Bijective (baseMap T) ∧ Return.solve (baseMap T) id := by
  have law := Anonymity.adaptive F h free empty intr T reach
  have back (p) : (T p).2 = blank → p.2 = blank := (law p).mp
  have no : ¬∃ z, marked T z := by
    rintro ⟨z,a⟩;exact a ((law _).mpr rfl)
  have inj := not_not.mp (mt (feedback T r back).mpr no)
  have onto : Function.Surjective (baseMap T) := by
    intro y
    obtain ⟨x,⟨e,_⟩,_⟩ := oneBlank T r back y
    exact ⟨x,e⟩
  refine ⟨law,no,⟨inj,onto⟩,?_⟩
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres];exact inj
-- If the completed turn writes irreversibly, each individual pairing resets infinitely often.
include h in
theorem price (safe : ∀ p, (Encounter.turn F p).2 = blank → p.2 = blank)
    (loss : ¬Return.solve (baseMap (Encounter.turn F)) id) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, let p := (Encounter.turn F)^[n] y
           p.2 ≠ blank ∧ (F b p).2 = blank := by
  unfold Return.solve at loss
  rw [Obelisk.recovery_iff_constant_on_fibres] at loss
  obtain ⟨z,e⟩ := (feedback _ (Encounter.bijective F h) safe).mpr loss
  let P : H × Registers → Prop := fun x => x.2 ≠ blank
  have a : Direction.arrow P (Encounter.turn F) :=
    ⟨fun p r g => r (safe p g),⟨(z,blank),fun c => c rfl,e⟩⟩
  obtain ⟨y,i,t⟩ := Direction.pairings P F h a b
  exact ⟨y,i,fun n => ⟨(t n).1,not_not.mp (t n).2⟩⟩
theorem realised (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => system^[n] y) ∧
      ∀ n, let p := system^[n] y
           p.2 ≠ blank ∧ (lift b p).2 = blank := by
  have r : ∀ x, (system x).2 = blank → x.2 = blank :=
    origin system send send (fun x => lawful x)
  have loss : ¬ Return.solve (baseMap system) id := by
    unfold Return.solve
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact (feedback system reversible r).mp ⟨_,concrete.1⟩
  exact price lift (fun c => (pairing c).1) r loss b
theorem notIntrinsic : ¬ Flow.intrinsic lift empty := by
  intro i
  have a := noBoundary lift (fun c => (pairing c).1) (fun c => (pairing c).2)
    system reversible (fun x => ⟨[true,false],rfl⟩) i
  exact a.2.1 ⟨_,concrete.1⟩
-- The colour-blind port axiom already has both guarded two-port interpretations.
theorem portControl : (∀ b, Obelisk.One.Axiom (Seed.rule b)) ∧
    (∀ x, Obelisk.One.s (Seed.rule false) false true x = x) ∧
    (∀ x, Obelisk.One.s (Seed.rule true) false true x ≠ x) := Return.seedCases
#print axioms noBoundary
#print axioms price
#print axioms realised
#print axioms notIntrinsic
#print axioms portControl
end Rigidity
end
