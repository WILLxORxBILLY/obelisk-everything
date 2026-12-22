import Obelisk
namespace Library
set_option maxRecDepth 50000
set_option maxHeartbeats 9000000
def foldBit (x : Nat) : Nat :=
  let a := x ^^^ (x >>> 512)
  let b := a ^^^ (a >>> 256)
  let c := b ^^^ (b >>> 128)
  let d := c ^^^ (c >>> 64)
  let e := d ^^^ (d >>> 32)
  let f := e ^^^ (e >>> 16)
  let g := f ^^^ (f >>> 8)
  let h := g ^^^ (g >>> 4)
  let i := h ^^^ (h >>> 2)
  (i ^^^ (i >>> 1)) &&& 1

def y0 : Nat := 77194726158210796949047323339125271902179989777093709359638389338608753093290
def x0 : Nat := 38597363079105398474523661669562635951089994888546854679819194669304376546645
def y1 : Nat := 92633671389852956338856788006950326282615987732512451231566067206330503711948
def x1 : Nat := 23158417847463239084714197001737581570653996933128112807891516801582625927987
def y2 : Nat := 108980789870415242751596221184647442685430573802955824978313020242741769072880
def x2 : Nat := 6811299366900952671974763824040465167839410862684739061144563765171360567055
def y3 : Nat := 115341536360906404779899502576747487978354537254490211650198994186870666100480
def x3 : Nat := 450552876409790643671482431940419874915447411150352389258589821042463539455
def y4 : Nat := 115790322417210952336529717160220497262186272106556906860092653394915770695680
def x4 : Nat := 1766820105243087041267848467410591083712559083657179364930612997358944255
def y5 : Nat := 115792089210356248762697446947946071893095522863849111501270640965525260206080
def x5 : Nat := 26959946660873538060741835960174461801791452538186943042387869433855
def y6 : Nat := 115792089237316195417293883273301227089774477609353836086800156426807153786880
def x6 : Nat := 6277101735386680763495507056286727952657427581105975853055
def y7 : Nat := 115792089237316195423570985008687907852929702298719625575994209400481361428480
def x7 : Nat := 340282366920938463463374607431768211455
def one : Nat := 115792089237316195423570985008687907853269984665640564039457584007913129639935
def cols : List Nat := [y0,y1,y2,y3,y4,y5,y6,y7]
def row (x : Nat) : Nat := cols.foldr (fun y r => foldBit (x &&& y) + 2*r) 0
def par : Nat := cols.foldl (fun x y => x ^^^ y) 0
def quad : Nat := (cols.foldl (fun (p : Nat × Nat) y =>
  (p.1 ^^^ y, p.2 ^^^ (p.1 &&& y))) (0,0)).2
def test (f v : Nat) : Bool :=
  foldBit f == 1 && row f == 0 && row (f &&& quad) == (255 ^^^ v) &&
  cols.map (fun y => row (f &&& y)) == [42,133,50,193,196,69,56,26] &&
  cols.map (fun y => row (f &&& y &&& par)) == [1,2,4,8,16,32,64,128]
def t0 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x5 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x4 ^^^ g0)
  let g5 := (x0 ^^^ x2 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok0 : test t0 0 = true := by decide +kernel
#print axioms ok0
def t3 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok3 : test t3 3 = true := by decide +kernel
#print axioms ok3
def t5 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x2 ^^^ x3) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok5 : test t5 5 = true := by decide +kernel
#print axioms ok5
def t6 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x3 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x5 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok6 : test t6 6 = true := by decide +kernel
#print axioms ok6
def t9 : Nat :=
  let g0 := (x3 ^^^ x5) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6)
  let g2 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x3 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok9 : test t9 9 = true := by decide +kernel
