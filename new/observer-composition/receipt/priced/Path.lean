import Std

/- Kernel-checked sensor path with supplied symbolic labels.
   For each goal, a natural potential lower-bounds all future runs.
   Three independent potentials are used per goal. -/
namespace SensorPath
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

abbrev Perm := Fin 24
abbrev Mask := Fin 8
abbrev Letter := Fin 3
abbrev Site := Fin 4
def extract (x k i : Nat) := x / 2^(k*i) % 2^k
def row (p : Perm) (j : Site) :=
  extract 669236436005411928080145373044091295208890640391302853860 2 (4*p.val+j.val)
def swap (p : Perm) (a : Letter) : Perm :=
  ⟨extract 1664057798123007575178496595533101503553731341988395830666181387746694434786632131604770061198156287327831110 5 (3*p.val+a.val) % 24, Nat.mod_lt _ (by decide)⟩
def destination (a : Letter) (j : Site) : Site :=
  ⟨(if j.val == a.val then j.val+1 else if j.val == a.val+1 then j.val-1 else j.val)%4,
    Nat.mod_lt _ (by decide)⟩
theorem permutes : ∀ p : Perm, ∀ a : Letter, ∀ j : Site,
    row (swap p a) j = row p (destination a j) := by decide +kernel
theorem identity : ∀ j : Site, row 0 j = j.val := by decide +kernel

def exposed (p : Perm) (m : Mask) : Mask :=
  ⟨(m.val ||| (2^(row p 0) / 2)) % 8, Nat.mod_lt _ (by decide)⟩

def goal (g : Site) (p : Perm) : Bool :=
  match g.val with
  | 0 => true
  | 1 => row p 0 == 0 && row p 1 == 1 && row p 2 == 2 && row p 3 == 3
  | 2 => row p 3 == 3
  | _ => row p 2 ≥ 2 && row p 3 ≥ 2

def ledger : Nat → Nat
  | 0 => 12580827660348034813599691166592857399595145209220725053283460098264790135829465126223786640003193824273856056395904067633147229293986023231071339923794395858732903530243469516828917182348031888963955377238949511256702019868767318
  | 1 => 6088306245734049889023035791954245809292668426269171020263204123792853811101340112846573588019766662713233705138911415800409428112211124709999001645328679176745547102967712703901257034244662825751844896701813000743634623911764531
  | 2 => 1417544261296037902690228071680905971283892327073158416679188757109724222254585270231266873160149919712600373001741537134162857302231981307740398208903047654227673539655108000837300954918979677031949324529669970222649617
  | 3 => 621007237621967986257077339930570803353186168442598879153791606694159116094326865497873299707084354795942229288522747802473805140236322345154575022475421397393528280253025745325201278594650431964540995231553497529527075792522471596
  | 4 => 310503618460141787029795897691204308463645149745397940125359135074700423881092158960165172732300291718144883108245960463661253981937947343481971987444592942211579358018843953395520623896709831075466839738387009059757228219101758566
  | 5 => 103501206153380595676598632564166837017125734474446440742603469201736730179091792422058352478357576026027044708395210060938717524183469725501374708891697725956001941436264008616391747310199289977860273296035243983349042746862084642
  | 6 => 316593411447560940356696567270038272698467782085066725064672404651237914338302545278365848184974503213689739037381926533150817127042102405179829457703184489160713500362813082300055709865624195183215205399126943870550184898265835401
  | 7 => 207002412308178735614493303031023902105932374920176773812280096820152649115292415239787340999862001666625134653558594446681218787437323502920323425647621644906765141954391452177664433880389591989384215024369580302727482804335101013
  | 8 => 103501206153380595676598632564166837017125734474446440742603469201736730179091792422058352478357576026027044708395210060938717524183469725501374708891697725956001941436264008616391747310199289977860273296035243983349042746862084642
  | 9 => 414407559188606678316463292499914813667005760642493657331483827626897382048274947230298011345784726513956867240350078746409384815670766996480102617544734346165214630911358479049402572018063256617809543108353763782734089683560912538
  | 10 => 310503618460141787024206918014747203953746551934690545309786923596208438052872841194622622385854643318223622183097237406017422645098916117127183860532157002340343269581546978268441708098578137077638722292088194663015626325002171221
  | 11 => 103501206153380595676598632562865551281990809997768033612299446582872023261512674513301125970063966928857323371650591554673820332431038243171736093635254677901214614174081857906148154692008269865201059811020909274422176482045464849
  | _ => 0

