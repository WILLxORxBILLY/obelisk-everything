import Chain

/- The statements use the original ObeliskChain.Aff and Build unchanged. -/
namespace ForceDiscovery
open ObeliskChain
variable {X : Type}
abbrev Wire (X : Type) := X → Bool

theorem raw {V : List (Wire X)} {a : Wire X} (h : a ∈ V) : Aff V a := by
  exact ⟨false,[a],by simpa using h,by simp [affv,xs]⟩

theorem weaken (V W : List (Wire X)) (h : ∀ v ∈ V, Aff W v)
    (t : Wire X) (ht : Aff V t) : Aff W t :=
  aff_trans W V h t (aff_mono V (W ++ V) (fun _ hv => List.mem_append_right _ hv) t ht)

theorem simulate (k : Nat) (V W T : List (Wire X)) (h : ∀ v ∈ V, Aff W v)
    (sol : Build k V T) : Build k W T :=
  build_then 0 k W V T h (build_mono k V (W ++ V) T (fun _ hv => List.mem_append_right _ hv) sol)
    |> fun a => by simpa using a

theorem split (V : List (Wire X)) (p : Wire X) (U : List (Wire X))
    (h : ∀ a ∈ U, a ∈ V ++ [p]) (b : Bool) :
    Aff V (affv b U) ∨ Aff V (fun x => xor (affv b U x) (p x)) := by
  induction U with
  | nil => exact .inl ⟨b,[],by simp,fun _ => rfl⟩
  | cons a l ih =>
    have step : ∀ x, affv b (a :: l) x = xor (affv b l x) (a x) := by
      intro x
      simp only [affv,xs,List.foldr_cons]
      generalize List.foldr _ _ l = z
      cases b <;> cases a x <;> cases z <;> rfl
    have tail := ih (fun v hv => h v (List.mem_cons_of_mem a hv))
    rcases List.mem_append.mp (h a (List.mem_cons_self a l)) with mem | eq
    · rcases tail with ht | ht
      · left
        rw [funext step]
        exact aff_xor _ _ _ ht (raw mem)
      · right
        have e : (fun x => xor (affv b (a::l) x) (p x)) =
            (fun x => xor (xor (affv b l x) (p x)) (a x)) := by
          funext x
          rw [step]
          cases affv b l x <;> cases a x <;> cases p x <;> rfl
        rw [e]
        exact aff_xor _ _ _ ht (raw mem)
    · rw [List.mem_singleton] at eq
      subst a
      rcases tail with ht | ht
      · right
        simpa only [step,Bool.xor_assoc,Bool.xor_self,Bool.xor_false] using
          (show Aff V (fun x => affv b l x) from ht)
      · left; rw [funext step]; exact ht

theorem swap (V : List (Wire X)) (p g : Wire X)
    (need : ¬ Aff V p) (after : Aff (V ++ [g]) p) : Aff (V ++ [p]) g := by
  obtain ⟨b,U,h,e⟩ := after
  have d := split V g U h b
  rw [← funext e] at d
  have w := aff_mono V (V ++ [p]) (fun _ hv => List.mem_append_left _ hv) _ (d.resolve_left need)
  have t := aff_xor _ _ p w (raw (by simp))
  have eq : (fun x => xor (xor (p x) (g x)) (p x)) = g := by
    funext x; cases p x <;> cases g x <;> rfl
  rw [eq] at t
  exact t

/-- If the final answers would supply p for free, granting it now removes
    at least one product whenever p is not already free. -/
theorem grant (k : Nat) (V T : List (Wire X)) (p : Wire X)
    (need : ¬ Aff V p) (wanted : Aff (V ++ T) p)
    (sol : Build (k+1) V T) : Build k (V ++ [p]) T := by
  induction k generalizing V with
  | _ =>
    obtain ⟨a,b,ha,hb,rest⟩ := sol
    let g : Wire X := fun x => a x && b x
    by_cases hit : Aff (V ++ [g]) p
    · apply simulate _ (V ++ [g]) _ _ _ rest
      intro w hw
      rcases List.mem_append.mp hw with hv | hv
      · exact raw (List.mem_append_left _ hv)
      · rw [List.mem_singleton] at hv
        exact hv.symm ▸ swap V p g need hit
    · have wanted' : Aff ((V ++ [g]) ++ T) p :=
        aff_mono (V ++ T) ((V ++ [g]) ++ T) (by
          intro w hw
          simp only [List.mem_append] at hw ⊢
          exact hw.elim (fun v => .inl (.inl v)) (fun e => .inr e)) p wanted
      first
      | exact absurd (aff_trans _ T rest p wanted') hit
      | rename_i k ih
        have follow := ih (V ++ [g]) hit wanted' rest
        refine ⟨a,b,aff_mono _ _ (fun _ hv => List.mem_append_left _ hv) _ ha,
          aff_mono _ _ (fun _ hv => List.mem_append_left _ hv) _ hb,?_⟩
        apply build_mono _ _ _ _ _ follow
        intro w hw
        simp only [List.mem_append,List.mem_singleton] at hw ⊢
        exact hw.elim (fun h => h.elim (fun v => .inl (.inl v)) (fun e => .inr e))
          (fun e => .inl (.inr e))

theorem forced_drop (k : Nat) (V T : List (Wire X)) (a b : Wire X)
    (ha : Aff V a) (hb : Aff V b)
    (need : ¬ Aff V (fun x => a x && b x))
    (wanted : Aff (V ++ T) (fun x => a x && b x)) :
    Build (k+1) V T ↔ Build k (V ++ [fun x => a x && b x]) T :=
  ⟨grant k V T _ need wanted,fun sol => ⟨a,b,ha,hb,sol⟩⟩

#print axioms forced_drop
end ForceDiscovery

namespace ForceDiscovery
open ObeliskChain

def negative (u : Nat → Bool) := u 0 && !u 1 && u 2 && !u 3 && !u 8 && u 9
def axes := [0,1,2,3,8,9]

set_option maxRecDepth 4096 in
theorem full_lower (k : Nat) (h : Build k (rawV 5) [negative]) : 5 ≤ k := by
  have nd : axes.Nodup := by decide
  have ha : ∀ v ∈ rawV 5, IsAffOn axes (fun u => v u) := by
    intro v hv
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hv
    by_cases hj : j ∈ axes
    · refine ⟨false,fun z => decide (z = j),fun u _ => ?_⟩
      show u j = xor false (xs axes (fun z => decide (z = j) && u z))
      rw [show xs axes (fun z => decide (z = j) && u z) = u j from dot_indicator axes nd j hj u]
      simp
    · refine ⟨false,fun _ => false,fun u hu => ?_⟩
      show u j = xor false (xs axes (fun z => false && u z))
      rw [allAssign_off axes u hu j hj, xs_zero (fun z => false && u z) axes (fun _ _ => rfl)]
      rfl
  have odd : xs (allAssign axes) negative = true := by decide +kernel
  have eq : PCovers [negative] negative := by intro x y hxy; simpa using hxy
  have bound := odd_cube_bound (rawV 5) [negative] negative id axes nd ha odd k h eq
  change 6 ≤ k + 1 at bound
  omega

#print axioms full_lower
end ForceDiscovery
