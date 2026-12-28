import Std

/-!
# Two literal exchanges for a square root on a shared register

The input consists of three independent bits in a fixed port encoding.
A gate returns one port. All fixed ports, copies and rewiring are free.
The cost excludes getting the input into this encoding.

The two local table laws used below are exactly the diagonal skip
(`forcing/axiom/One.lean`, lines 14–15 and theorem `diag`) and the
conclusion of `Obelisk.One.Axiom.fourth` (`forcing/axiom/Axiom.lean`,
lines 44–50). The latter gives both swaps on a single quadruple.
-/

set_option autoImplicit false

namespace WitnessPorts
variable {P : Type}

structure Reg (α : Type) where
  x : α
  y : α
  k : α

abbrev Bits := Reg Bool

def swap {α : Type} (v : Reg α) : Reg α := ⟨v.y, v.x, v.k⟩
def R (v : Bits) : Bits := ⟨!v.x, v.y, v.k ^^ v.x⟩
def I (v : Bits) : Bits := swap (R (swap v))
def J (v : Bits) : Bits := ⟨v.x, v.y, !v.k⟩

theorem I_apply (v : Bits) : I v = ⟨v.x, !v.y, v.k ^^ v.y⟩ := rfl

theorem common_square (v : Bits) :
    R (R v) = J v ∧ I (I v) = J v ∧ R (I v) = I (R v) ∧ J v ≠ v := by
  rcases v with ⟨x,y,k⟩
  cases x <;> cases y <;> cases k <;> exact ⟨rfl,rfl,rfl,by intro h; cases h⟩

abbrev Op (P : Type) := P → P → P → P

/-- Only one diagonal and two opposite swaps are needed. -/
structure Frame (S : Op P) where
  X : Bool → P
  K : Bool → P
  diffX : X false ≠ X true
  diffK : K false ≠ K true
  apart : ∀ x k, X x ≠ K k
  skip : S (X false) (X false) = id
  swapK : ∀ k, S (X false) (X true) (K k) = K (!k)
  swapX : ∀ x, S (K false) (K true) (X x) = X (!x)

variable {S : Op P}

def two (a b : P) : Bool → P
  | false => a
  | true => b

/-- Instantiation with the local consequences of the exchange law.
Use the repo's diagonalized exchange `s H` for S. -/
def fromTriple (a b e : P) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
    (diag : S a a = id)
    (fourth : let d := S a b e
              d ≠ a ∧ d ≠ b ∧ d ≠ e ∧ S a b d = e ∧
              S e d a = b ∧ S e d b = a ∧ d ≠ S a e b) : Frame S where
  X := two a b
  K := two e (S a b e)
  diffX := ab
  diffK := fourth.2.2.1.symm
  apart := by
    intro x k
    cases x <;> cases k
    · exact ae
    · exact fourth.1.symm
    · exact be
    · exact fourth.2.1.symm
  skip := diag
  swapK := by
    intro k
    cases k
    · rfl
    · exact fourth.2.2.2.1
  swapX := by
    intro x
    cases x
    · exact fourth.2.2.2.2.1
    · exact fourth.2.2.2.2.2.1

namespace Frame
variable (F : Frame S)

def encode (v : Bits) : Reg P := ⟨F.X v.x, F.X v.y, F.K v.k⟩

theorem faithful : Function.Injective F.encode := by
  have inj {f : Bool → P} (d : f false ≠ f true) : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> first | rfl | exact (d h).elim | exact (d h.symm).elim
  rintro ⟨x,y,k⟩ ⟨u,v,t⟩ h
  obtain ⟨rfl,rfl,rfl⟩ : x = u ∧ y = v ∧ k = t :=
    ⟨inj F.diffX (congrArg Reg.x h), inj F.diffX (congrArg Reg.y h),
     inj F.diffK (congrArg Reg.k h)⟩
  rfl

/-- A variable anchor suffices. No readout or branching occurs. -/
theorem toggle (x k : Bool) :
    S (F.X false) (F.X x) (F.K k) = F.K (k ^^ x) := by
  cases x
  · rw [F.skip, Bool.xor_false]; rfl
  · rw [F.swapK, Bool.xor_true]

