import Obelisk
open Obelisk
namespace S4Joint
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000
#print axioms Obelisk.recovery_iff_constant_on_fibres

theorem replaceRow (a b r : Bool) :
    (a && (BinarySign.crossing a b ^^ r)) = (a && (b ^^ r)) := by
  rw [BinarySign.crossing_eq_and]
  cases a <;> cases b <;> cases r <;> decide
#print axioms replaceRow

def det2 (x y X Y : Bool) := (x && Y) ^^ (X && y)
def correction (x y u v X Y U V : Bool) :=
  ((x && u) && (Y && V)) ^^ ((y && v) && (X && U)) ^^
  ((y && u) && (X && V)) ^^ ((x && v) && (Y && U))

-- Upper left 2 x 2 zero. Both perfect matchings and both length-four cycles.
theorem twoBorders (x y u v X Y U V : Bool) :
    (det2 x y X Y && det2 u v U V) = correction x y u v X Y U V := by
  revert x y u v X Y U V
  decide
#print axioms twoBorders
theorem sharedRow (x y X Y u v : Bool) : correction x y u v X Y u v = false := by
  rw [← twoBorders]
  cases u <;> cases v <;> simp [det2]
#print axioms sharedRow

-- Here D is the corrected bilinear form. h + u and k + v are exterior.
theorem transfer {W : Type} (add : W → W → W) (D : W → W → Bool)
    (l : ∀ x y z, D (add x y) z = (D x z ^^ D y z))
    (r : ∀ x y z, D x (add y z) = (D x y ^^ D x z))
    (h k u v : W) (ext : D (add h u) (add k v) = false)
    (hu : D h v = false) (vk : D u k = false) (uv : D u v = false)
    (hit : D h k = true) : False := by
  rw [l,r,r,hu,vk,uv,hit] at ext
  contradiction
#print axioms transfer

-- 64-bit parity table of six readings, in binary cell order.
def a : Nat := 12297829382473034410
def b : Nat := 14757395258967641292
def c : Nat := 17361641481138401520
def d : Nat := 18374966859414961920
def h : Nat := 18446462603027742720
def k : Nat := 18446744069414584320
def p := a ^^^ b
def q := c ^^^ d
def parity (t : Nat) : Bool :=
  let t := t ^^^ (t >>> 32)
  let t := t ^^^ (t >>> 16)
  let t := t ^^^ (t >>> 8)
  let t := t ^^^ (t >>> 4)
  let t := t ^^^ (t >>> 2)
  (t ^^^ (t >>> 1)) % 2 == 1
def six (t : Nat) : Bool :=
  let m := fun x => parity (t &&& x)
  let w := [a,b,c,d,h,k]
  parity t && w.all (fun x => !(m x)) &&
  [a,b].all (fun x => [c,d].all (fun y => m (x &&& y))) &&
  w.all (fun x =>
    (!(m (p &&& q &&& x))) &&
    (m (p &&& x) == m (p &&& c &&& x)) &&
    (m (q &&& x) == m (q &&& a &&& x)) &&
    [a,b,c,d].all (fun y => !(m (p &&& q &&& x &&& y)))) &&
  m (p &&& q &&& h &&& k)
def cells : List Nat := [16465314169370508288, 16465165222177471488,
  16735385322799558848, 16726510440874045600, 14591752955351837320,
  12430150476694080648, 14591840914939882120, 12429992149435600008,
  16321196782237841920, 14456730864503007400]
theorem tenTables : cells.all six = true := by decide
#print axioms tenTables
theorem eachTable (t : Nat) (mem : t ∈ cells) : six t = true :=
  (List.all_eq_true.mp tenTables) t mem
#print axioms eachTable
def edge (_ : Unit) (p : Bool) : Prop := p = true
theorem future (s t : Bool → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (s true ↔ t true) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, edge]
#print axioms future

