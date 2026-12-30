import Window
set_option autoImplicit false
namespace Window
open Module
set_option maxRecDepth 10000
set_option maxHeartbeats 500000

-- The low bit is the first sign of winner.txt. The second packed integer
-- proposes an inverse table with one 9-bit slot per word. Decoding of all
-- 512 windows and the parity checks below use Lean kernel reduction.
def winner (i : ℕ) : F := ((13320441616549917878578058133209396642873999518152953070086117645148256309829247022632907524950546740011468147664722661343264562720674270682467937947094180 >>> (i % 512) : ℕ) % 2 : ℕ)
def inverse (v : ℕ) : ℕ := (4631064199487739641056404053231633190924913082778499203930745499915501351439041661883715536043303827553258010418126959773074182556444616084918707950867884483584917564918601355733412216254650308731525884704594627158794952983666971905064605316182502509028566012617818672328585930426218869609268143431608444378054456206610398790251313232697595093673860188925659789581617095654909132587796158951255011706882945424554384507554808140412182092454578951665432152014013346863634578654385711375085665569370855926762678880756195899691254101674425374950708245230082896477614303896989979266379242818063450405166952764799176997085872127434349675908750270391719924399301384874478779668642214682539403260264608273808508679011359933876936364466025418694959206002812821227036695528149753546474461197822605394551342598458785704184466493225046563562639317592283193409973221558054693891411496694129694796020759807485933380954662461989529940998939872343739862368046972717374431755974219327603755141213971931186852240750566948864799796235387838015502179287702689340383212936172431403754483413931050805057056469002217172683225293739664008354505096465167065361866480109998799687441860206352374133955265170834162466355140211535328237050415567861239553260712114574573023437372488838952770309251007279950227568807343596337517605652300288967584527906904051323165704064465203088210331733663149105973116577708504903929 >>> (9 * v)) % 512
def pack (w : Fin 9 → F) : ℕ := 1*(w 0).val+2*(w 1).val+4*(w 2).val+8*(w 3).val+16*(w 4).val+32*(w 5).val+64*(w 6).val+128*(w 7).val+256*(w 8).val
theorem decoding : ∀ i : Fin (2^9), inverse (pack (windows 9 winner i)) = i.val := by
  decide +kernel
#print axioms decoding


def front : (ℕ → F) →ₗ[F] F where
  toFun s := s 0
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem successor_pow (i j : ℕ) (s : ℕ → F) :
    ((successor^i) s) j = s (j+i) := by
  induction i generalizing j with
  | zero => simp
  | succ i ih =>
    rw [pow_succ', mul_apply_eq_comp]
    change ((successor^i) s) (j+1) = _
    rw [ih, show j+1+i = j+(i+1) by omega]

def row (s : ℕ → F) (i : ℕ) :=
  ((s (i+1+8+256) - s (i+1+8)) - (s (i+1+256) - s (i+1))) -
  ((s (i+8+256) - s (i+8)) - (s (i+256) - s i))

theorem eight_taps (s : ℕ → F) (i : ℕ) : diff s 265 i = row s i := by
  have eq : trace successor s front = s := by
    funext a
    change ((successor^a) s) 0 = s a
    rw [successor_pow, zero_add]
  conv => lhs; rw [← eq, diff_trace]
  have fe (v : ℕ → F) : front v = v 0 := rfl
  rw [fe]
  rw [successor_pow, zero_add, show (265 : ℕ) = (1 + 2^3) + 2^8 by decide,
      pow_add, pow_add, pow_one, pow_diff successor 3, pow_diff successor 8]
  simp only [mul_apply_eq_comp, LinearMap.sub_apply, one_apply_eq_self, Pi.sub_apply,
    successor_pow]
  rfl

theorem vanishing : ∀ i : Fin 512, row winner i.val = 0 := by
  decide +kernel

theorem periodic (i : ℕ) : winner (2^9+i) = winner i := by
  change winner (512+i) = winner i
  simp only [winner, Nat.add_mod_left]

theorem shift_mod (i t : ℕ) : winner (i+t) = winner (i%512+t) := by
  unfold winner
  rw [Nat.add_mod i t 512, Nat.add_mod (i%512) t 512, Nat.mod_mod]

theorem certificate (i : ℕ) : diff winner 265 i = 0 := by
  rw [eight_taps]
  have h := vanishing ⟨i%512, Nat.mod_lt _ (by decide)⟩
  change row winner (i%512) = 0 at h
  have hi : winner i = winner (i%512) := by simpa using shift_mod i 0
  unfold row
  rw [show i+1+8+256 = i+265 by omega, show i+1+8 = i+9 by omega,
      show i+1+256 = i+257 by omega, show i+8+256 = i+264 by omega,
      hi, shift_mod i 265, shift_mod i 9, shift_mod i 257, shift_mod i 1,
      shift_mod i 264, shift_mod i 8, shift_mod i 256]
  exact h

theorem distinct : Function.Injective (windows 9 winner) := by
  intro i j h
  apply Fin.ext
  rw [← decoding i, ← decoding j, h]

theorem winning_cycle :
    ∃ (T : End F (Fin 265 → F)) (x : Fin 265 → F) (L : (Fin 265 → F) →ₗ[F] F),
      Function.Bijective T ∧ (T^(2^9)) x = x ∧ trace T x L = winner ∧
      Function.Injective (windows 9 (trace T x L)) := by
  have ok := realizes winner (d:=265) (by decide) certificate
  refine ⟨step 265,jetState winner 265 0,readout (by decide),step_bijective _,?_,ok,?_⟩
  · rw [jet_trajectory winner certificate]
    exact periodic_jetState winner periodic 265 0
  · rw [ok]
    exact distinct

theorem optimum {V : Type*} [AddCommGroup V] [Module F V] [FiniteDimensional F V]
    (T : End F V) (x : V) (L : V →ₗ[F] F)
    (period : ∀ i, trace T x L (512+i) = trace T x L i)
    (hf : Function.Injective (windows 9 (trace T x L))) :
    265 ≤ finrank F V :=
  periodic_output_bound T x L (k:=9) (by decide) period hf

#print axioms eight_taps
#print axioms vanishing
#print axioms periodic
#print axioms certificate
#print axioms distinct
#print axioms winning_cycle
#print axioms optimum
end Window