#print axioms ok9
def t10 : Nat :=
  let g0 := (x1 ^^^ x5) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0) &&& (x2 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok10 : test t10 10 = true := by decide +kernel
#print axioms ok10
def t12 : Nat :=
  let g0 := (x1 ^^^ x3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one) &&& (x1 ^^^ x7 ^^^ g0)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6)
  let g5 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok12 : test t12 12 = true := by decide +kernel
#print axioms ok12
def t15 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g1 := (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok15 : test t15 15 = true := by decide +kernel
#print axioms ok15
def t17 : Nat :=
  let g0 := (x1 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one) &&& (x1 ^^^ x7 ^^^ g0)
  let g2 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6)
  let g5 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok17 : test t17 17 = true := by decide +kernel
#print axioms ok17
def t18 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x7) &&& (x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x6 ^^^ x7)
  let g2 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok18 : test t18 18 = true := by decide +kernel
#print axioms ok18
def t20 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x6)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x2 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok20 : test t20 20 = true := by decide +kernel
#print axioms ok20
def t23 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g1 := (x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok23 : test t23 23 = true := by decide +kernel
#print axioms ok23
def t24 : Nat :=
  let g0 := (x0 ^^^ x3 ^^^ x4 ^^^ x7) &&& (x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x7)
  let g2 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok24 : test t24 24 = true := by decide +kernel
#print axioms ok24
def t27 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok27 : test t27 27 = true := by decide +kernel
#print axioms ok27
def t29 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0)
  let g5 := (x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok29 : test t29 29 = true := by decide +kernel
#print axioms ok29
def t30 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok30 : test t30 30 = true := by decide +kernel
#print axioms ok30
def t33 : Nat :=
  let g0 := (x1 ^^^ x5) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3)
  let g2 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok33 : test t33 33 = true := by decide +kernel
#print axioms ok33
def t34 : Nat :=
  let g0 := (x3 ^^^ x5) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x6)
  let g2 := (x0 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok34 : test t34 34 = true := by decide +kernel
#print axioms ok34
def t36 : Nat :=
  let g0 := (x1 ^^^ x5) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x3 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok36 : test t36 36 = true := by decide +kernel
#print axioms ok36
def t39 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x6 ^^^ x7) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ g0)
  let g3 := (x5 ^^^ x6 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0)
  let g4 := (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x3 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok39 : test t39 39 = true := by decide +kernel
#print axioms ok39
def t40 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x2)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok40 : test t40 40 = true := by decide +kernel
#print axioms ok40
def t43 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x1 ^^^ x6 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x3 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x3 ^^^ x4 ^^^ g0 ^^^ g4)
  let g6 := (x1 ^^^ g0 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok43 : test t43 43 = true := by decide +kernel
#print axioms ok43
def t45 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok45 : test t45 45 = true := by decide +kernel
#print axioms ok45
def t46 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok46 : test t46 46 = true := by decide +kernel
#print axioms ok46
def t48 : Nat :=
  let g0 := (x2 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x2 ^^^ x3 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x7)
  let g2 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x2 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok48 : test t48 48 = true := by decide +kernel
#print axioms ok48
def t51 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok51 : test t51 51 = true := by decide +kernel
#print axioms ok51
def t53 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok53 : test t53 53 = true := by decide +kernel
#print axioms ok53
def t54 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x4 ^^^ g0)
  let g5 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x2 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok54 : test t54 54 = true := by decide +kernel
