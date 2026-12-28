import Factor
import Realize

/-! On three named questions, one word reads six ordered outer changes
and two independent initial second changes. The eight-bit coding and its
inverse are explicit. Neither machine needs a bound on hidden memory. -/
namespace ChangeQuestion.Calibration
open Return Triangle Factor
set_option autoImplicit false

inductive Ask | X | Z | Y deriving DecidableEq
open Ask

def key : List Ask := [X,Z,X,Z,Y,Z,Y,X,Y]
structure Bits where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  f : Bool
  g : Bool
  h : Bool

/-- Input coordinates in order CXZ CXY EXZ EXY EZX EZY EYX EYZ. -/
def encode (p : Bits) : Bits :=
  ⟨p.a ^^ p.c, p.a, p.a ^^ p.e, p.a ^^ p.b ^^ p.f ^^ p.h,
   p.a ^^ p.b ^^ p.h, p.a ^^ p.b, p.b ^^ p.c ^^ p.d ^^ p.g ^^ p.h,
   p.b ^^ p.c ^^ p.d ^^ p.h⟩

def decode (t : Bits) : Bits :=
  ⟨t.b, t.b ^^ t.f, t.a ^^ t.b, t.a ^^ t.e ^^ t.h, t.b ^^ t.c,
   t.d ^^ t.e, t.g ^^ t.h, t.e ^^ t.f⟩

theorem decode_encode (p : Bits) : decode (encode p) = p := by
  cases p
  simp [encode,decode,Bool.xor_comm,Bool.xor_left_comm]

theorem encode_decode (p : Bits) : encode (decode p) = p := by
  cases p
  simp [encode,decode,Bool.xor_comm,Bool.xor_left_comm]

variable {S T : Type}
def signature (M : Machine Ask S) (s : S) : Bits :=
  ⟨last M s X Z,last M s X Y,outer M s X Z,outer M s X Y,
   outer M s Z X,outer M s Z Y,outer M s Y X,outer M s Y Z⟩

def record (M : Machine Ask S) (s : S) : Bits :=
  ⟨diff M (go M s []) X Z,
   diff M (go M s [X]) Z X,
   diff M (go M s [X,Z]) X Z,
   diff M (go M s [X,Z,X]) Z Y,
   diff M (go M s [X,Z,X,Z]) Y Z,
   diff M (go M s [X,Z,X,Z,Y]) Z Y,
   diff M (go M s [X,Z,X,Z,Y,Z]) Y X,
   diff M (go M s [X,Z,X,Z,Y,Z,Y]) X Y⟩

variable {M : Machine Ask S} {s : S} {N : Machine Ask T} {t : T}
theorem coding (st : Stable M s) (co : Coherent M s) :
    record M s = encode (signature M s) := by
  have b : Binary (last M s) := co []
  obtain ⟨f,h⟩ := (binary_iff _).mp b
  simp only [record,observed st co]
  simp [effect,column,parity,first M s,h,encode,signature,Realize.diagonal st co,
    Bool.xor_comm,Bool.xor_left_comm]

theorem recovery (st : Stable M s) (co : Coherent M s) :
    decode (record M s) = signature M s := by rw [coding st co,decode_encode]

theorem agree_record (h : Agrees M N s t key) : record M s = record N t := by
  unfold record
  rw [h [] X Z [X,Z,Y,Z,Y,X,Y] rfl, h [X] Z X [Z,Y,Z,Y,X,Y] rfl,
    h [X,Z] X Z [Y,Z,Y,X,Y] rfl, h [X,Z,X] Z Y [Z,Y,X,Y] rfl,
    h [X,Z,X,Z] Y Z [Y,X,Y] rfl, h [X,Z,X,Z,Y] Z Y [X,Y] rfl,
    h [X,Z,X,Z,Y,Z] Y X [Y] rfl, h [X,Z,X,Z,Y,Z,Y] X Y [] rfl]