def record (_ : Bool) : Nat := 0
theorem collision : ¬ ∃ d : {r // ∃ x, record x = r} → Bool,
    ∀ x, d ⟨record x,x,rfl⟩ = x := by
  intro hd
  exact Bool.false_ne_true ((recovery_iff_constant_on_fibres record id).mp hd false true rfl)
#print axioms collision
theorem repair (x : Bool) : (record x, x).2 = x := rfl
#print axioms repair

namespace LastTriple
def parity8 (x : Nat) := parity ((x ^^^ (x >>> 64)) ^^^ ((x ^^^ (x >>> 64)) >>> 128))
def a : Nat := 77194726158210796949047323339125271902179989777093709359638389338608753093290
def A : Nat := 92633671389852956338856788006950326282615987732512451231566067206330503711948
def b : Nat := 108980789870415242751596221184647442685430573802955824978313020242741769072880
def B : Nat := 115341536360906404779899502576747487978354537254490211650198994186870666100480
def c : Nat := 115790322417210952336529717160220497262186272106556906860092653394915770695680
def C : Nat := 115792089210356248762697446947946071893095522863849111501270640965525260206080
def h : Nat := 115792089237316195417293883273301227089774477609353836086800156426807153786880
def k : Nat := 115792089237316195423570985008687907852929702298719625575994209400481361428480
def t : Nat := 1809254846052029094707324365922884644462659260775723003624618804866371813376

def m (x : Nat) := parity8 (t &&& x)
def p := b ^^^ B
def q := c ^^^ C
def g := (a ^^^ A) &&& (p ^^^ (B &&& q))
def w := [a,A,b,B,c,C,h,k]
def local6 := [a,A,b,B,c,C]
def test : Bool :=
  parity8 t && w.all (fun x => !(m x)) &&
  [a,A].all (fun x => [b,c].all (fun y => !(m (x &&& y))) &&
    [B,C].all (fun y => m (x &&& y))) &&
  [b,B].all (fun x => [c,C].all (fun y => m (x &&& y))) &&
  w.all (fun x =>
    (!(m (p &&& q &&& x))) &&
    (m (p &&& x) == m (p &&& c &&& x)) &&
    (m (q &&& x) == m (q &&& b &&& x))) &&
  local6.all (fun y =>
    (local6 ++ [h]).all (fun x => !(m (p &&& q &&& x &&& y))) &&
    (m (p &&& q &&& k &&& y) == m (g &&& y))) &&
  !(m (p &&& q &&& h &&& k)) && m (g &&& h)
theorem table : test = true := by decide
#print axioms table

-- Nonzero permutations after the last row is forced to use column A.
def det3 (a b c d e f g h i : Bool) :=
  (a && det2 e f h i) ^^ (b && det2 d f g i) ^^ (c && det2 d e g h)
theorem detector (x y z r : Bool) :
    ((det2 true x false y && r) ^^
     (det3 true true x false false y true false z && r)) = false := by
  revert x y z r
  decide
#print axioms detector

-- D(h,k)=0, D(h,local)=D(local,local)=0, D(local,k)=phi(local).
theorem conflict {W : Type} (add : W → W → W) (D : W → W → Bool)
    (phi : W → Bool)
    (l : ∀ x y z, D (add x y) z = (D x z ^^ D y z))
    (r : ∀ x y z, D x (add y z) = (D x y ^^ D x z))
    (linear : ∀ x y, phi (add x y) = (phi x ^^ phi y))
    (h k u v : W) (ext : D (add h u) (add k v) = false)
    (out : phi (add h u) = false)
    (hv : D h v = false) (uk : D u k = phi u) (uv : D u v = false)
    (hk : D h k = false) (hit : phi h = true) : False := by
  rw [l,r,r,hv,uk,uv,hk] at ext
  rw [linear,hit] at out
  cases z : phi u <;> simp [z] at ext out
#print axioms conflict
end LastTriple

-- Alternating second-cofactor term for two readings of one gate.
theorem sameGateMinor (x y u v : Bool) :
    det2 (x && u) (x && v) (y && u) (y && v) = false := by
  revert x y u v
  decide
#print axioms sameGateMinor

-- A common exterior subspace bounds the row rank.
-- Every row is a sum of one local row and one vanishing on the exterior.
theorem splitRows {W : Type} (add : W → W → W) (D : W → W → Bool)
    (l : ∀ x y z, D (add x y) z = (D x z ^^ D y z))
    (E : W → Prop) (K : W → Prop)
    (split : ∀ w, ∃ u v, K u ∧ E v ∧ w = add u v)
    (iso : ∀ x y, E x → E y → D x y = false) (w : W) :
    ∃ u, K u ∧ ∀ v, E v → D w v = D u v := by
  obtain ⟨u,v,hu,hv,rfl⟩ := split w
  refine ⟨u,hu,?_⟩
  intro z hz
  rw [l,iso v z hv hz]
  simp
#print axioms splitRows
namespace Projection
-- Each original coordinate belongs to one black and one white witness.
def black : List Nat := [16843009,33687560,67633696,134480960,270540802,537935876,1077940240,2155905152]
def white : List Nat := [16908802,33620996,67371280,134744192,269488129,539000840,1082138656,2151694400]
def partition (R : List Nat) : Bool :=
  (R.foldl (fun x y => x ||| y) 0 == 4294967295) && (R.sum == 4294967295)
theorem colors : partition black && partition white := by decide
#print axioms colors
def readMask (P : List (Nat × Nat)) (full w : Nat) :=
  P.foldl (fun x p => if w.testBit p.1 then x &&& p.2 else x) full
def whites (full : Nat) : List (Nat × Nat) → Nat → Nat
  | [], _ => full
  | (w,u)::xs, missing =>
    (if w &&& missing == 0 then full ^^^ u else u) &&& whites full xs missing
def cumul (B W : List (Nat × Nat)) (full r missing : Nat) : Nat :=
  match B with
  | [] => r &&& whites full W missing
  | (w,u)::xs => cumul xs W full (r &&& u) missing ^^^ cumul xs W full r (missing ||| w)
def table (P : List (Nat × Nat)) (full : Nat) :=
  let rest := 4294967295 ^^^ P.foldl (fun x p => x ||| (1 <<< p.1)) 0
  let row := fun (w : Nat) => (w &&& rest, readMask P full w)
  cumul (black.map row) (white.map row) full full 0

set_option maxHeartbeats 30000000 in
theorem quartetProjection :
    table [(0,a),(7,b),(9,c),(14,d),(16,h),(24,k)] 18446744073709551615 =
      16465314169370508288 := by decide +kernel
#print axioms quartetProjection
open LastTriple in
set_option maxHeartbeats 30000000 in
theorem tripleProjection :
    table [(0,LastTriple.a),(1,A),(6,LastTriple.b),(10,B),(7,LastTriple.c),
           (19,C),(2,LastTriple.h),(27,LastTriple.k)]
      115792089237316195423570985008687907853269984665640564039457584007913129639935 =
        LastTriple.t := by decide +kernel
#print axioms tripleProjection
end Projection

-- Within-plane substitution changes the product by two allowed XOR terms.
theorem change (a b c d x y : Bool) (unit : det2 a b c d = true) :
    (((a && x) ^^ (b && y)) && ((c && x) ^^ (d && y))) =
    ((x && y) ^^ (a && c && x) ^^ (b && d && y)) := by
  revert a b c d x y
  decide
#print axioms change
-- At most two independent raw relations because their two-bit product images must be independent.
theorem threeImages (a b c : Fin 4) (h : a ≠ 0) (i : b ≠ 0) (j : c ≠ 0)
    (p : a ≠ b) (q : b ≠ c) (r : a ≠ c) : a.val ^^^ b.val ^^^ c.val = 0 := by
  revert a b c
  decide
#print axioms threeImages

namespace Caps
-- The five Gram tables remaining at d=4 have an edge insensitive to every local correction.
def corner (n i j : Nat) (rows : List Nat) : Bool :=
  let x := rows[i]?.getD 0
  let y := rows[j]?.getD 0
  i < n && j < n && x.testBit j && y.testBit i &&
    x >>> n == 0 && y >>> n == 0 && (rows.drop n).all (fun z => z >>> n == 0)
theorem corners : ((corner 14 1 3 [0, 8, 0, 66, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]) &&
   (corner 14 0 3 [8, 0, 0, 33, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]) &&
   (corner 14 0 3 [8, 8, 0, 99, 0, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]) &&
   (corner 16 0 9 [512, 512, 0, 192, 0, 0, 131080, 131080, 0, 3, 0, 0, 0, 0, 0, 0, 0, 192, 0, 0, 0, 0, 0]) &&
   (corner 17 0 9 [512, 512, 0, 192, 0, 0, 262152, 262152, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 192, 0, 0, 0, 0, 0, 0, 0])) = true := by decide
#print axioms corners
-- If real contributions lie in pool, the compatible-neighbour test keeps all of them.
theorem prune {α : Type} (real pool : α → Prop) (compat : α → α → Prop)
    (enough : (α → Prop) → Prop)
    (mono : ∀ u v, (∀ x, u x → v x) → enough u → enough v)
    (ok : enough real) (incl : ∀ x, real x → pool x)
    (pairs : ∀ x y, real x → real y → compat x y) :
    enough (fun x => pool x ∧ enough (fun y => pool y ∧ compat x y)) := by
  apply mono real _ _ ok
  intro x hx
  refine ⟨incl x hx, mono real _ ?_ ok⟩
  intro y hy
  exact ⟨incl y hy, pairs x y hx hy⟩
#print axioms prune

-- Each permutation monomial uses each label at both ends.
theorem triangle (a b c : Bool) : ((a ^^ b) ^^ (b ^^ c) ^^ (c ^^ a)) = false := by
  revert a b c
  decide
#print axioms triangle
-- Linearizing that equality, the remaining edge has the sum of the two deleted weights.
theorem mixed (a b c x y z : Bool) :
    ((((b ^^ c) && x && y) ^^ ((c ^^ a) && x && y)) && z)
      = ((a ^^ b) && x && y && z) := by
  revert a b c x y z
  decide
#print axioms mixed
end Caps

-- If the common class of a raw direction is zero, its pairing with every
-- exterior reading vanishes. The same class works for every lambda.
theorem commonKernel {W A Λ : Type} (ext : W → Prop) (lift : W → A)
    (gauge : A → Prop) (obs : Λ → W → W → Bool) (hes : Λ → A → A → Bool)
    (link : ∀ l x y, ext x → ext y → obs l x y = hes l (lift x) (lift y))
    (silent : ∀ l a b, gauge a → hes l a b = false)
    (x : W) (hx : ext x) (h0 : gauge (lift x)) :
    ∀ l y, ext y → obs l x y = false := by
  intro l y hy
  rw [link l x y hx hy]
  exact silent l _ _ h0
#print axioms commonKernel

-- The rank-four and rank-five tests exploit zero functions. If a test has
-- the same reading on an entire projected cube, its centered value is zero.
theorem erase {X : Type} (probe : X → Bool) (x₀ : X)
    (constant : ∀ x, probe x = probe x₀) :
    ∀ x, (probe x ^^ probe x₀) = false := by
  intro x
  rw [constant x]
  cases probe x₀ <;> rfl
#print axioms erase
end S4Joint