def runR (p : Reg P) : Reg P :=
  ⟨S (F.K false) (F.K true) p.x, p.y, S (F.X false) p.x p.k⟩

def runI (p : Reg P) : Reg P := swap (F.runR (swap p))
def runJ (p : Reg P) : Reg P := ⟨p.x, p.y, S (F.X false) (F.X true) p.k⟩

theorem execute (v : Bits) :
    F.runR (F.encode v) = F.encode (R v) ∧
    F.runI (F.encode v) = F.encode (I v) ∧
    F.runJ (F.encode v) = F.encode (J v) := by
  simp only [runI, runR, runJ, encode, swap, F.swapX, F.swapK, F.toggle, I, R, J,
    and_self]

/-! A straight-line program stores one wire per gate. Its output may
select any three wires, including constants, inputs and copies. -/
abbrev Wire (P : Type) := Bits → P

def free (f : Wire P) : Prop :=
  f = (fun v => F.X v.x) ∨ f = (fun v => F.X v.y) ∨
  f = (fun v => F.K v.k) ∨ ∃ c, f = fun _ => c

def ready (l : List (Wire P)) (f : Wire P) : Prop := F.free f ∨ f ∈ l

inductive Built : List (Wire P) → Prop
  | nil : Built []
  | gate {l : List (Wire P)} (a b c : Wire P) (prev : Built l)
      (ha : F.ready l a) (hb : F.ready l b) (hc : F.ready l c) :
      Built ((fun v => S (a v) (b v) (c v)) :: l)

def outputs (l : List (Wire P)) (T : Bits → Bits) : Prop :=
  F.ready l (fun v => F.X (T v).x) ∧ F.ready l (fun v => F.X (T v).y) ∧
  F.ready l (fun v => F.K (T v).k)

def cost (T : Bits → Bits) (n : Nat) : Prop :=
  ∃ l, F.Built l ∧ l.length = n ∧ F.outputs l T

private theorem const (l : List (Wire P)) (c : P) :
    F.ready l (fun _ => c) := .inl (.inr (.inr (.inr ⟨c,rfl⟩)))

private theorem initialX (l : List (Wire P)) :
    F.ready l (fun v => F.X v.x) := .inl (.inl rfl)

private theorem initialY (l : List (Wire P)) :
    F.ready l (fun v => F.X v.y) := .inl (.inr (.inl rfl))

private theorem initialK (l : List (Wire P)) :
    F.ready l (fun v => F.K v.k) := .inl (.inr (.inr (.inl rfl)))

theorem attainable : F.cost R 2 ∧ F.cost I 2 ∧ F.cost J 1 := by
  have first (q : Bits → Bool) (hq : F.ready [] (fun v => F.X (q v))) :
      F.Built [fun v => F.K (v.k ^^ q v)] := by
    have h := Built.gate _ _ _ .nil (F.const [] (F.X false)) hq (F.initialK [])
    simpa only [F.toggle] using h
  have next (q : Bits → Bool) (hq : ∀ l, F.ready l (fun v => F.X (q v))) :
      F.Built [fun v => F.X (!(q v)), fun v => F.K (v.k ^^ q v)] := by
    have h := Built.gate _ _ _ (first q (hq _)) (F.const _ (F.K false))
      (F.const _ (F.K true)) (hq _)
    simpa only [F.swapX] using h
  refine ⟨⟨_,next Reg.x F.initialX,rfl, .inr (.head _), F.initialY _,
    .inr (.tail _ (.head _))⟩, ⟨_,next Reg.y F.initialY,rfl, F.initialX _,
    .inr (.head _), .inr (.tail _ (.head _))⟩, ?_⟩
  have h : F.Built [fun v => F.K (!v.k)] := by
    have built := Built.gate _ _ _ .nil (F.const [] (F.X false))
      (F.const [] (F.X true)) (F.initialK [])
    simpa only [F.swapK] using built
  exact ⟨_,h,rfl,F.initialX _,F.initialY _,.inr (.head _)⟩

