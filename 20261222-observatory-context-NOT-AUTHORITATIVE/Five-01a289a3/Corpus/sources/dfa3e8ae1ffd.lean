import Obelisk.Recovery
import Std

namespace Origin
open Obelisk
set_option autoImplicit false

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

variable {A : Type} (B : A → A → Bool)

structure Three where
  a : A
  b : A
  c : A
  d : A
  ab : B a b = true
  bc : B b c = true
  cd : B c d = true

def closes (h : Three B) := B h.a h.d

def rectangular := ∀ a b c d, B a b = true → B b c = true →
  B c d = true → B a d = true

theorem endpoint_iff (sym : ∀ x y, B x y = B y x) :
    Recovers (fun h : Three B => h.d) (closes B) ↔ rectangular B := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same a b c d ab bc cd
    exact (same ⟨a,b,c,d,ab,bc,cd⟩ ⟨c,d,c,d,cd,(sym d c).trans cd,cd⟩ rfl).trans cd
  · intro r h k _
    exact (r _ _ _ _ h.ab h.bc h.cd).trans (r _ _ _ _ k.ab k.bc k.cd).symm

theorem rows_iff (sym : ∀ x y, B x y = B y x) :
    rectangular B ↔ ∀ a b c, B a b = true → B b c = true → B a = B c := by
  constructor
  · intro r a b c ab bc
    funext d
    have h := r a b c d ab bc
    have g := r c b a d ((sym c b).trans bc) ((sym b a).trans ab)
    cases e : B a d
    · cases f : B c d
      · rfl
      · exact (e.symm.trans (h f))
    · exact (g e).symm
  · intro h a b c d ab bc cd
    rw [h a b c ab bc]
    exact cd

inductive Walk : A → A → Bool → Prop where
  | nil (a) : Walk a a false
  | cons {a b c p} : B a b = true → Walk b c p → Walk a c (!p)

theorem parity (sym : ∀ x y, B x y = B y x) (silent : ∀ x, B x x = false)
    (r : rectangular B) {a c : A} {p : Bool} (w : Walk B a c p) :
    B a c = p ∧ (p = false → B a = B c) := by
  induction w with
  | nil x => exact ⟨silent x, fun _ => rfl⟩
  | @cons x y z q xy _ ih =>
    cases q
    · have e := ih.2 rfl
      exact ⟨(sym x z).trans ((congrFun e.symm x).trans ((sym y x).trans xy)), by simp⟩
    · have e := (rows_iff B sym).mp r x y z xy ih.1
      exact ⟨(congrFun e z).trans (silent z), fun _ => e⟩

-- Original 512-label table. Lower four bits v, next four bits u, high bit b.
abbrev S := BitVec 8
abbrev X := Bool × S
def dot (x y : S) := ((x[0] && y[4]) ^^ (x[1] && y[5]) ^^
  (x[2] && y[6]) ^^ (x[3] && y[7]) ^^ (x[4] && y[0]) ^^
  (x[5] && y[1]) ^^ (x[6] && y[2]) ^^ (x[7] && y[3]))
def cmp (x y : X) := x.1 ^^ y.1 ^^ dot x.2 y.2
def low (s : S) : X := (false,s)
def high (s : S) : X := (true,s)
def trial (s t : S) : Three cmp :=
  ⟨low s, high 0, low 0, high t, by simp [cmp,low,high,dot],
    by decide, by simp [cmp,low,high,dot]⟩

def localRecord (h : Three cmp) := (h.b,h.c,h.d,cmp h.a h.b,cmp h.a h.c)
theorem common (s t : S) : localRecord (trial s t) =
    (high 0, low 0, high t, true, false) := by
  simp [localRecord, trial, cmp, high, low, dot]

theorem separates (s u : S)
    (h : ∀ t, closes cmp (trial s t) = closes cmp (trial u t)) : s = u := by
  have a := h 1
  have b := h 2
  have c := h 4
  have d := h 8
  have e := h 16
  have f := h 32
  have g := h 64
  have i := h 128
  simp [closes,trial,cmp,low,high,dot] at a b c d e f g i
  apply BitVec.eq_of_getElem_eq
  intro j hj
  have k : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
  rcases k with k|k|k|k|k|k|k|k <;> subst j <;> assumption

