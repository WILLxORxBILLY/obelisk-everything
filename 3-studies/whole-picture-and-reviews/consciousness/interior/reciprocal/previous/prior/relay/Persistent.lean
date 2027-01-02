namespace Persistent
set_option maxHeartbeats 800000000
set_option maxRecDepth 20000
abbrev V := Fin 4
abbrev State := V × V × V × V
def xor (p q : V) : V := ⟨(p.val ^^^ q.val) % 4, Nat.mod_lt _ (by decide)⟩
def F (p q : V) : V :=
  if p = 0 ∨ q = 0 then 0 else if p = q then p else xor p q

inductive Op where
  | xrd | xry | rxd | rxy | dxy | dry
open Op
def rot (a : V) : V := if a = 0 then 0 else if a = 1 then 2 else if a = 2 then 3 else 1
def bit (x y : V) : Nat := if x = 0 ∨ y = 0 ∨ x = y then 0 else 1
def delta (x t : V) : V := ⟨(bit x t + 2 * bit x (rot t)) % 4, Nat.mod_lt _ (by decide)⟩
abbrev H := V × V
def push (u : H) (a : V) : H := (xor u.1 a, xor u.2 (delta u.1 a))
abbrev S := H × H × H × H
def step (s : S) (op : Op) : S :=
  let (x,r,d,y) := s
  match op with
  | xrd => (push x (F r.1 d.1),r,d,y)
  | xry => (push x (F r.1 y.1),r,d,y)
  | rxd => (x,push r (F x.1 d.1),d,y)
  | rxy => (x,push r (F x.1 y.1),d,y)
  | dxy => (x,r,push d (F x.1 y.1),y)
  | dry => (x,r,push d (F r.1 y.1),y)