#print axioms ok54
def t57 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok57 : test t57 57 = true := by decide +kernel
#print axioms ok57
def t58 : Nat :=
  let g0 := (x0 ^^^ x3 ^^^ x4 ^^^ x6) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0)
  let g3 := (x2 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0)
  let g4 := (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g4) &&& (x0 ^^^ x3 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok58 : test t58 58 = true := by decide +kernel
#print axioms ok58
def t60 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok60 : test t60 60 = true := by decide +kernel
#print axioms ok60
def t63 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6)
  let g2 := (x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok63 : test t63 63 = true := by decide +kernel
#print axioms ok63
def t65 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x5 ^^^ x6) &&& (x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok65 : test t65 65 = true := by decide +kernel
#print axioms ok65
def t66 : Nat :=
  let g0 := (x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ one)
  let g1 := (x3 ^^^ x7 ^^^ one) &&& (x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x2 ^^^ x4)
  let g5 := (x0 ^^^ x4 ^^^ x7 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x3 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok66 : test t66 66 = true := by decide +kernel
#print axioms ok66
def t68 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x6) &&& (x3 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok68 : test t68 68 = true := by decide +kernel
#print axioms ok68
def t71 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok71 : test t71 71 = true := by decide +kernel
#print axioms ok71
def t72 : Nat :=
  let g0 := (x3 ^^^ x4) &&& (x3 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x4 ^^^ x5 ^^^ x6 ^^^ x7)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok72 : test t72 72 = true := by decide +kernel
#print axioms ok72
def t75 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok75 : test t75 75 = true := by decide +kernel
#print axioms ok75
def t77 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x1 ^^^ x2 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x3 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok77 : test t77 77 = true := by decide +kernel
#print axioms ok77
def t78 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x4 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0)
  let g5 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x2 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok78 : test t78 78 = true := by decide +kernel
#print axioms ok78
def t80 : Nat :=
  let g0 := (x2 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0) &&& (x1 ^^^ x2)
  let g2 := (x0 ^^^ x1 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x3 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x3 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok80 : test t80 80 = true := by decide +kernel
#print axioms ok80
def t83 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ one)
  let g4 := (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x6 ^^^ g0)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x3 ^^^ x4 ^^^ g0 ^^^ g4)
  let g6 := (x1 ^^^ g0 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok83 : test t83 83 = true := by decide +kernel
#print axioms ok83
def t85 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x4 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok85 : test t85 85 = true := by decide +kernel
#print axioms ok85
def t86 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok86 : test t86 86 = true := by decide +kernel
#print axioms ok86
def t89 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok89 : test t89 89 = true := by decide +kernel
#print axioms ok89
def t90 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok90 : test t90 90 = true := by decide +kernel
#print axioms ok90
def t92 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok92 : test t92 92 = true := by decide +kernel
#print axioms ok92
def t95 : Nat :=
  let g0 := (x2 ^^^ x5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0)
  let g2 := (x4 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ one) &&& (x1 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok95 : test t95 95 = true := by decide +kernel
#print axioms ok95
def t96 : Nat :=
  let g0 := (x2 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x7)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x2 ^^^ x4)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok96 : test t96 96 = true := by decide +kernel
#print axioms ok96
def t99 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok99 : test t99 99 = true := by decide +kernel
#print axioms ok99
def t101 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x3 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ one)
  let g4 := (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x6 ^^^ g0)
  let g5 := (x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok101 : test t101 101 = true := by decide +kernel
#print axioms ok101
def t102 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok102 : test t102 102 = true := by decide +kernel
#print axioms ok102
def t105 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x2 ^^^ x5 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0)
  let g3 := (x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ g0)
  let g4 := (x0 ^^^ x1 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g2 ^^^ g4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x0 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x2 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok105 : test t105 105 = true := by decide +kernel
#print axioms ok105
def t106 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok106 : test t106 106 = true := by decide +kernel
#print axioms ok106
def t108 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok108 : test t108 108 = true := by decide +kernel
#print axioms ok108
def t111 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x6) &&& (x3 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x3 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok111 : test t111 111 = true := by decide +kernel
#print axioms ok111
def t113 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok113 : test t113 113 = true := by decide +kernel
#print axioms ok113
def t114 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok114 : test t114 114 = true := by decide +kernel
#print axioms ok114
def t116 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x5 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0)
  let g3 := (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ g0)
  let g4 := (x1 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g4) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x0 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok116 : test t116 116 = true := by decide +kernel
