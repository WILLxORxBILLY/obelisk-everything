import FlagsCert
import TagsRows

/- Four independent choices on the original 14 rows. A dropped leaf
   receives the made status of its made twin. -/
namespace FlagsRows
open Cert_Flags TagsRows
set_option autoImplicit false

abbrev F := Bool × Bool × Bool × Bool
def options : List F := [false,true].flatMap fun s =>
  [false,true].flatMap fun f => [false,true].flatMap fun x =>
    [false,true].map fun y => (s,f,x,y)

def project (f : F) (t : Tag) : Tag :=
  let keep := if t.1 == 1 then f.2.2.1 else f.2.2.2
  (t.1, f.1 && t.2.1, f.2.1 && t.2.2.1, t.2.2.2 || !keep)

def combine (f : F) (s t : Tag) : Tag :=
  (6-s.1-t.1, s.2.1 ^^ t.2.1 ^^ (f.1 && (s.1 == t.1%3+1)), s.2.2.1, true)

theorem product (f : F) (s t : Tag) :
    project f (node s t) = combine f (project f s) (project f t) := by
  rcases f with ⟨h,p,a,b⟩
  cases h <;> simp [project,node,combine]

theorem congruence (f : F) (s s' t t' : Tag)
    (a : project f s = project f s') (b : project f t = project f t') :
    project f (node s t) = project f (node s' t') := by
  rw [product,product,a,b]

def act (f : F) (c s : Tag) := if s.1 == c.1 then s else combine f s c

theorem action (f : F) (c s : Tag) :
    project f (turn false c s) = act f (project f c) (project f s) := by
  change project f (if s.1 == c.1 then s else node s c) =
    if s.1 == c.1 then project f s else combine f (project f s) (project f c)
  split <;> simp [product]

theorem right (f : F) (c s t : Tag) (hc : c ∈ rows) (hp : (s,t) ∈ pairs) :
    act f (project f c) (combine f (project f s) (project f t)) =
      combine f (act f (project f c) (project f s)) (act f (project f c) (project f t)) := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp carry c hc) (s,t) hp
  have h' : turn false c (node s t) = node (turn false c s) (turn false c t) := by
    simpa [fails] using (Bool.and_eq_true _ _).mp h |>.1
  simpa only [action,product] using congrArg (project f) h'

def fromRows (indices : List Nat) := indices.map fun i => rows.getD i X
def src := fromRows [2,2,0,1]
def dst := fromRows [10,11,12,13]
def pattern (f : F) := src.zipWith (fun a b => (project f a != project f b).toNat) dst
def outputs :=
  [read_d0000,read_d0001,read_d0010,read_d0011,
   read_d0100,read_d0101,read_d0110,read_d0111,
   read_d1000,read_d1001,read_d1010,read_d1011,
   read_d1100,read_d1101,read_d1110,read_d1111]

theorem sources :
    src.map Prod.fst = case_src.map code ∧ dst.map Prod.fst = case_dst.map code ∧
    matchWords src case_srcWords = true ∧ matchWords dst case_dstWords = true ∧
    src.map (fun t => t.2.2.1) = case_srcFirst.map (fun p => p 1) ∧
    dst.map (fun t => t.2.2.1) = case_dstFirst.map (fun p => p 1) := by decide +kernel

theorem tests : options.map pattern = outputs ∧ outputs.Nodup ∧ outputs.length = 16 :=
  by decide +kernel

def size (f : F) := (rows.map (project f)).eraseDups.length

theorem sizes : options.map size = [3,4,4,5,6,7,7,8,6,7,7,8,12,13,13,14] :=
  by decide +kernel

#print axioms product
#print axioms congruence
#print axioms action
#print axioms right
#print axioms sources
#print axioms tests
#print axioms sizes
end FlagsRows
