import Std
namespace Integration27

-- Jensen, Euler and energy bounds enter as explicit hypotheses, all
-- quantities scaled to one integer denominator. Both negative terms survive.
theorem translated (budget mean center sq grad residual : Int)
    (energy : residual ≤ budget - mean)
    (jensen : sq + grad - center ≤ residual)
    (positive : 0 ≤ grad) :
    mean - center ≤ budget - sq := by omega

-- For three scaled scalars, the gradient's squared norm is ab+bc+ca,
-- where a,b,c are squared coordinates.
theorem square (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
theorem id3 (a b c s : Int) :
    6*(3*s*s-(a*b+b*c+c*a)) =
    2*((3*s-(a+b+c))*(3*s+(a+b+c))) +
    (a-b)*(a-b)+(b-c)*(b-c)+(c-a)*(c-a) := by grind
theorem grad3 (a b c s : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (ball : a+b+c ≤ 3*s) : a*b+b*c+c*a ≤ 3*s*s := by
  have h1 := Int.mul_nonneg (show 0 ≤ 3*s-(a+b+c) by omega)
    (show 0 ≤ 3*s+(a+b+c) by omega)
  have h2 := square (a-b)
  have h3 := square (b-c)
  have h4 := square (c-a)
  have h5 := id3 a b c s
  omega

-- p mean -d, second moment ≤ 3d, slope denominator ≤ 1.01,
-- inverse Taylor coefficient ≤ 0.24
theorem centerRigid (d second : Int) (pos : 0 ≤ d)
    (moment : second ≤ 3*d) (avg : 10000*d ≤ 2424*second) :
    d = 0 := by omega

theorem band (cross near far mid : Int)
    (loss : 98 < cross) (bins : cross ≤ near + far + mid)
    (n : near ≤ 25) (f : far ≤ 20) : 53 < mid := by omega

def active (i a c : Bool) := a ^^ (i && (a ^^ c))
theorem hidden : ∀ i a c : Bool, active i a c = (if i then c else a) := by decide
theorem restore : ∀ i a c : Bool, (active i a c ^^ active (!i) a c) = (a ^^ c) := by decide

def ch (x : Fin 4) (i : Fin 3) : Int :=
  if i.val == 0 then (if x.val % 2 == 0 then 1 else -1)
  else if i.val == 1 then (if x.val < 2 then 1 else -1)
  else if x.val == 0 || x.val == 3 then 1 else -1
def cube (x y z : Fin 4) (i : Fin 3) := ch x i * ch y i * ch z i
def excess (x y z : Fin 4) := cube x y z 0 + cube x y z 1 + cube x y z 2
theorem klein : ∀ x y z : Fin 4, excess x y z = (if x.val ^^^ y.val ^^^ z.val == 0 then 3 else -1) := by decide
theorem mix (a b c : Int) :
    (2+a)*(2+b)*(2+c)+(2+a)*(2-b)*(2-c)+(2-a)*(2+b)*(2-c)+(2-a)*(2-b)*(2+c) =
    32+4*a*b*c := by grind
def site (a : Nat) := if a < 73 then a else 0
theorem aliasing : site 127 = 0 := by decide
theorem programs : (List.range 128 |>.map site |>.eraseDups |>.length) * 2 = 146 := by decide +kernel
theorem sharp : 73 + 8 + 39 = 120 := by decide
theorem lower : (2 * 7 * 7 - 25 - 20 : Nat) = 53 := by decide
#print axioms grad3
#print axioms klein
#print axioms programs
end Integration27
