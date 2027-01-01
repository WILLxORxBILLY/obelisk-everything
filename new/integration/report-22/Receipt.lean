import Std
namespace Nine
theorem indistinguishable (O : X → Y) (T : X → Z) (x y : X)
    (eq : O x = O y) (ne : T x ≠ T y) : ¬ ∃ f : Y → Z, ∀ t, f (O t) = T t := by
  rintro ⟨f, h⟩
  exact ne ((h x).symm.trans ((congrArg f eq).trans (h y)))
theorem commonReturn (f : X → X) (inj : ∀ i j, f i = f j → i = j)
    (x y : X) (h : x ≠ y) : f x ≠ f y := fun e => h (inj _ _ e)

def panel (u t b c : Bool) : Bool := t && !(if u then b else c)

-- The unselected slot is the internal comparison one. A wrong branch cannot pass.
theorem source : ∀ (tag f g h : Bool),
  panel (tag ^^ f) (!g) (if tag then h else true) (if tag then true else h)
    = !(f || g || h) := by decide

theorem overwrite : ∀ (a b x y : Bool),
  ((a ^^ (a ^^ x)),(b ^^ (b ^^ y))) = (x,y) := by decide

-- Four-step replay case. d is the second-half hit choice, e the silent choice.
theorem sign : ∀ (u v d e : Bool),
  (! (u ^^ v ^^ d ^^ e)) = ((u ^^ v) ^^ (!(d ^^ e))) := by decide

-- An arbitrary borrowed orientation, changed by a possibly unpredicted operation.
theorem returnBit : ∀ (initial act : Bool),
  let y := initial ^^ act
  let r := initial ^^ y
  r = act ∧ (y ^^ r) = initial := by decide

-- One normalized parity leaf per half is needed. No half can be dropped.
theorem halfInvisible (l r : Bool) : (l ^^ r) ≠ (l ^^ (!r)) := by
  cases l <;> cases r <;> decide

-- Four independent read histories on the same dummy bus cannot fit two clean outputs.
theorem dummy (f : Bool × Bool → Bool) : ¬ (∀ i j, f i = f j → i = j) := by
  intro h
  have a : f (true,true) ≠ f (true,false) := fun e => (by decide : (true,true) ≠ (true,false)) (h _ _ e)
  have b : f (true,true) ≠ f (false,true) := fun e => (by decide : (true,true) ≠ (false,true)) (h _ _ e)
  have c : f (true,false) ≠ f (false,true) := fun e => (by decide : (true,false) ≠ (false,true)) (h _ _ e)
  cases x : f (true,true) <;> cases y : f (true,false) <;> cases z : f (false,true) <;>
    simp_all

theorem sizes : 8*16=128 ∧ 16*4+1=65 ∧ 44*4+1=177 ∧
  5+2+13+5*17+32+7*64=585 ∧ 5+2+6*(16+1)+32+7*64=589 ∧ 2*(25+25+25+31)=212 := by decide

-- A closed word on the all-hit five chart cannot have five odd multiplicities.
theorem oddImpossible (hits crossed initial : Nat)
    (legal : hits%2 = (crossed+initial)%2) (odd : hits%2=1)
    (pairs : crossed%2=0) (silent : initial%2=0) : False := by omega

theorem writes (a b c d e : Nat)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d)
    (ha : a%2=0) (hb : b%2=0) (hc : c%2=0) (hd : d%2=0) :
    18 ≤ 5+a+b+c+d+e+5 := by omega

abbrev Triple := Fin 3
abbrev Frame := Triple × Triple × Triple × Triple × Triple × Triple
def tw (i j : Triple) : Triple := ⟨(2*i.val+3-j.val)%3, Nat.mod_lt _ (by decide)⟩
def fire (t : Frame) (k : Fin 5) : Frame :=
  let (a,b,c,d,e,f) := t
  match k.val with
  | 0 => (tw a b,a,c,d,e,f)
  | 1 => (a,tw b c,b,d,e,f)
  | 2 => (a,b,tw c d,c,e,f)
  | 3 => (a,b,c,tw d e,d,f)
  | _ => (a,b,c,d,tw e f,e)

def x : Frame := (0,1,0,0,1,2)
def y : Frame := (1,0,1,2,1,0)
def apply4 (u : Frame) := [1,0,3,4].foldl fire u

theorem correct : apply4 x = y ∧ apply4 y = x := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem shortFail : (List.finRange 5).all (fun a => (List.finRange 5).all (fun b =>
   (List.finRange 5).all (fun c => fire x a != y && fire (fire x a) b != y && fire (fire (fire x a) b) c != y))) = true := by decide
#print axioms source
#print axioms returnBit
#print axioms dummy
#print axioms shortFail
#print axioms correct
end Nine
