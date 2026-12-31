import Std
set_option autoImplicit false
namespace Switch

-- H in little-endian order. One independent specimen coordinate tracked by s.
structure W where
  i : Bool
  j : Bool
  k : Bool
  l : Bool
  s : Bool
deriving DecidableEq, Repr

def rail (a : Nat) (s : Bool := false) : W :=
  ⟨a.testBit 0,a.testBit 1,a.testBit 2,a.testBit 3,s⟩
def mark (b : Bool) := if b then rail 2 else rail 1
def inner (a x : W) := (a.i && x.j) ^^ (a.j && x.i) ^^ (a.k && x.l) ^^ (a.l && x.k)
def op (a x : W) (h : Bool) : W :=
  let b := h ^^ inner a x
  ⟨x.i ^^ (b && a.i), x.j ^^ (b && a.j), x.k ^^ (b && a.k),
    x.l ^^ (b && a.l), x.s ^^ (b && a.s)⟩
def run (x : W) (w : List W) := w.foldl (fun t a => op a t false) x

-- A gated selector is either entirely pure 1, or carries its own hook's label.
def hook (mode u : Bool) := rail (if mode then 9 else 1) u
def out (mode u : Bool) := rail (if mode then 11 else 3) u
def sel (mode u active : Bool) := op (hook mode u) (mark active) false

theorem gate (m u b : Bool) :
    sel m u b = (if b then out m u else rail 1) ∧
    op (hook m u) (sel m u b) false = mark b := by
  cases m <;> cases u <;> cases b <;> decide

theorem load (m u : Bool) :
    run (rail 1) [out m u,rail 1] = out m u ∧
    run (out m u) [rail 1,out m u] = rail 1 := by
  cases m <;> cases u <;> decide

theorem inactive (x : W) : run x [rail 1,rail 1] = x := by
  cases x with
  | mk a b c d e => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

def scan (x : W) (inputs : List W) : W :=
  inputs.foldl (fun t a => run t [a,rail 1]) x

theorem skip (x : W) (n : Nat) (tail : List W) :
    scan x (List.replicate n (rail 1) ++ tail) = scan x tail := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append]
    change scan (run x [rail 1, rail 1]) _ = _
    rw [inactive, ih]

theorem oneHot (n k : Nat) (m u : Bool) :
    scan (rail 1) (List.replicate n (rail 1) ++ out m u :: List.replicate k (rail 1))
    = out m u := by
  rw [skip]
  change scan (run (rail 1) [out m u,rail 1]) _ = _
  rw [(load m u).1]
  simpa [scan] using skip (out m u) k []

theorem convert (u : Bool) :
    run (out false u) [rail 1,rail 5,rail 8,rail 4] = out true u ∧
    run (out true u) [rail 4,rail 8,rail 5,rail 1] = out false u := by
  cases u <;> decide

def struck (u v b : Bool) := op (out true u) (out false v) b

theorem direct (u v b : Bool) :
    let w := struck u v b
    let x := run (rail 1) [w,rail 2,w,rail 1]
    inner (out true u) (out false v) = false ∧
    x = mark b ∧
    run w [rail 2,rail 5,rail 8,x,rail 5,rail 3,x] = out false (v ^^ (b && u)) := by
  cases u <;> cases v <;> cases b <;> decide

theorem same (u v b : Bool) :
    let a := out false u
    let w := op a (out false v) b
    run (rail 1) [w,rail 2,w,rail 1] = mark b ∧
    op a w b = out false v := by
  cases u <;> cases v <;> cases b <;> decide

theorem inverted (u v b : Bool) :
    let a := run (out false u) [rail 2]
    let w := op a (out false v) b
    let x := run (rail 1) [w,rail 3,w]
    inner a (out false v) = true ∧
    x = mark b ∧ run w [rail 2,x] = out false (v ^^ ((!b) && u)) ∧
    run a [rail 2] = out false u := by
  cases u <;> cases v <;> cases b <;> decide

-- Defect on controller tags. Silent-turn invariance and obstruction.
def q (a : W) := a.i ^^ a.j ^^ a.l ^^ (a.i && a.j) ^^ (a.k && a.l)
def clean (a : W) := q a || !(a.i || a.j || a.k || a.l)

theorem bank : (List.map (fun z => clean (rail z)) [0,1,2,3,5,8]) =
    List.replicate 6 true ∧ clean (rail 4) = false := by decide

def t (i j k l : Bool) : W := ⟨i,j,k,l,false⟩
theorem localInvariant (a b c d i j k l : Bool) :
    let u := t a b c d
    let x := t i j k l
    (clean u && clean (op u x false)) = (clean u && clean x) ∧
    ((q u && q x && !(inner u x)) → q (op u x true) = false) := by
  revert a b c d i j k l
  decide +kernel

/-- A true role requires charge one. A false role requires the zero tag.
    The specimen coordinate s is ignored. -/
def ok (charge : Bool) (v : W) :=
  if charge then q v else !(v.i || v.j || v.k || v.l)
