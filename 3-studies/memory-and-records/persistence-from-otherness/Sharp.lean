import Charge

/-! Three names, no extra states. The rival may depend on the chosen
short word. With hidden memory a single rival suffices for every word
through any specified finite depth. -/
namespace ChangeQuestion.Sharp
open Return Record Charge
set_option autoImplicit false
abbrev Q := Fin 3

def third (i j : Q) : Q :=
  if i ≠ 0 ∧ j ≠ 0 then 0 else if i ≠ 1 ∧ j ≠ 1 then 1 else 2

def read (i : Q) : Option Q → Bool
  | none => false
  | some j => decide (i ≠ j)

def native : Machine Q (Option Q) where
  answer := read
  step i p := match p with
  | none => some i
  | some j => if i = j then none else some (third i j)

def rival (same : Bool) : Machine Q (Option Q) where
  answer := read
  step i p := match p with
  | none => some i
  | some j => if i = j then (if same then none else some i)
              else (if same then some i else some (third i j))

theorem formula : Formula native := by
  constructor
  · intro i; rfl
  · intro i j; simp [native,read]
  · intro i; rfl
  · intro i; simp [native]
  · decide +kernel

theorem trace : Trace native 0 1 2 := by unfold Trace; decide

private theorem transposition {A : Type} (a b : A) : Function.Injective (swap a b) := by
  have inv (x : A) : swap a b (swap a b x) = x := by unfold swap; grind
  exact fun x y e => (inv x).symm.trans ((congrArg (swap a b) e).trans (inv y))

private theorem transport (f : Q → Q) (inj : Function.Injective f) (i j : Q) (ne : i ≠ j) :
    third (f i) (f j) = f (third i j) := by
  have off : ∀ i j, i ≠ j → i ≠ third i j ∧ j ≠ third i j := by decide
  have only : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → third i j = k := by decide
  exact only _ _ _ (fun e => ne (inj e)) (fun e => (off i j ne).1 (inj e))
    (fun e => (off i j ne).2 (inj e))

private theorem transported (f : Q → Q) (inj : Function.Injective f)
    (i : Q) (p : Option Q) :
    read (f i) (p.map f) = read i p ∧
    native.step (f i) (p.map f) = (native.step i p).map f ∧
    ∀ b, (rival b).step (f i) (p.map f) = ((rival b).step i p).map f := by
  cases p with
  | none => exact ⟨rfl,rfl,fun _ => rfl⟩
  | some j =>
    by_cases ne : i = j
    · subst j; simp [native,rival,read]
    have off : f i ≠ f j := fun h => ne (inj h)
    simp [native,rival,read,ne,off,transport f inj i j ne]

theorem native_sym : Symmetric native :=
  ⟨fun a b i p => (transported _ (transposition a b) i p).1,
   fun a b i p => (transported _ (transposition a b) i p).2.1⟩

theorem rival_sym (b : Bool) : Symmetric (rival b) ∧
    ∀ i, (rival b).answer i (some i) = false :=
  ⟨⟨fun a c i p => (transported _ (transposition a c) i p).1,
     fun a c i p => (transported _ (transposition a c) i p).2.2 b⟩,
    fun i => by simp [rival,read]⟩

theorem merges (b : Bool) :
    ∃ u v w, ¬ Same (rival b) (go (rival b) none u) (go (rival b) none v) ∧
      go (rival b) none (u ++ w) = go (rival b) none (v ++ w) := by
  refine ⟨[],[if b then 1 else 0],[0],fun h => ?_,by cases b <;> decide⟩
  have e := h [1,0] [] 1 0 [] rfl
  cases b <;> exact Bool.noConfusion e

def choice : List Q → Bool
  | i::j::_ => decide (i = j)
  | _ => false

theorem short (w : List Q) (sz : w.length ≤ 3) :
    Agrees native (rival (choice w)) none none w := by
  intro u i j v eq
  subst w
  simp at sz
  cases u with
  | nil => rfl
  | cons a u =>
    cases u with
    | nil =>
      have all : ∀ a i j : Q,
          diff native (some a) i j = diff (rival (decide (a=i))) (some a) i j := by decide
      exact all a i j
    | cons b u => simp at sz; omega

theorem short_rival (w : List Q) (sz : w.length ≤ 3) :
    ∃ M : Machine Q (Option Q), Symmetric M ∧ (∀ i, M.answer i (some i) = false) ∧
      Agrees native M none none w ∧
      ∃ u v z, ¬ Same M (go M none u) (go M none v) ∧
        go M none (u ++ z) = go M none (v ++ z) :=
  ⟨rival (choice w),(rival_sym _).1,(rival_sym _).2,short w sz,merges _⟩

