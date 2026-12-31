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

theorem base {P : SetN} (a : Many P 17) : Many (Diff P) (2^5) := by
  have t : Many (Diff P) 17 := by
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
  obtain ⟨g,u,v,_⟩ := double t (by omega) f
  exact ⟨g,u,v⟩

def Linear (L : Nat → Nat) := ∀ a b, L (a ^^^ b) = L a ^^^ L b
/-- Vary the first child while holding the other at a fixed leaf.
    F and G denote the linear parts of the two output projections. -/
def Arm (P A : SetN) (F G : Nat → Nat) := ∃ c d, ∀ x, A x →
    ∃ p, P p ∧ F p = (x ^^^ c) ∧ G p = d

theorem lift {P A : SetN} {F G : Nat → Nat} (f : Linear F) (g : Linear G)
    (a : Arm P A F G) {x : Nat} (dx : Diff A x) :
    ∃ p, Diff P p ∧ F p = x ∧ G p = 0 := by
  obtain ⟨c,d,h⟩ := a
  induction dx with
  | zero =>
    have z := f 0 0
    have w := g 0 0
    simp at z w
    exact ⟨0,.zero,z,w⟩
  | pair a b =>
    obtain ⟨i,vi,fi,gi⟩ := h _ a
    obtain ⟨j,vj,fj,gj⟩ := h _ b
    refine ⟨_,.pair vi vj,?_,by rw [g,gi,gj,Nat.xor_self]⟩
    rw [f,fi,fj,Nat.xor_assoc,← Nat.xor_assoc c,Nat.xor_comm c,
        Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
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

/- A hierarchy of height h uses positive trees with at most h+2 leaves.
   At a hitting outer pair the base consists of 17 valid trees. The two
   recursive subproblems can use any middle hitting both outer ends. -/
inductive Hierarchy : Nat → SetN → Prop
  | terminal {P} (pop : Many P 17) : Hierarchy 0 P
  | fork {h P A B F G} (f : Linear F) (g : Linear G)
      (a : Arm P A F G) (b : Arm P B G F)
      (left : Hierarchy h A) (right : Hierarchy h B) : Hierarchy (h+1) P

theorem growth {h : Nat} {P : SetN} (tree : Hierarchy h P) :
    Many (Diff P) (2^(5*2^h)) := by
  induction tree with
  | terminal p => exact base p
  | @fork h _ _ _ _ _ f g a b _ _ l r =>
    have q := product f g a b (Nat.two_pow_pos _) l r
    rw [Nat.pow_succ 2 h,←Nat.mul_assoc, Nat.mul_two,Nat.pow_add]
    exact q

theorem lower {h k : Nat} {P : SetN} (tree : Hierarchy h P) (cap : ∀ v, P v → v < 2^k) :
    5*2^h ≤ k := by
  have p := fits cap (growth tree)
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp p

theorem ten {k : Nat} {P : SetN} (tree : Hierarchy 8 P) (cap : ∀ v, P v → v < 2^k) :
    1280 ≤ k := lower tree cap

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

/-- Each output bank reads its own binary child code. Positive hierarchy
    arms need just two families of successful parents. -/
theorem assemble {h : Nat} {P A B : SetN} {s t : List Bit}
    (left : Hierarchy h A) (right : Hierarchy h B)
    (hs : ∀ b ∈ s, Aff P b) (ht : ∀ b ∈ t, Aff P b)
    (la : ∃ z, ∀ x, A x → ∃ p, P p ∧ pack s p = x ∧ pack t p = z)
    (rb : ∃ z, ∀ y, B y → ∃ p, P p ∧ pack t p = y ∧ pack s p = z) :
    Hierarchy (h+1) P := by
  obtain ⟨F,c,f,a⟩ := response hs
  obtain ⟨G,d,g,b⟩ := response ht
  refine .fork f g ?_ ?_ left right
  · obtain ⟨z,e⟩ := la
    refine ⟨c,z ^^^ d,?_⟩
    intro x hx
    obtain ⟨p,hp,u,v⟩ := e x hx
    exact ⟨p,hp,by rw [a _ hp,u],by rw [b _ hp,v]⟩
  · obtain ⟨z,e⟩ := rb
    refine ⟨d,z ^^^ c,?_⟩
    intro x hx
    obtain ⟨p,hp,u,v⟩ := e x hx
    exact ⟨p,hp,by rw [b _ hp,u],by rw [a _ hp,v]⟩
#print axioms assemble
end Width
