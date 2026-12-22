import Kraus
namespace Duality
open Halfway
open Resolve (sum)
variable {f g : Map2}

def times (r : Rat) (f : Map2) : Map2 := fun v x y => r * f v x y
def both (f g : Map2) : Map2 := fun v x y => f v x y + g v x y

theorem appendGram (L M : List PairVec) (x i y j : I) :
    gram (L ++ M) x i y j = gram L x i y j + gram M x i y j := by
  induction L with
  | nil => simp [gram] <;> grind
  | cons a l ih => simp only [List.cons_append,gram,ih]; grind

theorem addK (u : Kraus f) (v : Kraus g) : Kraus (both f g) := by
  obtain ⟨L,rfl⟩ := u
  obtain ⟨M,rfl⟩ := v
  refine ⟨L++M,?_⟩
  funext w x y
  have h (a b : I → Rat) : sum (fun i => a i + b i) = sum a + sum b := by
    unfold sum; grind
  simp only [eval,both,appendGram,Rat.add_mul,h]

theorem sqK (u : Kraus f) (r : Rat) : Kraus (times (r*r) f) := by
  obtain ⟨L,rfl⟩ := u
  let T := fun (a : PairVec) i j => r * a i j
  have k (x i y j : I) : gram (L.map T) x i y j = r*r*gram L x i y j := by
    induction L with
    | nil => simp [gram] <;> grind
    | cons a l ih => simp only [List.map_cons,gram,T] at *; grind
  refine ⟨L.map T,?_⟩
  funext w x y
  simp only [times,eval,k,Resolve.mulSum,Rat.mul_assoc]

theorem natK (u : Kraus f) (n : Nat) : Kraus (times n f) := by
  induction n with
  | zero =>
    refine ⟨[],?_⟩
    funext v x y
    simp [times,eval,sum,gram] <;> grind
  | succ n ih =>
    have q : times (↑(n+1 : Nat)) f = both (times n f) f := by
      funext v x y
      simp only [times,both,Rat.natCast_add]
      grind
    rw [q]; exact addK ih u

theorem scaleK (u : Kraus f) {r : Rat} (z : 0 ≤ r) : Kraus (times r f) := by
  have eq : (r.num.toNat : Rat) / r.den = r := by
    have h := Rat.num_divInt_den r
    rw [Rat.divInt_eq_div,Rat.intCast_natCast,← Int.toNat_of_nonneg (Rat.num_nonneg.mpr z),
      Rat.intCast_natCast] at h
    exact h
  have j : 1/(r.den : Rat) * r.den = 1 :=
    Rat.div_mul_cancel (by simp [r.den_nz])
  have t : times r f = times (↑(r.num.toNat * r.den : Nat))
      (times ((1/r.den : Rat)*(1/r.den : Rat)) f) := by
    funext v x y
    have w : (r.num.toNat : Rat) * (1 / r.den) = r := by
      simpa [Rat.div_def] using eq
    simp only [times,Rat.natCast_mul]
    calc
      _ = (↑r.num.toNat * (1 / ↑r.den) : Rat) * (1 / ↑r.den * ↑r.den) * f v x y := by
        rw [j,w]; grind
      _ = _ := by grind
  rw [t]
  exact natK (sqK u _) _

end Duality
#print axioms Duality.appendGram
#print axioms Duality.addK
#print axioms Duality.sqK
#print axioms Duality.natK
#print axioms Duality.scaleK