#print axioms ok116
def t119 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x5 ^^^ x6) &&& (x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x4 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x0 ^^^ x1 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x3 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok119 : test t119 119 = true := by decide +kernel
#print axioms ok119
def t120 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x4 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x4 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0)
  let g5 := (x0 ^^^ x2 ^^^ x7 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok120 : test t120 120 = true := by decide +kernel
#print axioms ok120
def t123 : Nat :=
  let g0 := (x2 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x4 ^^^ g0) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x5 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x3 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok123 : test t123 123 = true := by decide +kernel
#print axioms ok123
def t125 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x3 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ g2 ^^^ g3)
  let g6 := (x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok125 : test t125 125 = true := by decide +kernel
#print axioms ok125
def t126 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6) &&& (x0 ^^^ x2 ^^^ x3 ^^^ one)
  let g1 := (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x4)
  let g2 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x1 ^^^ x4 ^^^ x7)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x4 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok126 : test t126 126 = true := by decide +kernel
#print axioms ok126
def t129 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x5 ^^^ x7) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok129 : test t129 129 = true := by decide +kernel
#print axioms ok129
def t130 : Nat :=
  let g0 := (x0 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g6 := (x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok130 : test t130 130 = true := by decide +kernel
#print axioms ok130
def t132 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x7) &&& (x1 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok132 : test t132 132 = true := by decide +kernel
#print axioms ok132
def t135 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g1) &&& (x0 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x1 ^^^ x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0)
  let g5 := (x1 ^^^ g1 ^^^ g3 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ one) &&& (x3 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok135 : test t135 135 = true := by decide +kernel
#print axioms ok135
def t136 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x2 ^^^ x4 ^^^ x6)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok136 : test t136 136 = true := by decide +kernel
#print axioms ok136
def t139 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x1 ^^^ x2 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0)
  let g3 := (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x5 ^^^ g0)
  let g4 := (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g4) &&& (x2 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x0 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok139 : test t139 139 = true := by decide +kernel
#print axioms ok139
def t141 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x3 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok141 : test t141 141 = true := by decide +kernel
#print axioms ok141
def t142 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok142 : test t142 142 = true := by decide +kernel
#print axioms ok142
def t144 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x2 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x2 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x3 ^^^ x6)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok144 : test t144 144 = true := by decide +kernel
#print axioms ok144
def t147 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok147 : test t147 147 = true := by decide +kernel
#print axioms ok147
def t149 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x4 ^^^ x6 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok149 : test t149 149 = true := by decide +kernel
#print axioms ok149
def t150 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0)
  let g3 := (x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x5 ^^^ g0)
  let g4 := (x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g4) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x0 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok150 : test t150 150 = true := by decide +kernel
#print axioms ok150
def t153 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok153 : test t153 153 = true := by decide +kernel
#print axioms ok153
def t154 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x4 ^^^ g0)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok154 : test t154 154 = true := by decide +kernel
#print axioms ok154
def t156 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok156 : test t156 156 = true := by decide +kernel
#print axioms ok156
def t159 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x2 ^^^ x3) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x2 ^^^ x4 ^^^ g0) &&& (x0 ^^^ x7)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok159 : test t159 159 = true := by decide +kernel
#print axioms ok159
def t160 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ one)
  let g1 := (x3 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x6 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x2 ^^^ x4)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x3 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok160 : test t160 160 = true := by decide +kernel