set_option maxHeartbeats 1000000 in
theorem tagLaw (p r : Bool) (u v : W) :
    ((ok p u && ok r v) = (ok p u && ok r (op u v false))) ∧
    ((ok true u && ok r v && !(inner u v)) → ok r (op u v true) = false) := by
  obtain ⟨a,b,c,d,e⟩ := u
  obtain ⟨i,j,k,l,h⟩ := v
  change ((ok p (t a b c d) && ok r (t i j k l)) =
    (ok p (t a b c d) && ok r (op (t a b c d) (t i j k l) false))) ∧
    ((ok true (t a b c d) && ok r (t i j k l) && !(inner (t a b c d) (t i j k l))) →
    ok r (op (t a b c d) (t i j k l) true) = false)
  revert p r a b c d i j k l
  decide +kernel

variable {I : Type} [DecidableEq I]
def good (κ : I → Bool) (ρ : I → W) := ∀ i, ok (κ i) (ρ i) = true
def act (a v : I) (h : Bool) (ρ : I → W) :=
  fun i => if i=v then op (ρ a) (ρ v) h else ρ i

theorem reflect (κ : I → Bool) (ρ : I → W) (a v : I) (d : a ≠ v)
    (endOK : good κ (act a v false ρ)) : good κ ρ := by
  have ha : ok (κ a) (ρ a) = true := by simpa [act,d] using endOK a
  have hv : ok (κ v) (op (ρ a) (ρ v) false) = true := by simpa [act] using endOK v
  intro i
  by_cases h : i = v
  · subst i
    simpa [ha,hv] using (tagLaw (κ a) (κ v) (ρ a) (ρ v)).1
  · simpa [act,h] using endOK i

def quiet (steps : List (I × I)) (ρ : I → W) : I → W :=
  steps.foldl (fun r p => act p.1 p.2 false r) ρ

theorem back (κ : I → Bool) (steps : List (I × I)) (ρ : I → W)
    (sep : ∀ p ∈ steps, p.1 ≠ p.2) (done : good κ (quiet steps ρ)) :
    good κ ρ := by
  induction steps generalizing ρ with
  | nil => exact done
  | cons a L ih =>
    apply reflect κ ρ a.1 a.2 (sep a (by simp))
    apply ih
    · exact fun p hp => sep p (by simp [hp])
    · exact done

theorem obstruction (κ : I → Bool) (ρ : I → W) (a v : I)
    (before : good κ ρ) (active : κ a = true) (samePolarity : inner (ρ a) (ρ v) = false)
    (steps : List (I × I)) (sep : ∀ p ∈ steps, p.1 ≠ p.2) :
    ¬ good κ (quiet steps (act a v true ρ)) := by
  intro done
  have h := back κ steps (act a v true ρ) sep done v
  have ha : ok true (ρ a) = true := by simpa [active] using before a
  have fail := (tagLaw true (κ v) (ρ a) (ρ v)).2 (by simp [ha, before v,samePolarity])
  simp [act,fail] at h

def activeTag (a : W) := a.i || a.j || a.k || a.l
theorem elliptic (a b c d i j k l : Bool) :
    let u := t a b c d
    let v := t i j k l
    (activeTag u && activeTag v && !(q u) && !(q v) && !(inner u v)) →
      u = v := by
  revert a b c d i j k l
  decide +kernel

theorem chargeOnHit (a b c d i j k l : Bool) :
    let u := t a b c d
    let v := t i j k l
    (inner u v = true → q (op u v false) = (!(q u) ^^ q v)) ∧
    (inner u v = false → q (op u v true) = (q u ^^ q v)) := by
  revert a b c d i j k l
  decide +kernel

-- Two disjoint coordinate lines already exclude all ways of coloring the hooks.
def containsDark (f : Nat → Bool) (a b c : Nat) :=
  ∃ k, (k = a ∨ k = b ∨ k = c) ∧ f k = false

theorem line (f : Nat → Bool) (a b c : Nat) (eq : f c = (f a ^^ f b)) :
    containsDark f a b c := by
  cases ha : f a with
  | false => exact ⟨a, Or.inl rfl, ha⟩
  | true =>
    cases hb : f b with
    | false => exact ⟨b, Or.inr (Or.inl rfl), hb⟩
    | true => exact ⟨c, Or.inr (Or.inr rfl), by rw [eq,ha,hb]; rfl⟩

theorem twoLines (f : Nat → Bool) (L : f 3 = (f 1 ^^ f 2)) (R : f 12 = (f 4 ^^ f 8))
    (unique : ∀ i j, i ≠ 0 → j ≠ 0 → f i = false → f j = false → i = j) : False := by
  obtain ⟨x,hx,u⟩ := line f 1 2 3 L
  obtain ⟨y,hy,v⟩ := line f 4 8 12 R
  have same := unique x y (by omega) (by omega) u v
  omega

#print axioms line
#print axioms twoLines
#print axioms elliptic
#print axioms chargeOnHit
#print axioms tagLaw
#print axioms reflect
#print axioms back
#print axioms obstruction
#print axioms gate
#print axioms load
#print axioms inactive
#print axioms oneHot
#print axioms convert
#print axioms direct
#print axioms same
#print axioms inverted
#print axioms bank
#print axioms localInvariant
end Switch