def route (y x : V) : V := if y = 0 then x else F y x
def word : List Op :=
  [xry, xry, rxd, rxd, rxy, rxy, dxy, dxy, dry, dry, rxd, rxy, rxd, rxy, xrd, rxd, xrd,
   rxd, xrd, rxd, xry, rxy, xry, rxy, xry, rxy, xry, dxy, dry, dxy, xry, dry, rxd, xrd,
   xrd, rxd, rxd, rxd, rxy, xry, xry, rxy, rxy, rxy, dry, xrd, xrd, dry, dry, dry, dry,
   rxd, rxd, dry, dry, dry, rxd, rxy, rxd, dxy, rxd, rxy, rxd, dxy, rxd, dxy, dry, dxy,
   dry, rxd, rxd, rxd, dxy, xrd, xry, xrd, xry, dxy, dxy, dxy, dry, rxd, rxy, rxd, rxy,
   dry, dry, dry, xry, rxy, dxy, xry, rxy, dxy, xry, rxy, dxy, xrd, xrd, rxd, xrd, rxd,
   xrd, rxd, xrd, xrd, xrd, xrd, xry, xrd, rxd, xry, xrd, xry, xrd, rxd, xry, xrd, xry,
   xrd, rxy, xry, xrd, xry, xrd, rxy, xry, xrd, xry, xrd, dxy, xry, xrd, xry, xrd, dxy,
   xry, xrd, xry, rxd, rxd, xry, xry, xry, xrd, xrd, xrd, xrd, xry, rxy, xry, rxy, xry,
   rxy, xrd, xrd, xrd, xrd, xry, dxy, xrd, xry, xrd, xry, dxy, xrd, xry, xrd, rxd, xrd,
   xrd, rxd, rxd, rxd, xrd, xrd, xrd, xry, dxy, rxd, rxd, dxy, dxy, dxy, xry, xry, xry,
   xry, dry, rxd, xry, dry, xry, dry, rxd, xry, dry, rxd, xry, rxy, xry, rxy, xry, rxy,
   rxd, rxd, rxd, rxd, xry, dxy, dxy, xry, xry, xry, rxd, rxd, rxd, rxd, rxy, rxd, dry,
   rxy, rxd, rxy, rxd, dry, rxy, rxd, rxy, dry, rxd, rxy, rxd, rxy, dry, rxd, rxy, rxy,
   dxy, xrd, xrd, dxy, dxy, dxy, rxy, rxy, rxy, rxy, dry, xrd, xrd, dry, dry, dry, rxy,
   rxy, rxy, dxy, xrd, rxd, xrd, rxd, xrd, rxd, dxy, dxy, dxy, dxy, xrd, rxd, rxd, xrd,
   xrd, xrd, dxy, dxy, dxy, dxy, xrd, dxy, dxy, xrd, xrd, xrd, dxy, dxy, dxy, dxy, xry,
   rxd, rxd, xry, xry, xry, dxy, dxy, dxy, dxy, rxd, dry, dry, rxd, rxd, rxd, dxy, dxy,
   dxy, dxy, dry, xrd, xrd, dry, dry, dry, dxy, dxy, dxy, dxy, dry, rxd, rxd, dry, dry,
   dry, dxy, dxy, dxy, dry, xrd, dxy, dxy, xrd, xrd, xrd, dry, dry, dry, xrd, xry, xrd,
   xry, rxy, dxy, xrd, xry, xrd, xry, rxy, dxy, xrd, xry, xrd, rxy, dxy, xry, xrd, xry,
   xrd, rxy, dxy, xry, xrd, xry, rxy, dxy, xrd, xry, xrd, xry, rxy, dxy, xrd, xry, xrd,
   rxd, xrd, rxd, xry, rxd, xrd, rxd, xrd, rxd, xry, rxd, xrd, rxd, rxy, rxd, dxy, rxd,
   rxy, rxd, dxy, xrd, xrd, xrd, xrd, dxy, xry, dxy, xrd, dry, xrd, dxy, xry, dxy, xrd,
   dry, xrd, dry, rxd, rxy, rxd, rxy, dry, dry, dry, xrd, xrd, xrd, xry, rxd, rxy, dry,
   xry, dry, xry, rxd, rxy, dry, xry, dry, xry, dry, xry, rxd, rxy, dry, xry, dry, xry,
   rxd, rxy, dry, rxd, xry, rxy, dxy, xry, rxy, dxy, xry, rxy, dxy, rxd, rxd, rxd, xrd,
   xry, xrd, xry, dxy, xrd, dxy, xrd, xry, xrd, xry, dxy, xrd, dxy, xrd, xry, dry, xry,
   rxd, dry, xry, dry, xry, rxd, dry, xrd, xrd, xrd, xrd, xry, dry, rxd, xry, dry, xry,
   dry, rxd, xry, dry, xrd, xrd, xrd, xrd, rxd, xrd, rxd, xrd, dxy, rxd, xrd, rxd, xrd,
   rxd, xrd, dxy, rxd, xrd, rxd, xrd, rxd, dry, xrd, rxd, xrd, rxd, xrd, rxd, dry, xrd,
   rxd, xrd, rxd, xrd, dxy, rxd, xrd, rxd, xrd, rxd, xrd, dxy, rxd, xrd, rxd, xrd, rxd,
   xrd, dry, rxd, xrd, rxd, xrd, rxd, xrd, dry, rxd, xrd, rxd, xrd, rxd, dxy, xrd, rxd,
   xrd, rxd, xrd, rxd, dxy, xrd, rxd, xrd, rxd, xrd, rxd, dry, xrd, rxd, xrd, rxd, xrd,
   rxd, dry, xrd, rxd, xrd, rxd, xrd, rxy, dxy, dry, rxy, xrd, dry, xrd, rxy, dxy, dry,
   rxy, xrd, dry, xrd, dxy, xrd, rxd, rxy, rxd, rxy, xrd, dxy, xrd, rxd, rxy, rxd, rxy,
   xry, rxd, dry, rxd, dry, xry, dry, xry, rxd, dry, rxd, dry, xry, dry, xry, dxy, xrd,
   rxd, xrd, rxd, xrd, rxd, dxy, dxy, dxy, xry, xry, xry, xry, dxy, xry, rxd, rxd, xry,
   xry, xry, dxy, dxy, dxy, xry, xry, xry, xry, dxy, xry, rxd, dxy, rxd, dry, xry, dxy,
   xry, rxd, dxy, rxd, dry, rxd, xrd, rxy, dry, dxy, dry, rxy, dxy, xrd, xrd, xrd, rxd,
   rxd, rxd, rxy, dxy, xrd, dxy, dxy, xrd, xrd, xrd, dxy, dxy, dxy, rxy, rxy, rxy, dxy,
   xrd, dry, rxd, rxd, dry, dry, dry, xrd, xrd, xrd, dxy, dxy, dxy, dry, rxd, dxy, xrd,
   xrd, dxy, dxy, dxy, rxd, rxd, rxd, dry, dry, dry, xrd, rxd, xry, rxy, dxy, xry, rxy,
   dxy, xry, rxy, dxy, rxd, rxd, rxd, xrd, xrd, xrd, dxy, xrd, xry, rxy, dxy, xry, rxy,
   dxy, xry, rxy, dxy, xrd, xrd, xrd, dxy, dxy, dxy, dxy, rxd, xry, rxy, dxy, xry, rxy,
   dxy, xry, rxy, dxy, rxd, rxd, rxd, dxy, dxy, dxy, dry, rxd, xry, rxy, dxy, xry, rxy,
   dxy, xry, rxy, dxy, rxd, rxd, rxd, dry, dry, dry, xrd, xry, rxd, dxy, rxd, xry, dxy,
   dry, xry, rxd, dxy, rxd, xry, dxy, dry, xrd, xrd, xrd, xrd, xry, dxy, xrd, rxd, xrd,
   rxd, xrd, rxd, dxy, dxy, dxy, xry, xry, xry, xrd, xrd, xrd, rxd, xrd, rxy, dxy, dry,
   rxy, xrd, dry, xrd, rxy, dxy, dry, rxy, xrd, dry, rxd, rxd, rxd, rxd, xry, rxd, dxy,
   rxd, xry, dxy, dry, xry, rxd, dxy, rxd, xry, dxy, dry, rxd, rxd, rxd, rxd, xry, dxy,
   xrd, rxd, xrd, rxd, xrd, rxd, dxy, dxy, dxy, xry, xry, xry, rxd, rxd, rxd, dxy, xrd,
   xry, dry, xry, rxd, dry, xry, dry, xry, rxd, dry, xrd, xrd, xrd, dxy, dxy, dxy, dxy,
   xrd, xry, dry, rxd, xry, dry, xry, dry, rxd, xry, dry, xrd, xrd, xrd, dxy, dxy, dxy,
   dxy, xrd, rxd, xrd, dxy, rxd, xrd, rxd, xrd, rxd, xrd, dxy, rxd, xrd, rxd, dxy, dxy,
   dxy, dxy, xrd, rxy, dxy, dry, rxy, xrd, dry, xrd, rxy, dxy, dry, rxy, xrd, dry, dxy,
   dxy, dxy, xry, rxd, xrd, dxy, xry, dxy, xrd, dry, xrd, dxy, xry, dxy, xrd, dry, rxd,
   rxd, rxd, xry, xry, xry, rxy, xrd, rxd, dxy, rxd, dry, rxy, dry, rxd, dxy, rxd, dry,
   rxy, dry, xrd, xrd, xrd, rxy, rxy, rxy, dxy, xrd, rxd, dxy, rxd, dry, rxy, dry, rxd,
   dxy, rxd, dry, rxy, dry, xrd, xrd, xrd, dxy, dxy, dxy, xrd, xry, rxd, xry, rxy, dxy,
   xry, rxy, dxy, xry, rxy, dxy, rxd, rxd, rxd, xry, xry, xry, xrd, xrd, xrd, xry, dry,
   rxd, xry, rxy, dxy, xry, rxy, dxy, xry, rxy, dxy, rxd, rxd, rxd, dry, dry, dry, xry,
   xry, xry, xrd, rxy, xrd, rxy, dxy, dry, rxy, xrd, dry, xrd, rxy, dxy, dry, rxy, xrd,
   dry, rxy, rxy, rxy, xrd, xrd, xrd, xry, rxd, xrd, dry, xrd, rxy, dxy, dry, rxy, xrd,
   dry, xrd, rxy, dxy, dry, rxy, rxd, rxd, rxd, xry, xry, xry, rxy, dxy, xrd, rxy, dxy,
   dry, rxy, xrd, dry, xrd, rxy, dxy, dry, rxy, xrd, dry, dxy, dxy, dxy, rxy, rxy, rxy,
   dxy, xrd, rxd, xrd, dxy, xry, dxy, xrd, dry, xrd, dxy, xry, dxy, xrd, dry, rxd, rxd,
   rxd, xrd, xrd, xrd, dxy, dxy, dxy, xry, dxy, xrd, rxd, xry, rxy, dxy, xry, rxy, dxy,
   xry, rxy, dxy, rxd, rxd, rxd, xrd, xrd, xrd, dxy, dxy, dxy, xry, xry, xry, dxy, xrd,
   dry, rxd, xry, rxy, dxy, xry, rxy, dxy, xry, rxy, dxy, rxd, rxd, rxd, dry, dry, dry,
   xrd, xrd, xrd, dxy, dxy, dxy, dxy, rxd, dxy, xry, dxy, xrd, rxy, dry, dxy, xrd, rxy,
   rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd,
   xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy,
   dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry,
   rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, xrd, dxy, xry, dxy, rxd, dxy, rxd, xry, dxy,
   xrd, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy,
   dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry,
   xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, xrd, dxy, xry,
   rxd, xrd, rxd, dxy, rxy, rxd, xry, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd,
   rxy, rxd, xrd, dry, rxy, xry, rxd, rxy, dxy, dry, rxd, xry, rxd, dry, dxy, xrd, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, xrd, dxy, dry,
   rxd, xry, rxd, dry, rxd, xrd, dry, xry, dxy, rxd, xrd, dry, xrd, rxd, dry, dxy, xrd,
   rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy,
   rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, rxd, xrd, dry, xrd, rxd,
   dxy, rxd, xrd, dry, xrd, rxd, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd,
   rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy,
   rxd, xrd, dry, rxy, rxd, xrd, dry, xrd, rxd, xry, dry, xry, rxd, xrd, dry, xrd, dxy,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dxy, xrd,
   dry, xrd, rxd, dxy, rxd, xrd, dry, xrd, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy,
   dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry,
   xrd, rxd, rxy, xrd, dxy, dry, xrd, dry, xrd, rxd, dxy, xry]