#print axioms ok160
def t163 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok163 : test t163 163 = true := by decide +kernel
#print axioms ok163
def t165 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x5 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x2 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok165 : test t165 165 = true := by decide +kernel
#print axioms ok165
def t166 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok166 : test t166 166 = true := by decide +kernel
#print axioms ok166
def t169 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok169 : test t169 169 = true := by decide +kernel
#print axioms ok169
def t170 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok170 : test t170 170 = true := by decide +kernel
#print axioms ok170
def t172 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x2 ^^^ x3 ^^^ g1) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x4 ^^^ g0)
  let g5 := (x0 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x2 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok172 : test t172 172 = true := by decide +kernel
#print axioms ok172
def t175 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x7) &&& (x1 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x3 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok175 : test t175 175 = true := by decide +kernel
#print axioms ok175
def t177 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ one) &&& (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x4 ^^^ g1) &&& (x0 ^^^ x6 ^^^ g1 ^^^ one)
  let g4 := (x1 ^^^ x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0)
  let g5 := (x2 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g3 ^^^ one) &&& (x3 ^^^ x4 ^^^ g0 ^^^ g4)
  let g6 := (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ one) &&& (x3 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok177 : test t177 177 = true := by decide +kernel
#print axioms ok177
def t178 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok178 : test t178 178 = true := by decide +kernel
#print axioms ok178
def t180 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok180 : test t180 180 = true := by decide +kernel
#print axioms ok180
def t183 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x5 ^^^ x7) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x4 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x5 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok183 : test t183 183 = true := by decide +kernel
#print axioms ok183
def t184 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok184 : test t184 184 = true := by decide +kernel
#print axioms ok184
def t187 : Nat :=
  let g0 := (x3 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3)
  let g2 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x3 ^^^ x6)
  let g4 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x6 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok187 : test t187 187 = true := by decide +kernel
#print axioms ok187
def t189 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0)
  let g2 := (x1 ^^^ x4 ^^^ g0 ^^^ one) &&& (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5)
  let g5 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ one) &&& (x1 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok189 : test t189 189 = true := by decide +kernel
#print axioms ok189
def t190 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g0) &&& (x1 ^^^ x3)
  let g2 := (x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x3)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok190 : test t190 190 = true := by decide +kernel
#print axioms ok190
def t192 : Nat :=
  let g0 := (x4 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ g0) &&& (x4 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x3 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok192 : test t192 192 = true := by decide +kernel
#print axioms ok192
def t195 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok195 : test t195 195 = true := by decide +kernel
#print axioms ok195
def t197 : Nat :=
  let g0 := (x0 ^^^ x3 ^^^ x4 ^^^ x6) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ g1) &&& (x0 ^^^ x4 ^^^ x7 ^^^ g0)
  let g3 := (x5 ^^^ x6 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0)
  let g4 := (x0 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x2 ^^^ x6 ^^^ g2 ^^^ g4) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok197 : test t197 197 = true := by decide +kernel
#print axioms ok197
def t198 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok198 : test t198 198 = true := by decide +kernel
#print axioms ok198
def t201 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x5 ^^^ x7 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ one)
  let g4 := (x1 ^^^ x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x6 ^^^ g0)
  let g5 := (x2 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ g3 ^^^ one) &&& (x3 ^^^ x4 ^^^ g0 ^^^ g4)
  let g6 := (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ one) &&& (x3 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok201 : test t201 201 = true := by decide +kernel
#print axioms ok201
def t202 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x2 ^^^ x3 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok202 : test t202 202 = true := by decide +kernel
#print axioms ok202
def t204 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x3 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok204 : test t204 204 = true := by decide +kernel
#print axioms ok204
def t207 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x0 ^^^ x4 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x5)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok207 : test t207 207 = true := by decide +kernel
#print axioms ok207
def t209 : Nat :=
  let g0 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x2 ^^^ x4 ^^^ g1)
  let g3 := (x1 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g4 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok209 : test t209 209 = true := by decide +kernel
#print axioms ok209
def t210 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x4 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok210 : test t210 210 = true := by decide +kernel
#print axioms ok210
def t212 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g1) &&& (x1 ^^^ x4 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0)
  let g5 := (x0 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x2 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok212 : test t212 212 = true := by decide +kernel
#print axioms ok212
def t215 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x1 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x2 ^^^ x3 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x5)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok215 : test t215 215 = true := by decide +kernel
#print axioms ok215
def t216 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x6 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ one)
  let g2 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g0)
  let g3 := (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0)
  let g4 := (x1 ^^^ x2 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g1 ^^^ g2)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g4) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g4)
  let g6 := (x2 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3) &&& (x0 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g5 ^^^ one)
  (g1 ^^^ g2 ^^^ g3 ^^^ g6)
