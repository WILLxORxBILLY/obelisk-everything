import Signs
namespace Eight

-- Both versions must be present at the cut. The trusted predictor g
-- is the actual selected right factor (the unit on a refusal).
def localError (before after g : W) := mul (inv after) (mul before g)

theorem detects (x g : W) (s : Bool) :
    localError x (twist (mul x g) s) g = (0,s) := by
  simpa [localError,terminal,twist] using defect x g false false s

-- Recomputing the incoming orientation from a substituted outgoing
-- value and the same factor always reports a perfect transition.
theorem circular (out g : W) :
    localError (mul out (inv g)) out g = (0,false) := by
  have I (w : W) : mul w (0,false) = w := by simp [mul,fee,par]
  have h (w : W) : mul (inv w) w = (0,false) := by
    have c := recomputed w (0,false)
    unfold terminal at c
    rw [I] at c
    exact c
  unfold localError
  rw [assoc out,h,I,h]

theorem central (x : W) (s : Bool) : mul x (0,s) = twist x s := by
  simp [mul,twist,fee,par]

def runAcc (start link : W) : List (W × Bool) → W × W
  | [] => (start,link)
  | (g,s)::rest =>
    let out := twist (mul start g) s
    runAcc out (mul link (localError start out g)) rest

def clean (x : W) : List (W × Bool) → W
  | [] => x
  | (g,_)::rest => clean (mul x g) rest

def parity : List (W × Bool) → Bool
  | [] => false
  | (_,s)::rest => s ^^ parity rest

theorem commutes (x : W) (s : Bool) (xs : List (W × Bool)) :
    clean (twist x s) xs = twist (clean x xs) s := by
  have pass (x g : W) : mul (twist x s) g = twist (mul x g) s := by
    simp only [mul,twist]
    simp only [Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]
  induction xs generalizing x with
  | nil => rfl
  | cons item rest ih =>
    cases item
    rw [clean,clean,pass,ih]

theorem accumulateAll (start : W) (r : Bool) (xs : List (W × Bool)) :
    runAcc start (0,r) xs =
      (twist (clean start xs) (parity xs), (0,r ^^ parity xs)) := by
  induction xs generalizing start r with
  | nil => simp [runAcc,clean,parity,twist]
  | cons item rest ih =>
    cases item with
    | mk g s =>
      rw [runAcc,detects,central]
      change runAcc _ (0,r ^^ s) _ = _
      rw [ih,commutes,clean,parity]
      simp only [twist,Bool.xor_assoc]

-- The parent's initial orientation need not be supplied to the decoder.
-- p is the predicted sign and s the discrepancy in actual execution.
def rebuilt (out a link : W) (p : Bool) := mul (mul (mul out link) (0,p)) a

theorem implicitChild (x a : W) (p s : Bool) :
    rebuilt (twist x (p ^^ s)) a (0,s) p = mul x a := by
  unfold rebuilt
  rw [central,central]
  cases p <;> cases s <;> simp [twist]

theorem implicitRead (x a : W) (p s : Bool) :
    let out := twist x (p ^^ s)
    terminal (rebuilt out a (0,s) p) out a = (0,p ^^ s) := by
  dsimp only
  rw [implicitChild,exactRead]

theorem online (x a : W) (p : Bool) (xs : List (W × Bool))
    (prediction : clean x xs = twist x p) :
    let y := runAcc x (0,false) xs
    rebuilt y.1 a y.2 p = mul x a ∧
    terminal (rebuilt y.1 a y.2 p) y.1 a = (0,p ^^ parity xs) := by
  rw [accumulateAll,prediction]
  have combine : twist (twist x p) (parity xs) = twist x (p ^^ parity xs) := by
    simp only [twist,Bool.xor_assoc]
  rw [combine,Bool.false_xor]
  exact ⟨implicitChild _ _ _ _,implicitRead _ _ _ _⟩

end Eight
#print axioms Eight.online
#print axioms Eight.detects
#print axioms Eight.circular
#print axioms Eight.central
#print axioms Eight.accumulateAll
#print axioms Eight.implicitChild
#print axioms Eight.implicitRead