def blank (x r d y : V) : S := ((x,0),(r,0),(d,0),(y,0))
def check (x r : V) : Prop := ∀ d y : V,
    word.foldl step (blank x r d y) = blank (route y x) r d y
theorem block00 : check 0 0 := by unfold check; decide +kernel
theorem block01 : check 0 1 := by unfold check; decide +kernel
theorem block02 : check 0 2 := by unfold check; decide +kernel
theorem block03 : check 0 3 := by unfold check; decide +kernel
theorem block10 : check 1 0 := by unfold check; decide +kernel
theorem block11 : check 1 1 := by unfold check; decide +kernel
theorem block12 : check 1 2 := by unfold check; decide +kernel
theorem block13 : check 1 3 := by unfold check; decide +kernel
theorem block20 : check 2 0 := by unfold check; decide +kernel
theorem block21 : check 2 1 := by unfold check; decide +kernel
theorem block22 : check 2 2 := by unfold check; decide +kernel
theorem block23 : check 2 3 := by unfold check; decide +kernel
theorem block30 : check 3 0 := by unfold check; decide +kernel
theorem block31 : check 3 1 := by unfold check; decide +kernel
theorem block32 : check 3 2 := by unfold check; decide +kernel
theorem block33 : check 3 3 := by unfold check; decide +kernel
theorem cert : word.length = 1610 ∧ ∀ x r d y : V,
    word.foldl step (blank x r d y) = blank (route y x) r d y := by
  refine ⟨by decide +kernel, ?_⟩
  have cases4 : ∀ t : V, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by decide +kernel
  intro x r
  rcases cases4 x with rfl | rfl | rfl | rfl <;>
    rcases cases4 r with rfl | rfl | rfl | rfl
  · exact block00
  · exact block01
  · exact block02
  · exact block03
  · exact block10
  · exact block11
  · exact block12
  · exact block13
  · exact block20
  · exact block21
  · exact block22
  · exact block23
  · exact block30
  · exact block31
  · exact block32
  · exact block33
