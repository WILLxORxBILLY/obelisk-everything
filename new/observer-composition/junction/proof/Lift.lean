import Std

/- Request/response involutions and clean in-place use of an XOR oracle.
   Widths n=56 and k=6 include all binary patterns, hence also padding.
   The raw-response correctness contract is an explicit hypothesis. -/
namespace Request
set_option autoImplicit false

abbrev Word (n : Nat) := Fin n → Bool
def zero (n : Nat) : Word n := fun _ => false

structure Full (n k : Nat) where
  q : Word n
  cmd : Bool
  a : Word k

abbrev Short (n k : Nat) := Word n × Word k

structure Raw (n k : Nat) where
  ok : Bool
  outcode : Word n
  outactor : Word k

variable {n k : Nat}
abbrev Circuit (n k : Nat) := Full n k → Raw n k

structure Duplex (n k : Nat) where
  push : Word n → Word k → Option (Word n)
  pop : Word n → Option (Word n × Word k)
  edge : ∀ q a r, push q a = some r ↔ pop r = some (q,a)
  nonzero : ∀ q a r, push q a = some r → a ≠ zero k

structure Matches (D : Duplex n k) (C : Circuit n k) : Prop where
  push_ok : ∀ q a r, D.push q a = some r → C ⟨q,false,a⟩ = ⟨true,r,a⟩
  pop_ok : ∀ q a r, D.pop r = some (q,a) → C ⟨r,true,zero k⟩ = ⟨true,q,a⟩
  push_no : ∀ q a, D.push q a = none → (C ⟨q,false,a⟩).ok = false
  pop_no : ∀ r, D.pop r = none → (C ⟨r,true,zero k⟩).ok = false
  stale : ∀ r a, a ≠ zero k → (C ⟨r,true,a⟩).ok = false

def exchange (C : Circuit n k) (x : Full n k) : Full n k :=
  let t := C x
  ⟨fun i => x.q i ^^ (t.ok && (x.q i ^^ t.outcode i)),
   x.cmd ^^ t.ok,
   fun i => x.a i ^^ (t.ok && t.outactor i)⟩

variable {D : Duplex n k} {C : Circuit n k}

theorem hold (z : Full n k) (h : (C z).ok = false) :
    exchange C z = z := by simp [exchange,h]

theorem pushed (h : Matches D C) {q a r} (e : D.push q a = some r) :
    exchange C ⟨q,false,a⟩ = ⟨r,true,zero k⟩ := by
  have mask (u v : Bool) : (u ^^ (u ^^ v)) = v := by cases u <;> cases v <;> decide
  simp [exchange,h.push_ok q a r e,mask]
  rfl

theorem popped (h : Matches D C) {q a r} (e : D.pop r = some (q,a)) :
    exchange C ⟨r,true,zero k⟩ = ⟨q,false,a⟩ := by
  have mask (u v : Bool) : (u ^^ (u ^^ v)) = v := by cases u <;> cases v <;> decide
  simp [exchange,h.pop_ok q a r e,zero,mask]

theorem all_requests (h : Matches D C) (z : Full n k) :
    exchange C (exchange C z) = z := by
  rcases z with ⟨q,b,a⟩
  cases b with
  | false =>
    cases e : D.push q a with
    | none => simp only [hold _ (h.push_no q a e)]
    | some r => rw [pushed h e,popped h ((D.edge q a r).mp e)]
  | true =>
    by_cases ne : a = zero k
    · subst a
      cases e : D.pop q with
      | none => simp only [hold _ (h.pop_no q e)]
      | some pair =>
        rcases pair with ⟨p,b⟩
        rw [popped h e,pushed h ((D.edge p b q).mpr e)]
    · simp only [hold _ (h.stale q a ne)]

def emptyFlag (a : Word k) : Bool := !(List.ofFn a).any id

theorem empty_iff (a : Word k) : emptyFlag a = true ↔ a = zero k := by
  simp [emptyFlag, List.mem_ofFn, zero, funext_iff]

theorem flag_nonzero {a : Word k} (ne : a ≠ zero k) : emptyFlag a = false := by
  cases e : emptyFlag a with
  | false => rfl
  | true => exact False.elim (ne ((empty_iff a).mp e))

theorem flag_zero : emptyFlag (zero k) = true := (empty_iff _).mpr rfl

def encode (z : Short n k) : Full n k := ⟨z.1,emptyFlag z.2,z.2⟩
def project (z : Full n k) : Short n k := (z.q,z.a)
def compact (C : Circuit n k) (z : Short n k) : Short n k :=
  project (exchange C (encode z))