def dist (g : Site) (k : Letter) (p : Perm) (m : Mask) :=
  extract (ledger (g.val*3+k.val)) 4 (p.val*8+m.val)
def price (a k : Letter) := if a.val ≥ k.val then 1 else 0

theorem terminal : ∀ g : Site, ∀ k : Letter, ∀ p : Perm,
    goal g p = true → dist g k p 7 = 0 := by decide +kernel

def localBound (g : Site) (k : Letter) (p : Perm) (m : Mask) (a : Letter) : Bool :=
  let v := swap p a
  decide (dist g k p m ≤ price a k + dist g k v (exposed v m))

set_option maxHeartbeats 9000000 in
theorem bellman : ∀ g : Site, ∀ k : Letter, ∀ p : Perm, ∀ m : Mask, ∀ a : Letter,
    localBound g k p m a = true := by decide +kernel

def walk (p : Perm) (m : Mask) : List Letter → Perm × Mask
  | [] => (p,m)
  | a::r => walk (swap p a) (exposed (swap p a) m) r
def count (k : Letter) : List Letter → Nat
  | [] => 0
  | a::r => price a k + count k r

theorem telescope (g : Site) (k : Letter) (p : Perm) (m : Mask) (w : List Letter)
    (sat : goal g (walk p m w).1 = true) (all : (walk p m w).2 = 7) :
    dist g k p m ≤ count k w := by
  induction w generalizing p m with
  | nil =>
    change goal g p = true at sat
    change m = 7 at all
    rw [all, terminal g k p sat]
    simp [count]
  | cons a r ih =>
    have h := bellman g k p m a
    simp only [localBound, decide_eq_true_eq] at h
    exact Nat.le_trans h (Nat.add_le_add_left (ih _ _ sat all) _)

abbrev X := Fin 16
def bit (x j : Nat) := x / 2^j % 2
def hit (x t : Nat) :=
  (bit x 0 * bit t 1 + bit x 1 * bit t 0 + bit x 2 * bit t 3 + bit x 3 * bit t 2) % 2
def actor (a : Letter) : Nat := if a.val == 0 then 2 else if a.val == 1 then 5 else 8
def turn (x : X) (a : Letter) : X :=
  ⟨(x.val ^^^ (actor a * hit x.val (actor a))) % 16, Nat.mod_lt _ (by decide)⟩
def coeff (j : Nat) : Nat := match j with
  | 0 => 1
  | 1 => 3
  | 2 => 6
  | _ => 14
def Y (x : X) (j : Nat) := hit x.val (coeff j)
theorem localStep : ∀ x : X, ∀ a : Letter, ∀ j : Site,
    Y (turn x a) j.val = Y x (destination a j).val := by decide +kernel
def run (x : X) : List Letter → X
  | [] => x
  | a::r => run (turn x a) r
def displays (x : X) : List Letter → List Nat
  | [] => [Y x 0]
  | a::r => Y x 0 :: displays (turn x a) r
def tracks (x u : X) (p : Perm) := ∀ j : Site, Y u j.val = Y x (row p j)
theorem fresh (x : X) : tracks x x 0 := by
  intro j
  rw [identity]
theorem advance (x u : X) (p : Perm) (a : Letter) (h : tracks x u p) :
    tracks x (turn u a) (swap p a) := by
  intro j
  rw [localStep, permutes, h]
theorem final (x u : X) (p : Perm) (m : Mask) (w : List Letter) (h : tracks x u p) :
    tracks x (run u w) (walk p m w).1 := by
  induction w generalizing u p m with
  | nil => exact h
  | cons a r ih => exact ih _ _ _ (advance x u p a h)
