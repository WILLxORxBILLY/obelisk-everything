import Occurrence
open Origin Occurrence
namespace Transport
variable {V : Type} (M : Rows V)

-- A frame transports tests of the initial profile to the current profile.
structure Frame where
  f : V → V
  g : V → V
  fg : ∀ a, f (g a) = a
  gf : ∀ a, g (f a) = a
  pres : ∀ x y, M.B (f x) (f y) = M.B x y

variable {M}
def initial (M : Rows V) : Frame M :=
  ⟨id,id,fun _ => rfl,fun _ => rfl,fun _ _ => rfl⟩

def tick (F : Frame M) (a : V) : Frame M where
  f x := turn M a (F.f x)
  g x := F.g (turn M a x)
  fg x := by rw [F.fg, double_turn]
  gf x := by rw [double_turn, F.gf]
  pres x y := by rw [preserves, F.pres]

def calls (F : Frame M) : List V → List V
  | [] => []
  | b :: bs => F.f b :: calls (tick F (F.f b)) bs

def tests (F : Frame M) : List V → List V
  | [] => []
  | a :: as => F.g a :: tests (tick F a) as

theorem back (F : Frame M) (w : List V) : tests F (calls F w) = w := by
  induction w generalizing F with
  | nil => rfl
  | cons b bs ih => simp only [calls, tests,F.gf,ih]

theorem forth (F : Frame M) (w : List V) : calls F (tests F w) = w := by
  induction w generalizing F with
  | nil => rfl
  | cons a as ih => simp only [tests,calls,F.fg,ih]

theorem common (F : Frame M) (x : V) (w : List V) :
    Runs M (F.f x) (calls F w) ↔ ∀ b ∈ w, M.B x b = true := by
  induction w generalizing F with
  | nil => simp [calls,Runs]
  | cons b bs ih =>
    have h := ih (tick F (F.f b))
    simp only [tick] at h
    simp [calls, Runs, F.pres, tick]
    exact fun _ => h

theorem adjacent (F : Frame M) (a b : V) :
    (tick F a).g b = F.g a ↔ b = a := by
  have eq : turn M a a = a := by simp [turn,M.alt]
  change F.g (turn M a b) = F.g a ↔ _
  constructor
  · intro h
    have h := congrArg F.f h
    rw [F.fg,F.fg] at h
    have u := congrArg (turn M a) h
    simpa only [double_turn,eq] using u
  · rintro rfl
    rw [eq]

#print axioms back
#print axioms forth
#print axioms common
#print axioms adjacent
end Transport
