import Std
/- A single binary view. Probe words are the histories themselves.
   No bound on lengths, no selection or transition rule. -/
namespace Triple
variable {A : Type} (v : List A → Bool)

def Row (x : List A) : List A → Bool := fun t => v (x ++ t)
def Reciprocal := ∀ x y : List A, v (x ++ y) = v (y ++ x)
def Quiet := ∀ x : List A, v (x ++ x) = false
def Mate (h k : List A) := ∀ t, v (k ++ t) = (v (h ++ t) ^^ v t)
def cube (h : List A) := v (h ++ h ++ h)

theorem swap (r : Reciprocal v) (q : Quiet v) (h k : List A)
    (m : Mate v h k) : cube v k = (cube v h ^^ v h) := by
  calc
    cube v k = v (h ++ (k ++ k)) := by simp [cube,m (k ++ k),q k]
    _ = v (k ++ (h ++ k)) := by
      rw [← List.append_assoc, r (h ++ k) k]
    _ = (v (h ++ (h ++ k)) ^^ v (h ++ k)) := m _
    _ = (v (k ++ (h ++ h)) ^^ v (k ++ h)) := by
      rw [← List.append_assoc,r (h ++ h) k,r h k]
    _ = (cube v h ^^ v h) := by simp [m (h ++ h),m h,cube]

theorem first_difference (r : Reciprocal v) (q : Quiet v)
    (h k : List A) (m : Mate v h k) (p : v h = true) :
    v k = v h ∧ v (k ++ k) = v (h ++ h) ∧ cube v k ≠ cube v h := by
  have e : v [] = false := q []
  have b := m []
  simp only [List.append_nil,e,Bool.xor_false] at b
  rw [swap v r q h k m,p]
  exact ⟨b.trans p, (q _).trans (q _).symm, by cases cube v h <;> decide⟩

theorem same_means_same_cube (r : Reciprocal v) {x y : List A}
    (eq : Row v x = Row v y) : cube v x = cube v y := by
  have f (t : List A) : v (x ++ t) = v (y ++ t) := congrFun eq t
  unfold cube
  rw [List.append_assoc, f (x ++ x), ← List.append_assoc, r (y ++ x) x,
    f (y ++ x), ← List.append_assoc, r (y ++ y) x, f (y ++ y), List.append_assoc]

-- XOR closure in the F21 residuals. No requirement to actually take a step.
def Full := ∀ x y : List A, ∃ z : List A, ∀ t,
    v (z ++ t) = (v (x ++ t) ^^ v (y ++ t))

theorem zero_reached (c : Full v) : ∃ z : List A, ∀ p t : List A,
    v (z ++ p ++ t) = false := by
  obtain ⟨z,h⟩ := c [] []
  exact ⟨z, fun p t => by rw [List.append_assoc,h,Bool.xor_self]⟩

theorem inside (r : Reciprocal v) (c : Full v) :
    ∃ z : List A, ∀ p t : List A, v (p ++ z ++ t) = false := by
  obtain ⟨z,h⟩ := zero_reached v c
  exact ⟨z, fun p t => by rw [List.append_assoc, r, h]⟩

theorem contrast (r : Reciprocal v) (q : Quiet v) (c : Full v)
    (h : List A) (p : v h = true) :
    ∃ k : List A, v k = v h ∧ v (k ++ k) = v (h ++ h) ∧ cube v k ≠ cube v h := by
  obtain ⟨k,m⟩ := c h []
  exact ⟨k,first_difference v r q h k (by simpa [Mate] using m) p⟩

#print axioms contrast
#print axioms same_means_same_cube
#print axioms inside
end Triple