#print axioms cert
set_option synthInstance.maxSize 4096
set_option synthInstance.maxHeartbeats 4000000

-- These tests hold at every starting history, including nonzero hidden bits.
theorem persistent : ∀ u : H, ∀ a b c : V,
    (push (push (push (push u a) a) a) a = u) ∧
    (a ≠ 0 → push (push u a) a ≠ u) ∧
    (a ≠ 0 → b ≠ 0 → a ≠ b →
      push (push u a) b ≠ push (push u b) a ∧
      push (push (push (push u a) b) a) b ≠ u ∧
      (c ≠ 0 → c ≠ a → c ≠ b →
        push (push (push u a) b) c ≠ u ∧
        push (push (push u a) b) c ≠ push (push u a) a)) := by
  rintro ⟨x,z⟩
  revert x z
  decide +kernel

def shift (a : V) (u : H) : H := (u.1,xor u.2 a)
def offset (h : State) (s : S) : S :=
  (shift h.1 s.1,shift h.2.1 s.2.1,shift h.2.2.1 s.2.2.1,shift h.2.2.2 s.2.2.2)
theorem commute (h : State) (s : S) (o : Op) :
    step (offset h s) o = offset h (step s o) := by
  have ex : ∀ a b c : V, xor (xor a b) c = xor (xor a c) b := by decide +kernel
  cases o <;> simp only [step,offset,shift,push,ex]