theorem ok216 : test t216 216 = true := by decide +kernel
#print axioms ok216
def t219 : Nat :=
  let g0 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok219 : test t219 219 = true := by decide +kernel
#print axioms ok219
def t221 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4)
  let g2 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok221 : test t221 221 = true := by decide +kernel
#print axioms ok221
def t222 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x3 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok222 : test t222 222 = true := by decide +kernel
#print axioms ok222
def t225 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ one) &&& (x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x2 ^^^ x5 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok225 : test t225 225 = true := by decide +kernel
#print axioms ok225
def t226 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x4)
  let g2 := (x0 ^^^ x1 ^^^ x3 ^^^ x7 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x1 ^^^ x6 ^^^ g1) &&& (x1 ^^^ x4 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g2 ^^^ one) &&& (x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0)
  let g5 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ g1 ^^^ g3 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok226 : test t226 226 = true := by decide +kernel
#print axioms ok226
def t228 : Nat :=
  let g0 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x3 ^^^ x4 ^^^ x7)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x5 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x6) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x7 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok228 : test t228 228 = true := by decide +kernel
#print axioms ok228
def t231 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x7)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x3 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x5 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok231 : test t231 231 = true := by decide +kernel
#print axioms ok231
def t232 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g1)
  let g3 := (x0 ^^^ x4 ^^^ x5 ^^^ x7) &&& (x2 ^^^ x3 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ g2 ^^^ g3)
  let g5 := (x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x0 ^^^ x4 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok232 : test t232 232 = true := by decide +kernel
#print axioms ok232
def t235 : Nat :=
  let g0 := (x4 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x5 ^^^ x6 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x4)
  let g2 := (x2 ^^^ x3 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x3 ^^^ x4 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x1 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok235 : test t235 235 = true := by decide +kernel
#print axioms ok235
def t237 : Nat :=
  let g0 := (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x0 ^^^ x4 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok237 : test t237 237 = true := by decide +kernel
#print axioms ok237
def t238 : Nat :=
  let g0 := (x4 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ one) &&& (x1 ^^^ x7 ^^^ g0)
  let g2 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4)
  let g5 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ one) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok238 : test t238 238 = true := by decide +kernel
#print axioms ok238
def t240 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x4 ^^^ x6 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ g0) &&& (x3 ^^^ x4 ^^^ x5 ^^^ x6)
  let g2 := (x0 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g1) &&& (x0 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g1)
  let g3 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x4 ^^^ x7 ^^^ one)
  let g4 := (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ g2 ^^^ g3)
  let g5 := (x0 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ one)
  let g6 := (x2 ^^^ x3 ^^^ x7 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g5 ^^^ one)
  (g0 ^^^ g1 ^^^ g2 ^^^ g4 ^^^ g5 ^^^ g6)
theorem ok240 : test t240 240 = true := by decide +kernel
#print axioms ok240
def t243 : Nat :=
  let g0 := (x3 ^^^ x7 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ one) &&& (x1 ^^^ x7 ^^^ g0)
  let g2 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ one) &&& (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g3 ^^^ one) &&& (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ one)
  let g6 := (x0 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ g5)
  (g0 ^^^ g3 ^^^ g5 ^^^ g6)
theorem ok243 : test t243 243 = true := by decide +kernel
#print axioms ok243
def t245 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x3 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x1 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x2)
  let g2 := (x2 ^^^ x3 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x2)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x3 ^^^ x4 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x1 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok245 : test t245 245 = true := by decide +kernel
