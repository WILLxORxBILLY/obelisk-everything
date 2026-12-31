import Init
namespace Width
set_option autoImplicit false
set_option maxHeartbeats 2000000

/- Lower bound on the *persistent* packet for peak-two recursive Split,
   assuming the two separately encoded children are decoded by affine maps
   on the actual successful support. No refusal, full cube or arbitrary
   parent assumptions. Xor on natural numbers represents vector addition. -/
abbrev SetN := Nat → Prop
def InRange (n : Nat) (f : Nat → Nat) := ∀ i j, i < n → j < n → f i = f j → i = j
def Many (P : SetN) (n : Nat) := ∃ f, InRange n f ∧ ∀ i, i < n → P (f i)
theorem pigeon {n m : Nat} {f : Nat → Nat} (h : InRange n f)
    (hm : ∀ i, i < n → f i < m) : n ≤ m := by
  have a : ((List.range n).map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    exact fun p q e hp => e (h _ _ (List.mem_range.mp p) (List.mem_range.mp q) hp)
  have b : ((List.range n).map f) ⊆ List.range m := by
    intro v hv
    obtain ⟨i,u,rfl⟩ := List.mem_map.mp hv
    exact List.mem_range.mpr (hm _ (List.mem_range.mp u))
  simpa using a.length_le_of_subset b

inductive Diff (P : SetN) : SetN
  | zero : Diff P 0
  | pair {x y} (a : P x) (b : P y) : Diff P (x ^^^ y)
  | add {x y} (a : Diff P x) (b : Diff P y) : Diff P (x ^^^ y)
theorem fits {P : SetN} {k n : Nat} (cap : ∀ v, P v → v < 2^k)
    (h : Many (Diff P) n) : n ≤ 2^k := by
  obtain ⟨f,hf,hp⟩ := h
  apply pigeon hf
  intro i hi
  have a : ∀ v, Diff P v → v < 2^k := by
    intro v p
    induction p with
    | zero => exact Nat.two_pow_pos _
    | pair a b => exact Nat.xor_lt_two_pow (cap _ a) (cap _ b)
    | add _ _ ia ib => exact Nat.xor_lt_two_pow ia ib
  exact a _ (hp i hi)

theorem escape {S : SetN} {m n : Nat} (h : Many S m) (lt : n < m)
    (f : Nat → Nat) : ∃ x, S x ∧ ∀ i, i < n → f i ≠ x := by
  classical
  obtain ⟨g,hg,vg⟩ := h
  by_cases a : ∀ j, j < m → ∃ i, i < n ∧ f i = g j
  · let pick := fun j => if h : j < m then Classical.choose (a j h) else 0
    have hp : ∀ j, j < m → pick j < n ∧ f (pick j) = g j := by
      intro j hj
      simp only [pick,dite_eq_left hj]
      exact Classical.choose_spec (a j hj)
    have ho : InRange m pick := by
      intro i j hi hj e
      apply hg i j hi hj
      rw [← (hp i hi).2, ← (hp j hj).2,e]
    exact False.elim ((Nat.not_le.mpr lt) (pigeon ho (fun j hj => (hp j hj).1)))
  · simp only [Classical.not_forall] at a
    obtain ⟨j,d,hj⟩ := a
    exact ⟨_,vg j d,fun i hi e => hj ⟨i,hi,e⟩⟩

theorem cancel {a b c : Nat} (h : a ^^^ c = b ^^^ c) : a = b := by
  have q := congrArg (fun x => x ^^^ c) h
  simpa [Nat.xor_assoc] using q

/- Elementary basis extension. Double an explicitly indexed closed subset
   by translating it outside itself. -/
def Closed (P : SetN) (n : Nat) :=
  ∃ f : Nat → Nat, InRange n f ∧ (∀ i, i < n → P (f i)) ∧
    ∀ i j, i < n → j < n → ∃ k, k < n ∧ f k = f i ^^^ f j

theorem double {P : SetN} {n m : Nat} (base : Many (Diff P) m) (lt : n < m)
    (h : Closed (Diff P) n) : Closed (Diff P) (n*2) := by
  obtain ⟨f,hf,df,cf⟩ := h
  obtain ⟨x,hx,nx⟩ := escape base lt f
  let g := fun i => if i < n then f i else f (i-n) ^^^ x
  have no : ∀ i j, i < n → j < n → f i ≠ f j ^^^ x := by
    intro i j hi hj e
    obtain ⟨k,hk,ek⟩ := cf j i hj hi
    apply nx k hk
    rw [ek,e,←Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
  refine ⟨g,?_,?_,?_⟩
  · intro i j hi hj e
    simp only [g] at e
    split at e <;> split at e
    · exact hf i j (by omega) (by omega) e
    · exact False.elim (no i (j-n) (by omega) (by omega) e)
    · exact False.elim (no j (i-n) (by omega) (by omega) e.symm)
    · have t := hf (i-n) (j-n) (by omega) (by omega) (cancel e)
      omega
  · intro i hi
    simp only [g]
    split
    · exact df i (by omega)
    · exact .add (df (i-n) (by omega)) hx
  · intro i j hi hj
    by_cases a : i < n <;> by_cases b : j < n
    · obtain ⟨k,hk,ek⟩ := cf i j a b
      exact ⟨k,by omega,by simp [g,a,b,hk,ek]⟩
    · obtain ⟨k,hk,ek⟩ := cf i (j-n) a (by omega)
      exact ⟨k+n,by omega,by simp [g,a,b,ek,Nat.xor_assoc,show ¬ k+n<n by omega]⟩
    · obtain ⟨k,hk,ek⟩ := cf j (i-n) b (by omega)
      refine ⟨k+n,by omega,?_⟩
      rw [Nat.xor_comm (g i)]
      simp [g,a,b,ek,Nat.xor_assoc,show ¬ k+n<n by omega]
    · obtain ⟨k,hk,ek⟩ := cf (i-n) (j-n) (by omega) (by omega)
      refine ⟨k,by omega,?_⟩
      simp only [g,ite_eq_left hk,ite_eq_right a,ite_eq_right b,ek]
      rw [Nat.xor_assoc,← Nat.xor_assoc x,Nat.xor_comm x,Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

theorem base {P : SetN} (a : Many P 35) : Many (Diff P) (2^6) := by
  have t : Many (Diff P) 35 := by
    obtain ⟨f,h,v⟩ := a
    exact ⟨fun i => f i ^^^ f 0,fun i j hi hj e => h i j hi hj (cancel e),
      fun i hi => .pair (v i hi) (v 0 (by decide))⟩
  have b : Closed (Diff P) 1 :=
    ⟨fun _ => 0, fun i j hi hj _ => by omega, fun _ _ => .zero,
      fun _ _ _ _ => ⟨0,by decide,(Nat.zero_xor 0).symm⟩⟩
  have c := double t (by omega) b
  have d := double t (by omega) c
  have e := double t (by omega) d
  have f := double t (by omega) e
  have h6 := double t (by omega) f
  obtain ⟨g,u,v,_⟩ := double t (by omega) h6
  exact ⟨g,u,v⟩

def Linear (L : Nat → Nat) := ∀ a b, L (a ^^^ b) = L a ^^^ L b
/-- For each comparison choose a possibly different common partner. -/
def Arm (P A : SetN) (F G : Nat → Nat) := ∀ x y, A x → A y →
    ∃ p q, P p ∧ P q ∧ F p ^^^ F q = x ^^^ y ∧ G p = G q

theorem lift {P A : SetN} {F G : Nat → Nat} (f : Linear F) (g : Linear G)
    (a : Arm P A F G) {x : Nat} (dx : Diff A x) :
    ∃ p, Diff P p ∧ F p = x ∧ G p = 0 := by
  induction dx with
  | zero =>
    have z := f 0 0
    have w := g 0 0
    simp at z w
    exact ⟨0,.zero,z,w⟩
  | pair vx vy =>
    obtain ⟨i,j,vi,vj,fi,gi⟩ := a _ _ vx vy
    exact ⟨_,.pair vi vj,by rw [f,fi],by rw [g,gi,Nat.xor_self]⟩
  | add _ _ ih jh =>
    obtain ⟨i,vi,fi,gi⟩ := ih
    obtain ⟨j,vj,fj,gj⟩ := jh
    exact ⟨_,.add vi vj,by rw [f,fi,fj],by rw [g,gi,gj,Nat.xor_zero]⟩

theorem product {P A B : SetN} {F G : Nat → Nat} (f : Linear F) (g : Linear G)
    (a : Arm P A F G) (b : Arm P B G F) {n : Nat} (pos : 0 < n)
    (la : Many (Diff A) n) (lb : Many (Diff B) n) :
    Many (Diff P) (n*n) := by
  obtain ⟨u,hu,au⟩ := la
  obtain ⟨v,hv,bv⟩ := lb
  have w : ∀ t, t < n*n →
      ∃ p, Diff P p ∧ F p = u (t/n) ∧ G p = v (t%n) := by
    intro t ht
    obtain ⟨i,di,fi,gi⟩ := lift f g a (au (t/n) ((Nat.div_lt_iff_lt_mul pos).mpr ht))
    obtain ⟨j,dj,gj,fj⟩ := lift g f b (bv (t%n) (Nat.mod_lt _ pos))
    exact ⟨_,.add di dj,by rw [f,fi,fj,Nat.xor_zero],by rw [g,gi,gj,Nat.zero_xor]⟩
  let pick := fun t => if h : t < n*n then Classical.choose (w t h) else 0
  have hp : ∀ t, t < n*n → Diff P (pick t) ∧ F (pick t) = u (t/n) ∧ G (pick t) = v (t%n) := by
    intro t ht
    simp only [pick,dite_eq_left ht]
    exact Classical.choose_spec (w t ht)
  refine ⟨pick,?_,fun i hi => (hp i hi).1⟩
  intro i j hi hj eq
  have x := (hp i hi).2.1.symm.trans ((congrArg F eq).trans (hp j hj).2.1)
  have y := (hp i hi).2.2.symm.trans ((congrArg G eq).trans (hp j hj).2.2)
  have ex := hu _ _ ((Nat.div_lt_iff_lt_mul pos).mpr hi) ((Nat.div_lt_iff_lt_mul pos).mpr hj) x
  have ey := hv _ _ (Nat.mod_lt i pos) (Nat.mod_lt j pos) y
  calc i = n*(i/n) + i%n := (Nat.div_add_mod _ _).symm
       _ = n*(j/n) + j%n := by rw [ex,ey]
       _ = j := Nat.div_add_mod _ _

/- Level zero contains all 35 nonzero fresh values. Each subsequent
   level increases the cherry bound by one. -/
inductive Hierarchy : Nat → SetN → Prop
  | terminal {P} (pop : Many P 35) : Hierarchy 0 P
  | fork {h P A B F G} (f : Linear F) (g : Linear G)
      (a : Arm P A F G) (b : Arm P B G F)
      (left : Hierarchy h A) (right : Hierarchy h B) : Hierarchy (h+1) P

theorem growth {h : Nat} {P : SetN} (tree : Hierarchy h P) :
    Many (Diff P) (2^(6*2^h)) := by
  induction tree with
  | terminal p => exact base p
  | @fork h _ _ _ _ _ f g a b _ _ l r =>
    have q := product f g a b (Nat.two_pow_pos _) l r
    rw [Nat.pow_succ 2 h,←Nat.mul_assoc, Nat.mul_two,Nat.pow_add]
    exact q

theorem lower {h k : Nat} {P : SetN} (tree : Hierarchy h P) (cap : ∀ v, P v → v < 2^k) :
    6*2^h ≤ k := by
  have p := fits cap (growth tree)
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp p

theorem ten {k : Nat} {P : SetN} (tree : Hierarchy 5 P) (cap : ∀ v, P v → v < 2^k) :
    192 ≤ k := lower tree cap

#print axioms pigeon
#print axioms fits
#print axioms escape
#print axioms cancel
#print axioms double
#print axioms base
#print axioms lift
#print axioms product
#print axioms growth
#print axioms lower
#print axioms ten

/- From binary stage encodings on actual support to the linear maps above.
   The maps need not represent machine behavior outside that support. -/
abbrev Bit := Nat → Bool
def Aff (S : SetN) (b : Bit) := ∃ f : Bit,
  (∀ i j k, f (i ^^^ j ^^^ k) = (f i ^^ f j ^^ f k)) ∧ ∀ i, S i → f i = b i
theorem pin (S : SetN) (j : Nat) : Aff S (fun p => p.testBit j) :=
  ⟨_, fun _ _ _ => by simp only [Nat.testBit_xor],fun _ _ => rfl⟩
theorem fixed (S : SetN) (b : Bool) : Aff S (fun _ => b) :=
  ⟨_,fun _ _ _ => by simp,fun _ _ => rfl⟩

def PartialAction (S : SetN) (a t z : Bit) := ∀ p q, S p → S q → a p = a q →
    (t p = t q ↔ z p = z q)

theorem sameDelta (i j x y : Bool) (h : i = j ↔ x = y) : (i ^^ x) = (j ^^ y) := by
  cases i <;> cases j <;> cases x <;> cases y <;> simp_all

theorem bitTranslation (d : Bool → Bool) (i j k x y z : Bool) :
    ((x ^^ y ^^ z) ^^ d (i ^^ j ^^ k)) = ((x ^^ d i) ^^ (y ^^ d j) ^^ (z ^^ d k)) := by
  have b : d (i ^^ j ^^ k) = (d i ^^ d j ^^ d k) := by
    cases i <;> cases j <;> cases k <;> cases h : d false <;> cases g : d true <;> simp [h,g]
  rw [b]
  simp only [Bool.xor_left_comm,Bool.xor_comm]

theorem affineStep {S : SetN} {a t z : Bit} (act : PartialAction S a t z)
    (ha : Aff S a) (ht : Aff S t) : Aff S z := by
  classical
  let d := fun x => decide (∃ p, S p ∧ a p = x ∧ (t p ^^ z p) = true)
  have hd : ∀ p, S p → (t p ^^ d (a p)) = z p := by
    intro p hp
    have e : d (a p) = (t p ^^ z p) := by
      apply Bool.eq_iff_iff.mpr
      simp only [d,decide_eq_true_eq]
      constructor
      · rintro ⟨q,hq,h,e⟩
        rw [sameDelta _ _ _ _ (act p q hp hq h.symm)]
        exact e
      · exact fun h => ⟨p,hp,rfl,h⟩
    rw [e,←Bool.xor_assoc,Bool.xor_self]
    simp
  obtain ⟨f,hf,vf⟩ := ha
  obtain ⟨g,hg,vg⟩ := ht
  refine ⟨fun p => g p ^^ d (f p),?_,?_⟩
  · intro i j k
    simp only [hf,hg]
    exact bitTranslation _ _ _ _ _ _ _
  · intro i hi
    simp only [vf i hi,vg i hi]
    exact hd i hi

def pack : List Bit → Nat → Nat
  | [],_ => 0
  | b::bs,i => (b i).toNat ^^^ (pack bs i <<< 1)

theorem boolNat (x y z : Bool) :
    (x ^^ y ^^ z).toNat = (x.toNat ^^^ y.toNat ^^^ z.toNat) := by
  cases x <;> cases y <;> cases z <;> decide

theorem packed {S : SetN} {bs : List Bit} (h : ∀ b ∈ bs, Aff S b) :
    ∃ f : Nat → Nat, (∀ i j k, f (i ^^^ j ^^^ k) = (f i ^^^ f j ^^^ f k)) ∧
    ∀ i, S i → f i = pack bs i := by
  induction bs with
  | nil => exact ⟨fun _ => 0,fun _ _ _ => by simp,fun _ _ => rfl⟩
  | cons b bs ih =>
    obtain ⟨f,hf,vf⟩ := h b (by simp)
    obtain ⟨g,hg,vg⟩ := ih (fun u v => h u (List.mem_cons_of_mem b v))
    refine ⟨fun i => (f i).toNat ^^^ (g i <<< 1),?_,?_⟩
    · intro i j k
      simp only [hf,hg,boolNat,Nat.shiftLeft_xor_distrib]
      ac_rfl
    · intro i hi
      simp only [vf i hi,vg i hi]
      rfl

theorem response {S : SetN} {bs : List Bit} (h : ∀ b ∈ bs, Aff S b) :
    ∃ F c, Linear F ∧ ∀ i, S i → F i = pack bs i ^^^ c := by
  obtain ⟨f,hf,vf⟩ := packed h
  refine ⟨fun i => f i ^^^ f 0, f 0,?_,fun i hi => by simp only [vf _ hi]⟩
  intro a b
  have t := hf a 0 b
  rw [Nat.xor_zero] at t
  simp only [t,Nat.xor_assoc]

#print axioms pin
#print axioms fixed
#print axioms sameDelta
#print axioms bitTranslation
#print axioms affineStep
#print axioms boolNat
#print axioms packed
#print axioms response

/-- Pair-dependent witnesses provide the needed arm even if there is
    no single fresh or marked partner compatible with the entire family. -/
def Partner (P A : SetN) (s t : List Bit) := ∀ x y, A x → A y →
  ∃ p q, P p ∧ P q ∧ pack s p = x ∧ pack s q = y ∧ pack t p = pack t q

theorem arm {P A : SetN} {s t : List Bit} {F G : Nat → Nat} {c d : Nat}
    (a : ∀ p, P p → F p = pack s p ^^^ c)
    (b : ∀ p, P p → G p = pack t p ^^^ d) (w : Partner P A s t) : Arm P A F G := by
  intro x y hx hy
  obtain ⟨p,q,hp,hq,i,j,e⟩ := w x y hx hy
  refine ⟨p,q,hp,hq,?_,by rw [b _ hp,b _ hq,e]⟩
  rw [a _ hp,a _ hq,i,j,Nat.xor_assoc,← Nat.xor_assoc c,Nat.xor_comm c,
      Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

theorem assemble {h : Nat} {P A B : SetN} {s t : List Bit}
    (left : Hierarchy h A) (right : Hierarchy h B)
    (hs : ∀ b ∈ s, Aff P b) (ht : ∀ b ∈ t, Aff P b)
    (la : Partner P A s t) (rb : Partner P B t s) :
    Hierarchy (h+1) P := by
  obtain ⟨F,c,f,a⟩ := response hs
  obtain ⟨G,d,g,b⟩ := response ht
  exact .fork f g (arm a b la) (arm b a rb) left right
#print axioms arm
#print axioms assemble
end Width

namespace Width
theorem killed {P : SetN} {L : Nat → Nat} {b : Nat} (lin : Linear L)
    (same : ∀ i, P i → L i = b) {x} (dx : Diff P x) : L x = 0 := by
  induction dx with
  | zero =>
    have h := lin 0 0
    simp at h
    exact h
  | pair hi hj => rw [lin,same _ hi,same _ hj,Nat.xor_self]
  | add _ _ ha hb => rw [lin,ha,hb,Nat.xor_zero]

/-- Translates of a fixed-context difference space by distinct linear
    context images cannot overlap, even on joint encodings. -/
theorem contextLower {k : Nat} {P : SetN} (tree : Hierarchy 5 P)
    (cap : ∀ v, P v → v < 2^k) {L : Nat → Nat} {b : Nat}
    (lin : Linear L) (same : ∀ i, P i → L i = b)
    {n : Nat} (images : Many (fun v => ∃ z, z < 2^k ∧ L z = v) n) :
    n * 2^192 ≤ 2^k := by
  obtain ⟨v,uniq,occ⟩ := images
  let steps := 2^192
  have pos : 0 < steps := Nat.two_pow_pos _
  let addr := fun i => if h : i < n then Classical.choose (occ i h) else 0
  have addrOk : ∀ i, i < n → addr i < 2^k ∧ L (addr i) = v i := by
    intro i h
    simp only [addr,dite_eq_left h]
    exact Classical.choose_spec (occ i h)
  have gen : Many (Diff P) steps := growth tree
  obtain ⟨u,hu,live⟩ := gen
  let F := fun i => u (i%steps) ^^^ addr (i/steps)
  have readback : ∀ i, i < n*steps → L (F i) = v (i/steps) := by
    intro i hi
    unfold F
    rw [lin,killed lin same (live (i%steps) (Nat.mod_lt i pos)),
      Nat.zero_xor,(addrOk _ ((Nat.div_lt_iff_lt_mul pos).mpr hi)).2]
  have unique : InRange (n*steps) F := by
    intro i j hi hj h
    have q := uniq _ _ ((Nat.div_lt_iff_lt_mul pos).mpr hi)
      ((Nat.div_lt_iff_lt_mul pos).mpr hj)
      ((readback _ hi).symm.trans ((congrArg L h).trans (readback _ hj)))
    unfold F at h
    rw [q] at h
    have r := hu _ _ (Nat.mod_lt i pos) (Nat.mod_lt j pos) (cancel h)
    exact (Nat.div_add_mod i steps).symm.trans (by rw [q,r,Nat.div_add_mod])
  apply pigeon unique
  intro i hi
  have inside : ∀ x, Diff P x → x < 2^k := by
    intro x dx
    induction dx with
    | zero => exact Nat.two_pow_pos _
    | pair p q => exact Nat.xor_lt_two_pow (cap _ p) (cap _ q)
    | add _ _ a b => exact Nat.xor_lt_two_pow a b
  exact Nat.xor_lt_two_pow (inside _ (live _ (Nat.mod_lt i pos)))
    (addrOk _ ((Nat.div_lt_iff_lt_mul pos).mpr hi)).1

theorem index211 {k : Nat} (count : 499968 * 2^192 ≤ 2^k) : 211 ≤ k := by
  apply Nat.le_of_not_gt
  intro h
  have a := Nat.pow_le_pow_right (by decide : 0 < 2) (show k ≤ 210 by omega)
  exact (by decide : ¬ (499968 * 2^192 ≤ 2^210)) (Nat.le_trans count a)

theorem explicit213 {k : Nat} (count : 2^21 * 2^192 ≤ 2^k) : 213 ≤ k := by
  rw [← Nat.pow_add] at count
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp count

#print axioms killed
#print axioms contextLower
#print axioms index211
#print axioms explicit213
end Width

namespace Width
/-- If every output axis appears as a difference, then the *linear* image
    on the ambient source space contains every bit string of this width.
    No promise that the extra strings are themselves valid contexts. -/
theorem fullImage {k m : Nat} {L : Nat → Nat} (lin : Linear L)
    (axes : ∀ i, i < m → ∃ p q, p < 2^k ∧ q < 2^k ∧ L p ^^^ L q = 2^i) :
    Many (fun v => ∃ z, z < 2^k ∧ L z = v) (2^m) := by
  have aux : ∀ a, a ≤ m → ∀ v : Nat, ∃ z, z < 2^k ∧
      ∀ i, (L z).testBit i = if i < a then v.testBit i else false := by
    intro a
    induction a with
    | zero =>
      intro _ v
      have e := lin 0 0
      simp at e
      exact ⟨0,Nat.two_pow_pos k,fun i => by simp [e]⟩
    | succ a ih =>
      intro ha v
      obtain ⟨z,hz,old⟩ := ih (by omega) v
      obtain ⟨p,q,hp,hq,eq⟩ := axes a ha
      cases e : v.testBit a with
      | false =>
        refine ⟨z,hz,fun i => ?_⟩
        rw [old]
        by_cases y : i = a
        · simp [y,e]
        · simp [show (i < a+1) = (i < a) from propext (by omega)]
      | true =>
        refine ⟨z ^^^ (p ^^^ q),Nat.xor_lt_two_pow hz (Nat.xor_lt_two_pow hp hq),fun i => ?_⟩
        rw [lin,lin,eq,Nat.testBit_xor,Nat.testBit_two_pow,old]
        by_cases y : i = a
        · simp [y,e]
        · simp [Ne.symm y,show (i < a+1) = (i < a) from propext (by omega)]
  refine ⟨id,fun _ _ _ _ e => e,fun i hi => ?_⟩
  obtain ⟨z,hz,all⟩ := aux m (Nat.le_refl m) i
  refine ⟨z,hz,Nat.eq_of_testBit_eq (fun j => ?_)⟩
  rw [all]
  split
  · rfl
  · next h =>
    exact (Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hi
      (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_not_gt h)))).symm
#print axioms fullImage
end Width