theorem complete (a : Stable M s) (b : Coherent M s) (c : Stable N t) (d : Coherent N t)
    (eq : record M s = record N t) : ∀ w, Agrees M N s t w := by
  have e := congrArg decode eq
  rw [recovery a b,recovery c d] at e
  have outer_eq : outer M s = outer N t := by
    funext i j
    cases i <;> cases j
    · rw [Realize.diagonal a b,Realize.diagonal c d]
    · exact congrArg Bits.c e
    · exact congrArg Bits.d e
    · exact congrArg Bits.e e
    · rw [Realize.diagonal a b,Realize.diagonal c d]
    · exact congrArg Bits.f e
    · exact congrArg Bits.g e
    · exact congrArg Bits.h e
    · rw [Realize.diagonal a b,Realize.diagonal c d]
  have b1 : Binary (last M s) := b []
  have d1 : Binary (last N t) := d []
  have row (j : Ask) : last M s X j = last N t X j := by
    cases j
    · have r := b1 X X X
      have l := d1 X X X
      rw [Bool.xor_self] at l r
      exact r.symm.trans l
    · exact congrArg Bits.a e
    · exact congrArg Bits.b e
  have last_eq : last M s = last N t := by
    funext i j
    have r := b1 X i j
    rw [row i,row j,← d1 X i j] at r
    exact Bool.xor_right_inj.mp r
  intro w u i j v _
  rw [observed a b,observed c d,first M s,first N t,outer_eq,last_eq]

theorem universal (a : Stable M s) (b : Coherent M s) (c : Stable N t) (d : Coherent N t) :
    Agrees M N s t key ↔ ∀ w, Agrees M N s t w :=
  ⟨fun h => complete a b c d (agree_record h),fun h => h key⟩

/-- A concrete family indexed by all eight free bits. -/
def table (p : Bits) : Ask → Ask → Bool
  | X,Z => p.c
  | X,Y => p.d
  | Z,X => p.e
  | Z,Y => p.f
  | Y,X => p.g
  | Y,Z => p.h
  | _,_ => false

def state (p : Bits) : Realize.Carrier Ask :=
  ((fun i => match i with | X => false | Z => p.a | Y => p.b),fun _ => false)
def system (p : Bits) := Realize.machine (table p)

theorem diagonal (p : Bits) (i : Ask) : table p i i = false := by cases i <;> rfl

theorem law (p : Bits) : Stable (system p) (state p) ∧ Coherent (system p) (state p) :=
  Realize.laws _ (diagonal p) _

theorem extract (p : Bits) : signature (system p) (state p) = p := by
  simp [signature,system,Realize.outer_bit _ (diagonal p),Realize.second_bit _ (diagonal p),
    state,table]

theorem every_record (r : Bits) :
    record (system (decode r)) (state (decode r)) = r := by
  rw [coding (law _).1 (law _).2,extract,encode_decode]

/-- A trial with n questions yields n-1 adjacent differences. -/
def trial (M : Machine Ask S) (s : S) : List Ask → List Bool
  | [] => []
  | [_] => []
  | i::j::w => diff M s i j :: trial M (M.step i s) (j::w)

theorem size (M : Machine Ask S) (s : S) (w : List Ask) :
    (trial M s w).length = w.length - 1 := by
  induction w generalizing s with
  | nil => rfl
  | cons i w ih =>
    cases w with
    | nil => rfl
    | cons j w => simp only [trial,List.length_cons]; rw [ih,List.length_cons]; omega

theorem agree_of_trial (w : List Ask) (e : trial M s w = trial N t w) :
    Agrees M N s t w := by
  intro u i j v eq
  subst w
  induction u generalizing s t with
  | nil =>
    simp only [List.nil_append,trial] at e
    exact (List.cons.inj e).1
  | cons k u ih =>
    rw [List.cons_append] at e
    apply ih
    match h : u ++ i::j::v with
    | [] => simp at h
    | l::p =>
      rw [h,trial,trial] at e
      exact (List.cons.inj e).2