theorem encoded_preserved (h : Matches D C) (z : Short n k) :
    encode (compact C z) = exchange C (encode z) := by
  rcases z with ⟨q,a⟩
  by_cases ne : a = zero k
  · subst a
    simp only [compact,encode,flag_zero]
    cases e : D.pop q with
    | none => simp only [hold _ (h.pop_no q e),project,flag_zero]
    | some t =>
      rcases t with ⟨p,b⟩
      have nz := D.nonzero _ _ _ ((D.edge p b q).mpr e)
      simp only [popped h e, project, flag_nonzero nz]
  · simp only [compact, encode, flag_nonzero ne]
    cases e : D.push q a with
    | none => simp only [hold _ (h.push_no q a e),project,flag_nonzero ne]
    | some r => simp only [pushed h e, project, flag_zero]

theorem encoded_requests (h : Matches D C) (z : Short n k) :
    compact C (compact C z) = z := by
  change project (exchange C (encode (compact C z))) = z
  rw [encoded_preserved h z,all_requests h]
  rfl


structure XorBank (A : Type) where
  off : A
  op : A → A → A
  left : ∀ x, op off x = x
  right : ∀ x, op x off = x
  cancel : ∀ x y, op (op x y) y = x

variable {A : Type}

def schedule (B : XorBank A) (f : A → A) (x y : A) : A × A :=
  let y₁ := B.op y (f x)
  let x₁ := B.op x (f y₁)
  let x₂ := B.op x₁ y₁
  let y₂ := B.op y₁ x₂
  (x₂,y₂)

theorem clean_iff (B : XorBank A) (f : A → A) (x : A) :
    schedule B f x B.off = (f x,B.off) ↔ f (f x) = x := by
  have self (a : A) : B.op a a = B.off := by
    simpa only [B.left] using B.cancel B.off a
  simp only [schedule, B.left]
  constructor
  · intro h
    have first := congrArg Prod.fst h
    change B.op (B.op x (f (f x))) (f x) = f x at first
    have e := congrArg (fun z => B.op z (f x)) first
    simp only [B.cancel,self] at e
    have e' := congrArg (fun z => B.op z (f (f x))) e
    simp only [B.cancel,B.left] at e'
    exact e'.symm
  · intro h
    simp only [h,self,B.left]

def wx (a b : Word n) : Word n := fun i => a i ^^ b i
theorem wz (a : Word n) : wx (zero n) a = a := by funext i; simp [wx,zero]
theorem zw (a : Word n) : wx a (zero n) = a := by funext i; simp [wx,zero]
theorem cancelB (a b : Bool) : ((a ^^ b) ^^ b) = a := by
  cases a <;> cases b <;> decide
theorem ww (a b : Word n) : wx (wx a b) b = a := by funext i; exact cancelB _ _

def fullBank (n k : Nat) : XorBank (Full n k) where
  off := ⟨zero n,false,zero k⟩
  op x y := ⟨wx x.q y.q,x.cmd ^^ y.cmd,wx x.a y.a⟩
  left x := by simp [wz]
  right x := by simp [zw]
  cancel x y := by simp only [ww,cancelB]

def shortBank (n k : Nat) : XorBank (Short n k) where
  off := (zero n, zero k)
  op x y := (wx x.1 y.1,wx x.2 y.2)
  left x := by simp [wz]
  right x := by simp [zw]
  cancel x y := by simp only [ww]

theorem installed63 {d : Duplex 56 6} {c : Circuit 56 6}
    (h : Matches d c) (r : Full 56 6) :
    schedule (fullBank 56 6) (exchange c) r (fullBank 56 6).off =
      (exchange c r,(fullBank 56 6).off) :=
  (clean_iff _ _ _).mpr (all_requests h _)

theorem installed62 {d : Duplex 56 6} {c : Circuit 56 6}
    (h : Matches d c) (r : Short 56 6) :
    schedule (shortBank 56 6) (compact c) r (shortBank 56 6).off =
      (compact c r,(shortBank 56 6).off) :=
  (clean_iff _ _ _).mpr (encoded_requests h _)

theorem or_fold (xs : List Bool) (v : Bool) :
    xs.foldl (fun a b => a || b) v = (v || xs.any id) := by
  induction xs generalizing v with
  | nil => simp
  | cons u xs ih => simp [ih,Bool.or_assoc]

theorem detector (a : Word 6) : emptyFlag a =
    !([a 1,a 2,a 3,a 4,a 5].foldl (fun u v => u || v) (a 0)) := by
  rw [or_fold]
  rfl

#print axioms or_fold
#print axioms detector
#print axioms hold
#print axioms pushed
#print axioms popped
#print axioms all_requests
#print axioms empty_iff
#print axioms encoded_preserved
#print axioms encoded_requests
#print axioms clean_iff
#print axioms installed63
#print axioms installed62
end Request