/-! A clock of N+1 values. During the budget, toggle precisely the
unasked coordinates. Once it runs out, retain the asked coordinate
alone. Two different questions then erase every coordinate. -/
abbrev State (A : Type) (N : Nat) := (A → Bool) × Fin (N+1)
variable {A : Type} [DecidableEq A] {N : Nat}

def tick (r : Fin (N+1)) : Fin (N+1) := ⟨r.val-1,by omega⟩

def timed (A : Type) [DecidableEq A] (N : Nat) : Machine A (State A N) where
  answer i s := s.1 i
  step i s := (fun j =>
    if s.2.val = 0 then (if i=j then s.1 j else false)
    else xor (s.1 j) (decide (i ≠ j)),tick s.2)

def start (A : Type) (N : Nat) : State A N := (fun _ => false,⟨N,by omega⟩)
def stop (A : Type) (N : Nat) : State A N := (fun _ => false,0)

noncomputable def rename (a b : A) (s : State A N) : State A N :=
  (fun i => s.1 (swap a b i),s.2)

theorem symmetric (a b i : A) (p : State A N) :
    rename a b (start A N) = start A N ∧
    (timed A N).answer (swap a b i) (rename a b p) = (timed A N).answer i p ∧
    (timed A N).step (swap a b i) (rename a b p) =
      rename a b ((timed A N).step i p) := by
  have inv (j : A) : swap a b (swap a b j) = j := by unfold swap; grind
  refine ⟨rfl,by simp [timed,rename,inv],Prod.ext ?_ rfl⟩
  funext j
  have iff : swap a b i = j ↔ i = swap a b j :=
    ⟨fun h => by rw [← h,inv],fun h => by rw [h,inv]⟩
  simp [timed,rename,iff,Ne]

theorem repeatable (i : A) (s : State A N) :
    (timed A N).answer i ((timed A N).step i s) = (timed A N).answer i s := by
  simp [timed]

theorem remaining (s : State A N) (w : List A) :
    (go (timed A N) s w).2.val = s.2.val - w.length := by
  induction w generalizing s with
  | nil => rfl
  | cons i w ih =>
    rw [go,ih,List.length_cons]
    change s.2.val - 1 - w.length = _
    omega

theorem endgame (i j : A) (off : i ≠ j) (p : State A N) (zero : p.2.val = 0) :
    go (timed A N) p [i,j] = stop A N := by
  apply Prod.ext
  · funext r
    by_cases e : j = r
    · subst r; have hz : p.2 = 0 := Fin.ext zero; simp [go,timed,tick,stop,hz,off]
    simp [go,timed,tick,stop,zero,e]
  apply Fin.ext
  rw [remaining,zero]; rfl

theorem synchronizes (i j : A) (off : i ≠ j) (p : State A N) :
    go (timed A N) p (List.replicate N i ++ [i,j]) = stop A N := by
  rw [Return.append]
  apply endgame i j off
  rw [remaining,List.length_replicate]; omega

theorem erased (i j : A) (off : i ≠ j) (s : State A N) (u v : List A) :
    Persistence.apart (timed A N) s u v = false := by
  cases h : Persistence.apart (timed A N) s u v with
  | false => rfl
  | true =>
    apply False.elim
    apply (Persistence.apart_iff u v).mp h (List.replicate N i ++ [i,j])
    rw [Return.append _ s u,Return.append _ s v,synchronizes i j off,synchronizes i j off]
    exact same_refl _ _

theorem trace_any (x y z : A) (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z)
    (n : Nat) (large : 3 ≤ n) :
    let M := timed A n
    let s := start A n
    diff M s x y = true ∧
    diff M (M.step x s) y z = true ∧
    diff M (M.step y (M.step x s)) z x = false := by
  have l0 : n ≠ 0 := by omega
  have l1 : n-1 ≠ 0 := by omega
  have l2 : n-1-1 ≠ 0 := by omega
  simp [timed,start,tick,diff,l0,l1,l2,xy,xz,yz,Ne.symm xy,Ne.symm xz]

theorem four :
    let M := timed (Fin 4) 3
    let s := start (Fin 4) 3
    diff M s 0 1 = true ∧
    diff M (M.step 0 s) 1 2 = true ∧
    diff M (M.step 1 (M.step 0 s)) 2 0 = false ∧
    ∀ u v, Persistence.apart M s u v = false := by
  have t := trace_any (0 : Fin 4) 1 2 (by decide) (by decide) (by decide) 3 (by decide)
  exact ⟨t.1,t.2.1,t.2.2,erased 0 1 (by decide) _⟩

theorem translate (i j : Q) (p : Option Q) :
    native.answer j (native.step i p) =
      xor (native.answer j p) (decide (i ≠ j)) := by
  cases p with
  | none => revert i j; decide
  | some k => revert i j k; decide