private def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

private theorem length_words (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [words,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ]; omega

private theorem mem_words (w : List Bool) (n : Nat) : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words]
    | cons b w => cases b <;> simp [words,ih]

private theorem nodup_words (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words,List.nodup_append]
    refine ⟨List.Pairwise.map _ ?_ ih,List.Pairwise.map _ ?_ ih,?_⟩
    · intro a b h; simp [h]
    · intro a b h; simp [h]
    · simp

def flatten (p : Bits) := [p.a,p.b,p.c,p.d,p.e,p.f,p.g,p.h]

private theorem eight (w : List Bool) (h : w.length = 8) : ∃ p, flatten p = w := by
  match w with
  | a::b::c::d::e::f::g::i::[] => exact ⟨⟨a,b,c,d,e,f,g,i⟩,rfl⟩
  | _::_::_::_::_::_::_::_::_::_ => simp at h
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | [_,_,_,_,_] | [_,_,_,_,_,_] | [_,_,_,_,_,_,_] => simp at h

theorem collision (w : List Ask) (short : w.length ≤ 8) :
    ∃ p q : Bits, p ≠ q ∧ trial (system p) (state p) w = trial (system q) (state q) w := by
  classical
  apply Classical.byContradiction
  intro none
  let f (p : Bits) := trial (system p) (state p) w
  have injective : Function.Injective f := by
    intro p q eq
    exact Classical.byContradiction fun ne => none ⟨p,q,ne,eq⟩
  let back (v : List Bool) :=
    if hv : ∃ p, f p = v then flatten (Classical.choose hv) else []
  have reverse (p : Bits) : back (f p) = flatten p := by
    have hits : ∃ q, f q = f p := ⟨p,rfl⟩
    unfold back
    rw [dite_eq_left hits,injective (Classical.choose_spec hits)]
  have subset : words 8 ⊆ (words (w.length - 1)).map back := by
    intro v hv
    obtain ⟨p,rfl⟩ := eight v ((mem_words _ _).mp hv)
    exact List.mem_map.mpr ⟨f p,(mem_words _ _).mpr (size _ _ w),reverse p⟩
  have bound := (nodup_words 8).length_le_of_subset subset
  rw [length_words,List.length_map,length_words] at bound
  exact (Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1 < 2)
    (show w.length - 1 < 8 by omega))) bound

theorem short_fails (w : List Ask) (short : w.length ≤ 8) :
    ∃ p q, Agrees (system p) (system q) (state p) (state q) w ∧
      ¬ Agrees (system p) (system q) (state p) (state q) key := by
  obtain ⟨p,q,differs,same⟩ := collision w short
  refine ⟨p,q,agree_of_trial w same,fun h => ?_⟩
  have e := congrArg decode (agree_record h)
  rw [recovery (law p).1 (law p).2,recovery (law q).1 (law q).2,extract,extract] at e
  exact differs e

end ChangeQuestion.Calibration
#print axioms ChangeQuestion.Calibration.decode_encode
#print axioms ChangeQuestion.Calibration.encode_decode
#print axioms ChangeQuestion.Calibration.coding
#print axioms ChangeQuestion.Calibration.recovery
#print axioms ChangeQuestion.Calibration.agree_record
#print axioms ChangeQuestion.Calibration.complete
#print axioms ChangeQuestion.Calibration.universal
#print axioms ChangeQuestion.Calibration.diagonal
#print axioms ChangeQuestion.Calibration.law
#print axioms ChangeQuestion.Calibration.extract
#print axioms ChangeQuestion.Calibration.every_record
#print axioms ChangeQuestion.Calibration.size
#print axioms ChangeQuestion.Calibration.agree_of_trial
#print axioms ChangeQuestion.Calibration.collision
#print axioms ChangeQuestion.Calibration.short_fails