def extra {M : Type} (m : S → M) (x : S × S) :=
  (localRecord (trial x.1 x.2),m x.1)
def goal (x : S × S) := closes cmp (trial x.1 x.2)

theorem memory_iff {M : Type} (m : S → M) :
    Recovers (extra m) goal ↔ (∀ s u, m s = m u → s = u) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same s u eq
    apply separates s u
    intro t
    apply same (s,t) (u,t)
    simp [extra,common,eq]
  · rintro inj ⟨s,t⟩ ⟨u,v⟩ eq
    have a := inj s u (congrArg Prod.snd eq)
    have b : t = v := congrArg (fun q => q.1.2.2.1.2) eq
    rw [a,b]

theorem collision : ¬ Recovers (fun x : S × S => localRecord (trial x.1 x.2)) goal := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro same
  have h := same (2,16) (3,16) (by decide)
  revert h
  decide

theorem delayed_bit :
    Recovers (fun x : S × S => (localRecord (trial x.1 x.2),dot x.1 x.2)) goal := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro x y e
  have h : dot x.1 x.2 = dot y.1 y.2 := congrArg Prod.snd e
  simp only [goal,closes,trial,cmp,low,high,h]

theorem eight_suffice :
    Recovers (fun h : Three cmp => (localRecord h,h.a.2)) (closes cmp) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro h k eq
  have a : h.a.2 = k.a.2 := by exact (congrArg (fun q : (X × X × X × Bool × Bool) × S => q.2) eq)
  have b : h.b = k.b := congrArg (fun q => q.1.1) eq
  have d : h.d = k.d := congrArg (fun q => q.1.2.2.1) eq
  have j := h.ab
  have l := k.ab
  simp only [cmp,a,b] at j l
  have e : h.a.1 = k.a.1 := by
    generalize k.b.1 = p, dot k.a.2 k.b.2 = q at j l
    revert j l
    generalize h.a.1 = x, k.a.1 = y
    cases x <;> cases y <;> cases p <;> cases q <;> decide
  simp only [closes,cmp,e,a,d]


-- For any current charge, every suffix occurs at one positive successor.
def next (c : X) (t : S) : X := (!(c.1 ^^ dot c.2 t),t)
theorem available (c : X) (t : S) : cmp c (next c t) = true := by
  simp only [cmp,next]
  generalize c.1 = i, dot c.2 t = j
  cases i <;> cases j <;> decide

theorem next_separates (c a b : X)
    (h : ∀ t, cmp a (next c t) = cmp b (next c t)) : a = b := by
  have e := h 0
  simp [cmp,next,dot] at e
  have k : a.2 = b.2 := by
    apply separates
    intro t
    have z := h t
    simp only [cmp,next,e] at z
    simp only [closes,trial,cmp,high,low]
    generalize b.1 = i, (!(c.1 ^^ dot c.2 t)) = j, dot a.2 t = p, dot b.2 t = q at z ⊢
    revert z
    cases i <;> cases j <;> cases p <;> cases q <;> decide
  exact Prod.ext e k

-- An arbitrary set of preparations, with any accessible pre-existing record.
theorem all_currents {P R : Type} (origin current : P → X) (r : P → R) :
    Recovers (fun z : P × S => (current z.1,r z.1,z.2))
      (fun z => cmp (origin z.1) (next (current z.1) z.2)) ↔
    Recovers (fun p => (current p,r p)) origin := by
  rw [Recovers, Recovers, recovery_iff_constant_on_fibres,
    recovery_iff_constant_on_fibres]
  constructor
  · intro h p q he
    obtain ⟨e,f⟩ := Prod.mk.inj he
    apply next_separates (current q)
    intro t
    have k := h (p,t) (q,t) (by simp [e,f])
    simpa only [e] using k
  · rintro h ⟨p,t⟩ ⟨q,u⟩ he
    obtain ⟨e,f⟩ := Prod.mk.inj he
    obtain ⟨g,k⟩ := Prod.mk.inj f
    have l := h p q (Prod.ext e g)
    change t = u at k
    simp only [l,e,k]
end Origin
#print axioms Origin.endpoint_iff
#print axioms Origin.parity
#print axioms Origin.memory_iff
#print axioms Origin.collision
#print axioms Origin.delayed_bit
#print axioms Origin.eight_suffice
#print axioms Origin.available
#print axioms Origin.all_currents
