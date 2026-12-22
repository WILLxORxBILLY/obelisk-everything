import Obelisk

namespace Directions
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
set_option synthInstance.maxSize 4096

def Recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem fibre {X Y Z : Type} (r : X → Y) (t : X → Z) :
    Recover r t ↔ ∀ a b, r a = r b → t a = t b :=
  Obelisk.recovery_iff_constant_on_fibres r t

structure Space (V : Type) where
  add : V → V → V
  B : V → V → Bool
  Q : V → Bool
  comm : ∀ x y, add x y = add y x
  cancel : ∀ x y, add (add x y) y = x
  shuffle : ∀ x y z, add (add x z) y = add (add x y) z
  twice : ∀ x y z, add (add x z) (add y z) = add x y
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  bil : ∀ x y z, B (add x y) z = (B x z ^^ B y z)
  pol : ∀ x y, Q (add x y) = (Q x ^^ Q y ^^ B x y)

variable {V I : Type} [DecidableEq I] (s : Space V)
def Closed (S : V → Prop) := ∀ x y, S x → S y → s.B x y = true → S (s.add x y)
def Full (e : I → V) := ∀ S, Closed s S → (∀ j, S (e j)) → ∀ x, s.Q x = true → S x
def delta (i j : I) := decide (i = j)

structure Frame (s : Space V) (I : Type) [DecidableEq I] where
  e : I → V
  d : I → V
  unit : ∀ i, s.Q (e i) = true
  dual : ∀ i j, s.B (d i) (e j) = delta i j
  sep : ∀ x y, (∀ j, s.B x (e j) = s.B y (e j)) → x = y
  full : Full s e

theorem bilR (x y z : V) : s.B x (s.add y z) = (s.B x y ^^ s.B x z) := by
  rw [s.sym,s.bil,s.sym y x,s.sym z x]

def tau (z x : V) := if s.B x z then s.add x z else x
theorem tau_sq (z x : V) : tau s z (tau s z x) = x := by
  unfold tau
  cases e : s.B x z <;> simp [s.bil,s.alt,e,s.cancel]

theorem tau_Q {z : V} (h : s.Q z = true) (x : V) : s.Q (tau s z x) = s.Q x := by
  unfold tau
  cases e : s.B x z <;> simp [s.pol,e,h]

theorem tau_B (z x y : V) : s.B (tau s z x) (tau s z y) = s.B x y := by
  unfold tau
  cases a : s.B x z <;> cases b : s.B y z <;>
    simp [s.bil,bilR,s.alt,s.sym z y,a,b]

theorem tau_add (z x y : V) : tau s z (s.add x y) = s.add (tau s z x) (tau s z y) := by
  unfold tau
  rw [s.bil]
  cases a : s.B x z <;> cases b : s.B y z <;> simp [s.twice]
  · rw [s.comm x y,s.comm x (s.add y z),s.shuffle]
  · rw [s.shuffle]

omit [DecidableEq I] in
theorem transport {e : I → V} (f : Full s e) {z : V} (h : s.Q z = true) :
    Full s (fun i => tau s z (e i)) := by
  intro S k m x hx
  have cl : Closed s (fun t => S (tau s z t)) := by
    intro a b u v w
    change S (tau s z (s.add a b))
    rw [tau_add]
    exact k _ _ u v ((tau_B s z a b).trans w)
  have a : S (tau s z (tau s z x)) := f _ cl m _ ((tau_Q s h x).trans hx)
  rwa [tau_sq] at a

variable {s} (f : Frame s I)
def Row (i : I) (x : V) := ∀ j, j ≠ i → s.B x (f.e j) = s.B (f.e i) (f.e j)
def repl (i : I) (x : V) := fun j => if j = i then x else f.e j
def Fits (i : I) (x : V) := s.Q x = true ∧ Row f i x ∧ Full s (repl f i x)
def mate (i : I) := s.add (f.e i) (f.d i)
def safe (i : I) := s.Q (f.d i) = false

theorem old_fit (i : I) : Fits f i (f.e i) := by
  refine ⟨f.unit _,fun _ _ => rfl,?_⟩
  have e : repl f i (f.e i) = f.e := by funext j; by_cases h : j = i <;> simp [repl,h]
  rw [e]
  exact f.full

theorem mate_pair (i : I) : s.B (mate f i) (f.e i) = true := by
  simp [mate,s.bil,s.alt,f.dual,delta]
theorem mate_ne (i : I) : mate f i ≠ f.e i := by
  intro h
  have e := mate_pair f i
  rw [h,s.alt] at e
  contradiction

