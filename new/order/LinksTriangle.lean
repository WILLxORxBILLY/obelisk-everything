import TriangleOrder
import Precedence
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Chronology Precedence
namespace LinksTriangle
open Cert_TriangleOrder
abbrev V := P 4
abbrev a : V := atomProfile 0
abbrev b : V := atomProfile 1
abbrev c : V := atomProfile 2
abbrev d : V := atomProfile 3
def pool (x : V) := x = a ∨ x = b ∨ x = c
def short : List V := [a,b,c]
def long : List V := [b,c,b,a,b]

local notation "N" => net modelD
local notation "B" => pairD modelD

theorem readings :
    case_probes = [alg_bd,alg_ad,d] ∧
    case_shortPath = case_probes.map (N short) ∧
    case_longPath = case_probes.map (N long) ∧
    case_w = [a,b,c,d].map (N short) ∧ case_v = [a,b,c,d].map (N long) ∧
    read_A = case_probes.map (fun x => (bit modelD (N short) x alg_bd).toNat) ∧
    read_B = case_probes.map (fun x => (bit modelD (N short) x alg_ad).toNat) ∧
    read_C = case_probes.map (fun x => (bit modelD (N short) x d).toNat) ∧
    read_A = [1,0,0] ∧ read_B = [1,1,0] ∧ read_C = [0,1,1] := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,by decide⟩

theorem equal : N short = N long :=
  triangle modelD modelD_valid.1 modelD_valid.2 a b c (by decide) (by decide) (by decide)

theorem distinct : a ≠ b ∧ b ≠ c ∧ a ≠ c :=
  ⟨fun h => (show a 0 ≠ b 0 by decide) (congrFun h _),
   fun h => (show b 1 ≠ c 1 by decide) (congrFun h _),
   fun h => (show a 0 ≠ c 0 by decide) (congrFun h _)⟩

theorem dual : Dual modelD pool a alg_bd ∧ Dual modelD pool b alg_ad ∧ Dual modelD pool c d := by
  refine ⟨⟨by decide,?_⟩,⟨by decide,?_⟩,⟨by decide,?_⟩⟩ <;>
    rintro x (rfl|rfl|rfl) ne <;> first | contradiction | decide

theorem read_pool : Readable modelD pool := by
  let o : V := fun _ => false
  let choose (i j k : Bool) := otherProfile (if i then alg_bd else o)
    (otherProfile (if j then alg_ad else o) (if k then d else o))
  have exact_bits : ∀ i j k, B a (choose i j k) = i ∧ B b (choose i j k) = j ∧
      B c (choose i j k) = k := by unfold choose o; decide
  intro f
  have h := exact_bits (f a) (f b) (f c)
  refine ⟨choose (f a) (f b) (f c),?_⟩
  rintro z (rfl|rfl|rfl)
  · exact h.1
  · exact h.2.1
  · exact h.2.2

theorem simple : Uses pool short ∧ short.Nodup := by
  obtain ⟨i,j,k⟩ := distinct
  exact ⟨fun x h => by simpa [pool,short] using h,by simp [short,i,j,k]⟩

theorem required (v : List V) (u : Uses pool v) (e : Same modelD (N short) (N v)) :
    Before a b v ∧ Before b c v ∧ 3 ≤ v.length ∧ (v.length = 3 → short = v) := by
  obtain ⟨i,j,_⟩ := distinct
  obtain ⟨x,y,z⟩ := dual
  have f := Precedence.exact modelD modelD_valid.1 modelD_valid.2 i x y simple.1 simple.2
  have g := Precedence.exact modelD modelD_valid.1 modelD_valid.2 j y z simple.1 simple.2
  refine ⟨f.mp (by decide) v u e,g.mp (by decide) v u e,
    lower_bound modelD modelD_valid.1 read_pool simple.1 simple.2 u e,fun h => ?_⟩
  apply (rigid modelD modelD_valid.1 modelD_valid.2 read_pool simple.1 simple.2).mpr _ v u e
  · exact Nat.le_of_eq h
  · intro p x y s eq
    cases p with
    | nil =>
      obtain ⟨rfl,_,_⟩ := List.cons.inj eq |>.imp_right List.cons.inj
      simp [short] at eq
      obtain ⟨rfl,rfl⟩ := eq
      decide
    | cons t p =>
      cases p with
      | nil =>
        simp [short] at eq
        obtain ⟨rfl,rfl,rfl,rfl⟩ := eq
        decide
      | cons q p =>
        have m := congrArg List.length eq
        simp [short] at m
        omega

theorem reversal : Uses pool long ∧ ¬ Before a c long ∧
    bit modelD (N short) alg_bd d = false := by
  obtain ⟨i,j,k⟩ := distinct
  refine ⟨?_,avoid [b,c] [b,a,b] (by simp [i,k]) (by simp [j.symm,k.symm]),by decide⟩
  intro x h
  simp only [long,List.mem_cons,List.not_mem_nil] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|f <;> simp [pool] at *
end LinksTriangle

#print axioms LinksTriangle.readings
#print axioms LinksTriangle.equal
#print axioms LinksTriangle.distinct
#print axioms LinksTriangle.dual
#print axioms LinksTriangle.read_pool
#print axioms LinksTriangle.simple
#print axioms LinksTriangle.required
#print axioms LinksTriangle.reversal