/-- Testing (0,0,0) and (1,1,0) rules out every input wire and constant
for both required outputs. -/
private theorem need (q : Bits → Bool) (h₀ : q ⟨false,false,false⟩ = false)
    (h₁ : q ⟨true,true,false⟩ = true) :
    ¬F.free (fun v => F.X (!(q v))) ∧ ¬F.free (fun v => F.K (v.k ^^ q v)) := by
  let o : Bits := ⟨false,false,false⟩
  let w : Bits := ⟨true,true,false⟩
  have u : q o = false := h₀
  have t : q w = true := h₁
  constructor
  · rintro (e | e | e | ⟨c,e⟩)
    · exact F.diffX.symm (by simpa [u,o] using congrFun e o)
    · exact F.diffX.symm (by simpa [u,o] using congrFun e o)
    · exact F.apart _ _ (congrFun e o)
    · have h := (congrFun e w).trans (congrFun e o).symm
      exact F.diffX (by simpa only [u,t,Bool.not_true,Bool.not_false] using h)
  · rintro (e | e | e | ⟨c,e⟩)
    · exact F.apart _ _ (congrFun e o).symm
    · exact F.apart _ _ (congrFun e o).symm
    · exact F.diffK.symm (by simpa [h₁,w] using congrFun e w)
    · have h := (congrFun e o).trans (congrFun e w).symm
      exact F.diffK (by simpa [h₀,h₁,o,w] using h)

private theorem two_le {l : List (Wire P)} {f g : Wire P}
    (hf : F.ready l f) (hg : F.ready l g) (nf : ¬ F.free f)
    (ng : ¬ F.free g) (ne : f ≠ g) : 2 ≤ l.length := by
  have a := hf.resolve_left nf
  have b := hg.resolve_left ng
  match l with
  | [] => contradiction
  | [_] => simp only [List.mem_singleton] at a b; exact (ne (a.trans b.symm)).elim
  | _::_::_ => simp

theorem minimal (n : Nat) :
    (F.cost R n → 2 ≤ n) ∧ (F.cost I n → 2 ≤ n) ∧ (F.cost J n → 1 ≤ n) := by
  have bound (q : Bits → Bool) (h₀ : q ⟨false,false,false⟩ = false)
      (h₁ : q ⟨true,true,false⟩ = true) (l : List (Wire P))
      (hf : F.ready l (fun v => F.X (!(q v))))
      (hg : F.ready l (fun v => F.K (v.k ^^ q v))) : 2 ≤ l.length := by
    obtain ⟨nf,ng⟩ := F.need q h₀ h₁
    exact F.two_le hf hg nf ng (fun e => F.apart _ _ (congrFun e ⟨false,false,false⟩))
  refine ⟨?_,?_,?_⟩
  · rintro ⟨l,_,rfl,hx,_,hk⟩
    exact bound Reg.x rfl rfl l hx hk
  · rintro ⟨l,_,rfl,_,hy,hk⟩
    exact bound Reg.y rfl rfl l hy hk
  · rintro ⟨l,_,rfl,_,_,hk⟩
    have nf : ¬ F.free (fun v => F.K (!v.k)) := by
      rintro (e | e | e | ⟨c,e⟩)
      · exact F.apart _ _ (congrFun e ⟨false,false,false⟩).symm
      · exact F.apart _ _ (congrFun e ⟨false,false,false⟩).symm
      · exact F.diffK.symm (congrFun e ⟨false,false,false⟩)
      · exact F.diffK ((congrFun e ⟨false,false,true⟩).trans
          (congrFun e ⟨false,false,false⟩).symm)
    exact List.length_pos_of_mem (hk.resolve_left nf)

end Frame
end WitnessPorts

#print axioms WitnessPorts.common_square
#print axioms WitnessPorts.fromTriple
#print axioms WitnessPorts.Frame.faithful
#print axioms WitnessPorts.Frame.execute
#print axioms WitnessPorts.Frame.attainable
#print axioms WitnessPorts.Frame.minimal