theorem before (N : Nat) (w : List Q) (within : w.length ≤ N) (i : Q) :
    (timed Q N).answer i (go (timed Q N) (start Q N) w) = native.answer i (go native none w) := by
  have aux (p : Option Q) (s : State Q N) (v : List Q) (limit : v.length ≤ s.2.val)
      (same : ∀ j, s.1 j = native.answer j p) :
      ∀ j, (go (timed Q N) s v).1 j = native.answer j (go native p v) := by
    induction v generalizing p s with
    | nil => exact same
    | cons q v ih =>
      rw [List.length_cons] at limit
      rw [go,go]
      apply ih
      · change v.length ≤ s.2.val-1
        omega
      intro j
      rw [translate]
      change (if s.2.val = 0 then _ else _) = _
      rw [ite_eq_right (show s.2.val ≠ 0 by omega),same]
  exact aux none (start Q N) w within (fun _ => rfl) i

theorem through (N : Nat) (w : List Q) (fits : w.length ≤ N+1) :
    Agrees native (timed Q N) none (start Q N) w := by
  intro u i j v e
  subst w
  simp only [List.length_append,List.length_cons] at fits
  have one := before N u (by omega) i
  have two := before N (u ++ [i]) (by simp; omega) j
  rw [Return.append,Return.append _ none,go,go,go,go] at two
  rw [diff,diff,one,two]

theorem arbitrary_depth (N : Nat) :
    (∀ w, w.length ≤ N+1 → Agrees native (timed Q N) none (start Q N) w) ∧
    (∀ q s, (timed Q N).answer q ((timed Q N).step q s) = (timed Q N).answer q s) ∧
    (∀ u v, Persistence.apart (timed Q N) (start Q N) u v = false) :=
  ⟨through N,repeatable,erased 0 1 (by decide) _⟩

/-- The single-trial lower bound does not apply to a collection
of fresh starts. Trials x y z, x y x and z z x yield all the needed
bits. There is no bound on the number of questions in this proof. -/
theorem three_trials {B : Type} {M : Machine B (Option B)} (sym : Symmetric M)
    {x y z : B} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (one : diff M none x y = true)
    (two : diff M (M.step x none) y z = true)
    (exclude : diff M (M.step x none) y x = false)
    (exit : diff M (M.step z none) z x = false) :
    (∀ i, i = x ∨ i = y ∨ i = z) ∧ Formula (normalize M (M.answer x (some x))) := by
  apply unoriented sym xy yz xz
  refine ⟨one,two,?_⟩
  have enter : M.step x none = some x := by
    rcases gate sym xy xz yz none (.inl rfl) with n|e
    · rw [diff,n,uniform sym x y,Bool.xor_self] at one
      exact Bool.noConfusion one
    exact e
  have reach : M.step z none = some z := by
    have f := sym.step x z x none
    rw [Charge.self,Option.map_none,enter,Option.map_some,Charge.self] at f
    exact f
  rw [diff] at two exclude
  have far : M.step y (M.step x none) = some z := by
    cases h : M.step y (M.step x none) with
    | none =>
      rw [h,uniform sym z x] at two
      rw [h] at exclude
      exact Bool.noConfusion (two.symm.trans exclude)
    | some j =>
      by_cases e : z = j
      · rw [e]
      obtain ⟨_,_,_,_,off,_⟩ := align sym (Ne.symm xy) e
      rw [h,enter,off,Bool.xor_self] at two
      exact Bool.noConfusion two
  rw [far,← reach]
  exact exit

end ChangeQuestion.Sharp

#print axioms ChangeQuestion.Sharp.formula
#print axioms ChangeQuestion.Sharp.trace
#print axioms ChangeQuestion.Sharp.native_sym
#print axioms ChangeQuestion.Sharp.rival_sym
#print axioms ChangeQuestion.Sharp.merges
#print axioms ChangeQuestion.Sharp.short
#print axioms ChangeQuestion.Sharp.short_rival
#print axioms ChangeQuestion.Sharp.symmetric
#print axioms ChangeQuestion.Sharp.repeatable
#print axioms ChangeQuestion.Sharp.remaining
#print axioms ChangeQuestion.Sharp.endgame
#print axioms ChangeQuestion.Sharp.synchronizes
#print axioms ChangeQuestion.Sharp.erased
#print axioms ChangeQuestion.Sharp.trace_any
#print axioms ChangeQuestion.Sharp.four
#print axioms ChangeQuestion.Sharp.translate
#print axioms ChangeQuestion.Sharp.before
#print axioms ChangeQuestion.Sharp.through
#print axioms ChangeQuestion.Sharp.arbitrary_depth
#print axioms ChangeQuestion.Sharp.three_trials