theorem grow : ∀ p : Perm, ∀ m : Mask, ∀ v : Perm,
    exposed v m = m → exposed v (exposed p m) = exposed p m := by decide +kernel
theorem once : ∀ p : Perm, ∀ m : Mask, exposed p (exposed p m) = exposed p m := by decide +kernel
theorem saved (p : Perm) (m : Mask) (w : List Letter) (v : Perm) (h : exposed v m = m) :
    exposed v (walk p m w).2 = (walk p m w).2 := by
  induction w generalizing p m with
  | nil => exact h
  | cons a r ih => exact ih _ _ (grow _ m v h)
def agree (x z : X) (m : Mask) :=
  ∀ v : Perm, exposed v m = m → Y x (row v 0) = Y z (row v 0)
theorem simulate (x z u v : X) (p : Perm) (m : Mask) (w : List Letter)
    (f : tracks x u p) (g : tracks z v p) (seen : exposed p m = m)
    (same : agree x z (walk p m w).2) : displays u w = displays v w := by
  induction w generalizing u v p m with
  | nil =>
    have z0 : Y u 0 = Y v 0 := (f 0).trans ((same p seen).trans (g 0).symm)
    simp [displays,z0]
  | cons a r ih =>
    have z0 : Y u 0 = Y v 0 :=
      (f 0).trans ((same p (saved p m (a::r) p seen)).trans (g 0).symm)
    have e := ih _ _ _ _ (advance x u p a f) (advance z v p a g) (once _ m) same
    simp [displays,z0,e]

theorem rival : ∀ x : X, ∀ m : Mask, m ≠ 7 →
    ∃ z : X, z ≠ x ∧ ∀ v : Perm, exposed v m = m → Y x (row v 0) = Y z (row v 0) :=
  by decide +kernel
def isolates (x : X) (w : List Letter) :=
  ∀ z : X, displays x w = displays z w → z = x
theorem allRead (x : X) (w : List Letter) (ok : isolates x w) : (walk 0 0 w).2 = 7 := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨z,hz,same⟩ := rival x (walk 0 0 w).2 bad
  exact hz (ok z (simulate x z x z 0 0 w (fresh x) (fresh z) (by decide) same))

def returns (x : X) (p : Perm) : Bool :=
  [0,1,2,3].all fun (j : Site) => Y x j.val == Y x (row p j)
theorem right (x : X) (w : List Letter) (h : run x w = x) : returns x (walk 0 0 w).1 = true := by
  have t := final x x 0 0 w (fresh x)
  rw [h] at t
  unfold tracks at t
  simp [returns,t 3]
  exact ⟨t 0,t 1,t 2⟩
theorem fixedGoal : ∀ p : Perm, returns 11 p = true → returns 9 p = true →
    returns 12 p = true → goal 1 p = true := by decide +kernel
theorem lastGoal : ∀ p : Perm, returns 4 p = true → goal 2 p = true := by decide +kernel
theorem pairGoal : ∀ p : Perm, returns 8 p = true → goal 3 p = true := by decide +kernel

def bill (a b c : Nat) (w : List Letter) :=
  a*count 0 w+b*count 1 w+c*count 2 w
def lower (a b c : Nat) (g : Site) :=
  a*dist g 0 0 0 + b*dist g 1 0 0 + c*dist g 2 0 0
theorem charge (a b c : Nat) (g : Site) (w : List Letter)
    (h : goal g (walk 0 0 w).1 = true) (j : (walk 0 0 w).2 = 7) :
    lower a b c g ≤ bill a b c w :=
  Nat.add_le_add (Nat.add_le_add
   (Nat.mul_le_mul_left a (telescope g 0 0 0 w h j))
   (Nat.mul_le_mul_left b (telescope g 1 0 0 w h j)))
   (Nat.mul_le_mul_left c (telescope g 2 0 0 w h j))