theorem mate_row (i : I) : Row f i (mate f i) := by
  intro j k
  simp [mate,s.bil,f.dual,delta,Ne.symm k]
theorem mate_Q (i : I) : s.Q (mate f i) = s.Q (f.d i) := by
  rw [mate,s.pol,f.unit,s.sym,f.dual]
  cases h : s.Q (f.d i) <;> simp [delta]

theorem alternatives (i : I) (x : V) :
    Fits f i x ↔ x = f.e i ∨ (x = mate f i ∧ s.Q (f.d i) = true) := by
  constructor
  · rintro ⟨u,r,_⟩
    cases h : s.B x (f.e i)
    · left
      apply f.sep
      intro j
      by_cases k : j = i
      · subst j; rw [h,s.alt]
      · exact r j k
    · have w : x = mate f i := by
        apply f.sep
        intro j
        by_cases k : j = i
        · subst j; rw [h,mate_pair]
        · exact (r j k).trans (mate_row f i j k).symm
      exact .inr ⟨w,(mate_Q f i).symm.trans (w ▸ u)⟩
  · rintro (rfl|⟨rfl,h⟩)
    · exact old_fit f i
    refine ⟨(mate_Q f i).trans h,mate_row f i,?_⟩
    have eq : repl f i (mate f i) = fun j => tau s (f.d i) (f.e j) := by
      funext j
      unfold tau
      rw [s.sym,f.dual]
      by_cases k : j = i
      · subst j; simp [repl,delta,mate]
      · simp [repl,delta,k,Ne.symm k]
    rw [eq]
    exact transport s f.full h

abbrev World (i : I) := {x // Fits f i x}
def read (i : I) (x : World f i) : I → Bool :=
  fun j => if j = i then false else s.B x.val (f.e j)
theorem identical (i : I) (x y : World f i) : read f i x = read f i y := by
  funext j
  by_cases h : j = i
  · simp [read,h]
  · simp only [read,ite_eq_right h]
    exact (x.property.2.1 j h).trans (y.property.2.1 j h).symm

theorem exact_repair (i : I) {Y : Type} (tag : V → Y) :
    Recover (fun x : World f i => (read f i x,tag x.val)) Subtype.val ↔
      (s.Q (f.d i) = true → tag (f.e i) ≠ tag (mate f i)) := by
  rw [fibre]
  constructor
  · intro h r b
    let x : World f i := ⟨f.e i,old_fit f i⟩
    let y : World f i := ⟨mate f i,(alternatives _ _ _).mpr (.inr ⟨rfl,r⟩)⟩
    exact mate_ne f i (h x y (Prod.ext (identical _ _ _ _) b)).symm
  · rintro k ⟨x,h⟩ ⟨y,g⟩ e
    have b : tag x = tag y := congrArg Prod.snd e
    rcases (alternatives _ _ _).mp h with rfl|⟨rfl,r⟩ <;>
      rcases (alternatives _ _ _).mp g with rfl|⟨rfl,t⟩
    · rfl
    · exact (k t b).elim
    · exact (k r b.symm).elim
    · rfl

theorem recover_iff (i : I) : Recover (read f i) Subtype.val ↔ safe f i := by
  have e : Recover (read f i) Subtype.val ↔
      Recover (fun x : World f i => (read f i x,())) Subtype.val := by
    rw [fibre,fibre]
    simp
  rw [e,exact_repair f i (fun _ => ())]
  simp [safe]

theorem compare_iff (i : I) (t : V) :
    Recover (fun x : World f i => (read f i x,s.B x.val t)) Subtype.val ↔
      safe f i ∨ s.B (f.d i) t = true := by
  rw [exact_repair f i (fun x => s.B x t)]
  unfold safe mate
  rw [s.bil]
  cases s.Q (f.d i) <;> cases s.B (f.d i) t <;> cases s.B (f.e i) t <;> decide

theorem one_bit (i : I) :
    Recover (fun x : World f i => (read f i x,s.B x.val (f.e i))) Subtype.val :=
  (compare_iff f i _).mpr (.inr (by simp [f.dual,delta]))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms fibre
#print axioms bilR
#print axioms tau_sq
#print axioms tau_Q
#print axioms tau_B
#print axioms tau_add
#print axioms transport
#print axioms old_fit
#print axioms mate_pair
#print axioms mate_ne
#print axioms mate_row
#print axioms mate_Q
#print axioms alternatives
#print axioms identical
#print axioms exact_repair
#print axioms recover_iff
#print axioms compare_iff
#print axioms one_bit
end Directions