theorem through (h : State) (s : S) (l : List Op) :
    l.foldl step (offset h s) = offset h (l.foldl step s) := by
  induction l generalizing s with
  | nil => rfl
  | cons o l ih => simp only [List.foldl_cons, commute, ih]
theorem restored (x r d y a b c e : V) :
    word.foldl step ((x,a),(r,b),(d,c),(y,e)) = ((route y x,a),(r,b),(d,c),(y,e)) := by
  have z := through (a,b,c,e) (blank x r d y) word
  rw [cert.2] at z
  have zero : ∀ t : V, xor 0 t = t := by decide +kernel
  simpa only [offset,blank,shift,zero] using z

-- left=true permits all and only left destinations, false only right.
def permitted (left : Bool) : Op → Bool
  | dxy | dry => !left
  | _ => left
def safe (left : Bool) (s : S) : Prop :=
  if left then
    (s.1.1 = 0 ∨ s.1.1 = 2) ∧ (s.2.1.1 = 0 ∨ s.2.1.1 = 3) ∧
    s.2.2.1.1 = 0 ∧ s.2.2.2.1 = 1
  else s.1.1 = 2

theorem keep (left : Bool) (s : S) (o : Op) (ok : permitted left o = true)
    (h : safe left s) : safe left (step s o) := by
  cases left <;> cases o <;> simp [permitted, safe, step, push] at ok h ⊢
  all_goals first | exact h | skip
  all_goals
    rcases h with ⟨hx,hr,hd,hy⟩
    rcases hx with hx | hx <;> rcases hr with hr | hr <;>
      simp only [hx,hr,hd,hy] <;> decide +kernel

theorem oneSide (left : Bool) (l : List Op) (ok : ∀ o ∈ l, permitted left o = true) :
    (l.foldl step (blank 2 0 0 1)).1.1 ≠ route 1 2 := by
  have inv (s : S) (h : safe left s) : safe left (l.foldl step s) := by
    induction l generalizing s with
    | nil => exact h
    | cons o l ih =>
      exact ih (fun p hp => ok p (List.mem_cons_of_mem _ hp)) _
        (keep left s o (ok o (by simp)) h)
  have z := inv (blank 2 0 0 1) (by cases left <;> simp [safe,blank])
  intro e
  cases left <;> simp [safe,e,route,F,xor] at z

#print axioms persistent
#print axioms restored
#print axioms oneSide
end Persistent