#print axioms ok245
def t246 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x5 ^^^ x6) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x4 ^^^ x5)
  let g2 := (x0 ^^^ x4 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x2 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x7)
  let g4 := (x0 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ one) &&& (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x2 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x3 ^^^ x5 ^^^ x6 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x2 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x3 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok246 : test t246 246 = true := by decide +kernel
#print axioms ok246
def t249 : Nat :=
  let g0 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x1 ^^^ x4 ^^^ x6 ^^^ one)
  let g1 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x5)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x4 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x2 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x0 ^^^ x3 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok249 : test t249 249 = true := by decide +kernel
#print axioms ok249
def t250 : Nat :=
  let g0 := (x2 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ x7) &&& (x2 ^^^ x5 ^^^ x7 ^^^ one)
  let g1 := (x0 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0) &&& (x1 ^^^ x3)
  let g2 := (x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x1 ^^^ x3)
  let g4 := (x1 ^^^ x2 ^^^ x3 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x3 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x2 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x3 ^^^ x6 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x2 ^^^ x5 ^^^ x7 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x1 ^^^ x3 ^^^ x4 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok250 : test t250 250 = true := by decide +kernel
#print axioms ok250
def t252 : Nat :=
  let g0 := (x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7) &&& (x1 ^^^ x3 ^^^ x6 ^^^ one)
  let g1 := (x0 ^^^ x1 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ x7 ^^^ g0) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5)
  let g2 := (x0 ^^^ x1 ^^^ x2 ^^^ x5 ^^^ g0 ^^^ g1) &&& (x1 ^^^ x6 ^^^ x7 ^^^ g0 ^^^ g1)
  let g3 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g2) &&& (x0 ^^^ x2 ^^^ x5)
  let g4 := (x0 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ one) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ g1 ^^^ one)
  let g5 := (x0 ^^^ x1 ^^^ x4 ^^^ x5 ^^^ x6 ^^^ g0 ^^^ g1 ^^^ g3 ^^^ g4 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x7 ^^^ g2 ^^^ g3)
  let g6 := (x0 ^^^ x6 ^^^ g1 ^^^ g2 ^^^ g3 ^^^ g5 ^^^ one) &&& (x2 ^^^ x4 ^^^ x5 ^^^ g2 ^^^ g3 ^^^ g4 ^^^ one)
  (g1 ^^^ g6)
theorem ok252 : test t252 252 = true := by decide +kernel
#print axioms ok252
def t255 : Nat :=
  let g0 := (x1 ^^^ x5 ^^^ x6 ^^^ one) &&& (x0 ^^^ x1 ^^^ x7 ^^^ one)
  let g1 := (x2 ^^^ x3 ^^^ x5 ^^^ x7) &&& (x0 ^^^ x1 ^^^ x2 ^^^ x4 ^^^ x5)
  let g2 := (x1 ^^^ x2 ^^^ x4 ^^^ x7 ^^^ one) &&& (x6 ^^^ g0 ^^^ one)
  let g3 := (x0 ^^^ x1 ^^^ x2 ^^^ x3 ^^^ x4 ^^^ x6 ^^^ g1) &&& (x0 ^^^ x3 ^^^ x4 ^^^ x5 ^^^ g1 ^^^ one)
  let g4 := (x1 ^^^ x2 ^^^ g0 ^^^ g2 ^^^ one) &&& (x0 ^^^ x6 ^^^ g0)
  let g5 := (x1 ^^^ g1 ^^^ g3 ^^^ one) &&& (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ g0 ^^^ g4)
  let g6 := (x1 ^^^ x2 ^^^ x3 ^^^ x5 ^^^ x7 ^^^ g0 ^^^ one) &&& (x3 ^^^ x6 ^^^ g0 ^^^ g3 ^^^ g4 ^^^ g5 ^^^ one)
  (g1 ^^^ g3 ^^^ g6)
theorem ok255 : test t255 255 = true := by decide +kernel
#print axioms ok255
end Library