theorem ordinary (x : X) (w : List Letter) (ok : isolates x w) (a b c : Nat) :
    a*6 + b*3 + c*1 ≤ bill a b c w :=
  charge a b c 0 w (by rfl) (allRead x w ok)

theorem fixed (w : List Letter) (ok : isolates 0 w) (restore : ∀ x : X, run x w = x)
    (a b c : Nat) : a*12 + b*6 + c*2 ≤ bill a b c w :=
  charge a b c 1 w
    (fixedGoal _ (right 11 w (restore 11)) (right 9 w (restore 9)) (right 12 w (restore 12)))
    (allRead 0 w ok)

theorem adaptive (w : X → List Letter) (ok : ∀ x, isolates x (w x))
    (restore : ∀ x, run x (w x) = x) (a b c : Nat) :
    a*9 + b*5 + c*2 ≤ bill a b c (w 4) ∧ a*10 + b*5 + c ≤ bill a b c (w 8) := by
  constructor
  · exact charge a b c 2 _ (lastGoal _ (right 4 _ (restore 4))) (allRead 4 _ (ok 4))
  · simpa only [Nat.mul_one] using
      (show a*10 + b*5 + c*1 ≤ bill a b c (w 8) from
        charge a b c 3 _ (pairGoal _ (right 8 _ (restore 8))) (allRead 8 _ (ok 8)))

def scan : List Letter := [0,1,0,2,1,0]
def reverseScan := scan ++ scan.reverse
theorem scanExact : ∀ x z : X, displays x scan = displays z scan → z = x := by decide +kernel
theorem scanCounts : count 0 scan = 6 ∧ count 1 scan = 3 ∧ count 2 scan = 1 := by decide
theorem reverseExact : ∀ x z : X, run x reverseScan = x ∧
    (displays x reverseScan = displays z reverseScan → z = x) := by decide +kernel
theorem reverseCounts : count 0 reverseScan = 12 ∧ count 1 reverseScan = 6 ∧
    count 2 reverseScan = 2 := by decide

def sense (x : X) (w : List Letter) := Y (run x w) 0 ^^^ Y x 0
def plan (x : X) : List Letter :=
  let u := sense x [0]
  let v := sense x [0,1,0]
  let key := 2*u+v
  let prefixWord := match key with
    | 1 => [0,1,0,0,1,2,1,0]
    | 3 => [0,1,0,1,2,1,0]
    | _ => scan
  let t := sense x prefixWord
  prefixWord ++ match 2*key+t with
    | 0 => []
    | 1 => [0,1,2]
    | 2 => [2]
    | 3 => [0,1]
    | 4 => [1]
    | 5 => [0,2]
    | 6 => [2]
    | _ => [1,0]

theorem planned : ∀ x z : X, run x (plan x) = x ∧
    (displays x (plan x) = displays z (plan x) → z = x) := by decide +kernel
theorem budget : ∀ x : X, count 1 (plan x) ≤ 5 ∧
    ((count 0 (plan x) ≤ 9 ∧ count 2 (plan x) ≤ 2) ∨
     (count 0 (plan x) ≤ 10 ∧ count 2 (plan x) ≤ 1)) := by decide +kernel
theorem limit (x : X) (a b c : Nat) :
    bill a b c (plan x) ≤ max (a*9+b*5+c*2) (a*10+b*5+c) := by
  obtain ⟨m,v⟩ := budget x
  have h := Nat.mul_le_mul_left b m
  cases v with
  | inl r =>
    have s := Nat.mul_le_mul_left a r.1
    have t := Nat.mul_le_mul_left c r.2
    unfold bill
    omega
  | inr r =>
    have s := Nat.mul_le_mul_left a r.1
    have t := Nat.mul_le_mul_left c r.2
    unfold bill
    omega

#print axioms permutes
#print axioms localStep
#print axioms allRead
#print axioms ordinary
#print axioms fixed
#print axioms adaptive
#print axioms scanExact
#print axioms scanCounts
#print axioms reverseExact
#print axioms reverseCounts
#print axioms planned
#print axioms limit
end SensorPath
