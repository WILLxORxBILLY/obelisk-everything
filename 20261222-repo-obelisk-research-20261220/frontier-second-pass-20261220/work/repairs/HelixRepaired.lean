import HelixPrefix
set_option autoImplicit false
set_option maxRecDepth 16384
namespace CarbonHelixStudy
open Obelisk Obelisk.BinarySign
def checkXStabCPS (circ : List ElemGate60) : Bool :=
  flatFin29.all (fun k =>
    strictBState (runCircuitFold 15 circ ⟨rrefXBTree k, .bfalse, 0⟩) (fun ux =>
      inCodeXBTree ux.tx && inCodeZBTree ux.tz && (ux.p == 0)))

def checkZStabCPS (circ : List ElemGate60) : Bool :=
  flatFin29.all (fun k =>
    strictBState (runCircuitFold 15 circ ⟨.bfalse, rrefZBTree k, 0⟩) (fun uz =>
      inCodeXBTree uz.tx && inCodeZBTree uz.tz && (uz.p == 0)))

theorem circuit_preserves_stab60_of_cps (circ : List ElemGate60)
    (hx : checkXStabCPS circ = true)
    (hz : checkZStabCPS circ = true) :
    ∀ w : Word 60, Stab60 w → Stab60 (applyCircuit60 circ w) := by
  unfold checkXStabCPS at hx
  unfold checkZStabCPS at hz
  rw [List.all_eq_true] at hx hz
  apply circuit_preserves_stab60 circ
  · intro k
    have hk := hx k (flatFin29_mem k)
    rw [strictBState_eq] at hk
    simp only [Bool.and_eq_true, beq_iff_eq] at hk
    rw [← bstate_xStabBasis60 k, ← runCircuitFold_eq circ 15]
    exact ⟨inCodeXBTree_imp_inCodeX _ hk.1.1, inCodeZBTree_imp_inCodeZ _ hk.1.2, hk.2⟩
  · intro k
    have hk := hz k (flatFin29_mem k)
    rw [strictBState_eq] at hk
    simp only [Bool.and_eq_true, beq_iff_eq] at hk
    rw [← bstate_zStabBasis60 k, ← runCircuitFold_eq circ 15]
    exact ⟨inCodeXBTree_imp_inCodeX _ hk.1.1, inCodeZBTree_imp_inCodeZ _ hk.1.2, hk.2⟩

def logX0_bs : BState60 := ⟨(.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)) (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue))) (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue)))) .bfalse)), .bfalse, 0⟩
def logX1_bs : BState60 := ⟨(.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) .bfalse)) (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)))), .bfalse, 0⟩
def logZ0_bs : BState60 := ⟨.bfalse, (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .btrue) .bfalse) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) .bfalse)) (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)))), 0⟩
def logZ1_bs : BState60 := ⟨.bfalse, (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)) (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) .bfalse) .bfalse))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .btrue .btrue) .bfalse)) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) .bfalse)), 0⟩
def rawX11_bs : BState60 := ⟨(.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))))) .bfalse), .bfalse, 0⟩

theorem bstate_log_and_raw11_eq :
    bstateToWord60 logX0_bs = logX0_60 ∧
    bstateToWord60 logX1_bs = logX1_60 ∧
    bstateToWord60 logZ0_bs = logZ0_60 ∧
    bstateToWord60 logZ1_bs = logZ1_60 ∧
    bstateToWord60 rawX11_bs = ⟨chRawXMask 11, zeroMask 60, 0⟩ := by
  have hx0 : flatFin60.all (fun i => getBTree 6 logX0_bs.tx i.val == logX0_60.x i) = true := by decide
  have hx1 : flatFin60.all (fun i => getBTree 6 logX1_bs.tx i.val == logX1_60.x i) = true := by decide
  have hz0 : flatFin60.all (fun i => getBTree 6 logZ0_bs.tz i.val == logZ0_60.z i) = true := by decide
  have hz1 : flatFin60.all (fun i => getBTree 6 logZ1_bs.tz i.val == logZ1_60.z i) = true := by decide
  have hr11 : flatFin60.all (fun i => getBTree 6 rawX11_bs.tx i.val == chRawXMask 11 i) = true := by decide
  rw [flatFin60_eq, List.all_eq_true] at hx0 hx1 hz0 hz1 hr11
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · apply extWord; (funext i; exact beq_iff_eq.mp (hx0 i (List.mem_finRange i))); (funext i; exact getBTree_bfalse 6 i.val); rfl
  · apply extWord; (funext i; exact beq_iff_eq.mp (hx1 i (List.mem_finRange i))); (funext i; exact getBTree_bfalse 6 i.val); rfl
  · apply extWord; (funext i; exact getBTree_bfalse 6 i.val); (funext i; exact beq_iff_eq.mp (hz0 i (List.mem_finRange i))); rfl
  · apply extWord; (funext i; exact getBTree_bfalse 6 i.val); (funext i; exact beq_iff_eq.mp (hz1 i (List.mem_finRange i))); rfl
  · apply extWord; (funext i; exact beq_iff_eq.mp (hr11 i (List.mem_finRange i))); (funext i; exact getBTree_bfalse 6 i.val); rfl

def dot60BTree (a b : BTree) : Bool :=
  flatFin60.foldr (fun i acc => (getBTree 6 a i.val && getBTree 6 b i.val) ^^ acc) false

theorem dot60BTree_eq (a b : BTree) :
    dot60BTree a b = dot (fun i : Fin 60 => getBTree 6 a i.val) (fun i : Fin 60 => getBTree 6 b i.val) := by
  rw [dot60_eq_flat]; rfl

def bumpBState (dp : Fin 4) (s : BState60) : BState60 := ⟨s.tx, s.tz, s.p + dp⟩

theorem bstateToWord60_bump (dp : Fin 4) (s : BState60) :
    bstateToWord60 (bumpBState dp s) = bump dp (bstateToWord60 s) := rfl

def mulBState (u v : BState60) : BState60 :=
  ⟨xorBTree 6 u.tx v.tx, xorBTree 6 u.tz v.tz, u.p + v.p + phase (dot60BTree u.tz v.tx)⟩

theorem bstateToWord60_mul (u v : BState60) :
    bstateToWord60 (mulBState u v) = Word.mul (bstateToWord60 u) (bstateToWord60 v) := by
  apply extWord
  · funext i; exact getBTree_xorBTree 6 u.tx v.tx i.val
  · funext i; exact getBTree_xorBTree 6 u.tz v.tz i.val
  · dsimp only [bstateToWord60, mulBState, Word.mul]; rw [dot60BTree_eq]

def checkViolatesXCheck60CPS (circ : List ElemGate60) (s_in : BState60) (k : Fin 29) : Bool :=
  strictBState (runCircuitFold 15 circ s_in) (fun u =>
    dot60BTree u.tz (rrefXBTree k))

theorem not_stab60_of_violates_xcheck (circ : List ElemGate60) (s_in : BState60) (k : Fin 29)
    (h : checkViolatesXCheck60CPS circ s_in k = true) :
    ¬ Stab60 (applyCircuit60 circ (bstateToWord60 s_in)) := by
  have hrref_in : inCodeX (rrefXMask k) = true := by
    have hall : flatFin29.all (fun j => inCodeX (rrefXMask j)) = true := by decide
    rw [List.all_eq_true] at hall
    exact hall k (flatFin29_mem k)
  unfold checkViolatesXCheck60CPS at h
  rw [strictBState_eq, dot60BTree_eq] at h
  have hrk : (fun i : Fin 60 => getBTree 6 (rrefXBTree k) i.val) = rrefXMask k := by
    funext i; exact rrefXBTree_eq k i
  rw [hrk] at h
  have hrun : (fun i : Fin 60 => getBTree 6 (runCircuitFold 15 circ s_in).tz i.val) =
      (applyCircuit60 circ (bstateToWord60 s_in)).z := by
    rw [← runCircuitFold_eq circ 15 s_in]; rfl
  rw [hrun] at h
  intro hstab
  have horth := css_orthogonal_60 hstab.2.1 hrref_in
  rw [horth] at h
  contradiction

def checkModStabCPS (circ : List ElemGate60) (s_in s_targ : BState60) : Bool :=
  strictBState s_in (fun s0 =>
    strictBState s_targ (fun v =>
      strictBState (runCircuitFold 15 circ s0) (fun u =>
        inCodeXBTree (xorBTree 6 u.tx v.tx) &&
        inCodeZBTree (xorBTree 6 u.tz v.tz) &&
        ((u.p + (-v.p - phase (dot60BTree v.tz v.tx)) + phase (dot60BTree u.tz v.tx)) == 0))))

theorem checkModStabCPS_sound (circ : List ElemGate60) (s_in s_targ : BState60)
    (h : checkModStabCPS circ s_in s_targ = true) :
    modStab60 (applyCircuit60 circ (bstateToWord60 s_in)) (bstateToWord60 s_targ) := by
  unfold checkModStabCPS at h
  rw [strictBState_eq, strictBState_eq, strictBState_eq] at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  rcases h with ⟨⟨hx, hz⟩, hp⟩
  have hx' := inCodeXBTree_imp_inCodeX _ hx
  have hz' := inCodeZBTree_imp_inCodeZ _ hz
  have hux : (fun i : Fin 60 => getBTree 6 (xorBTree 6 (runCircuitFold 15 circ s_in).tx s_targ.tx) i.val) =
      BinarySign.xor (applyCircuit60 circ (bstateToWord60 s_in)).x (bstateToWord60 s_targ).x := by
    funext i; rw [getBTree_xorBTree, ← runCircuitFold_eq circ 15 s_in]; rfl
  have huz : (fun i : Fin 60 => getBTree 6 (xorBTree 6 (runCircuitFold 15 circ s_in).tz s_targ.tz) i.val) =
      BinarySign.xor (applyCircuit60 circ (bstateToWord60 s_in)).z (bstateToWord60 s_targ).z := by
    funext i; rw [getBTree_xorBTree, ← runCircuitFold_eq circ 15 s_in]; rfl
  rw [hux] at hx'
  rw [huz] at hz'
  rw [dot60BTree_eq, dot60BTree_eq] at hp
  have hp' : (applyCircuit60 circ (bstateToWord60 s_in)).p +
      (-(bstateToWord60 s_targ).p - phase (dot (bstateToWord60 s_targ).z (bstateToWord60 s_targ).x)) +
      phase (dot (applyCircuit60 circ (bstateToWord60 s_in)).z (bstateToWord60 s_targ).x) = 0 := by
    rw [← runCircuitFold_eq circ 15 s_in]; exact hp
  exact ⟨hx', hz', hp'⟩


set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
theorem appendixB_printed_87_typo_breaks_stabilizer :
    ¬ Stab60 (applyCircuit60 physSS60_typo87 ⟨chRawXMask 11, zeroMask 60, 0⟩) := by
  rw [← bstate_log_and_raw11_eq.2.2.2.2]
  exact not_stab60_of_violates_xcheck physSS60_typo87 rawX11_bs 27 (by decide)

set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_xstab_swap   : checkXStabCPS physSWAP60   = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_zstab_swap   : checkZStabCPS physSWAP60   = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_xstab_cxswap : checkXStabCPS physCXSWAP60 = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_zstab_cxswap : checkZStabCPS physCXSWAP60 = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_xstab_hswap  : checkXStabCPS physHSWAP60  = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_zstab_hswap  : checkZStabCPS physHSWAP60  = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_xstab_cz     : checkXStabCPS physCZ60     = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_zstab_cz     : checkZStabCPS physCZ60     = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_xstab_ss     : checkXStabCPS physSS60     = true := by decide
set_option maxRecDepth 32768 in
set_option maxHeartbeats 3200000 in
private theorem h_zstab_ss     : checkZStabCPS physSS60     = true := by decide

theorem all_carbon_helix_gadgets_preserve_stab60 :
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physCXSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physHSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physCZ60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physSS60 w)) :=
  ⟨circuit_preserves_stab60_of_cps physSWAP60 h_xstab_swap h_zstab_swap,
   circuit_preserves_stab60_of_cps physCXSWAP60 h_xstab_cxswap h_zstab_cxswap,
   circuit_preserves_stab60_of_cps physHSWAP60 h_xstab_hswap h_zstab_hswap,
   circuit_preserves_stab60_of_cps physCZ60 h_xstab_cz h_zstab_cz,
   circuit_preserves_stab60_of_cps physSS60 h_xstab_ss h_zstab_ss⟩

set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
private theorem h_act_swap :
    modStab60 (applyCircuit60 physSWAP60 logX0_60) logX1_60 ∧
    modStab60 (applyCircuit60 physSWAP60 logX1_60) logX0_60 ∧
    modStab60 (applyCircuit60 physSWAP60 logZ0_60) logZ1_60 ∧
    modStab60 (applyCircuit60 physSWAP60 logZ1_60) logZ0_60 := by
  have hb := bstate_log_and_raw11_eq
  rw [← hb.1, ← hb.2.1, ← hb.2.2.1, ← hb.2.2.2.1]
  exact ⟨checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide),
         checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide)⟩

set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
private theorem h_act_cxswap :
    modStab60 (applyCircuit60 physCXSWAP60 logX0_60) (Word.mul logX0_60 logX1_60) ∧
    modStab60 (applyCircuit60 physCXSWAP60 logX1_60) logX0_60 ∧
    modStab60 (applyCircuit60 physCXSWAP60 logZ0_60) logZ1_60 ∧
    modStab60 (applyCircuit60 physCXSWAP60 logZ1_60) (Word.mul logZ0_60 logZ1_60) := by
  have hb := bstate_log_and_raw11_eq
  rw [← hb.1, ← hb.2.1, ← hb.2.2.1, ← hb.2.2.2.1, ← bstateToWord60_mul, ← bstateToWord60_mul]
  exact ⟨checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide),
         checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide)⟩

set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
private theorem h_act_hswap :
    modStab60 (applyCircuit60 physHSWAP60 logX0_60) logZ1_60 ∧
    modStab60 (applyCircuit60 physHSWAP60 logX1_60) logZ0_60 ∧
    modStab60 (applyCircuit60 physHSWAP60 logZ0_60) logX1_60 ∧
    modStab60 (applyCircuit60 physHSWAP60 logZ1_60) logX0_60 := by
  have hb := bstate_log_and_raw11_eq
  rw [← hb.1, ← hb.2.1, ← hb.2.2.1, ← hb.2.2.2.1]
  exact ⟨checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide),
         checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide)⟩

set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
private theorem h_act_cz :
    modStab60 (applyCircuit60 physCZ60 logX0_60) (bump 2 (Word.mul logX0_60 logZ1_60)) ∧
    modStab60 (applyCircuit60 physCZ60 logX1_60) (bump 2 (Word.mul logX1_60 logZ0_60)) ∧
    modStab60 (applyCircuit60 physCZ60 logZ0_60) logZ0_60 ∧
    modStab60 (applyCircuit60 physCZ60 logZ1_60) logZ1_60 := by
  have hb := bstate_log_and_raw11_eq
  rw [← hb.1, ← hb.2.1, ← hb.2.2.1, ← hb.2.2.2.1,
      ← bstateToWord60_mul, ← bstateToWord60_mul, ← bstateToWord60_bump, ← bstateToWord60_bump]
  exact ⟨checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide),
         checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide)⟩

set_option maxRecDepth 32768 in
set_option maxHeartbeats 1600000 in
private theorem h_act_ss :
    modStab60 (applyCircuit60 physSS60 logX0_60) (bump 1 (Word.mul logX0_60 logZ0_60)) ∧
    modStab60 (applyCircuit60 physSS60 logX1_60) (bump 1 (Word.mul logX1_60 logZ1_60)) ∧
    modStab60 (applyCircuit60 physSS60 logZ0_60) logZ0_60 ∧
    modStab60 (applyCircuit60 physSS60 logZ1_60) logZ1_60 := by
  have hb := bstate_log_and_raw11_eq
  rw [← hb.1, ← hb.2.1, ← hb.2.2.1, ← hb.2.2.2.1,
      ← bstateToWord60_mul, ← bstateToWord60_mul, ← bstateToWord60_bump, ← bstateToWord60_bump]
  exact ⟨checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide),
         checkModStabCPS_sound _ _ _ (by decide), checkModStabCPS_sound _ _ _ (by decide)⟩

theorem carbon_helix_physical_gadget_logical_actions :
    (modStab60 (applyCircuit60 physSWAP60 logX0_60) logX1_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logX1_60) logX0_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logZ0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logZ1_60) logZ0_60) ∧
    (modStab60 (applyCircuit60 physCXSWAP60 logX0_60) (Word.mul logX0_60 logX1_60) ∧
     modStab60 (applyCircuit60 physCXSWAP60 logX1_60) logX0_60 ∧
     modStab60 (applyCircuit60 physCXSWAP60 logZ0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physCXSWAP60 logZ1_60) (Word.mul logZ0_60 logZ1_60)) ∧
    (modStab60 (applyCircuit60 physHSWAP60 logX0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logX1_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logZ0_60) logX1_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logZ1_60) logX0_60) ∧
    (modStab60 (applyCircuit60 physCZ60 logX0_60) (bump 2 (Word.mul logX0_60 logZ1_60)) ∧
     modStab60 (applyCircuit60 physCZ60 logX1_60) (bump 2 (Word.mul logX1_60 logZ0_60)) ∧
     modStab60 (applyCircuit60 physCZ60 logZ0_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physCZ60 logZ1_60) logZ1_60) ∧
    (modStab60 (applyCircuit60 physSS60 logX0_60) (bump 1 (Word.mul logX0_60 logZ0_60)) ∧
     modStab60 (applyCircuit60 physSS60 logX1_60) (bump 1 (Word.mul logX1_60 logZ1_60)) ∧
     modStab60 (applyCircuit60 physSS60 logZ0_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physSS60 logZ1_60) logZ1_60) :=
  ⟨h_act_swap, h_act_cxswap, h_act_hswap, h_act_cz, h_act_ss⟩

/-! ## Section 6. Induced 2-Qubit Signed Clifford Algebra & Symplectic Fibre Collision -/

def mask2 (b0 b1 : Bool) : Mask 2
  | 0 => b0
  | 1 => b1

def mkW2 (x0 x1 z0 z1 : Bool) (p : Fin 4) : Word 2 :=
  ⟨mask2 x0 x1, mask2 z0 z1, p⟩

theorem word2_eta (w : Word 2) : w = mkW2 (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p := by
  apply extWord
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; rfl
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; rfl
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; rfl
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; rfl
  · rfl

def word2EqBool (u v : Word 2) : Bool :=
  (u.x 0 == v.x 0) && (u.x 1 == v.x 1) && (u.z 0 == v.z 0) && (u.z 1 == v.z 1) && (u.p == v.p)

theorem word2EqBool_iff (u v : Word 2) : word2EqBool u v = true ↔ u = v := by
  constructor
  · intro h
    simp only [word2EqBool, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, hp⟩
    rw [word2_eta u, word2_eta v, hx0, hx1, hz0, hz1, hp]
  · intro h; subst h; simp [word2EqBool]

instance : DecidableEq (Word 2) := fun u v =>
  decidable_of_iff (word2EqBool u v = true) (word2EqBool_iff u v)

def w2X0 : Word 2 := mkW2 true false false false 0
def w2X1 : Word 2 := mkW2 false true false false 0
def w2Z0 : Word 2 := mkW2 false false true false 0
def w2Z1 : Word 2 := mkW2 false false false true 0

structure Cl2 where
  x0 : Word 2
  x1 : Word 2
  z0 : Word 2
  z1 : Word 2

def cl2EqBool (a b : Cl2) : Bool :=
  word2EqBool a.x0 b.x0 && word2EqBool a.x1 b.x1 && word2EqBool a.z0 b.z0 && word2EqBool a.z1 b.z1

theorem cl2EqBool_iff (a b : Cl2) : cl2EqBool a b = true ↔ a = b := by
  constructor
  · intro h
    simp only [cl2EqBool, Bool.and_eq_true, word2EqBool_iff] at h
    rcases h with ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩
    cases a; cases b; simp only at h0 h1 h2 h3; subst h0 h1 h2 h3; rfl
  · intro h; subst h; simp [cl2EqBool, word2EqBool_iff]

instance : DecidableEq Cl2 := fun a b =>
  decidable_of_iff (cl2EqBool a b = true) (cl2EqBool_iff a b)

def evalCl2 (c : Cl2) (w : Word 2) : Word 2 :=
  let base : Word 2 := ⟨zeroMask 2, zeroMask 2, w.p⟩
  let a0 := if w.x 0 then Word.mul base c.x0 else base
  let a1 := if w.x 1 then Word.mul a0 c.x1 else a0
  let a2 := if w.z 0 then Word.mul a1 c.z0 else a1
  if w.z 1 then Word.mul a2 c.z1 else a2

def compCl2 (c1 c2 : Cl2) : Cl2 :=
  ⟨evalCl2 c2 c1.x0, evalCl2 c2 c1.x1, evalCl2 c2 c1.z0, evalCl2 c2 c1.z1⟩

def idCl2 : Cl2 := ⟨w2X0, w2X1, w2Z0, w2Z1⟩

def chSWAP   : Cl2 := ⟨w2X1, w2X0, w2Z1, w2Z0⟩
def chCXSWAP : Cl2 := ⟨Word.mul w2X0 w2X1, w2X0, w2Z1, Word.mul w2Z0 w2Z1⟩
def chHSWAP  : Cl2 := ⟨w2Z1, w2Z0, w2X1, w2X0⟩
def chCZ_ZZ  : Cl2 := ⟨bump 2 (Word.mul w2X0 w2Z1), bump 2 (Word.mul w2X1 w2Z0), w2Z0, w2Z1⟩
def chSS     : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def idealCZ   : Cl2 := ⟨Word.mul w2X0 w2Z1, Word.mul w2X1 w2Z0, w2Z0, w2Z1⟩
def idealSS   : Cl2 := chSS
def idealCX01 : Cl2 := ⟨Word.mul w2X0 w2X1, w2X1, w2Z0, Word.mul w2Z0 w2Z1⟩
def idealCX10 : Cl2 := ⟨w2X0, Word.mul w2X0 w2X1, Word.mul w2Z0 w2Z1, w2Z1⟩
def idealH0   : Cl2 := ⟨w2Z0, w2X1, w2X0, w2Z1⟩
def idealH1   : Cl2 := ⟨w2X0, w2Z1, w2Z0, w2X1⟩
def idealH0H1 : Cl2 := ⟨w2Z0, w2Z1, w2X0, w2X1⟩
def idealS0   : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), w2X1, w2Z0, w2Z1⟩
def idealS1   : Cl2 := ⟨w2X0, bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def embedLog60 (w : Word 2) : Word 60 :=
  let base : Word 60 := ⟨zeroMask 60, zeroMask 60, w.p⟩
  let a0 := if w.x 0 then Word.mul base logX0_60 else base
  let a1 := if w.x 1 then Word.mul a0 logX1_60 else a0
  let a2 := if w.z 0 then Word.mul a1 logZ0_60 else a1
  if w.z 1 then Word.mul a2 logZ1_60 else a2

def embedLogBState (w : Word 2) : BState60 :=
  let base : BState60 := ⟨.bfalse, .bfalse, w.p⟩
  let a0 := if w.x 0 then mulBState base logX0_bs else base
  let a1 := if w.x 1 then mulBState a0 logX1_bs else a0
  let a2 := if w.z 0 then mulBState a1 logZ0_bs else a1
  if w.z 1 then mulBState a2 logZ1_bs else a2

theorem bstateToWord60_embedLog (w : Word 2) :
    bstateToWord60 (embedLogBState w) = embedLog60 w := by
  have hb := bstate_log_and_raw11_eq
  have hbase : bstateToWord60 ⟨.bfalse, .bfalse, w.p⟩ = ⟨zeroMask 60, zeroMask 60, w.p⟩ := by
    apply extWord
    · funext i; exact getBTree_bfalse 6 i.val
    · funext i; exact getBTree_bfalse 6 i.val
    · rfl
  dsimp only [embedLogBState, embedLog60]
  cases (w.x 0) <;> cases (w.x 1) <;> cases (w.z 0) <;> cases (w.z 1) <;>
    simp only [↓reduceIte, Bool.false_eq_true, bstateToWord60_mul, hbase,
      hb.1, hb.2.1, hb.2.2.1, hb.2.2.2.1]

theorem bridge_60q_to_2q :
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physCXSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chCXSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physHSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chHSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physCZ60 (embedLog60 b)) (embedLog60 (evalCl2 chCZ_ZZ b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physSS60 (embedLog60 b)) (embedLog60 (evalCl2 chSS b))) := by
  have hcheck (circ : List ElemGate60) (c2 : Cl2)
      (hall : [w2X0, w2X1, w2Z0, w2Z1].all (fun b =>
        checkModStabCPS circ (embedLogBState b) (embedLogBState (evalCl2 c2 b))) = true) :
      ∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1],
        modStab60 (applyCircuit60 circ (embedLog60 b)) (embedLog60 (evalCl2 c2 b)) := by
    rw [List.all_eq_true] at hall
    intro b hb
    rw [← bstateToWord60_embedLog b, ← bstateToWord60_embedLog (evalCl2 c2 b)]
    exact checkModStabCPS_sound circ _ _ (hall b hb)
  exact ⟨hcheck physSWAP60 chSWAP (by decide),
         hcheck physCXSWAP60 chCXSWAP (by decide),
         hcheck physHSWAP60 chHSWAP (by decide),
         hcheck physCZ60 chCZ_ZZ (by decide),
         hcheck physSS60 chSS (by decide)⟩

def packBits4 (b0 b1 b2 b3 : Bool) : Fin 16 :=
  ⟨(if b0 then 1 else 0) + (if b1 then 2 else 0) + (if b2 then 4 else 0) + (if b3 then 8 else 0), by
    cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide⟩

def wordNibble (w : Word 2) : Nat :=
  (packBits4 (w.x 0) (w.x 1) (w.z 0) (w.z 1)).val

def sympRead (c : Cl2) : Nat :=
  wordNibble c.x0 + 16 * wordNibble c.x1 + 256 * wordNibble c.z0 + 4096 * wordNibble c.z1

def wordSignBit (w : Word 2) : Bool := decide (w.p.val ≥ 2)

def skew2 (u v : Word 2) : Bool := dot u.z v.x ^^ dot u.x v.z

def isHermNonId2 (w : Word 2) : Bool :=
  (decide (wordNibble w ≠ 0)) && decide (Word.mul w w = Iw 2)

def ValidCl2 (c : Cl2) : Bool :=
  isHermNonId2 c.x0 && isHermNonId2 c.x1 && isHermNonId2 c.z0 && isHermNonId2 c.z1 &&
  skew2 c.x0 c.z0 && skew2 c.x1 c.z1 &&
  !(skew2 c.x0 c.x1) && !(skew2 c.x0 c.z1) && !(skew2 c.x1 c.z0) && !(skew2 c.z0 c.z1)

def pauliCl2 (m : Fin 16) : Cl2 :=
  let b0 := decide ((m.val &&& 1) ≠ 0)
  let b1 := decide ((m.val &&& 2) ≠ 0)
  let a0 := decide ((m.val &&& 4) ≠ 0)
  let a1 := decide ((m.val &&& 8) ≠ 0)
  ⟨bump (phase b0) w2X0, bump (phase b1) w2X1, bump (phase a0) w2Z0, bump (phase a1) w2Z1⟩

theorem carbon_helix_cz_symplectic_collision :
    ValidCl2 idealCZ = true ∧ ValidCl2 chCZ_ZZ = true ∧
    sympRead idealCZ = sympRead chCZ_ZZ ∧ idealCZ ≠ chCZ_ZZ ∧
    compCl2 idealCZ (pauliCl2 3) = chCZ_ZZ := by
  decide

theorem carbon_helix_no_unsigned_symplectic_decoder :
    ¬ ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Cl2,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨sympRead c.1, c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hc := carbon_helix_cz_symplectic_collision
  let h1 : {x : Cl2 // ValidCl2 x = true} := ⟨idealCZ, hc.1⟩
  let h2 : {x : Cl2 // ValidCl2 x = true} := ⟨chCZ_ZZ, hc.2.1⟩
  exact hc.2.2.2.1 (hconst h1 h2 hc.2.2.1)

def signRead (c : Cl2) : Fin 16 :=
  packBits4 (wordSignBit c.x0) (wordSignBit c.x1) (wordSignBit c.z0) (wordSignBit c.z1)

def decodeWord2 (nib : Nat) (sgn : Bool) : Word 2 :=
  let x0 := decide ((nib &&& 1) ≠ 0)
  let x1 := decide ((nib &&& 2) ≠ 0)
  let z0 := decide ((nib &&& 4) ≠ 0)
  let z1 := decide ((nib &&& 8) ≠ 0)
  let yParity := (z0 && x0) ^^ (z1 && x1)
  let p : Fin 4 := (if sgn then 2 else 0) + (if yParity then 1 else 0)
  mkW2 x0 x1 z0 z1 p

theorem decodeWord2_correct (w : Word 2) (h : isHermNonId2 w = true) :
    decodeWord2 (wordNibble w) (wordSignBit w) = w := by
  rw [word2_eta w] at h ⊢
  exact (by decide :
    ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true →
      decodeWord2 (wordNibble (mkW2 x0 x1 z0 z1 p)) (wordSignBit (mkW2 x0 x1 z0 z1 p)) = mkW2 x0 x1 z0 z1 p)
    (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p h

def decodeValidCl2 (s : Nat) (m : Fin 16) : Cl2 :=
  ⟨decodeWord2 (s % 16) (decide ((m.val &&& 1) ≠ 0)),
   decodeWord2 ((s / 16) % 16) (decide ((m.val &&& 2) ≠ 0)),
   decodeWord2 ((s / 256) % 16) (decide ((m.val &&& 4) ≠ 0)),
   decodeWord2 ((s / 4096) % 16) (decide ((m.val &&& 8) ≠ 0))⟩

theorem nibble_lt_16 (w : Word 2) : wordNibble w < 16 :=
  (packBits4 (w.x 0) (w.x 1) (w.z 0) (w.z 1)).isLt

theorem signRead_bits (b0 b1 b2 b3 : Bool) :
    decide (((packBits4 b0 b1 b2 b3).val &&& 1) ≠ 0) = b0 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 2) ≠ 0) = b1 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 4) ≠ 0) = b2 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 8) ≠ 0) = b3 := by
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide

theorem sympRead_nibbles (n0 n1 n2 n3 : Fin 16) :
    (n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) % 16 = n0.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 16) % 16 = n1.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 256) % 16 = n2.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 4096) % 16 = n3.val := by
  omega

theorem decodeValidCl2_correct (c : Cl2) (hv : ValidCl2 c = true) :
    decodeValidCl2 (sympRead c) (signRead c) = c := by
  cases c with
  | mk x0 x1 z0 z1 =>
    simp only [ValidCl2, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    have hn := sympRead_nibbles ⟨wordNibble x0, nibble_lt_16 _⟩ ⟨wordNibble x1, nibble_lt_16 _⟩
                 ⟨wordNibble z0, nibble_lt_16 _⟩ ⟨wordNibble z1, nibble_lt_16 _⟩
    have hs := signRead_bits (wordSignBit x0) (wordSignBit x1) (wordSignBit z0) (wordSignBit z1)
    dsimp only [decodeValidCl2, sympRead, signRead] at hn hs ⊢
    rw [hn.1, hn.2.1, hn.2.2.1, hn.2.2.2, hs.1, hs.2.1, hs.2.2.1, hs.2.2.2]
    rw [decodeWord2_correct x0 hx0, decodeWord2_correct x1 hx1,
        decodeWord2_correct z0 hz0, decodeWord2_correct z1 hz1]

/-- **Obelisk 4-Bit Attaining Pauli-Frame Supplement Theorem**: Adjoining the 4-bit Pauli-frame
    reading `signRead : Cl2 → Fin 16` makes the target constant on reading fibres, attaining full
    signed Clifford recovery by `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_attaining_4bit_pauli_frame_decoder :
    ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, signRead c.1) = y} → Cl2,
      ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨(sympRead c.1, signRead c.1), c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro c1 c2 h
  have hs : sympRead c1.1 = sympRead c2.1 := congrArg Prod.fst h
  have hm : signRead c1.1 = signRead c2.1 := congrArg Prod.snd h
  rw [← decodeValidCl2_correct c1.1 c1.2, ← decodeValidCl2_correct c2.1 c2.2, hs, hm]

theorem pauli_fibre_16_distinct :
    (∀ p : Fin 16, ValidCl2 (pauliCl2 p) = true ∧ sympRead (pauliCl2 p) = sympRead idCl2) ∧
    (∀ p1 p2 : Fin 16, pauliCl2 p1 = pauliCl2 p2 → p1 = p2) := by
  decide

theorem fin_pigeonhole : ∀ {n m : Nat}, m < n → ∀ f : Fin n → Fin m, ∃ i j : Fin n, i ≠ j ∧ f i = f j
  | 0, _, h, _ => absurd h (Nat.not_lt_zero _)
  | _ + 1, 0, _, f => Fin.elim0 (f 0)
  | n + 1, m + 1, h, f => by
    by_cases hhit : ∃ i : Fin n, f i.castSucc = f (Fin.last n)
    · rcases hhit with ⟨i, hi⟩
      refine ⟨i.castSucc, Fin.last n, fun heq => Nat.ne_of_lt i.isLt (congrArg Fin.val heq), hi⟩
    · let g : Fin n → Fin (m + 1) := fun i => f i.castSucc
      by_cases hpair : ∃ i j : Fin n, i ≠ j ∧ g i = g j
      · rcases hpair with ⟨i, j, hij, hg⟩
        refine ⟨i.castSucc, j.castSucc, fun heq => ?_, hg⟩
        have hv : i.val = j.val := congrArg (fun x : Fin (n + 1) => x.val) heq
        exact hij (Fin.ext hv)
      · let lastVal := f (Fin.last n)
        let compress (y : Fin (m + 1)) (hy : y ≠ lastVal) : Fin m :=
          if hlt : y.val < lastVal.val then ⟨y.val, Nat.lt_of_lt_of_le hlt (Nat.le_of_lt_succ lastVal.isLt)⟩
          else ⟨y.val - 1, by
            have hne : y.val ≠ lastVal.val := fun hv => hy (Fin.ext hv)
            omega⟩
        let f' : Fin n → Fin m := fun i =>
          compress (g i) (fun heq => hhit ⟨i, heq⟩)
        rcases fin_pigeonhole (Nat.lt_of_succ_lt_succ h) f' with ⟨i, j, hij, hf'⟩
        exfalso; apply hpair; refine ⟨i, j, hij, ?_⟩
        have hval : (f' i).val = (f' j).val := congrArg Fin.val hf'
        have hne_i : (g i).val ≠ lastVal.val := fun hv => hhit ⟨i, Fin.ext hv⟩
        have hne_j : (g j).val ≠ lastVal.val := fun hv => hhit ⟨j, Fin.ext hv⟩
        dsimp only [f', compress] at hval
        split at hval <;> split at hval <;> (simp only at hval; apply Fin.ext; omega)

/-- **Obelisk 4-Bit Strict Minimality Theorem**: Any supplement `tag` of fewer than `16` states
    (`< 4` bits) fails fibre constancy on the 16-element Pauli fibre, so no signed Clifford
    decoder exists by `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_four_bits_strictly_necessary {k : Nat} (hk : k < 16)
    (tag : {x : Cl2 // ValidCl2 x = true} → Fin k) :
    ¬ ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, tag c) = y} → Cl2,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨(sympRead c.1, tag c), c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  let pElem (p : Fin 16) : {x : Cl2 // ValidCl2 x = true} :=
    ⟨pauliCl2 p, (pauli_fibre_16_distinct.1 p).1⟩
  rcases fin_pigeonhole hk (fun p => tag (pElem p)) with ⟨p1, p2, hpne, htag⟩
  have hsymp : sympRead (pElem p1).1 = sympRead (pElem p2).1 := by
    rw [(pauli_fibre_16_distinct.1 p1).2, (pauli_fibre_16_distinct.1 p2).2]
  have heq := hconst (pElem p1) (pElem p2) (Prod.ext hsymp htag)
  exact hpne (pauli_fibre_16_distinct.2 p1 p2 heq)

/-! ## Section 7. Automorphism Subgroup Collapse (`|G_aut^CH| = 12` and `|<G_aut^CH, g_CZ>| = 36`) -/

inductive CHAutGen where
  | swap
  | cxswap
  | hswap
  deriving DecidableEq

inductive CHGen where
  | aut (g : CHAutGen)
  | cz
  | ss
  deriving DecidableEq

def chAutGenCl2 : CHAutGen → Cl2
  | .swap => chSWAP
  | .cxswap => chCXSWAP
  | .hswap => chHSWAP

def chGenCl2 : CHGen → Cl2
  | .aut g => chAutGenCl2 g
  | .cz => chCZ_ZZ
  | .ss => chSS

def chGenCost : CHGen → Nat
  | .aut _ => 0
  | .cz => 1
  | .ss => 1

def evalCHAut (w : List CHAutGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (chAutGenCl2 g)) idCl2

def evalCH (w : List CHGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (chGenCl2 g)) idCl2

def qecCostWord (w : List CHGen) : Nat :=
  w.foldl (fun acc g => acc + chGenCost g) 0

theorem qecCostWord_snoc (w : List CHGen) (g : CHGen) :
    qecCostWord (w ++ [g]) = qecCostWord w + chGenCost g := by
  unfold qecCostWord
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem evalCH_snoc (w : List CHGen) (g : CHGen) :
    evalCH (w ++ [g]) = compCl2 (evalCH w) (chGenCl2 g) := by
  unfold evalCH
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil]

def aut12WitnessWords : List (List CHAutGen) :=
  [[],
   [.cxswap],
   [.hswap],
   [.swap],
   [.cxswap, .cxswap],
   [.cxswap, .swap],
   [.hswap, .cxswap],
   [.hswap, .swap],
   [.swap, .cxswap],
   [.hswap, .cxswap, .cxswap],
   [.hswap, .cxswap, .swap],
   [.hswap, .swap, .cxswap]]

def aut12Elements : List Cl2 :=
  [⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true false 0), (mkW2 false true false false 0), (mkW2 true false false false 0)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true true false false 0), (mkW2 false false true true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false false true 0), (mkW2 true false false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false false true 0), (mkW2 true false false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 true false false false 0), (mkW2 true true false false 0), (mkW2 false false true true 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false true true 0), (mkW2 true true false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false true false 0), (mkW2 false true false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true true 0), (mkW2 true true false false 0), (mkW2 true false false false 0)⟩]

theorem carbon_helix_automorphism_group_exact_order_12 :
    aut12WitnessWords.map evalCHAut = aut12Elements ∧
    -- 1. All 12 elements are pairwise distinct in Cl_2 / U(1) AND have 12 distinct symplectic projections!
    aut12Elements.length = 12 ∧
    aut12Elements.Nodup ∧
    (aut12Elements.map sympRead).Nodup ∧
    -- 2. Contains identity and is closed under all 3 free automorphism generators (hence exact subgroup G_aut^CH)!
    idCl2 ∈ aut12Elements ∧
    (∀ c ∈ aut12Elements, ∀ g ∈ [CHAutGen.swap, CHAutGen.cxswap, CHAutGen.hswap],
      compCl2 c (chAutGenCl2 g) ∈ aut12Elements) ∧
    -- 3. Trivial intersection with the 16-element logical Pauli group: ZERO non-identity logical Paulis at 0 QEC cost!
    (∀ m : Fin 16, pauliCl2 m ∈ aut12Elements ↔ m = 0) := by
  decide

theorem evalCHAut_always_in_aut12 (w : List CHAutGen) : evalCHAut w ∈ aut12Elements := by
  have hinfo := carbon_helix_automorphism_group_exact_order_12.2
  have aux : ∀ (l : List CHAutGen) (c : Cl2), c ∈ aut12Elements →
      l.foldl (fun acc g => compCl2 acc (chAutGenCl2 g)) c ∈ aut12Elements := by
    intro l; induction l with
    | nil => intro c hc; exact hc
    | cons g rest ih =>
      intro c hc
      have hg : g ∈ [CHAutGen.swap, CHAutGen.cxswap, CHAutGen.hswap] := by cases g <;> simp
      exact ih _ (hinfo.2.2.2.2.1 c hc g hg)
  exact aux w idCl2 hinfo.2.2.2.1

def autCz36WitnessWords : List (List CHGen) :=
  [[],
   [.aut .cxswap],
   [.cz],
   [.aut .hswap],
   [.aut .swap],
   [.aut .cxswap, .aut .cxswap],
   [.aut .cxswap, .cz],
   [.aut .cxswap, .aut .swap],
   [.cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap],
   [.aut .hswap, .cz],
   [.aut .hswap, .aut .swap],
   [.aut .swap, .aut .cxswap],
   [.aut .swap, .cz],
   [.aut .cxswap, .aut .cxswap, .cz],
   [.aut .cxswap, .aut .swap, .cz],
   [.cz, .aut .hswap, .aut .cxswap],
   [.cz, .aut .hswap, .aut .swap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap],
   [.aut .hswap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .cxswap, .aut .swap],
   [.aut .hswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .swap, .aut .cxswap],
   [.aut .hswap, .aut .swap, .cz],
   [.aut .swap, .aut .cxswap, .cz],
   [.aut .cxswap, .aut .cxswap, .cz, .aut .hswap],
   [.cz, .aut .hswap, .aut .cxswap, .aut .swap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .swap, .cz],
   [.aut .hswap, .aut .swap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .swap, .cz, .aut .hswap],
   [.aut .swap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .swap, .cz, .aut .hswap],
   [.aut .hswap, .aut .swap, .aut .cxswap, .cz, .aut .hswap]]

def autCz36Elements : List Cl2 :=
  [⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 true false false true 2), (mkW2 false true true false 2), (mkW2 false false true false 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true false 0), (mkW2 false true false false 0), (mkW2 true false false false 0)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true true false false 0), (mkW2 false false true true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 true true true true 2), (mkW2 true false false true 2), (mkW2 false false false true 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 true false false true 2), (mkW2 false true true false 2), (mkW2 false true false false 0), (mkW2 true false false false 0)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false false true 0), (mkW2 true false false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true false 0), (mkW2 false true true false 2), (mkW2 true false false true 2)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false false true 0), (mkW2 true false false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 true false false false 0), (mkW2 true true false false 0), (mkW2 false false true true 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 false true true false 2), (mkW2 true false false true 2), (mkW2 false false false true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 false true true false 2), (mkW2 true true true true 2), (mkW2 false false true true 0), (mkW2 false false true false 0)⟩,
   ⟨(mkW2 true true true true 2), (mkW2 false true true false 2), (mkW2 false false true false 0), (mkW2 false false true true 0)⟩,
   ⟨(mkW2 true true true true 2), (mkW2 true false false true 2), (mkW2 true false false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 false true true false 2), (mkW2 true false false true 2), (mkW2 true false false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false true true 0), (mkW2 true true false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false false true 0), (mkW2 true false false true 2), (mkW2 true true true true 2)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false true false 0), (mkW2 false true false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false true true false 2), (mkW2 true false false true 2)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true true 0), (mkW2 true true false false 0), (mkW2 true false false false 0)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false false true 0), (mkW2 true false false true 2), (mkW2 false true true false 2)⟩,
   ⟨(mkW2 true false false true 2), (mkW2 true true true true 2), (mkW2 false false true true 0), (mkW2 false false false true 0)⟩,
   ⟨(mkW2 false true true false 2), (mkW2 true true true true 2), (mkW2 true true false false 0), (mkW2 false true false false 0)⟩,
   ⟨(mkW2 true true true true 2), (mkW2 false true true false 2), (mkW2 false true false false 0), (mkW2 true true false false 0)⟩,
   ⟨(mkW2 false false true false 0), (mkW2 false false true true 0), (mkW2 true true true true 2), (mkW2 false true true false 2)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 true false false false 0), (mkW2 true false false true 2), (mkW2 true true true true 2)⟩,
   ⟨(mkW2 false false true true 0), (mkW2 false false true false 0), (mkW2 false true true false 2), (mkW2 true true true true 2)⟩,
   ⟨(mkW2 false false false true 0), (mkW2 false false true true 0), (mkW2 true true true true 2), (mkW2 true false false true 2)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true false false false 0), (mkW2 true false false true 2), (mkW2 false true true false 2)⟩,
   ⟨(mkW2 true false false true 2), (mkW2 true true true true 2), (mkW2 true true false false 0), (mkW2 true false false false 0)⟩,
   ⟨(mkW2 false true false false 0), (mkW2 true true false false 0), (mkW2 true true true true 2), (mkW2 false true true false 2)⟩,
   ⟨(mkW2 true true false false 0), (mkW2 false true false false 0), (mkW2 false true true false 2), (mkW2 true true true true 2)⟩,
   ⟨(mkW2 true false false false 0), (mkW2 true true false false 0), (mkW2 true true true true 2), (mkW2 true false false true 2)⟩]

set_option maxHeartbeats 1600000 in
theorem carbon_helix_aut_plus_cz_split_order_36 :
    autCz36WitnessWords.map evalCH = autCz36Elements ∧
    -- Even adjoining g_CZ = CZ_{0,1} * Z_0 Z_1 yields a SPLIT section of order 36 (zero non-identity Paulis)!
    autCz36Elements.length = 36 ∧
    autCz36Elements.Nodup ∧
    (autCz36Elements.map sympRead).Nodup ∧
    idCl2 ∈ autCz36Elements ∧
    (∀ c ∈ autCz36Elements, ∀ g ∈ [CHGen.aut .swap, CHGen.aut .cxswap, CHGen.aut .hswap, CHGen.cz],
      compCl2 c (chGenCl2 g) ∈ autCz36Elements) ∧
    (∀ m : Fin 16, pauliCl2 m ∈ autCz36Elements ↔ m = 0) := by
  decide


/-! ## Section 8. Full `11,520` Signed Clifford Completeness & Exact `{12, 96, 504, 2160, 5724, 2988, 36}` QEC Cost -/

structure P2Tok where
  x0 : Bool
  x1 : Bool
  z0 : Bool
  z1 : Bool
  sgn : Bool
  deriving DecidableEq

structure Tok4 where
  t0 : P2Tok
  t1 : P2Tok
  t2 : P2Tok
  t3 : P2Tok
  deriving DecidableEq

def wordToTok (w : Word 2) : P2Tok :=
  ⟨w.x 0, w.x 1, w.z 0, w.z 1, wordSignBit w⟩

def tokToWord (t : P2Tok) : Word 2 :=
  let yParity := (t.z0 && t.x0) ^^ (t.z1 && t.x1)
  let p : Fin 4 := (if t.sgn then 2 else 0) + (if yParity then 1 else 0)
  mkW2 t.x0 t.x1 t.z0 t.z1 p

theorem tokToWord_wordToTok (w : Word 2) (h : isHermNonId2 w = true) :
    tokToWord (wordToTok w) = w := by
  rw [word2_eta w] at h ⊢
  exact (by decide :
    ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true →
      tokToWord (wordToTok (mkW2 x0 x1 z0 z1 p)) = mkW2 x0 x1 z0 z1 p)
    (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p h

def cl2ToTok4 (c : Cl2) : Tok4 :=
  ⟨wordToTok c.x0, wordToTok c.x1, wordToTok c.z0, wordToTok c.z1⟩

def tok4ToCl2 (t : Tok4) : Cl2 :=
  ⟨tokToWord t.t0, tokToWord t.t1, tokToWord t.t2, tokToWord t.t3⟩

theorem tok4ToCl2_cl2ToTok4 (c : Cl2) (hv : ValidCl2 c = true) :
    tok4ToCl2 (cl2ToTok4 c) = c := by
  cases c with
  | mk x0 x1 z0 z1 =>
    simp only [ValidCl2, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    dsimp only [cl2ToTok4, tok4ToCl2]
    rw [tokToWord_wordToTok x0 hx0, tokToWord_wordToTok x1 hx1,
        tokToWord_wordToTok z0 hz0, tokToWord_wordToTok z1 hz1]

def tokNonZero (t : P2Tok) : Bool := t.x0 || t.x1 || t.z0 || t.z1

def tokSkew (a b : P2Tok) : Bool :=
  ((a.z0 && b.x0) ^^ (a.z1 && b.x1)) ^^ ((a.x0 && b.z0) ^^ (a.x1 && b.z1))

def ValidTok4 (t : Tok4) : Bool :=
  tokNonZero t.t0 && tokNonZero t.t1 && tokNonZero t.t2 && tokNonZero t.t3 &&
  tokSkew t.t0 t.t2 && tokSkew t.t1 t.t3 &&
  !(tokSkew t.t0 t.t1) && !(tokSkew t.t0 t.t3) && !(tokSkew t.t1 t.t2) && !(tokSkew t.t2 t.t3)

theorem validTok4_cl2ToTok4 (c : Cl2) (hv : ValidCl2 c = true) :
    ValidTok4 (cl2ToTok4 c) = true := by
  have hnz : ∀ w : Word 2, isHermNonId2 w = true → tokNonZero (wordToTok w) = true := by
    intro w hw; rw [word2_eta w] at hw ⊢
    exact (by decide : ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true → tokNonZero (wordToTok (mkW2 x0 x1 z0 z1 p)) = true)
      (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p hw
  have hf1 : Fin.succ (0 : Fin 1) = (1 : Fin 2) := rfl
  have hsk : ∀ u v : Word 2, tokSkew (wordToTok u) (wordToTok v) = skew2 u v := by
    intro u v
    simp only [tokSkew, wordToTok, skew2, dot, hf1, crossing_eq_and, Bool.xor_false]
  simp only [ValidCl2, Bool.and_eq_true] at hv
  rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  simp only [ValidTok4, cl2ToTok4, hsk, hnz _ hx0, hnz _ hx1, hnz _ hz0, hnz _ hz1,
    s1, s2, s3, s4, s5, s6, Bool.and_self]

theorem validCl2_tok4ToCl2 (t : Tok4) (ht : ValidTok4 t = true) :
    ValidCl2 (tok4ToCl2 t) = true ∧ cl2ToTok4 (tok4ToCl2 t) = t := by
  have hherm : ∀ p : P2Tok, tokNonZero p = true →
      isHermNonId2 (tokToWord p) = true ∧ wordToTok (tokToWord p) = p := by
    intro ⟨x0, x1, z0, z1, sgn⟩
    revert x0 x1 z0 z1 sgn; decide
  have hf1 : Fin.succ (0 : Fin 1) = (1 : Fin 2) := rfl
  have hsk : ∀ a b : P2Tok, skew2 (tokToWord a) (tokToWord b) = tokSkew a b := by
    intro ⟨ax0, ax1, az0, az1, _⟩ ⟨bx0, bx1, bz0, bz1, _⟩
    simp only [tokToWord, mkW2, mask2, skew2, tokSkew, dot, hf1, crossing_eq_and, Bool.xor_false]
  rcases t with ⟨t0, t1, t2, t3⟩
  simp only [ValidTok4, Bool.and_eq_true] at ht
  rcases ht with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  refine ⟨?_, ?_⟩
  · simp only [ValidCl2, tok4ToCl2, hsk, (hherm t0 h0).1, (hherm t1 h1).1,
      (hherm t2 h2).1, (hherm t3 h3).1, s1, s2, s3, s4, s5, s6, Bool.and_self]
  · dsimp only [cl2ToTok4, tok4ToCl2]
    rw [(hherm t0 h0).2, (hherm t1 h1).2, (hherm t2 h2).2, (hherm t3 h3).2]

def stepTokB : CHGen → P2Tok → P2Tok
  | .aut .swap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .swap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .swap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .swap, ⟨true, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .swap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .swap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .swap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .swap, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .swap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .swap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .swap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .swap, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .swap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .swap, ⟨true, false, true, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .swap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .swap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .cxswap, ⟨true, false, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .cxswap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .cxswap, ⟨true, true, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .cxswap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .cxswap, ⟨true, false, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .cxswap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .cxswap, ⟨true, true, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .cxswap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .cxswap, ⟨true, false, false, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .cxswap, ⟨true, true, false, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .cxswap, ⟨true, false, true, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .cxswap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .cxswap, ⟨true, true, true, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, false, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .hswap, ⟨true, true, false, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .hswap, ⟨false, false, true, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, false, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨true, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .aut .hswap, ⟨false, false, false, true, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .aut .hswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .aut .hswap, ⟨false, false, true, true, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, true, s⟩ => ⟨true, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .aut .hswap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .cz, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .cz, ⟨true, false, false, false, s⟩ => ⟨true, false, false, true, !s⟩
  | .cz, ⟨false, true, false, false, s⟩ => ⟨false, true, true, false, !s⟩
  | .cz, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .cz, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .cz, ⟨true, false, true, false, s⟩ => ⟨true, false, true, true, !s⟩
  | .cz, ⟨false, true, true, false, s⟩ => ⟨false, true, false, false, !s⟩
  | .cz, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .cz, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .cz, ⟨true, false, false, true, s⟩ => ⟨true, false, false, false, !s⟩
  | .cz, ⟨false, true, false, true, s⟩ => ⟨false, true, true, true, !s⟩
  | .cz, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .cz, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .cz, ⟨true, false, true, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .cz, ⟨false, true, true, true, s⟩ => ⟨false, true, false, true, !s⟩
  | .cz, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩
  | .ss, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .ss, ⟨true, false, false, false, s⟩ => ⟨true, false, true, false, s⟩
  | .ss, ⟨false, true, false, false, s⟩ => ⟨false, true, false, true, s⟩
  | .ss, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .ss, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .ss, ⟨true, false, true, false, s⟩ => ⟨true, false, false, false, !s⟩
  | .ss, ⟨false, true, true, false, s⟩ => ⟨false, true, true, true, s⟩
  | .ss, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .ss, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .ss, ⟨true, false, false, true, s⟩ => ⟨true, false, true, true, s⟩
  | .ss, ⟨false, true, false, true, s⟩ => ⟨false, true, false, false, !s⟩
  | .ss, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .ss, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .ss, ⟨true, false, true, true, s⟩ => ⟨true, false, false, true, !s⟩
  | .ss, ⟨false, true, true, true, s⟩ => ⟨false, true, true, false, !s⟩
  | .ss, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩

def stepTokInvB : CHGen → P2Tok → P2Tok
  | .aut .swap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .swap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .swap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .swap, ⟨true, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .swap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .swap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .swap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .swap, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .swap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .swap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .swap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .swap, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .swap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .swap, ⟨true, false, true, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .swap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .swap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .cxswap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .cxswap, ⟨false, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .cxswap, ⟨true, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .cxswap, ⟨false, false, true, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .cxswap, ⟨true, false, true, false, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .cxswap, ⟨false, true, true, false, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨true, true, true, false, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .cxswap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .cxswap, ⟨false, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .cxswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .cxswap, ⟨false, false, true, true, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .cxswap, ⟨true, false, true, true, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .cxswap, ⟨false, true, true, true, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .cxswap, ⟨true, true, true, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, false, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .hswap, ⟨true, true, false, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .hswap, ⟨false, false, true, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, false, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨true, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .aut .hswap, ⟨false, false, false, true, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .aut .hswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .aut .hswap, ⟨false, false, true, true, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, true, s⟩ => ⟨true, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .aut .hswap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .cz, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .cz, ⟨true, false, false, false, s⟩ => ⟨true, false, false, true, !s⟩
  | .cz, ⟨false, true, false, false, s⟩ => ⟨false, true, true, false, !s⟩
  | .cz, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .cz, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .cz, ⟨true, false, true, false, s⟩ => ⟨true, false, true, true, !s⟩
  | .cz, ⟨false, true, true, false, s⟩ => ⟨false, true, false, false, !s⟩
  | .cz, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .cz, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .cz, ⟨true, false, false, true, s⟩ => ⟨true, false, false, false, !s⟩
  | .cz, ⟨false, true, false, true, s⟩ => ⟨false, true, true, true, !s⟩
  | .cz, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .cz, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .cz, ⟨true, false, true, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .cz, ⟨false, true, true, true, s⟩ => ⟨false, true, false, true, !s⟩
  | .cz, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩
  | .ss, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .ss, ⟨true, false, false, false, s⟩ => ⟨true, false, true, false, !s⟩
  | .ss, ⟨false, true, false, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .ss, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .ss, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .ss, ⟨true, false, true, false, s⟩ => ⟨true, false, false, false, s⟩
  | .ss, ⟨false, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .ss, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .ss, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .ss, ⟨true, false, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .ss, ⟨false, true, false, true, s⟩ => ⟨false, true, false, false, s⟩
  | .ss, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .ss, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .ss, ⟨true, false, true, true, s⟩ => ⟨true, false, false, true, s⟩
  | .ss, ⟨false, true, true, true, s⟩ => ⟨false, true, true, false, s⟩
  | .ss, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩

theorem stepTokFast_correct :
    ∀ (g : CHGen) (t : P2Tok), tokNonZero t = true →
      stepTokB g t = wordToTok (evalCl2 (chGenCl2 g) (tokToWord t)) ∧
      stepTokInvB g (stepTokB g t) = t ∧
      stepTokB g (stepTokInvB g t) = t ∧
      tokNonZero (stepTokB g t) = true ∧
      tokNonZero (stepTokInvB g t) = true := by
  intro g ⟨x0, x1, z0, z1, s⟩
  cases g with
  | cz => revert x0 x1 z0 z1 s; decide
  | ss => revert x0 x1 z0 z1 s; decide
  | aut a => cases a <;> (revert x0 x1 z0 z1 s; decide)

def stepTok4 (g : CHGen) (t : Tok4) : Tok4 :=
  ⟨stepTokB g t.t0, stepTokB g t.t1, stepTokB g t.t2, stepTokB g t.t3⟩

def stepTok4Inv (g : CHGen) (t : Tok4) : Tok4 :=
  ⟨stepTokInvB g t.t0, stepTokInvB g t.t1, stepTokInvB g t.t2, stepTokInvB g t.t3⟩

theorem stepTok4_inv_cancel (g : CHGen) (t : Tok4) (hv : ValidTok4 t = true) :
    stepTok4 g (stepTok4Inv g t) = t ∧ stepTok4Inv g (stepTok4 g t) = t := by
  rcases t with ⟨t0, t1, t2, t3⟩
  have hnz : tokNonZero t0 = true ∧ tokNonZero t1 = true ∧ tokNonZero t2 = true ∧ tokNonZero t3 = true := by
    simp only [ValidTok4, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    exact ⟨h0, h1, h2, h3⟩
  refine ⟨?_, ?_⟩
  · dsimp only [stepTok4, stepTok4Inv]
    rw [(stepTokFast_correct g t0 hnz.1).2.2.1, (stepTokFast_correct g t1 hnz.2.1).2.2.1,
        (stepTokFast_correct g t2 hnz.2.2.1).2.2.1, (stepTokFast_correct g t3 hnz.2.2.2).2.2.1]
  · dsimp only [stepTok4, stepTok4Inv]
    rw [(stepTokFast_correct g t0 hnz.1).2.1, (stepTokFast_correct g t1 hnz.2.1).2.1,
        (stepTokFast_correct g t2 hnz.2.2.1).2.1, (stepTokFast_correct g t3 hnz.2.2.2).2.1]

theorem cl2ToTok4_comp_gen (c : Cl2) (g : CHGen) (hv : ValidCl2 c = true) :
    cl2ToTok4 (compCl2 c (chGenCl2 g)) = stepTok4 g (cl2ToTok4 c) := by
  cases c with
  | mk x0 x1 z0 z1 =>
    have h4 : isHermNonId2 x0 = true ∧ isHermNonId2 x1 = true ∧
              isHermNonId2 z0 = true ∧ isHermNonId2 z1 = true := by
      simp only [ValidCl2, Bool.and_eq_true] at hv
      rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
      exact ⟨h0, h1, h2, h3⟩
    have hnz (w : Word 2) (hw : isHermNonId2 w = true) : tokNonZero (wordToTok w) = true := by
      rw [word2_eta w] at hw ⊢
      exact (by decide : ∀ (a b c d : Bool) (p : Fin 4),
        isHermNonId2 (mkW2 a b c d p) = true → tokNonZero (wordToTok (mkW2 a b c d p)) = true)
        (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p hw
    dsimp only [cl2ToTok4, compCl2, stepTok4]
    rw [(stepTokFast_correct g _ (hnz x0 h4.1)).1,
        (stepTokFast_correct g _ (hnz x1 h4.2.1)).1,
        (stepTokFast_correct g _ (hnz z0 h4.2.2.1)).1,
        (stepTokFast_correct g _ (hnz z1 h4.2.2.2)).1,
        tokToWord_wordToTok x0 h4.1, tokToWord_wordToTok x1 h4.2.1,
        tokToWord_wordToTok z0 h4.2.2.1, tokToWord_wordToTok z1 h4.2.2.2]

theorem stepTok4_preserves_valid (g : CHGen) (t : Tok4) (ht : ValidTok4 t = true) :
    ValidTok4 (stepTok4 g t) = true ∧ ValidTok4 (stepTok4Inv g t) = true := by
  have hpres : ∀ (g' : CHGen) (a b : P2Tok), tokNonZero a = true → tokNonZero b = true →
      tokSkew (stepTokB g' a) (stepTokB g' b) = tokSkew a b ∧
      tokSkew (stepTokInvB g' a) (stepTokInvB g' b) = tokSkew a b := by
    intro g' ⟨ax0, ax1, az0, az1, as⟩ ⟨bx0, bx1, bz0, bz1, bs⟩
    cases g' with
    | cz => revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide
    | ss => revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide
    | aut ga => cases ga <;> (revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide)
  rcases t with ⟨t0, t1, t2, t3⟩
  simp only [ValidTok4, Bool.and_eq_true] at ht ⊢
  rcases ht with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  refine ⟨?_, ?_⟩
  · dsimp only [stepTok4]
    rw [(hpres g t0 t2 h0 h2).1, (hpres g t1 t3 h1 h3).1, (hpres g t0 t1 h0 h1).1,
        (hpres g t0 t3 h0 h3).1, (hpres g t1 t2 h1 h2).1, (hpres g t2 t3 h2 h3).1]
    exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨(stepTokFast_correct g t0 h0).2.2.2.1,
                    (stepTokFast_correct g t1 h1).2.2.2.1⟩,
                   (stepTokFast_correct g t2 h2).2.2.2.1⟩,
                  (stepTokFast_correct g t3 h3).2.2.2.1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  · dsimp only [stepTok4Inv]
    rw [(hpres g t0 t2 h0 h2).2, (hpres g t1 t3 h1 h3).2, (hpres g t0 t1 h0 h1).2,
        (hpres g t0 t3 h0 h3).2, (hpres g t1 t2 h1 h2).2, (hpres g t2 t3 h2 h3).2]
    exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨(stepTokFast_correct g t0 h0).2.2.2.2,
                    (stepTokFast_correct g t1 h1).2.2.2.2⟩,
                   (stepTokFast_correct g t2 h2).2.2.2.2⟩,
                  (stepTokFast_correct g t3 h3).2.2.2.2⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩

theorem compCl2_gen_valid (c : Cl2) (g : CHGen) (hv : ValidCl2 c = true) :
    ValidCl2 (compCl2 c (chGenCl2 g)) = true := by
  have ht := validTok4_cl2ToTok4 c hv
  have hstep_valid := (stepTok4_preserves_valid g (cl2ToTok4 c) ht).1
  have hrec : tok4ToCl2 (stepTok4 g (cl2ToTok4 c)) = compCl2 c (chGenCl2 g) := by
    rw [← cl2ToTok4_comp_gen c g hv]
    cases c with
    | mk x0 x1 z0 z1 =>
      have h4 : isHermNonId2 x0 = true ∧ isHermNonId2 x1 = true ∧
                isHermNonId2 z0 = true ∧ isHermNonId2 z1 = true := by
        simp only [ValidCl2, Bool.and_eq_true] at hv
        rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
        exact ⟨h0, h1, h2, h3⟩
      have hh : ∀ (g' : CHGen) (w : Word 2), isHermNonId2 w = true →
          isHermNonId2 (evalCl2 (chGenCl2 g') w) = true := by
        intro g' w hw; rw [word2_eta w] at hw ⊢
        cases g' with
        | cz => revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide
        | ss => revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide
        | aut ga => cases ga <;> (revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide)
      dsimp only [cl2ToTok4, tok4ToCl2, compCl2]
      rw [tokToWord_wordToTok _ (hh g x0 h4.1), tokToWord_wordToTok _ (hh g x1 h4.2.1),
          tokToWord_wordToTok _ (hh g z0 h4.2.2.1), tokToWord_wordToTok _ (hh g z1 h4.2.2.2)]
  rw [← hrec]
  exact (validCl2_tok4ToCl2 _ hstep_valid).1

theorem evalCH_valid (w : List CHGen) : ValidCl2 (evalCH w) = true := by
  have h0 : ValidCl2 idCl2 = true := by decide
  have aux : ∀ (l : List CHGen) (c : Cl2), ValidCl2 c = true →
      ValidCl2 (l.foldl (fun acc g => compCl2 acc (chGenCl2 g)) c) = true := by
    intro l; induction l with
    | nil => intro c hc; exact hc
    | cons g rest ih => intro c hc; exact ih _ (compCl2_gen_valid c g hc)
  exact aux w idCl2 h0

/-! ### Compact Depth-16 Radix Trie with 128-Bit Packed Sign Fibres (`720` Leaves = `11,520` Signed Cliffords) -/

inductive Trie16 where
  | empty
  | leaf16 (packed : Nat)
  | branch (l r : Trie16)

structure Sign4 where
  s0 : Bool
  s1 : Bool
  s2 : Bool
  s3 : Bool
  deriving DecidableEq

def allSign4 : List Sign4 :=
  [⟨false, false, false, false⟩, ⟨true, false, false, false⟩, ⟨false, true, false, false⟩, ⟨true, true, false, false⟩,
   ⟨false, false, true, false⟩,  ⟨true, false, true, false⟩,  ⟨false, true, true, false⟩,  ⟨true, true, true, false⟩,
   ⟨false, false, false, true⟩,  ⟨true, false, false, true⟩,  ⟨false, true, false, true⟩,  ⟨true, true, false, true⟩,
   ⟨false, false, true, true⟩,   ⟨true, false, true, true⟩,   ⟨false, true, true, true⟩,   ⟨true, true, true, true⟩]

theorem mem_allSign4 (sg : Sign4) : sg ∈ allSign4 := by
  rcases sg with ⟨s0, s1, s2, s3⟩
  cases s0 <;> cases s1 <;> cases s2 <;> cases s3 <;> decide

def signIdx4 (s0 s1 s2 s3 : Bool) : Nat :=
  (if s0 then 1 else 0) + (if s1 then 2 else 0) + (if s2 then 4 else 0) + (if s3 then 8 else 0)

def pow256 : Nat → Nat
  | 0 => 1 | 1 => 256 | 2 => 65536 | 3 => 16777216
  | 4 => 4294967296 | 5 => 1099511627776 | 6 => 281474976710656 | 7 => 72057594037927936
  | 8 => 18446744073709551616 | 9 => 4722366482869645213696 | 10 => 1208925819614629174706176 | 11 => 309485009821345068724781056
  | 12 => 79228162514264337593543950336 | 13 => 20282409603651670423947251286016 | 14 => 5192296858534827628530496329220096 | _ => 1329227995784915872903807060280344576

def unpackEntry16 (packed : Nat) (sIdx : Nat) : Nat × Nat :=
  let byte := (packed / pow256 sIdx) % 256
  (byte % 8, byte / 8)

def tok4SympBits (t : Tok4) : List Bool :=
  [t.t0.x0, t.t0.x1, t.t0.z0, t.t0.z1,
   t.t1.x0, t.t1.x1, t.t1.z0, t.t1.z1,
   t.t2.x0, t.t2.x1, t.t2.z0, t.t2.z1,
   t.t3.x0, t.t3.x1, t.t3.z0, t.t3.z1]

def bits16AndSignsToTok4 : List Bool → Bool → Bool → Bool → Bool → Option Tok4
  | [x00, x01, z00, z01, x10, x11, z10, z11,
     x20, x21, z20, z21, x30, x31, z30, z31], s0, s1, s2, s3 =>
    some ⟨⟨x00, x01, z00, z01, s0⟩, ⟨x10, x11, z10, z11, s1⟩,
          ⟨x20, x21, z20, z21, s2⟩, ⟨x30, x31, z30, z31, s3⟩⟩
  | _, _, _, _, _ => none

theorem bits16AndSignsToTok4_tok4SympBits (t : Tok4) :
    bits16AndSignsToTok4 (tok4SympBits t) t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn = some t := by
  rcases t with ⟨⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩⟩
  rfl

def lookupTrie16 : Trie16 → List Bool → Option Nat
  | .empty, _ => none
  | .leaf16 packed, [] => some packed
  | .leaf16 _, _ :: _ => none
  | .branch _ _, [] => none
  | .branch l _, false :: bs => lookupTrie16 l bs
  | .branch _ r, true :: bs => lookupTrie16 r bs

def lookupTok4 (root : Trie16) (t : Tok4) : Option (Nat × Nat) :=
  match lookupTrie16 root (tok4SympBits t) with
  | none => none
  | some packed => some (unpackEntry16 packed (signIdx4 t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn))

def flat16Indices : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

def trieCountAll : Trie16 → Nat
  | .empty => 0
  | .leaf16 _ => 16
  | .branch l r => trieCountAll l + trieCountAll r

def leafCountTier (targetTier : Nat) (packed : Nat) : Nat :=
  flat16Indices.countP (fun sIdx => (unpackEntry16 packed sIdx).1 == targetTier)

def trieCountTier (targetTier : Nat) : Trie16 → Nat
  | .empty => 0
  | .leaf16 packed => leafCountTier targetTier packed
  | .branch l r => trieCountTier targetTier l + trieCountTier targetTier r

def leafMinTier (packed : Nat) : Nat :=
  flat16Indices.foldl (fun acc sIdx => Nat.min acc (unpackEntry16 packed sIdx).1) 999

def trieCountUnsignedTier (targetTier : Nat) : Trie16 → Nat
  | .empty => 0
  | .leaf16 packed => if leafMinTier packed == targetTier then 1 else 0
  | .branch l r => trieCountUnsignedTier targetTier l + trieCountUnsignedTier targetTier r

def idTok4 : Tok4 := cl2ToTok4 idCl2
def allCHGens : List CHGen := [.aut .swap, .aut .cxswap, .aut .hswap, .cz, .ss]

def checkOneTok4 (root : Trie16) (t : Tok4) (tier depth : Nat) : Bool :=
  ValidTok4 t &&
  decide (depth ≤ 18) &&
  (if t == idTok4 then (tier == 0) && (depth == 0)
   else
     decide (depth > 0) &&
     allCHGens.any (fun g =>
       let prev := stepTok4Inv g t
       match lookupTok4 root prev with
       | none => false
       | some (pt, pd) => (pt + chGenCost g == tier) && (pd + 1 == depth))) &&
  allCHGens.all (fun g =>
    let nxt := stepTok4 g t
    match lookupTok4 root nxt with
    | none => false
    | some (nt, _) => decide (nt ≤ tier + chGenCost g))

def withSigns4 (u : Tok4) (sg : Sign4) : Tok4 :=
  ⟨{u.t0 with sgn := sg.s0}, {u.t1 with sgn := sg.s1}, {u.t2 with sgn := sg.s2}, {u.t3 with sgn := sg.s3}⟩

theorem validTok4_withSigns4 (u : Tok4) (sg : Sign4) :
    ValidTok4 (withSigns4 u sg) = ValidTok4 u := by
  rcases u with ⟨⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩⟩
  rfl

theorem bits16AndSignsToTok4_eq_withSigns4 (bs : List Bool) (sg : Sign4) :
    bits16AndSignsToTok4 bs sg.s0 sg.s1 sg.s2 sg.s3 =
    (bits16AndSignsToTok4 bs false false false false).map (fun u => withSigns4 u sg) := by
  cases bs with
  | nil => rfl
  | cons b0 bs => cases bs with | nil => rfl | cons b1 bs => cases bs with | nil => rfl | cons b2 bs =>
    cases bs with | nil => rfl | cons b3 bs => cases bs with | nil => rfl | cons b4 bs =>
    cases bs with | nil => rfl | cons b5 bs => cases bs with | nil => rfl | cons b6 bs =>
    cases bs with | nil => rfl | cons b7 bs => cases bs with | nil => rfl | cons b8 bs =>
    cases bs with | nil => rfl | cons b9 bs => cases bs with | nil => rfl | cons b10 bs =>
    cases bs with | nil => rfl | cons b11 bs => cases bs with | nil => rfl | cons b12 bs =>
    cases bs with | nil => rfl | cons b13 bs => cases bs with | nil => rfl | cons b14 bs =>
    cases bs with | nil => rfl | cons b15 bs => cases bs with | nil => rfl | cons _ _ => rfl

def p2SympList (a : P2Tok) : List Bool := [a.x0, a.x1, a.z0, a.z1]

theorem tok4SympBits_eq_append (t : Tok4) :
    tok4SympBits t = p2SympList t.t0 ++ p2SympList t.t1 ++ p2SympList t.t2 ++ p2SympList t.t3 := rfl

theorem stepTokB_symp_indep (g : CHGen) (a : P2Tok) (s : Bool) :
    p2SympList (stepTokB g {a with sgn := s}) = p2SympList (stepTokB g a) ∧
    p2SympList (stepTokInvB g {a with sgn := s}) = p2SympList (stepTokInvB g a) := by
  rcases a with ⟨x0, x1, z0, z1, s0⟩
  cases g with
  | cz => revert x0 x1 z0 z1 s0 s; decide
  | ss => revert x0 x1 z0 z1 s0 s; decide
  | aut ga => cases ga <;> (revert x0 x1 z0 z1 s0 s; decide)

theorem tok4SympBits_step_withSigns4 (g : CHGen) (u : Tok4) (sg : Sign4) :
    tok4SympBits (stepTok4 g (withSigns4 u sg)) = tok4SympBits (stepTok4 g u) ∧
    tok4SympBits (stepTok4Inv g (withSigns4 u sg)) = tok4SympBits (stepTok4Inv g u) := by
  refine ⟨?_, ?_⟩
  · simp only [tok4SympBits_eq_append, stepTok4, withSigns4,
      (stepTokB_symp_indep g u.t0 sg.s0).1, (stepTokB_symp_indep g u.t1 sg.s1).1,
      (stepTokB_symp_indep g u.t2 sg.s2).1, (stepTokB_symp_indep g u.t3 sg.s3).1]
  · simp only [tok4SympBits_eq_append, stepTok4Inv, withSigns4,
      (stepTokB_symp_indep g u.t0 sg.s0).2, (stepTokB_symp_indep g u.t1 sg.s1).2,
      (stepTokB_symp_indep g u.t2 sg.s2).2, (stepTokB_symp_indep g u.t3 sg.s3).2]

def checkLeafFast (root : Trie16) (u : Tok4) (packed : Nat) : Bool :=
  ValidTok4 u &&
  match lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .swap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .cxswap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .hswap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4Inv .cz u)),
        lookupTrie16 root (tok4SympBits (stepTok4Inv .ss u)),
        lookupTrie16 root (tok4SympBits (stepTok4 (.aut .swap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4 (.aut .cxswap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4 (.aut .hswap) u)),
        lookupTrie16 root (tok4SympBits (stepTok4 .cz u)),
        lookupTrie16 root (tok4SympBits (stepTok4 .ss u)) with
  | some pB0, some pB1, some pB2, some pB3, some pB4,
    some pF0, some pF1, some pF2, some pF3, some pF4 =>
    allSign4.all (fun sg =>
      let t := withSigns4 u sg
      let pair := unpackEntry16 packed (signIdx4 sg.s0 sg.s1 sg.s2 sg.s3)
      let tier := pair.1
      let depth := pair.2
      let b0 := stepTok4Inv (.aut .swap) t
      let b1 := stepTok4Inv (.aut .cxswap) t
      let b2 := stepTok4Inv (.aut .hswap) t
      let b3 := stepTok4Inv .cz t
      let b4 := stepTok4Inv .ss t
      let pb0 := unpackEntry16 pB0 (signIdx4 b0.t0.sgn b0.t1.sgn b0.t2.sgn b0.t3.sgn)
      let pb1 := unpackEntry16 pB1 (signIdx4 b1.t0.sgn b1.t1.sgn b1.t2.sgn b1.t3.sgn)
      let pb2 := unpackEntry16 pB2 (signIdx4 b2.t0.sgn b2.t1.sgn b2.t2.sgn b2.t3.sgn)
      let pb3 := unpackEntry16 pB3 (signIdx4 b3.t0.sgn b3.t1.sgn b3.t2.sgn b3.t3.sgn)
      let pb4 := unpackEntry16 pB4 (signIdx4 b4.t0.sgn b4.t1.sgn b4.t2.sgn b4.t3.sgn)
      let f0 := stepTok4 (.aut .swap) t
      let f1 := stepTok4 (.aut .cxswap) t
      let f2 := stepTok4 (.aut .hswap) t
      let f3 := stepTok4 .cz t
      let f4 := stepTok4 .ss t
      let pf0 := unpackEntry16 pF0 (signIdx4 f0.t0.sgn f0.t1.sgn f0.t2.sgn f0.t3.sgn)
      let pf1 := unpackEntry16 pF1 (signIdx4 f1.t0.sgn f1.t1.sgn f1.t2.sgn f1.t3.sgn)
      let pf2 := unpackEntry16 pF2 (signIdx4 f2.t0.sgn f2.t1.sgn f2.t2.sgn f2.t3.sgn)
      let pf3 := unpackEntry16 pF3 (signIdx4 f3.t0.sgn f3.t1.sgn f3.t2.sgn f3.t3.sgn)
      let pf4 := unpackEntry16 pF4 (signIdx4 f4.t0.sgn f4.t1.sgn f4.t2.sgn f4.t3.sgn)
      decide (depth ≤ 18) &&
      (if t == idTok4 then (tier == 0) && (depth == 0)
       else
         decide (depth > 0) &&
         (((pb0.1 + chGenCost (.aut .swap) == tier) && (pb0.2 + 1 == depth)) ||
          ((pb1.1 + chGenCost (.aut .cxswap) == tier) && (pb1.2 + 1 == depth)) ||
          ((pb2.1 + chGenCost (.aut .hswap) == tier) && (pb2.2 + 1 == depth)) ||
          ((pb3.1 + chGenCost .cz == tier) && (pb3.2 + 1 == depth)) ||
          ((pb4.1 + chGenCost .ss == tier) && (pb4.2 + 1 == depth)))) &&
      decide (pf0.1 ≤ tier + chGenCost (.aut .swap)) &&
      decide (pf1.1 ≤ tier + chGenCost (.aut .cxswap)) &&
      decide (pf2.1 ≤ tier + chGenCost (.aut .hswap)) &&
      decide (pf3.1 ≤ tier + chGenCost .cz) &&
      decide (pf4.1 ≤ tier + chGenCost .ss))
  | _, _, _, _, _, _, _, _, _, _ => false

theorem checkLeafFast_sound (root : Trie16) (u : Tok4) (packed : Nat) (sg : Sign4)
    (h : checkLeafFast root u packed = true) :
    let pair := unpackEntry16 packed (signIdx4 sg.s0 sg.s1 sg.s2 sg.s3)
    checkOneTok4 root (withSigns4 u sg) pair.1 pair.2 = true := by
  unfold checkLeafFast at h
  rw [Bool.and_eq_true] at h
  rcases h with ⟨hvu, hrest⟩
  cases hb0 : lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .swap) u)) with
  | none => rw [hb0] at hrest; simp at hrest
  | some pB0 =>
  cases hb1 : lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .cxswap) u)) with
  | none => rw [hb0, hb1] at hrest; simp at hrest
  | some pB1 =>
  cases hb2 : lookupTrie16 root (tok4SympBits (stepTok4Inv (.aut .hswap) u)) with
  | none => rw [hb0, hb1, hb2] at hrest; simp at hrest
  | some pB2 =>
  cases hb3 : lookupTrie16 root (tok4SympBits (stepTok4Inv .cz u)) with
  | none => rw [hb0, hb1, hb2, hb3] at hrest; simp at hrest
  | some pB3 =>
  cases hb4 : lookupTrie16 root (tok4SympBits (stepTok4Inv .ss u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4] at hrest; simp at hrest
  | some pB4 =>
  cases hf0 : lookupTrie16 root (tok4SympBits (stepTok4 (.aut .swap) u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4, hf0] at hrest; simp at hrest
  | some pF0 =>
  cases hf1 : lookupTrie16 root (tok4SympBits (stepTok4 (.aut .cxswap) u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4, hf0, hf1] at hrest; simp at hrest
  | some pF1 =>
  cases hf2 : lookupTrie16 root (tok4SympBits (stepTok4 (.aut .hswap) u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4, hf0, hf1, hf2] at hrest; simp at hrest
  | some pF2 =>
  cases hf3 : lookupTrie16 root (tok4SympBits (stepTok4 .cz u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4, hf0, hf1, hf2, hf3] at hrest; simp at hrest
  | some pF3 =>
  cases hf4 : lookupTrie16 root (tok4SympBits (stepTok4 .ss u)) with
  | none => rw [hb0, hb1, hb2, hb3, hb4, hf0, hf1, hf2, hf3, hf4] at hrest; simp at hrest
  | some pF4 =>
    rw [hb0, hb1, hb2, hb3, hb4, hf0, hf1, hf2, hf3, hf4] at hrest
    dsimp only at hrest
    rw [List.all_eq_true] at hrest
    have hsg := hrest sg (mem_allSign4 sg)
    dsimp only at hsg ⊢
    unfold checkOneTok4 allCHGens
    dsimp only [List.any, List.all, lookupTok4]
    rw [(tok4SympBits_step_withSigns4 (.aut .swap) u sg).2, hb0,
        (tok4SympBits_step_withSigns4 (.aut .cxswap) u sg).2, hb1,
        (tok4SympBits_step_withSigns4 (.aut .hswap) u sg).2, hb2,
        (tok4SympBits_step_withSigns4 .cz u sg).2, hb3,
        (tok4SympBits_step_withSigns4 .ss u sg).2, hb4,
        (tok4SympBits_step_withSigns4 (.aut .swap) u sg).1, hf0,
        (tok4SympBits_step_withSigns4 (.aut .cxswap) u sg).1, hf1,
        (tok4SympBits_step_withSigns4 (.aut .hswap) u sg).1, hf2,
        (tok4SympBits_step_withSigns4 .cz u sg).1, hf3,
        (tok4SympBits_step_withSigns4 .ss u sg).1, hf4,
        validTok4_withSigns4, hvu]
    simp only [Bool.true_and, Bool.or_false, Bool.and_true, Bool.or_assoc, Bool.and_assoc] at hsg ⊢
    exact hsg

def verifyTrie16 (root : Trie16) : Trie16 → List Bool → Bool
  | .empty, _ => true
  | .leaf16 packed, revBits =>
    match bits16AndSignsToTok4 revBits.reverse false false false false with
    | none => false
    | some u => checkLeafFast root u packed
  | .branch l r, revBits =>
    verifyTrie16 root l (false :: revBits) &&
    verifyTrie16 root r (true :: revBits)

theorem verifyTrie16_sound (root : Trie16) :
    ∀ (node : Trie16) (revBits remBits : List Bool) (packed : Nat) (sg : Sign4),
      verifyTrie16 root node revBits = true →
      lookupTrie16 node remBits = some packed →
      match bits16AndSignsToTok4 (revBits.reverse ++ remBits) sg.s0 sg.s1 sg.s2 sg.s3 with
      | none => False
      | some t =>
        let pair := unpackEntry16 packed (signIdx4 sg.s0 sg.s1 sg.s2 sg.s3)
        checkOneTok4 root t pair.1 pair.2 = true
  | .empty, _, _, _, _, _, hlk => by simp [lookupTrie16] at hlk
  | .leaf16 vp, revBits, remBits, packed, sg, hv, hlk => by
    cases remBits with
    | cons _ _ => simp [lookupTrie16] at hlk
    | nil =>
      simp only [lookupTrie16, Option.some.injEq] at hlk
      subst hlk
      simp only [List.append_nil, bits16AndSignsToTok4_eq_withSigns4]
      simp only [verifyTrie16] at hv
      cases hbt : bits16AndSignsToTok4 revBits.reverse false false false false with
      | none => rw [hbt] at hv; contradiction
      | some u =>
        rw [hbt] at hv
        dsimp only [Option.map]
        exact checkLeafFast_sound root u vp sg hv
  | .branch l r, revBits, remBits, packed, sg, hv, hlk => by
    cases remBits with
    | nil => simp [lookupTrie16] at hlk
    | cons b bs =>
      simp only [verifyTrie16, Bool.and_eq_true] at hv
      cases b with
      | false =>
        simp only [lookupTrie16] at hlk
        have ih := verifyTrie16_sound root l (false :: revBits) bs packed sg hv.1 hlk
        simpa [List.reverse_cons, List.append_assoc] using ih
      | true =>
        simp only [lookupTrie16] at hlk
        have ih := verifyTrie16_sound root r (true :: revBits) bs packed sg hv.2 hlk
        simpa [List.reverse_cons, List.append_assoc] using ih

def chTrie16 : Trie16 :=
  (.branch
  (.branch
    (.branch
      (.branch
        .empty
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch (.branch (.branch (.leaf16 58840489285829450042731637793629549064) .empty) (.branch (.leaf16 112093175972375955441294708183321039931) .empty)) .empty))
                        (.branch .empty (.branch (.branch (.branch (.leaf16 112176414986370192162270032770125550651) .empty) (.branch (.leaf16 68145411047178895383262789081962855185) .empty)) .empty)))
                      (.branch
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 46830523400092444039490964108851629347)) (.branch .empty (.leaf16 90742105065514351048680697655461172027))) .empty))
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 90778309161356862598523542123581232187)) (.branch .empty (.leaf16 58840489298228269140338279784931152947))) .empty)))))
                  .empty)
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch (.branch (.branch (.leaf16 80149839117707894066737011707094379032) .empty) (.branch .empty (.leaf16 133360823902458691402102584264775451707))) .empty))
                        (.branch .empty (.branch (.branch (.branch (.leaf16 122727161569097333195886217596281050163) .empty) (.branch .empty (.leaf16 89413058979737473644286014746624477985))) .empty)))
                      (.branch
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 80144809079805893927909671648767986739)) (.branch (.leaf16 80150001391869094010408693007104887859) .empty)) .empty))
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 68098010341024831241309554452381127987)) (.branch (.leaf16 90741780551912452630945013426872931131) .empty)) .empty))))))))
            .empty)
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 167920917228737596283673163103487745405) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 177230705496369803610447000823048981597) .empty)) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 177225532231630414378220430793884062803) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 124180498268303311221742489651256190020) .empty)) .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 157328632276103608193301372630718045557))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 166596881530080805220661887903315280981))) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 177225532229154534299649652651899765843))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 124180498268293639962183064421006533708))) .empty)))
                      .empty)))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 165350729736592197524616880598988706925) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 89703849941195939990323856703996843349))) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 113423238721381284271444212716354170179) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 154586791418929781423033280820016862557))) .empty)))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 113423076464580335135498660149041323331))) .empty) (.branch (.branch .empty (.branch (.leaf16 154628654946186727770394040451036110173) .empty)) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 154717068665900589280495766638140677221))) .empty) (.branch (.branch .empty (.branch (.leaf16 79069863718115663872300769159182310741) .empty)) .empty)))))))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 187989975616421686725660822452558978147) .empty)) .empty) (.branch (.branch (.branch (.leaf16 112009938235965081410458815883082679346) .empty) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 145448513183264025925786739343336162141) .empty)) .empty) (.branch (.branch (.branch (.leaf16 134695103570395595189922043521786926412) .empty) .empty) .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134685043975580800183092687442054247501))) .empty) (.branch (.branch (.branch .empty (.leaf16 101417812844197132510462337180255409244)) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134690236364038473531431978297754213459))) .empty) (.branch (.branch (.branch .empty (.leaf16 101324027063605140679590181928441765204)) .empty) .empty))))))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 134690074104752048469375377939763121235) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 101324027702382125393559138614235649356)) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 145318867944326335839489900149479859293) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 101376274471804733966854175258533717084)) .empty) .empty)))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 166763866697518043059194213913648258147))) .empty) (.branch (.branch (.branch (.leaf16 112051638870110189243695286923398693938) .empty) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 145448351557812459048754585869442888541))) .empty) (.branch (.branch (.branch (.leaf16 124061279606601895102109037947387073876) .empty) .empty) .empty)))
                      .empty)))))
            .empty)))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 69474476147696495765073670936309414416) (.leaf16 122768538949834450571875802671113589819)) .empty)) .empty)
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 57464510259473862571846371342998656299) (.leaf16 90742105067980521942341399597404148547)))) .empty))
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 112176253360928372248510113134933204027) (.leaf16 78820610497700251885609406592062276377)) .empty)) .empty)
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 90778471420633654032380870588033096771) (.leaf16 69474476155133883151984400583789665323)))) .empty)))
                    .empty)))
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 80149839117698222659601373291126336024) .empty) (.branch .empty (.leaf16 133319122634478612047039330934382152755)))) .empty)
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80191539764271163811270428319544003635)) (.branch (.leaf16 80103270702452063674756249427247320115) .empty))) .empty))
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 133402523907778692201046546399575690291) .empty) (.branch .empty (.leaf16 89371520602383681317059704315783629601)))) .empty)
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80149656585952971146921102902270118707)) (.branch (.leaf16 68056471963671000987577428509061371187) .empty))) .empty)))))))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 157286931005657282534289913425733965173)) .empty) (.branch (.branch .empty (.leaf16 187906230733105052395953560783772472405)) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 177183993225422425054713222243012596827)) .empty) (.branch (.branch .empty (.leaf16 113504974301713885851872031105487692868)) .empty)) .empty) .empty))
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 157370333544064306809321437099916090741))) (.branch .empty (.branch .empty (.leaf16 166555180259634554824368501301836006485)))) .empty) .empty)
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 166633409530835905931284096095899372619))) (.branch .empty (.branch .empty (.leaf16 124139121516400972583475096760055716940)))) .empty) .empty))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 187989813359630371219067445691473548379)) .empty) (.branch (.branch (.leaf16 112009938238450594969080686715533478962) .empty) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 134773313098917331677965267713813398373)) .empty) (.branch (.branch (.leaf16 134736479052161782409975750116989685068) .empty) .empty)) .empty) .empty))
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134643342707620026010359575559687402581))) (.branch .empty (.branch (.leaf16 101417650587386474190180934923217820764) .empty))) .empty))
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134648859612145881562439574974465662035))) (.branch .empty (.branch (.leaf16 90648502465646914386407971993960076636) .empty))) .empty))))))
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 154716906404138170654922412347205440613)) .empty) (.branch .empty (.branch .empty (.leaf16 100296297791874108379826471816072551773)))) .empty))
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 124098763955621347649052387638106156363)) .empty) (.branch .empty (.branch .empty (.leaf16 165220777642010057394061119531045377373)))) .empty)))
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 102747713492092943271469226319921046843))) (.branch (.branch .empty (.leaf16 144036369991086568933363561065643009373)) .empty)) .empty))
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 154675691918969429170349715423293170789))) (.branch (.branch .empty (.leaf16 79028487605009766096758825591086277973)) .empty)) .empty)))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 124056249502171541292880756437572473931)) .empty) (.branch .empty (.branch (.leaf16 111957851668661490156295675836582614348) .empty))) .empty))
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 145318705687525348778193705339884170333)) .empty) (.branch .empty (.branch (.leaf16 90742449869224226643943017440447063124) .empty))) .empty)))
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 177397528404510869274930409194806664291))) (.branch (.branch (.leaf16 101459514901665118496190557172154973226) .empty) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134856066597741159167967704494994373461))) (.branch (.branch (.leaf16 134653565834323795062977168003746190676) .empty) .empty)) .empty) .empty)))))))
          .empty)
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 69474476147696495763916245763354671632) (.leaf16 122768213797455492031034318801101149227)) .empty)))
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 69515994242639622074117007610847970107) (.leaf16 57381433504766164284876047546707694891))))))
                      (.branch
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 69516014530011832884417152808839830587) (.leaf16 90695394665925993526074043737042541635)))))
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 122810077322255938778293718165406112827) (.leaf16 78820611765331509300722722153437545241)) .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 80150001379470312691155166236475273752) .empty) (.branch (.leaf16 133402200020535730221972886974467689523) .empty))))
                        (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 80191539761795321512784452265874052155)) (.branch .empty (.leaf16 80103270702451988116892541105109947451))))))
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 80149656585933628481962194607534787387)) (.branch .empty (.leaf16 68056634222947792422589930312293506355)))))
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 133402200023050409446298172314044095539) .empty) (.branch (.leaf16 89454273472343640550064419030327577377) .empty)))))))
                  .empty)
                .empty))
            .empty)
          (.branch
            .empty
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 157370333544073940732092144590050381165) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 177272406766816129563457973690685475933) .empty)))) .empty)
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 166633409533331204677137746979391294555) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 134731408380424128443040558013362166868) .empty)))))))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 146694970566634864120060310838879016301)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 187906230733105127952666625858115753053)) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 155999585569527757772478059843039810651)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 134731408380433799702599992039704843340)) .empty)))))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 134643180450819039096637333305408910421) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80066924632488902301146958041357507660))))))
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 113381211043266704589021941540531821635) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 101282326431926241370210403289784407388))))) .empty)))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 187989651100334198897442314867315135579)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 90783989672386448608777504134373526562) .empty) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 134856390479983928068369841816285234021)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 124102656356018606843801545961698446668) .empty) .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 177314288127846807033412881072687762515) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 101459514906636145613434281244870525994) .empty) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 124222404888262781319529879040963656541) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 124060955724359088421617603733978563908) .empty) .empty))))))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 123973334375410632776354293596812039243)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 111874450400351931379250665493279558996))))))
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 123967817478312379829788342368261139541)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 90742125350651149846238683030682362964))))) .empty))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 124098601701315583921583941526694946123) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 165304017923645222900979629776723797333)) .empty))))
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 144124945970077259656249975074332173405) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 89620773830246152351435662281943573853)) .empty))) .empty)))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 144124783074489540917714841539921140829)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 100254760053326428469458749826758106461) .empty)))))
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 124098763958116495278021170350182919499)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 165262316655665105766982270519807860061) .empty)))) .empty))
                    .empty))))))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 157328306484947513823342201559712617837) .empty) (.branch (.leaf16 166638092853589372773095951377555545171) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 157411709023364209800078538581832197485) .empty) (.branch (.leaf16 156087671420765234347581416047022730307) .empty))))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 188025510964994732372918357265927130197) .empty) (.branch (.leaf16 123968284052932407115025969605236243268) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 166674460494038763316919186590900444237) .empty) (.branch (.leaf16 134685021873370319860188894721082149700) .empty)))))))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 144082919542290505819776233242143579245) .empty) .empty) (.branch .empty (.branch (.leaf16 154581597933666828858294231963846006093) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 133319470693749931214054680595550989659) .empty)) (.branch (.branch (.leaf16 124139812378571207233590538397813589341) .empty) .empty)))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 102789248692873403834622540603094488397) .empty) .empty) (.branch .empty (.branch (.leaf16 112051659239215570478201095113267242315) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 154498360192304080408882686529283251533) .empty)) (.branch (.branch (.leaf16 144083244699640643185037642538005916781) .empty) .empty)))))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 80150001384431820109022678228016968200) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 133444063552744512599088716279700542530) .empty)) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 122851777963838396625922875906247644218) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 68140035495571998005533857827480945690) .empty)) .empty))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 68140035496189806323170951466447099187) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 100082885409011120180292419929582029635) .empty))))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 89407684688661930087494964750251674435) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 101417650037481324238347311737194959914) .empty))))) .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 101417489751471170681454940597265251387) .empty)) .empty) (.branch (.branch (.branch (.leaf16 166639413190917715467604680027787189341) .empty) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 134736642581565129413921009719229242708) .empty)) .empty) (.branch (.branch (.branch (.leaf16 145235304414264030137997636379783490653) .empty) .empty) .empty))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 102788437314414975887903526163681403988) .empty))) (.branch .empty (.branch (.branch (.leaf16 113505341915426529587315300842982882133) .empty) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80019707192536625756507137513449870412) .empty))) (.branch .empty (.branch (.branch (.leaf16 134648535093592222842291990741866214485) .empty) .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 90741963086143331334767091893359747600) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 112217791104437521485371765283438740530) .empty))))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 112176090475253958716341905471119318066) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 78857099107165815930276794454052721706) .empty)))))))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 78732483975432024624291540320105741115) .empty))) (.branch (.branch .empty (.branch (.leaf16 112009611739202620206874525954559728690) .empty)) .empty))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 78731997200386906960548858227465211195) .empty))) (.branch (.branch .empty (.branch (.leaf16 78731997202254650126961119159903279931) .empty)) .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 122643438320020792673290944616490742827) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 166680789942800711588482613614705599589) .empty) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 145329253327850396987583424339500029276) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 134559941434358707370163506530867770453) .empty) .empty))))))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 90695394683597019157256736562927125588) .empty))) (.branch (.branch (.branch (.leaf16 113380724270416990885327989061833681997) .empty) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 92113236601185070128975744597435374692) .empty))) (.branch (.branch (.branch (.leaf16 113422588416602739876244727053322306405) .empty) .empty) .empty))) .empty)))
                .empty))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 177479955475567932764746412133619359059) .empty) (.branch (.leaf16 134737109641174768289580893931620226141) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 124061238243977404863002422166064743509)) (.branch .empty (.leaf16 134778159963164537675307587318860500307)))))))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 112092690469662469782427404351316441906) .empty) (.branch (.leaf16 134653889716556812093277915542403236692) .empty)) .empty)) .empty)
                      (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 101417488325354536385124939448763309148)) (.branch .empty (.leaf16 101375584944175272521707069606532570204))))) .empty)))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 133402689346415849276694876405589367899) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 56264951042967938785191616088722140220))))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 145360548372515555265398998804330667109) .empty)) (.branch (.branch .empty (.leaf16 90825526613720199662116291717373449540)) .empty)))))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 101501214263227208756600199283021724714) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 133527142840298125817852639597478833251))))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 90830902170600393260716388276502355268) .empty)) (.branch (.branch .empty (.leaf16 134856023499470408206177943446738453333)) .empty))) .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 112093014990692008581719931731881243187) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 113469319806356456642014493663419519836) .empty)) .empty))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 177521493852912091464343164820145328973) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 134653362207422320494651664364829688925) .empty)) .empty)) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 102752070958969263042513774686821440604)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 90782995037064350490426300548235680860)))))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 134695409638340243453046939730501649493)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 134777997706353954764167531719488721749))))) .empty) .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68306677199300515526002872551887551249) .empty)) .empty) (.branch (.branch (.branch (.leaf16 124144843777576219016015285020935415116) .empty) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 124227920514634729297597789219011779916) .empty)) .empty) (.branch (.branch (.branch (.leaf16 68223599179119412592790663522600827690) .empty) .empty) .empty)) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80150001387207627313354882831714901052)))) (.branch .empty (.branch (.branch .empty (.leaf16 111999856533698965795719273591346977612)) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 112129155619524847854410629994903716436)))) (.branch .empty (.branch (.branch .empty (.leaf16 80191540472353675046294651315038737468)) .empty))) .empty))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 90867066422142234883853910021942555691) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 154753251764153529642609204767747236949)))))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 133402689346435154162724182339035100245) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 78737372117872233298995448187937645636))))) .empty)))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 113292758810956507531197787480512488533)))) (.branch (.branch .empty (.branch (.leaf16 90830578288338281694774404628239701324) .empty)) .empty))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 101381486498643371899173305467320685628)))) (.branch (.branch .empty (.branch (.leaf16 124055883771974891219793522576624208733) .empty)) .empty)) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 90695721803980307858340786614660836139) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 101423006564377336563031631996825916492)) .empty)))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 89662436437970521733246919108079148381) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 101288471925011668184702448210933859412)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 111962844295044617430147514760550896724)))) (.branch (.branch (.branch (.leaf16 175766961948041163459414409683006676301) .empty) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 102705990029953714396929551621121404012)))) (.branch (.branch (.branch (.leaf16 89412879126827901237992389463680105267) .empty) .empty) .empty)) .empty) .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 144078072680500918843589009904271908197)) (.branch .empty (.leaf16 135027716624957956136600041422871419987))) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 113676666156448739013555673598143589443)) (.branch .empty (.leaf16 144119447530936991063440450771736620389)))))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 144082918111271596457699847881529576541)) (.branch .empty (.leaf16 68275707947960070626159338598491317333))))))
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 89584893619095570131802438807665861733)) (.branch .empty (.leaf16 165267163512831561350655017689327950933))) .empty)))))
                  .empty)
                .empty))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 133402709703061842379133380611444860269)) .empty) (.branch (.branch .empty (.leaf16 113634963625789275700429490759663440981)) .empty))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 133448933319240410641025799355009688667))) (.branch .empty (.branch .empty (.leaf16 154591618691527006231378083311834717013))))) .empty))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 113593751032163899432217371278857552981))) (.branch .empty (.branch .empty (.leaf16 133444248080425343893001410164267183469))))) .empty)
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 143999656989805747893634552951505505093)) .empty) (.branch (.branch .empty (.leaf16 112139745739191699003190933232992212043)) .empty))) .empty))))
                .empty)
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68233701086761254559540446330038727459) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 122768560499285432023166418786249366620))) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 122815432517158729925105484180085298260) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 47044080299789013839582126699307093052))) .empty)))))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 78825986046813173553710186219390057259) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 101459191093398900421990306668226565204)) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 101459352090306888088993484022631124044) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 66940800236261120750182026367865738308)) .empty))) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 101417306496720352351419276828144247099) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 89450059336611889076502168559628405861)) .empty) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 101500911307113083915282447656764591180) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 112170391580814756871444712600677661284)) .empty) .empty)))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 113546858108886313692499557795229879388) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 101282309934815477481525430501319138124))))) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 89449246128511073349190503650546625075) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 144118756497323140028567678023926371421))))) .empty) .empty)))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 90866398291007928373777984683462301995) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 100125096520438484873120999484638446693)))))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 112176436538906243655628446831598130260) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 101577943093844966212022741803643187804)))))) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 99999829815669914457973242084305613371) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 165427779909191481432830625087903059021)) .empty) .empty)) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 102954733506615904903219120920908285036) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 122591332720276449823056864210147101516)) .empty) .empty)) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 78825825047749594998648260369484294955) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 101459212561445462919146553437949027428)) .empty)))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 101464546840742104913275048930136837220) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 68228489852198111826378690305921408068)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 90742614896247292851831968154802472004) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 77616487727292462150016386529231653964))) .empty)) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 89501349016814900448237879812473172787) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 90908606764996866369946625801034417220))) .empty)) .empty) .empty)))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 134778159326853648149561645274513036627)) (.branch .empty (.leaf16 134736601223882803631417631995624969309))) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 166846294407352166821421603208871304539) .empty) (.branch (.leaf16 134737435432321077767460685003458561101) .empty))))))
                    (.branch
                      (.branch (.branch .empty (.branch .empty (.branch (.branch (.leaf16 112176091735476805371489227636052603698) .empty) (.branch (.leaf16 134695104840531741701299827167425020756) .empty)))) .empty)
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 101417123955364036665324860116523375692)) (.branch .empty (.leaf16 101459026697747010632443640586801794140))) .empty)) .empty)))
                  .empty)
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 133443903199925647772760202022161245275)) .empty) (.branch (.branch (.leaf16 90908765783685096109516494967944793122) .empty) .empty))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 145406933611610567944293540314772427621))) (.branch .empty (.branch (.leaf16 101506101613674766863540233644371434828) .empty)))) .empty))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 80191539759271122915352914837576176956))) (.branch .empty (.branch (.leaf16 124009985320613962201860537343252589661) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 66816022144258485505675071689742120004)) .empty) (.branch (.branch (.leaf16 144078214580665546281925853672215702619) .empty) .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 101412297372588261102179863061269658427) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 122773407364420031611578356284802751580))) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 110929759854461030831607396960343184741) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 111963510376459888359105324591375074396))) .empty)) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 113422567500037719246414152323294323812)) .empty)) (.branch .empty (.branch (.branch (.leaf16 110680364802604873473065678867754271547) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101328695815182772916949176443517750364)) .empty)) (.branch .empty (.branch (.branch (.leaf16 154582066249160631348113688305023081821) .empty) .empty))))))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 80316643087842347822025290136364006451) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 144077888152860062991349745860496612445)) .empty) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 154753088240040479376993150886851404893) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 68145085261305845084032386505041009724)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 90830576386542011269346832181237662772)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 113504974293669702707197125881041275741) .empty)))) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124009497903996704955719765293593224285)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 69604629722283769110248941368322645316) .empty))))) .empty)))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 122643438320020792670991821925426405931) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 134736642581574644650351878683011400524) .empty))))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 156211981754348558139437521471398495069) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 124019213088783377782536150601548184661) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124103124046948575682311694029828080733)) .empty)) (.branch (.branch (.branch .empty (.leaf16 113427110128471024817686945601413202765)) .empty) .empty)) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 92159622479398098691970857824993692772)) .empty)) (.branch (.branch (.branch .empty (.leaf16 80107955949315063607135511959534068812)) .empty) .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 78981715658176224671663713523335899929) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 145454030716362167636468429707194756444) .empty) .empty)))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 134820044485555604418812053006221401428) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 78898638274315720156844155597351498546) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101495008407294260903906332854774870604)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 90783826702541708270618476858545824844))) .empty)) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 90867064993840014117125734000934278212)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 111999532646504474074964350537121811284))) .empty))) .empty)))
                .empty)))))))
  (.branch
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 157328468741758171996051902992528266613) (.leaf16 166638093487414634960126115196364416075)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 157370007755403511184058474146994412909) (.leaf16 166679794121540362054321640379071095883)) .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 177349985730754668994738225122778567765) (.leaf16 113334460084186909238711271933622895428)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 166716161764475342011507751048349766741) (.leaf16 124009822422858634764396960036887479116)) .empty)))))
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 69516014522564774386680627493151058432)) .empty) (.branch (.branch .empty (.leaf16 122851777958867255564293947665079356474)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 57506048636808350012462393827255473451)) .empty) (.branch (.branch .empty (.leaf16 89407522431562334235197844802082394947)) .empty))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 122810077329683655016332224895598222394)) .empty) (.branch (.branch .empty (.leaf16 57506048638676055400444662858113109026)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 89407846950414601748071197680255845187)) .empty) (.branch (.branch .empty (.leaf16 90783664443274550150215118780126481442)) .empty))) .empty))))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 101417489753956684239500333085092363315)) .empty) (.branch (.branch (.leaf16 177314776168366463338617226422866629717) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 102788275057614026752534434348672509012)) .empty) (.branch (.branch (.leaf16 124097626875497829468102182217431397213) .empty) .empty))))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 124102818617771316285039033039308152148)) .empty) (.branch (.branch (.leaf16 145235466671065017199293831155019965533) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 90653694051927715695419452950272822356)) .empty) (.branch (.branch (.leaf16 124056249499715003587007797671018329173) .empty) .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 154716742874744532688894240741489204341) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 165173884161388690892658789477222407501)) .empty)))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 122727184470989462815729806502952463699)) .empty)) (.branch .empty (.branch (.branch (.leaf16 113464611665360682361279898385787407701) .empty) .empty))))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 102830787699081393157557783205195828565) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 122685483203009383608238245166328339787)) .empty)))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 165173884161388728818588135441438563653)) .empty)) (.branch .empty (.branch (.branch (.leaf16 144124620812746503180492532252064179309) .empty) .empty))))))))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 90783501461021281362930974279961551376)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 112217953363714313067379507124230702130)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 112051150116556450313604656495238339634)) .empty)) (.branch (.branch (.branch .empty (.leaf16 89366308575546360906546764989008134979)) .empty) .empty)))))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 122768538957281584920318080769818647610)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 78815560732307208863958123862517632034)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 78773535577132638081049835114866103099)) .empty)) (.branch (.branch (.branch .empty (.leaf16 78773535577740737214278732370971284795)) .empty) .empty))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 112051314354061311336269020767290276907)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 177314451649812880764906595552335717477) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 113422424904562136645646736435517813829) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 90695232421844309864743863121268196436)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 134736805477152810374679453601167531356)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 134601642702319481542896618413234615373) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 124097788500949396345134335691324146525) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 92154774976063058083068981778571351132)) .empty) .empty)) .empty)))))
              .empty)))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 154670357640562584802181653371609701741) (.leaf16 124352191393184063356928202442551944267)))) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 113676829049550906119391411098724164675) (.leaf16 154753434390308775967013361164373747053)))))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 154675040809580515639419199273748485213) (.leaf16 78868155798657657239063300506371058773)))))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 78909692905875335927010048125294177373) (.leaf16 154674878552779566504624316445588542557)))) .empty)))
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 57599876484171038050561795969275605787)) .empty) (.branch .empty (.branch .empty (.leaf16 112134735896704886920746946020431389780)))) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 68191999184946127831368144314976385827) .empty) .empty) (.branch .empty (.branch (.leaf16 101500891091242865694477930499408677964) .empty)))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 112140070176001415282934208126273213524)) .empty) (.branch .empty (.branch .empty (.leaf16 57636365254898881861522682353594158132)))) .empty)))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 101417652087501528884163080591633042508) .empty) .empty) (.branch .empty (.branch (.leaf16 56265437261278581551181062893548622908) .empty))))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 101417306494234838497647257812485742899)) .empty) (.branch .empty (.branch (.leaf16 100042182666260594372145431264500206701) .empty))) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 113505481356993684092149244138815769692) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 111874594894867396623271392406437385044)))))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 112093359791626261604960500729415750740)) .empty) (.branch .empty (.branch (.leaf16 112128853205946440472063318190640085604) .empty))) .empty)))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 100041531086096859523781587957056219707) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 154711042088734188390767647531815228501))))) .empty) .empty))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 143994832403846679124362632500638147957) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 113635125882590262466001310772924599381) .empty))))
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 122815270975927023345410540606885026899)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 154633318694313060403174942334138012493))))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 103001302547641012557048295280645852245)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 144078234939797128944150524946260192629)))))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 154633318694322731809729607602081715013) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 112181121857259066415358143939175863379) .empty)))))
                      .empty)))
                .empty)
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 90825021541600850259131818089922109747)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 100125258145890013972946151032106077293)))))))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 154794117570829854294359147966428959821) .empty))) (.branch (.branch (.branch (.leaf16 99999992077412914416844661597518115387) .empty) .empty) .empty)) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 112176274282095660745636817899207545940)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 90944280753007534552267751736698747484))))) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 111957671010798071827045086200799187796) .empty))) (.branch (.branch (.branch (.leaf16 102954733509101494020283430219800136804) .empty) .empty) .empty))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 78825825047749594999226981752054166315)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 112134737161869935515698256626183332964) .empty))))))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 77616325470491550794153375488686183500)))) (.branch (.branch (.branch (.leaf16 101417976603569560415472412874170451020) .empty) .empty) .empty))) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 101464383950125526923927142383958119516)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 57594828145185980577036993463525856324) .empty)))) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 90867068390118916342940186145213140036)))) (.branch (.branch (.branch (.leaf16 89501349016814900596390553784719457075) .empty) .empty) .empty)) .empty) .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 177521494484271220537806436087527396699) (.leaf16 145412471982322373893263133666552532053)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 124102939511938179183885947356050637901) (.leaf16 134819860597309645510273431854353503579)))))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 122768215703902533454607014972611115834) (.leaf16 124061442502179824043458262293089700692)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 112092851300337151436563333826133382244) (.leaf16 112051108908308198700198118040358708308))))))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 101417489756442235722903105691446946355)) .empty) (.branch (.branch .empty (.leaf16 124102980877048064885559146906189122388)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 102752070961445105489147903486430303316))) (.branch .empty (.branch .empty (.leaf16 80107794318902027534472827455310947412))))) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 166887506991054792705845296280697588565)) .empty) (.branch (.branch .empty (.leaf16 134694738325489687906814380301972423773)) .empty)) .empty) .empty) .empty)
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 124061748567648635060777646532356424781))) (.branch .empty (.branch .empty (.leaf16 124102635365206349160483031388783397717))))) .empty) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 57714228717253508581256386730989400841)) .empty) (.branch (.branch (.leaf16 134778667110039879365184385210747544908) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 69516014527826133223140253283139738676))) (.branch .empty (.branch (.leaf16 122675055981754151110412457284437431116) .empty)))))))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 134820205474705991252459819364193228108)) .empty) (.branch (.branch (.leaf16 78898799897301078214286252300541573922) .empty) .empty)) .empty) .empty) .empty)
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 112170532371417515234267006799235988044))) (.branch .empty (.branch (.leaf16 90825526066570044834971865018563056708) .empty))))) .empty))))
              .empty))
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 144077888794470996959458192647372168291) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 66857398896141367994033050473384928324)))))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 134685023774567038305855991032573025381)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 90867064988578807023582858692303605060) .empty)))))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 101459513629082100921634346020154129450) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 144119428434185092038131693364630547555)))))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101506264509262485306350983655074913604)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 124180499535356825134797973350226084701) .empty)))))
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 90908767056287342717671327856363584563)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 154753413389595387335298735560287609949)))))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80196915949976692482230030570206088524)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 102658934847153022994603711597692808285))) .empty)))))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 144077888794480592512422505404540677205)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 78695995365979565772718040264042898500)))))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124055884405800191186332018901126501221)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 101423024873511688446130913028582165564))) .empty))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 101329383510982767996275732233412225843)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 101464382679968785970120014875413204044) .empty))))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 165132976353844136483274560498150169941) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 101328858703323470533733599429913693260))) .empty)) .empty)))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 89703813184921062436017379933361034589)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 101246771922206346906382355164533245004) .empty))))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 89412879760653163720174962095963124531) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 113381190745649791048937053116206181484))) .empty)) .empty) .empty)))))))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 145411821670147692337491625563420644699) (.leaf16 134736763480683714987280651866488982621)))) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 156254008813465276159004041182775108955) (.leaf16 145371096503012686307303930791280198741)) .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 122768215698950773297465493873014614842) (.leaf16 124061442502179824044039226645020494676)) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 112051110180910559086717458541637362772) (.leaf16 112092851295375719872860374501326869604)))) .empty))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 101370758361409168660838860712528917299)) .empty) (.branch .empty (.branch .empty (.leaf16 112098206648733664144485425862146808916)))) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 113381190748135380312998854252471020636) .empty)) (.branch (.branch (.leaf16 100088242104286320810714261568057129779) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 100337474894399440136881252797715862877)) .empty) (.branch .empty (.branch .empty (.leaf16 111963510376459850433178221631013276764)))) .empty)) .empty)
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 90694872480243194415134051167155473492) .empty)) (.branch (.branch (.leaf16 154540528508108019213575091006504461653) .empty) .empty)))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 69641117851107023478655004226956835891)) .empty) (.branch .empty (.branch (.leaf16 154670336001072098414273935364264846429) .empty))) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 80155376936010945728508935279684633644) .empty)) (.branch (.branch .empty (.leaf16 113463597541777035327340749076574786405)) .empty)))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 144077888789528794428772908162065656917)) .empty) (.branch .empty (.branch (.leaf16 57511424188118976022301826698466059332) .empty))) .empty)) .empty)
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 113334297822116219526911880852151168093) .empty)) (.branch (.branch .empty (.leaf16 80238454322388396207594107394875809100)) .empty))) .empty)))))))
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 144077888789180661703174413161420581987) .empty))) (.branch .empty (.branch (.branch (.leaf16 90908604155748053452224663484498723882) .empty) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 145406933611600896685312836501182892893)))) (.branch .empty (.branch (.branch .empty (.leaf16 101506102249975909129145661647100929356)) .empty))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80233241024775284561063949241255550276)))) (.branch .empty (.branch (.branch .empty (.leaf16 134643809284417446738454613225938052181)) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 66815859887447827037819708081293784132) .empty))) (.branch .empty (.branch (.branch (.leaf16 144078214580675180057701329886658716771) .empty) .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 122643438322506344156695969057152967219)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 124061279606592067525419317444799185748)) .empty)))))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 124060772471765069004464013181806461781) .empty))) (.branch (.branch .empty (.branch (.leaf16 113427924601369308225121142605430867029) .empty)) .empty)) .empty) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 156253683024785136981600047245896731477)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 113385388491144997284289356155990586453)) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80066255315160284219187215740439913548) .empty))) (.branch (.branch .empty (.branch (.leaf16 102751746442881737876930079709583922276) .empty)) .empty))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 78981877917453053885605826415331322649)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 134820369006883827566388258257836010836) .empty) .empty)))))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 90742450584484087821721221802835598404)))) (.branch (.branch .empty (.branch (.leaf16 112170532371407843975286302951287239236) .empty)) .empty))) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 134778667733663012745546267380177263956)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 78898799897301078510006105870837164850) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 122675057244452991034507358308879453012)))) (.branch (.branch .empty (.branch (.leaf16 90825526618981444534588778183486889028) .empty)) .empty)) .empty)))))
              .empty)))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 146736346045915424002555681939459497317) .empty) (.branch .empty (.leaf16 145412146825302306947826836008215538771))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 157411709023354500762161468245947012453) .empty) (.branch .empty (.leaf16 156087671425717032431809734706562624595)))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 188025510960062353102974941969267842141) .empty) (.branch .empty (.leaf16 124009498543062656165035627477051132748))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 177391686996258906198315237240730311773) .empty) (.branch .empty (.leaf16 134685023141011173125152844201164294996)))) .empty) .empty))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 90742125347905749959763985397497080336))) (.branch .empty (.branch .empty (.leaf16 122768538320960948413436403391741054010)))) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 89449060811372663827876569286113975099))) (.branch .empty (.branch .empty (.leaf16 78732159459663736174488719388231163195))))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 101375950668501302777843344486549969970))) (.branch .empty (.branch .empty (.leaf16 78732159451926605745275339715588606779))))) .empty))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 112176414993807541732778932894678928434))) (.branch .empty (.branch .empty (.leaf16 68223275135925095163432684334945160234)))) .empty) .empty))))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 122643438315049765556047220543909409843))) (.branch (.branch (.leaf16 155963887954182466976671825021299811413) .empty) .empty)) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 113505665797669298487717438232992170853) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 92113236596233309971834223566691523684)))))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 123973009861808658655484504549485669453) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 69427745483368421854304682855725026372)))))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134695429356609600513567749756640515404))) (.branch (.branch (.leaf16 134559779177557720456441264345307706453) .empty) .empty)) .empty) .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80066924634695262865808765113794703880))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 133443739034190853877214010317781357634))) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 101334574555376024411408642956930077738)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 68056958738696700280347063119248575283)))))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 100082885408991701660587985785460579139)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 68056958741482070257842973665484168499)))))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 101584128766105022510375279147263743018))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 68181573870430604924852775985737389098))) .empty))) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 111967913083285582110012323062223612987))) .empty) (.branch (.branch (.branch (.leaf16 156005589224619045671260389478749133917) .empty) .empty) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 134606672200170247720457177817790768213) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80019869451813454971027962923067921484))))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 102871680205948151738877475457670593373) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 102705360564658999979717051870128923740))))) .empty))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 134653728091124744198341747423034690900))) .empty) (.branch (.branch (.branch (.leaf16 123884416205051061189592273408159935573) .empty) .empty) .empty))) .empty)))))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 133361008439744632394323526543981962579)))) (.branch (.branch (.branch (.leaf16 113505826157986229861416606967048983893) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 133449420733361316200652012751073143909) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 143947937491829417757455985137658586445))) .empty)) .empty)))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 143947937491829379831526639173442430293)))) (.branch (.branch (.branch (.leaf16 133490796212641876083145123187296396389) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 124139812383542348278502122521743873373) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 133402546814622544495405132597082484059))) .empty)) .empty))
                    .empty))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 177438417103175496443933508881379775827) .empty) (.branch .empty (.leaf16 134737272536752739620968996692923470941))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124061075987176493507139402295200730197)) (.branch (.leaf16 124144172465005945534902621199319453003) .empty))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 101542267137848020427359702671037840170) .empty) (.branch .empty (.leaf16 134653728722454702881422760330782391116))) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 90783501465973155631124934385114831956)) (.branch (.leaf16 90741598718638383875511226047650944092) .empty))) .empty)))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 90908767056287380644751361117425251379))) (.branch .empty (.branch (.leaf16 133485441572318008388705149680922940501) .empty))) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 102829449061905519555163958677315797853))) (.branch .empty (.branch (.leaf16 101464239363661317793033850383372670012) .empty)))))))
                  (.branch
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 90872116660730642605871717085682685268))) (.branch .empty (.branch (.leaf16 113333973301106099098599165287013244005) .empty)))) .empty))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 154753414028711022558130001046526522461))) (.branch .empty (.branch (.leaf16 68103385892325748508379795812873163852) .empty))) .empty))))))
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 90737260181334137964501194175932347187))) (.branch (.branch .empty (.leaf16 112139907916703996829699480637509227604)) .empty)) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 100087916318082099786541787195141929787) .empty) .empty) (.branch .empty (.branch (.leaf16 102789067416001161312310446626358189164) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 175808499689093775593953006981525296469) .empty) .empty) (.branch .empty (.branch (.leaf16 112004382038582894535338504373352485972) .empty))))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 100254721395575650572808170708392500581))) (.branch (.branch .empty (.leaf16 101288471925011706110629551171295657044)) .empty)) .empty)))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 112093014985720905611464576565489447459))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 134778506113783389229508154198166164316))) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 124144172467472191838855348231095472973) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 134736785117649931186580095195450395733) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 90783319555637351729118499865937861724) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 81525960138589719032550142329125362780) .empty))))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 177438417103185281186709571660773348189))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 124019538238676784691256959854391346253))) .empty)) .empty) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68306677199300515526000603194380729105))) .empty) (.branch (.branch (.branch (.leaf16 134778505484578716786456558877657621844) .empty) .empty) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101459026150577588698127190109962132556)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 122721442483548003713401899819321213524) .empty)))))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101324494192551397970968896847801375564)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 80191539762056563267690323820891360316) .empty)))) .empty))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 145495730711421972338836997163994406228))) .empty) (.branch (.branch (.branch (.leaf16 89491248384270717759710179879757757226) .empty) .empty) .empty)) .empty) .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 122892994355465102333239162205585038419) .empty))) (.branch (.branch (.branch (.leaf16 80233565065503430194023679477179237402) .empty) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 134856023499480079465158647294687202141)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 90830576384396097122548220590831785284))) .empty)))))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 56265274291414497792311839401551096892) .empty))) (.branch (.branch (.branch (.leaf16 133402689343930297495840572294562079827) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 69516014522564888350667766817025772852)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 145360547109816715341304097779888645213))) .empty)) .empty))
                    .empty))
                .empty)))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 124102634726429213331363083626510828875)) (.branch (.leaf16 113427251389538112861318655259966719061) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 166804430246260248953386973927568594251) .empty) (.branch .empty (.leaf16 124062073091173472163778445268526255189)))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 101542267135372140348786690287065641770) .empty) (.branch .empty (.leaf16 134653728088619693582398000940215778124)))) .empty) .empty)
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 101375423321218928830933215737694999644)) (.branch (.leaf16 90741963088619325377971521028272446548) .empty)) .empty))))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 122685138954165938433037708449489365547))) (.branch .empty (.branch .empty (.leaf16 134736804843327391869368324736776227676)))) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 90741780549419690704480678020445918292)) .empty) (.branch (.branch .empty (.leaf16 92159622479407807583466914771207740516)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 124102472469618630421947915480514972493)) .empty) (.branch (.branch .empty (.leaf16 124102961151370604350923591268524837981)) .empty))) .empty) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 166846131511783904083492566596606251869))) (.branch .empty (.branch .empty (.leaf16 123977836970716010370373434664405449813)))) .empty) .empty) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 78898963422051274885831937333979198233))) (.branch (.branch (.leaf16 145370953332781043025044889895473868108) .empty) .empty)) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 111958318156354882507562972730486838084) .empty)) (.branch (.branch .empty (.leaf16 90867064993840089675561425864161514564)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 101417488409534610044213894454400279628) .empty)) (.branch (.branch .empty (.leaf16 122721442483538332454421196005731678796)) .empty)))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 145454192970369322572940480736257205596))) (.branch (.branch (.leaf16 89449710009402439286830088620837385002) .empty) .empty)) .empty) .empty) .empty))))))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80144811699306511612374623093080537915))) .empty) (.branch (.branch .empty (.branch (.leaf16 122773731882993032851423485834619542620) .empty)) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 165216051838415607056876430414692244821) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 101370395815502618416738956110594266204)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 110763440918516205863723304387827876667) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 92155243452207423593141791245886317668)) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 110888383105054028273672043572747328869))) .empty) (.branch (.branch .empty (.branch (.leaf16 90696023438013014714755674711145989204) .empty)) .empty)))))))
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80316643087842347822597256016413600827))) .empty) (.branch (.branch (.branch .empty (.leaf16 144077726527418205298660223864049261661)) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 90913492776331801347178014576165084500)))) (.branch .empty (.branch (.branch .empty (.leaf16 124009498532870244765699965569683643493)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 113504973659844402740658629522179769173)))) (.branch .empty (.branch (.branch .empty (.leaf16 90830577654192611203004771658705423412)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 154753414026244775959608081387247400029))) .empty) (.branch (.branch (.branch .empty (.leaf16 68144924269679616245893627734188121164)) .empty) .empty))))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 134685347661761530026610914086798191709)))) (.branch (.branch .empty (.branch (.leaf16 80150001384422186961017473848398662972) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 122727489895884783587702062562429135955) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 45589912584092192301589118314321572916)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 90908765783685096110667182230296874018) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 122851617603562801473908135905129161819)) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80196915311209228060817651919175898428)))) (.branch (.branch .empty (.branch (.leaf16 134814646747587412085302270490354930533) .empty)) .empty))))
                    .empty)))
              .empty)))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 144078234939787381685732637727751169381)) (.branch (.leaf16 135027716629909716294313537301689756755) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124352354286286230463335914791073836107)) (.branch (.leaf16 133485787086633295585729403307180713309) .empty))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 165350566046286825763697455465532578893)) (.branch (.leaf16 89543193616309553593095150666302446685) .empty))) .empty))
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 89584731359828412326153406993564785765)) (.branch (.leaf16 165350403789495548035459489670770285653) .empty)) .empty)) .empty))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 90866398291027195776602045425744812339))) (.branch .empty (.branch (.leaf16 78857773108909294001665587509325022301) .empty))) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 122591333354101712157082259270691216204)) .empty) (.branch (.branch (.leaf16 102954409626839306747748559544117380204) .empty) .empty))))))
                  (.branch
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 165427779909191481432832868091623197781)) .empty) (.branch (.branch (.leaf16 78773720891804763667638608827420717611) .empty) .empty))) .empty) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 90908462820143331033060679509327234116))) (.branch .empty (.branch (.leaf16 101577943093845003990952352995350426204) .empty))) .empty)) .empty))))
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 78825825050235184410281753499518839595))) (.branch (.branch .empty (.leaf16 112093036530210417092942348449695421540)) .empty)) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 90908282248919012464503338032926839884) .empty)) (.branch (.branch (.leaf16 89501349019300490007445325497824391987) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 77616487093476795368955295498786589772) .empty)) (.branch (.branch (.leaf16 90825691648469401577867715774285366340) .empty) .empty)))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 112139909181909053330643079849913896036))) (.branch (.branch .empty (.leaf16 68270028229542270821127842940707429436)) .empty)) .empty)) .empty)))
                .empty)))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68150299818471001110667869510449177379))) .empty) (.branch (.branch .empty (.branch (.leaf16 112051335264715889371157194806077447260) .empty)) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 66940962490586152027472016297200206916)) .empty)) (.branch .empty (.branch (.branch (.leaf16 80191705425398834498335907586430483516) .empty) .empty))))))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 101542267838183697506324291565780751444)) .empty)) (.branch .empty (.branch (.branch (.leaf16 78825823787536306560257488953438055211) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 122815433146032270028499677253004444764))) .empty) (.branch (.branch .empty (.branch (.leaf16 68311403713793933820299600292748743740) .empty)) .empty)) .empty)))))
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 101458520986860272658682499294315090235))) .empty) (.branch (.branch (.branch .empty (.leaf16 89450059336611889075925707841953676381)) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 165386079906386084595496145184387058781) .empty))) (.branch .empty (.branch (.branch (.leaf16 89448921605015326467027021607680551475) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 111915809387492906195170624892778601284) .empty))) (.branch .empty (.branch (.branch (.leaf16 113546858108866895320364555117690895460) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 101500911302170919606834100152774708300))) .empty) (.branch (.branch (.branch .empty (.leaf16 101536405355268272082560711874253171284)) .empty) .empty)) .empty))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 122810262488694450179164352484612005221) .empty))) (.branch (.branch .empty (.branch (.leaf16 113593751034639779658940814631355372637) .empty)) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 122856647093994390759302647631525534811)) .empty)) (.branch (.branch (.branch .empty (.leaf16 144041195998499288848692704412898777933)) .empty) .empty)))))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 124186035994711079540308669119602709597)) .empty)) (.branch (.branch (.branch .empty (.leaf16 133402709708023236165052886156830860653)) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 133407372032210290459484043415015742293) .empty))) (.branch (.branch .empty (.branch (.leaf16 133490632685734918247759999424707519579) .empty)) .empty))))
                    .empty))
                .empty)
              .empty)))))))


def nonZeroUnsignedToks : List P2Tok :=
  [⟨true, false, false, false, false⟩, ⟨false, true, false, false, false⟩, ⟨true, true, false, false, false⟩,
   ⟨false, false, true, false, false⟩, ⟨true, false, true, false, false⟩, ⟨false, true, true, false, false⟩,
   ⟨true, true, true, false, false⟩, ⟨false, false, false, true, false⟩, ⟨true, false, false, true, false⟩,
   ⟨false, true, false, true, false⟩, ⟨true, true, false, true, false⟩, ⟨false, false, true, true, false⟩,
   ⟨true, false, true, true, false⟩, ⟨false, true, true, true, false⟩, ⟨true, true, true, true, false⟩]

def allValidSympInTrie (root : Trie16) : Bool :=
  nonZeroUnsignedToks.all (fun u0 =>
    nonZeroUnsignedToks.all (fun u1 =>
      if tokSkew u0 u1 then true else
      nonZeroUnsignedToks.all (fun u2 =>
        if !(tokSkew u0 u2) || tokSkew u1 u2 then true else
        nonZeroUnsignedToks.all (fun u3 =>
          if tokSkew u0 u3 || !(tokSkew u1 u3) || tokSkew u2 u3 then true else
          (lookupTrie16 root (tok4SympBits ⟨u0, u1, u2, u3⟩)).isSome))))

theorem mem_nonZeroUnsignedToks (t : P2Tok) (h : tokNonZero t = true) :
    {t with sgn := false} ∈ nonZeroUnsignedToks := by
  rcases t with ⟨x0, x1, z0, z1, s⟩
  revert x0 x1 z0 z1 s h; decide

set_option maxHeartbeats 3200000 in
theorem carbon_helix_exact_qec_histograms :
    allValidSympInTrie chTrie16 = true ∧
    trieCountAll chTrie16 = 11520 ∧
    -- Signed Cl_2 / U(1) QEC-cycle cost histogram (sum = 11,520, max = 6):
    trieCountTier 0 chTrie16 = 12 ∧
    trieCountTier 1 chTrie16 = 96 ∧
    trieCountTier 2 chTrie16 = 504 ∧
    trieCountTier 3 chTrie16 = 2160 ∧
    trieCountTier 4 chTrie16 = 5724 ∧
    trieCountTier 5 chTrie16 = 2988 ∧
    trieCountTier 6 chTrie16 = 36 ∧
    -- Unsigned Sp_4(F_2) QEC-cycle cost histogram (sum = 720, max = 4, matching Appendix B):
    trieCountUnsignedTier 0 chTrie16 = 12 ∧
    trieCountUnsignedTier 1 chTrie16 = 96 ∧
    trieCountUnsignedTier 2 chTrie16 = 252 ∧
    trieCountUnsignedTier 3 chTrie16 = 324 ∧
    trieCountUnsignedTier 4 chTrie16 = 36 := by
  decide

def stepTrie16 (tr : Trie16) (b : Bool) : Trie16 :=
  match tr, b with
  | .branch l _, false => l
  | .branch _ r, true  => r
  | _, _ => .empty

def subTrie4 (tr : Trie16) (b0 b1 b2 b3 : Bool) : Trie16 :=
  stepTrie16 (stepTrie16 (stepTrie16 (stepTrie16 tr b0) b1) b2) b3

def noEarlyLeaf : Nat → Trie16 → Bool
  | 0, _ => true
  | _ + 1, .empty => true
  | _ + 1, .leaf16 _ => false
  | k + 1, .branch l r => noEarlyLeaf k l && noEarlyLeaf k r

theorem verifyTrie16_split1 (k : Nat) (root node : Trie16) (rev : List Bool)
    (hno : noEarlyLeaf (k + 1) node = true)
    (hF : verifyTrie16 root (stepTrie16 node false) (false :: rev) = true)
    (hT : verifyTrie16 root (stepTrie16 node true) (true :: rev) = true) :
    verifyTrie16 root node rev = true := by
  cases node with
  | empty => rfl
  | leaf16 _ => simp [noEarlyLeaf] at hno
  | branch l r =>
    simp only [verifyTrie16, Bool.and_eq_true]
    exact ⟨hF, hT⟩

theorem noEarlyLeaf_step (k : Nat) (node : Trie16) (b : Bool)
    (h : noEarlyLeaf (k + 1) node = true) :
    noEarlyLeaf k (stepTrie16 node b) = true := by
  cases node with
  | empty => cases b <;> cases k <;> rfl
  | leaf16 _ => simp [noEarlyLeaf] at h
  | branch l r =>
    simp only [noEarlyLeaf, Bool.and_eq_true] at h
    cases b with
    | false => exact h.1
    | true => exact h.2

theorem verifyTrie16_split4 (root node : Trie16)
    (hno : noEarlyLeaf 4 node = true)
    (hall : ∀ b0 b1 b2 b3 : Bool,
      verifyTrie16 root (subTrie4 node b0 b1 b2 b3) [b3, b2, b1, b0] = true) :
    verifyTrie16 root node [] = true := by
  have h1 : ∀ b0 : Bool, noEarlyLeaf 3 (stepTrie16 node b0) = true :=
    fun b0 => noEarlyLeaf_step 3 node b0 hno
  have h2 : ∀ b0 b1 : Bool, noEarlyLeaf 2 (stepTrie16 (stepTrie16 node b0) b1) = true :=
    fun b0 b1 => noEarlyLeaf_step 2 _ b1 (h1 b0)
  have h3 : ∀ b0 b1 b2 : Bool, noEarlyLeaf 1 (stepTrie16 (stepTrie16 (stepTrie16 node b0) b1) b2) = true :=
    fun b0 b1 b2 => noEarlyLeaf_step 1 _ b2 (h2 b0 b1)
  have hv3 : ∀ b0 b1 b2 : Bool,
      verifyTrie16 root (stepTrie16 (stepTrie16 (stepTrie16 node b0) b1) b2) [b2, b1, b0] = true :=
    fun b0 b1 b2 => verifyTrie16_split1 0 root _ [b2, b1, b0] (h3 b0 b1 b2)
      (hall b0 b1 b2 false) (hall b0 b1 b2 true)
  have hv2 : ∀ b0 b1 : Bool,
      verifyTrie16 root (stepTrie16 (stepTrie16 node b0) b1) [b1, b0] = true :=
    fun b0 b1 => verifyTrie16_split1 1 root _ [b1, b0] (h2 b0 b1)
      (hv3 b0 b1 false) (hv3 b0 b1 true)
  have hv1 : ∀ b0 : Bool,
      verifyTrie16 root (stepTrie16 node b0) [b0] = true :=
    fun b0 => verifyTrie16_split1 2 root _ [b0] (h1 b0)
      (hv2 b0 false) (hv2 b0 true)
  exact verifyTrie16_split1 3 root node [] hno (hv1 false) (hv1 true)

private theorem chTrie16_sub_0  : verifyTrie16 chTrie16 (subTrie4 chTrie16 false false false false) [false, false, false, false] = true := by decide
private theorem chTrie16_sub_1  : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  false false false) [false, false, false, true]  = true := by decide
private theorem chTrie16_sub_2  : verifyTrie16 chTrie16 (subTrie4 chTrie16 false true  false false) [false, false, true,  false] = true := by decide
private theorem chTrie16_sub_3  : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  true  false false) [false, false, true,  true]  = true := by decide
private theorem chTrie16_sub_4  : verifyTrie16 chTrie16 (subTrie4 chTrie16 false false true  false) [false, true,  false, false] = true := by decide
private theorem chTrie16_sub_5  : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  false true  false) [false, true,  false, true]  = true := by decide
private theorem chTrie16_sub_6  : verifyTrie16 chTrie16 (subTrie4 chTrie16 false true  true  false) [false, true,  true,  false] = true := by decide
private theorem chTrie16_sub_7  : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  true  true  false) [false, true,  true,  true]  = true := by decide
private theorem chTrie16_sub_8  : verifyTrie16 chTrie16 (subTrie4 chTrie16 false false false true)  [true,  false, false, false] = true := by decide
private theorem chTrie16_sub_9  : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  false false true)  [true,  false, false, true]  = true := by decide
private theorem chTrie16_sub_10 : verifyTrie16 chTrie16 (subTrie4 chTrie16 false true  false true)  [true,  false, true,  false] = true := by decide
private theorem chTrie16_sub_11 : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  true  false true)  [true,  false, true,  true]  = true := by decide
private theorem chTrie16_sub_12 : verifyTrie16 chTrie16 (subTrie4 chTrie16 false false true  true)  [true,  true,  false, false] = true := by decide
private theorem chTrie16_sub_13 : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  false true  true)  [true,  true,  false, true]  = true := by decide
private theorem chTrie16_sub_14 : verifyTrie16 chTrie16 (subTrie4 chTrie16 false true  true  true)  [true,  true,  true,  false] = true := by decide
private theorem chTrie16_sub_15 : verifyTrie16 chTrie16 (subTrie4 chTrie16 true  true  true  true)  [true,  true,  true,  true]  = true := by decide

theorem chTrie16_dijkstra_verified :
    verifyTrie16 chTrie16 chTrie16 [] = true := by
  have hno : noEarlyLeaf 4 chTrie16 = true := by decide
  apply verifyTrie16_split4 chTrie16 chTrie16 hno
  intro b0 b1 b2 b3
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3
  · exact chTrie16_sub_0
  · exact chTrie16_sub_8
  · exact chTrie16_sub_4
  · exact chTrie16_sub_12
  · exact chTrie16_sub_2
  · exact chTrie16_sub_10
  · exact chTrie16_sub_6
  · exact chTrie16_sub_14
  · exact chTrie16_sub_1
  · exact chTrie16_sub_9
  · exact chTrie16_sub_5
  · exact chTrie16_sub_13
  · exact chTrie16_sub_3
  · exact chTrie16_sub_11
  · exact chTrie16_sub_7
  · exact chTrie16_sub_15

theorem lookupTok4_complete (t : Tok4) (hv : ValidTok4 t = true) :
    ∃ tier depth : Nat, lookupTok4 chTrie16 t = some (tier, depth) := by
  have hall := carbon_helix_exact_qec_histograms.1
  rcases t with ⟨t0, t1, t2, t3⟩
  have hvt := hv
  simp only [ValidTok4, Bool.and_eq_true, Bool.not_eq_true'] at hvt
  rcases hvt with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s02⟩, s13⟩, s01⟩, s03⟩, s12⟩, s23⟩
  unfold allValidSympInTrie at hall
  rw [List.all_eq_true] at hall
  have m0 := hall _ (mem_nonZeroUnsignedToks t0 h0)
  rw [List.all_eq_true] at m0
  have m1 := m0 _ (mem_nonZeroUnsignedToks t1 h1)
  have hsk01 : tokSkew {t0 with sgn := false} {t1 with sgn := false} = false := s01
  rw [hsk01] at m1; simp only [Bool.false_eq_true, ↓reduceIte] at m1
  rw [List.all_eq_true] at m1
  have m2 := m1 _ (mem_nonZeroUnsignedToks t2 h2)
  have hsk02 : tokSkew {t0 with sgn := false} {t2 with sgn := false} = true := s02
  have hsk12 : tokSkew {t1 with sgn := false} {t2 with sgn := false} = false := s12
  rw [hsk02, hsk12] at m2; simp only [Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at m2
  rw [List.all_eq_true] at m2
  have m3 := m2 _ (mem_nonZeroUnsignedToks t3 h3)
  have hsk03 : tokSkew {t0 with sgn := false} {t3 with sgn := false} = false := s03
  have hsk13 : tokSkew {t1 with sgn := false} {t3 with sgn := false} = true := s13
  have hsk23 : tokSkew {t2 with sgn := false} {t3 with sgn := false} = false := s23
  rw [hsk03, hsk13, hsk23] at m3
  simp only [Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at m3
  change (lookupTrie16 chTrie16 (tok4SympBits ⟨t0, t1, t2, t3⟩)).isSome = true at m3
  unfold lookupTok4
  cases hpack : lookupTrie16 chTrie16 (tok4SympBits ⟨t0, t1, t2, t3⟩) with
  | none => rw [hpack] at m3; simp at m3
  | some packed =>
    let pair := unpackEntry16 packed (signIdx4 t0.sgn t1.sgn t2.sgn t3.sgn)
    exact ⟨pair.1, pair.2, rfl⟩

theorem lookupTok4_check (t : Tok4) (tier depth : Nat)
    (hlk : lookupTok4 chTrie16 t = some (tier, depth)) :
    checkOneTok4 chTrie16 t tier depth = true := by
  unfold lookupTok4 at hlk
  cases hpack : lookupTrie16 chTrie16 (tok4SympBits t) with
  | none => rw [hpack] at hlk; simp at hlk
  | some packed =>
    rw [hpack] at hlk
    simp only [Option.some.injEq] at hlk
    have hs := verifyTrie16_sound chTrie16 chTrie16 [] (tok4SympBits t) packed
      ⟨t.t0.sgn, t.t1.sgn, t.t2.sgn, t.t3.sgn⟩ chTrie16_dijkstra_verified hpack
    change match bits16AndSignsToTok4 (tok4SympBits t) t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn with
      | none => False
      | some t' =>
        let pair := unpackEntry16 packed (signIdx4 t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn)
        checkOneTok4 chTrie16 t' pair.1 pair.2 = true at hs
    rw [bits16AndSignsToTok4_tok4SympBits] at hs
    dsimp only at hs
    have h1 : tier = (unpackEntry16 packed (signIdx4 t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn)).1 :=
      (congrArg Prod.fst hlk).symm
    have h2 : depth = (unpackEntry16 packed (signIdx4 t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn)).2 :=
      (congrArg Prod.snd hlk).symm
    rw [h1, h2]
    exact hs

/-- **Global Bellman Lower-Bound Theorem**: No sequence `w : List CHGen` of Carbon-Helix native
    Clifford gadgets can synthesize `evalCH w` using fewer QEC cycles than its exact `chTrie16` tier! -/
theorem carbon_helix_optimal_qec_lower_bound (w : List CHGen) :
    ∃ tier depth : Nat,
      lookupTok4 chTrie16 (cl2ToTok4 (evalCH w)) = some (tier, depth) ∧
      tier ≤ qecCostWord w := by
  have aux : ∀ (l : List CHGen) (c : Cl2) (acc pt pd : Nat),
      ValidCl2 c = true →
      lookupTok4 chTrie16 (cl2ToTok4 c) = some (pt, pd) →
      pt ≤ acc →
      ∃ tier depth : Nat,
        lookupTok4 chTrie16 (cl2ToTok4 (l.foldl (fun a g => compCl2 a (chGenCl2 g)) c)) = some (tier, depth) ∧
        tier ≤ l.foldl (fun a g => a + chGenCost g) acc := by
    intro l
    induction l with
    | nil =>
      intro c acc pt pd _ hlk hle
      exact ⟨pt, pd, hlk, hle⟩
    | cons g rest ih =>
      intro c acc pt pd hvc hlk_p hle_p
      have hchk := lookupTok4_check _ pt pd hlk_p
      simp only [checkOneTok4, Bool.and_eq_true] at hchk
      have hall := hchk.2
      rw [List.all_eq_true] at hall
      have hmem : g ∈ allCHGens := by
        cases g with
        | cz => simp [allCHGens]
        | ss => simp [allCHGens]
        | aut a => cases a <;> simp [allCHGens]
      have hg := hall g hmem
      have hstep : cl2ToTok4 (compCl2 c (chGenCl2 g)) = stepTok4 g (cl2ToTok4 c) :=
        cl2ToTok4_comp_gen c g hvc
      cases hlk_n : lookupTok4 chTrie16 (stepTok4 g (cl2ToTok4 c)) with
      | none => rw [hlk_n] at hg; simp at hg
      | some np =>
        rw [hlk_n] at hg
        simp only [decide_eq_true_eq] at hg
        rw [← hstep] at hlk_n
        exact ih (compCl2 c (chGenCl2 g)) (acc + chGenCost g) np.1 np.2
          (compCl2_gen_valid c g hvc) hlk_n (by omega)
  have hid_v : ValidCl2 idCl2 = true := by decide
  have hid_lk : lookupTok4 chTrie16 (cl2ToTok4 idCl2) = some (0, 0) := by decide
  exact aux w idCl2 0 0 0 hid_v hid_lk (Nat.le_refl 0)

/-- **Constructive Reachability & Full `11,520` Signed Clifford Completeness Theorem**:
    Every element `c` of the `11,520`-element signed two-qubit Pauli-Clifford quotient `Cl_2 / U(1)`
    is synthesized cleanly (`evalCH w = c`, zero residual logical Pauli) by an explicit Carbon-Helix
    gadget word `w` achieving its exact optimal QEC-cycle tier `qecCostWord w = tier` and word length
    `w.length = depth ≤ 18`. -/
theorem carbon_helix_generates_all_11520_with_exact_qec_cost (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ (w : List CHGen) (tier depth : Nat),
      lookupTok4 chTrie16 (cl2ToTok4 c) = some (tier, depth) ∧
      evalCH w = c ∧
      qecCostWord w = tier ∧
      w.length = depth ∧
      depth ≤ 18 ∧
      (∀ w' : List CHGen, evalCH w' = c → tier ≤ qecCostWord w') := by
  have hvt := validTok4_cl2ToTok4 c hv
  rcases lookupTok4_complete (cl2ToTok4 c) hvt with ⟨tier, depth, hlk⟩
  have hreach : ∀ (d : Nat) (t : Tok4) (tr : Nat),
      lookupTok4 chTrie16 t = some (tr, d) →
      ∃ w : List CHGen, cl2ToTok4 (evalCH w) = t ∧ qecCostWord w = tr ∧ w.length = d ∧ d ≤ 18 := by
    intro d
    induction d with
    | zero =>
      intro t tr hlk0
      have hchk := lookupTok4_check t tr 0 hlk0
      simp only [checkOneTok4, Bool.and_eq_true, decide_eq_true_eq] at hchk
      rcases hchk with ⟨⟨⟨_, _⟩, hbase⟩, _⟩
      by_cases hid : t = idTok4
      · subst hid
        simp only [beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hbase
        rcases hbase with ⟨rfl, _⟩
        exact ⟨[], rfl, rfl, rfl, by omega⟩
      · have hne : (t == idTok4) = false := beq_false_of_ne hid
        rw [hne] at hbase
        simp at hbase
    | succ d' ih =>
      intro t tr hlkS
      have hchk := lookupTok4_check t tr (d' + 1) hlkS
      simp only [checkOneTok4, Bool.and_eq_true, decide_eq_true_eq] at hchk
      rcases hchk with ⟨⟨⟨hv_t, hd18⟩, hbase⟩, _⟩
      by_cases hid : t = idTok4
      · subst hid
        simp only [beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hbase
        omega
      · have hne : (t == idTok4) = false := beq_false_of_ne hid
        rw [hne] at hbase
        simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, List.any_eq_true] at hbase
        rcases hbase.2 with ⟨g, _, hg⟩
        cases hlk_p : lookupTok4 chTrie16 (stepTok4Inv g t) with
        | none => rw [hlk_p] at hg; simp at hg
        | some pp =>
          rcases pp with ⟨pt, pd⟩
          rw [hlk_p] at hg
          simp only [Bool.and_eq_true, beq_iff_eq] at hg
          have hpd : pd = d' := by omega
          subst hpd
          rcases ih (stepTok4Inv g t) pt hlk_p with ⟨w_prev, hev_p, hcost_p, hlen_p, _⟩
          refine ⟨w_prev ++ [g], ?_, ?_, ?_, hd18⟩
          · rw [evalCH_snoc, cl2ToTok4_comp_gen _ g (evalCH_valid w_prev), hev_p]
            exact (stepTok4_inv_cancel g t hv_t).1
          · rw [qecCostWord_snoc, hcost_p, hg.1]
          · simp [hlen_p]
  rcases hreach depth (cl2ToTok4 c) tier hlk with ⟨w, hev_tok, hcost, hlen, hd18⟩
  have hev_c : evalCH w = c := by
    rw [← tok4ToCl2_cl2ToTok4 (evalCH w) (evalCH_valid w), ← tok4ToCl2_cl2ToTok4 c hv, hev_tok]
  refine ⟨w, tier, depth, hlk, hev_c, hcost, hlen, hd18, ?_⟩
  intro w' hw'
  rcases carbon_helix_optimal_qec_lower_bound w' with ⟨t', d', hlk', hle'⟩
  rw [hw', hlk] at hlk'
  injection hlk' with hp
  have ht_eq : tier = t' := congrArg Prod.fst hp
  omega

def optQecCostCH (c : {x : Cl2 // ValidCl2 x = true}) : Nat :=
  match lookupTok4 chTrie16 (cl2ToTok4 c.1) with
  | some (tier, _) => tier
  | none => 0

/-- **Obelisk Fibre Non-Constancy of Carbon-Helix QEC-Cycle Cost**:
    Unlike `[[20, 2, 6]]` `C_4`-Helix (where optimal QEC-cycle cost was constant across every
    16-element symplectic fibre), on `[[60, 2, 12]]` Carbon-Helix even the optimal pure-gadget
    QEC-cycle cost function `optQecCostCH` fails to factor through the unsigned symplectic
    projection `sympRead` (`optQecCostCH chCZ_ZZ = 1 ≠ 3 = optQecCostCH idealCZ` on the same
    symplectic fibre), proved directly via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_carbon_helix_qec_cost_not_recoverable_from_symplectic :
    ¬ ∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Nat,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, costDecode ⟨sympRead c.1, c, rfl⟩ = optQecCostCH c := by
  have h1 : lookupTok4 chTrie16 (cl2ToTok4 idealCZ) = some (3, 3) := by decide
  have h2 : lookupTok4 chTrie16 (cl2ToTok4 chCZ_ZZ) = some (1, 1) := by decide
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hc := carbon_helix_cz_symplectic_collision
  let c1 : {x : Cl2 // ValidCl2 x = true} := ⟨idealCZ, hc.1⟩
  let c2 : {x : Cl2 // ValidCl2 x = true} := ⟨chCZ_ZZ, hc.2.1⟩
  have heq := hconst c1 c2 hc.2.2.1
  unfold optQecCostCH at heq
  dsimp only [c1, c2] at heq
  rw [h1, h2] at heq
  dsimp only at heq
  omega

/-! ## Section 9. Foundational Obelisk Unifications & Multi-Level Irreducibilities -/

theorem mul_scalar_left2 (dp : Fin 4) (u : Word 2) :
    Word.mul ⟨zeroMask 2, zeroMask 2, dp⟩ u = bump dp u := by
  apply extWord
  · exact xor_zero_left u.x
  · exact xor_zero_left u.z
  · simp only [Word.mul, bump, dot_zero_left, phase]
    exact (by decide : ∀ a b : Fin 4, a + b + 0 = b + a) dp u.p

theorem compCl2_pauli_left_eq (m : Fin 16) (c : Cl2) :
    compCl2 (pauliCl2 m) c =
      ⟨bump (phase (decide ((m.val &&& 1) ≠ 0))) c.x0,
       bump (phase (decide ((m.val &&& 2) ≠ 0))) c.x1,
       bump (phase (decide ((m.val &&& 4) ≠ 0))) c.z0,
       bump (phase (decide ((m.val &&& 8) ≠ 0))) c.z1⟩ := by
  have h0p (x : Fin 4) : (0 : Fin 4) + x = x := by revert x; decide
  dsimp only [compCl2, pauliCl2, evalCl2, bump, w2X0, w2X1, w2Z0, w2Z1, mkW2, mask2]
  simp only [↓reduceIte, Bool.false_eq_true, h0p, mul_scalar_left2]
  rfl

theorem bump_phase_props (b : Bool) (u : Word 2) :
    (isHermNonId2 u = true → isHermNonId2 (bump (phase b) u) = true) ∧
    wordNibble (bump (phase b) u) = wordNibble u ∧
    wordSignBit (bump (phase b) u) = (wordSignBit u ^^ b) ∧
    bump (phase b) (bump (phase b) u) = u := by
  rw [word2_eta u]
  exact (by decide :
    ∀ (b' : Bool) (x0 x1 z0 z1 : Bool) (p : Fin 4),
      (isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true → isHermNonId2 (bump (phase b') (mkW2 x0 x1 z0 z1 p)) = true) ∧
      wordNibble (bump (phase b') (mkW2 x0 x1 z0 z1 p)) = wordNibble (mkW2 x0 x1 z0 z1 p) ∧
      wordSignBit (bump (phase b') (mkW2 x0 x1 z0 z1 p)) = (wordSignBit (mkW2 x0 x1 z0 z1 p) ^^ b') ∧
      bump (phase b') (bump (phase b') (mkW2 x0 x1 z0 z1 p)) = mkW2 x0 x1 z0 z1 p)
    b (u.x 0) (u.x 1) (u.z 0) (u.z 1) u.p

theorem skew2_bump_phase (b1 b2 : Bool) (u v : Word 2) :
    skew2 (bump (phase b1) u) (bump (phase b2) v) = skew2 u v := rfl

theorem compCl2_pauli_left_valid (m : Fin 16) (c : Cl2) (hc : ValidCl2 c = true) :
    ValidCl2 (compCl2 (pauliCl2 m) c) = true := by
  rw [compCl2_pauli_left_eq]
  simp only [ValidCl2, Bool.and_eq_true] at hc ⊢
  rcases hc with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨(bump_phase_props _ c.x0).1 h0,
                  (bump_phase_props _ c.x1).1 h1⟩,
                 (bump_phase_props _ c.z0).1 h2⟩,
                (bump_phase_props _ c.z1).1 h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩

theorem sympRead_compCl2_pauli_left (m : Fin 16) (c : Cl2) :
    sympRead (compCl2 (pauliCl2 m) c) = sympRead c := by
  rw [compCl2_pauli_left_eq]; rfl

theorem tok4SympBits_compCl2_pauli_left (m : Fin 16) (c : Cl2) :
    tok4SympBits (cl2ToTok4 (compCl2 (pauliCl2 m) c)) = tok4SympBits (cl2ToTok4 c) := by
  rw [compCl2_pauli_left_eq]; rfl

theorem compCl2_pauli_left_invol (m : Fin 16) (c : Cl2) :
    compCl2 (pauliCl2 m) (compCl2 (pauliCl2 m) c) = c := by
  rw [compCl2_pauli_left_eq, compCl2_pauli_left_eq]
  cases c with
  | mk x0 x1 z0 z1 =>
    dsimp only
    rw [(bump_phase_props _ x0).2.2.2, (bump_phase_props _ x1).2.2.2,
        (bump_phase_props _ z0).2.2.2, (bump_phase_props _ z1).2.2.2]

def xorFin16 (a b : Fin 16) : Fin 16 :=
  packBits4
    (decide ((a.val &&& 1) ≠ 0) ^^ decide ((b.val &&& 1) ≠ 0))
    (decide ((a.val &&& 2) ≠ 0) ^^ decide ((b.val &&& 2) ≠ 0))
    (decide ((a.val &&& 4) ≠ 0) ^^ decide ((b.val &&& 4) ≠ 0))
    (decide ((a.val &&& 8) ≠ 0) ^^ decide ((b.val &&& 8) ≠ 0))

theorem signRead_compCl2_pauli_left (m : Fin 16) (c : Cl2) :
    signRead (compCl2 (pauliCl2 m) c) = xorFin16 (signRead c) m := by
  rw [compCl2_pauli_left_eq]
  dsimp only [signRead, xorFin16]
  have hs := signRead_bits (wordSignBit c.x0) (wordSignBit c.x1) (wordSignBit c.z0) (wordSignBit c.z1)
  rw [(bump_phase_props _ c.x0).2.2.1, (bump_phase_props _ c.x1).2.2.1,
      (bump_phase_props _ c.z0).2.2.1, (bump_phase_props _ c.z1).2.2.1,
      hs.1, hs.2.1, hs.2.2.1, hs.2.2.2]

theorem xorFin16_cancel_left (a b : Fin 16) : xorFin16 a (xorFin16 a b) = b := by
  revert a b; decide

theorem same_symp_eq_pauli_left (u v : Cl2) (hu : ValidCl2 u = true) (hv : ValidCl2 v = true)
    (hs : sympRead u = sympRead v) :
    v = compCl2 (pauliCl2 (xorFin16 (signRead u) (signRead v))) u := by
  let m := xorFin16 (signRead u) (signRead v)
  let w := compCl2 (pauliCl2 m) u
  have hw_v : ValidCl2 w = true := compCl2_pauli_left_valid m u hu
  have hw_symp : sympRead w = sympRead v := by
    dsimp only [w]; rw [sympRead_compCl2_pauli_left, hs]
  have hw_sign : signRead w = signRead v := by
    dsimp only [w, m]; rw [signRead_compCl2_pauli_left, xorFin16_cancel_left]
  calc
    v = decodeValidCl2 (sympRead v) (signRead v) := (decodeValidCl2_correct v hv).symm
    _ = decodeValidCl2 (sympRead w) (signRead w) := by rw [hw_symp, hw_sign]
    _ = w := decodeValidCl2_correct w hw_v

theorem tok4SympBits_eq_of_same_symp (u v : Cl2) (hu : ValidCl2 u = true) (hv : ValidCl2 v = true)
    (hs : sympRead u = sympRead v) :
    tok4SympBits (cl2ToTok4 u) = tok4SympBits (cl2ToTok4 v) := by
  rw [same_symp_eq_pauli_left u v hu hv hs, tok4SympBits_compCl2_pauli_left]

/-! ### 9.1 Cyclic Splitting Across All 720 Elements of `Sp_4(F_2)` vs. 2-Generator Frattini Non-Splitting -/

def powCl2 : Cl2 → Nat → Cl2
  | _, 0     => idCl2
  | c, k + 1 => compCl2 (powCl2 c k) c

structure FastW2 where
  x0 : Bool
  x1 : Bool
  z0 : Bool
  z1 : Bool
  p  : Fin 4
  deriving DecidableEq

structure FastCl2 where
  x0 : FastW2
  x1 : FastW2
  z0 : FastW2
  z1 : FastW2
  deriving DecidableEq

def fastW2ToWord (u : FastW2) : Word 2 := mkW2 u.x0 u.x1 u.z0 u.z1 u.p

def fastCl2ToCl2 (f : FastCl2) : Cl2 :=
  ⟨fastW2ToWord f.x0, fastW2ToWord f.x1, fastW2ToWord f.z0, fastW2ToWord f.z1⟩

def mulFastW2 (u v : FastW2) : FastW2 :=
  ⟨u.x0 ^^ v.x0, u.x1 ^^ v.x1, u.z0 ^^ v.z0, u.z1 ^^ v.z1,
   u.p + v.p + phase ((u.z0 && v.x0) ^^ (u.z1 && v.x1))⟩

theorem fastW2ToWord_mul (u v : FastW2) :
    fastW2ToWord (mulFastW2 u v) = Word.mul (fastW2ToWord u) (fastW2ToWord v) := by
  have hf1 : Fin.succ (0 : Fin 1) = (1 : Fin 2) := rfl
  apply extWord
  · funext ⟨iv, hi⟩
    match iv with
    | 0 => rfl | 1 => rfl | n + 2 => omega
  · funext ⟨iv, hi⟩
    match iv with
    | 0 => rfl | 1 => rfl | n + 2 => omega
  · simp only [fastW2ToWord, mulFastW2, mkW2, mask2, Word.mul, dot, hf1, crossing_eq_and, Bool.xor_false]

def evalFastCl2 (c : FastCl2) (w : FastW2) : FastW2 :=
  let base : FastW2 := ⟨false, false, false, false, w.p⟩
  let a0 := if w.x0 then mulFastW2 base c.x0 else base
  let a1 := if w.x1 then mulFastW2 a0 c.x1 else a0
  let a2 := if w.z0 then mulFastW2 a1 c.z0 else a1
  if w.z1 then mulFastW2 a2 c.z1 else a2

theorem fastW2ToWord_evalFastCl2 (c : FastCl2) (w : FastW2) :
    fastW2ToWord (evalFastCl2 c w) = evalCl2 (fastCl2ToCl2 c) (fastW2ToWord w) := by
  have hbase : fastW2ToWord ⟨false, false, false, false, w.p⟩ = ⟨zeroMask 2, zeroMask 2, w.p⟩ := by
    apply extWord
    · funext ⟨iv, hi⟩; match iv with | 0 => rfl | 1 => rfl | n + 2 => omega
    · funext ⟨iv, hi⟩; match iv with | 0 => rfl | 1 => rfl | n + 2 => omega
    · rfl
  have hx0 : (fastW2ToWord w).x 0 = w.x0 := rfl
  have hx1 : (fastW2ToWord w).x 1 = w.x1 := rfl
  have hz0 : (fastW2ToWord w).z 0 = w.z0 := rfl
  have hz1 : (fastW2ToWord w).z 1 = w.z1 := rfl
  have hp : (fastW2ToWord w).p = w.p := rfl
  dsimp only [evalFastCl2, evalCl2, fastCl2ToCl2]
  rw [hx0, hx1, hz0, hz1, hp]
  cases w.x0 <;> cases w.x1 <;> cases w.z0 <;> cases w.z1 <;>
    simp only [↓reduceIte, Bool.false_eq_true, fastW2ToWord_mul, hbase]

def compFastCl2 (c1 c2 : FastCl2) : FastCl2 :=
  ⟨evalFastCl2 c2 c1.x0, evalFastCl2 c2 c1.x1, evalFastCl2 c2 c1.z0, evalFastCl2 c2 c1.z1⟩

theorem fastCl2ToCl2_comp (c1 c2 : FastCl2) :
    fastCl2ToCl2 (compFastCl2 c1 c2) = compCl2 (fastCl2ToCl2 c1) (fastCl2ToCl2 c2) := by
  dsimp only [fastCl2ToCl2, compFastCl2, compCl2]
  rw [fastW2ToWord_evalFastCl2, fastW2ToWord_evalFastCl2,
      fastW2ToWord_evalFastCl2, fastW2ToWord_evalFastCl2] <;> rfl

def idFastCl2 : FastCl2 :=
  ⟨⟨true, false, false, false, 0⟩, ⟨false, true, false, false, 0⟩,
   ⟨false, false, true, false, 0⟩, ⟨false, false, false, true, 0⟩⟩

theorem fastCl2ToCl2_id : fastCl2ToCl2 idFastCl2 = idCl2 := rfl

def powFastCl2 : FastCl2 → Nat → FastCl2
  | _, 0     => idFastCl2
  | c, k + 1 => compFastCl2 (powFastCl2 c k) c

theorem fastCl2ToCl2_pow (c : FastCl2) :
    ∀ k : Nat, fastCl2ToCl2 (powFastCl2 c k) = powCl2 (fastCl2ToCl2 c) k
  | 0 => rfl
  | k + 1 => by
    dsimp only [powFastCl2, powCl2]
    rw [fastCl2ToCl2_comp, fastCl2ToCl2_pow c k]

def fastSympRead (c : FastCl2) : Nat :=
  (packBits4 c.x0.x0 c.x0.x1 c.x0.z0 c.x0.z1).val +
  16 * (packBits4 c.x1.x0 c.x1.x1 c.x1.z0 c.x1.z1).val +
  256 * (packBits4 c.z0.x0 c.z0.x1 c.z0.z0 c.z0.z1).val +
  4096 * (packBits4 c.z1.x0 c.z1.x1 c.z1.z0 c.z1.z1).val

theorem fastSympRead_eq (c : FastCl2) : fastSympRead c = sympRead (fastCl2ToCl2 c) := rfl

def tokToFastW2 (t : P2Tok) : FastW2 :=
  let yParity := (t.z0 && t.x0) ^^ (t.z1 && t.x1)
  ⟨t.x0, t.x1, t.z0, t.z1, (if t.sgn then 2 else 0) + (if yParity then 1 else 0)⟩

def tok4ToFastCl2 (t : Tok4) : FastCl2 :=
  ⟨tokToFastW2 t.t0, tokToFastW2 t.t1, tokToFastW2 t.t2, tokToFastW2 t.t3⟩

theorem fastCl2ToCl2_tok4 (t : Tok4) : fastCl2ToCl2 (tok4ToFastCl2 t) = tok4ToCl2 t := rfl

def sign4OfIdx (sIdx : Nat) : Sign4 :=
  ⟨decide ((sIdx &&& 1) ≠ 0),
   decide ((sIdx &&& 2) ≠ 0),
   decide ((sIdx &&& 4) ≠ 0),
   decide ((sIdx &&& 8) ≠ 0)⟩

def cyclicWitnessTrie : Trie16 :=
  (.branch
  (.branch
    (.branch
      (.branch
        .empty
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch (.branch (.branch (.leaf16 32) .empty) (.branch (.leaf16 66) .empty)) .empty))
                        (.branch .empty (.branch (.branch (.branch (.leaf16 65) .empty) (.branch (.leaf16 96) .empty)) .empty)))
                      (.branch
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 48)) (.branch .empty (.leaf16 96))) .empty))
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) (.branch .empty (.leaf16 65))) .empty)))))
                  .empty)
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch (.branch (.branch (.leaf16 32) .empty) (.branch .empty (.leaf16 96))) .empty))
                        (.branch .empty (.branch (.branch (.branch (.leaf16 65) .empty) (.branch .empty (.leaf16 80))) .empty)))
                      (.branch
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 48)) (.branch (.leaf16 96) .empty)) .empty))
                        (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) (.branch (.leaf16 80) .empty)) .empty))))))))
            .empty)
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 97))) .empty)))
                      .empty)))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 65))) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty)))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 64))) .empty) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty)))))))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch (.branch (.leaf16 65) .empty) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty) (.branch (.branch (.branch (.leaf16 32) .empty) .empty) .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) .empty) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch (.branch .empty (.leaf16 48)) .empty) .empty))))))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 48)) .empty) .empty)))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty) (.branch (.branch (.branch (.leaf16 65) .empty) .empty) .empty))
                        (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch (.branch (.leaf16 32) .empty) .empty) .empty)))
                      .empty)))))
            .empty)))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 32) (.leaf16 96)) .empty)) .empty)
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) (.leaf16 80)))) .empty))
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 96) (.leaf16 48)) .empty)) .empty)
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) (.leaf16 65)))) .empty)))
                    .empty)))
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) (.branch .empty (.leaf16 80)))) .empty)
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) (.branch (.leaf16 64) .empty))) .empty))
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) (.branch .empty (.leaf16 65)))) .empty)
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 64)) (.branch (.leaf16 50) .empty))) .empty)))))))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 32)) .empty) (.branch (.branch .empty (.leaf16 34)) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 48)) .empty) (.branch (.branch .empty (.leaf16 98)) .empty)) .empty) .empty))
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch .empty (.branch .empty (.leaf16 66)))) .empty) .empty)
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch .empty (.branch .empty (.leaf16 48)))) .empty) .empty))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 40)) .empty) (.branch (.branch (.leaf16 96) .empty) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) (.branch (.branch (.leaf16 48) .empty) .empty)) .empty) .empty))
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch .empty (.branch (.leaf16 80) .empty))) .empty))
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch .empty (.branch (.leaf16 65) .empty))) .empty))))))
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) (.branch .empty (.branch .empty (.leaf16 96)))) .empty))
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) (.branch .empty (.branch .empty (.leaf16 80)))) .empty)))
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch (.branch .empty (.leaf16 96)) .empty)) .empty))
                      (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch (.branch .empty (.leaf16 80)) .empty)) .empty)))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) (.branch .empty (.branch (.leaf16 80) .empty))) .empty))
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 49)) .empty) (.branch .empty (.branch (.leaf16 64) .empty))) .empty)))
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch (.branch (.leaf16 80) .empty) .empty)) .empty) .empty)
                      (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch (.branch (.leaf16 64) .empty) .empty)) .empty) .empty)))))))
          .empty)
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 96) (.leaf16 80)) .empty)))
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 64) (.leaf16 49))))))
                      (.branch
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 80) (.leaf16 64)))))
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 80) (.leaf16 66)) .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 32) .empty) (.branch (.leaf16 66) .empty))))
                        (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 96)) (.branch .empty (.leaf16 80))))))
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 48)) (.branch .empty (.leaf16 96)))))
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 96) .empty) (.branch (.leaf16 80) .empty)))))))
                  .empty)
                .empty))
            .empty)
          (.branch
            .empty
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty)))) .empty)
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty)))))))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)))))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 66))))))
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80))))) .empty)))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 50)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty))) .empty)
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 48) .empty) .empty))))))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 41)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 64))))))
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80))))) .empty))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 34)) .empty))))
                      (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 97)) .empty))) .empty)))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 32)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 51) .empty)))))
                      (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 48)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 65) .empty)))) .empty))
                    .empty))))))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 64) .empty) (.branch (.leaf16 96) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 97) .empty) (.branch (.leaf16 80) .empty))))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) (.branch (.leaf16 64) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 80) .empty) (.branch (.leaf16 97) .empty)))))))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 98) .empty) .empty) (.branch .empty (.branch (.leaf16 80) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 66) .empty)) (.branch (.branch (.leaf16 96) .empty) .empty)))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 80) .empty) .empty) (.branch .empty (.branch (.leaf16 100) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 96) .empty)) (.branch (.branch (.leaf16 68) .empty) .empty)))))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 32) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 35) .empty)) .empty))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 32) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 65) .empty))))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 65) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 36) .empty))))) .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68) .empty)) .empty) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch (.branch (.leaf16 66) .empty) .empty) .empty))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch .empty (.branch (.branch (.leaf16 100) .empty) .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 48) .empty)))))))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 48) .empty))) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty))))))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch (.branch (.leaf16 80) .empty) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty))) .empty)))
                .empty))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) (.branch (.leaf16 65) .empty)) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 65)) (.branch .empty (.leaf16 96)))))))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 66) .empty) (.branch (.leaf16 32) .empty)) .empty)) .empty)
                      (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 96)) (.branch .empty (.leaf16 48))))) .empty)))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 80) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 64))))))
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 96) .empty)) (.branch (.branch .empty (.leaf16 80)) .empty)))))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 37))))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 48) .empty)) (.branch (.branch .empty (.leaf16 100)) .empty))) .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty)) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 100))))) .empty) .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 33) .empty)) .empty) (.branch (.branch (.branch (.leaf16 64) .empty) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty)) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 48)))) (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch (.branch .empty (.leaf16 68)) .empty))) .empty))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 97))))) .empty)))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty)) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 97)) .empty)))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 32)))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 65)))) (.branch (.branch (.branch (.leaf16 80) .empty) .empty) .empty)) .empty) .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 97)) (.branch .empty (.leaf16 80))) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 96)) (.branch .empty (.leaf16 64)))))))
                    (.branch
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.leaf16 80)) (.branch .empty (.leaf16 96))))))
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 65)) (.branch .empty (.leaf16 96))) .empty)))))
                  .empty)
                .empty))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 66)) .empty) (.branch (.branch .empty (.leaf16 66)) .empty))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch .empty (.branch .empty (.leaf16 49))))) .empty))
                    (.branch
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 35))) (.branch .empty (.branch .empty (.leaf16 32))))) .empty)
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 98)) .empty) (.branch (.branch .empty (.leaf16 48)) .empty))) .empty))))
                .empty)
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 32) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty)))))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 68)) .empty))) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 80)) .empty) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty)))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 64))))) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 49))))) .empty) .empty)))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 32)))))) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty)) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 80)) .empty) .empty)) .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 64)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty)) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 51) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 64))) .empty)) .empty) .empty)))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 80)) (.branch .empty (.leaf16 96))) .empty)))
                      (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.leaf16 80) .empty) (.branch (.leaf16 96) .empty))))))
                    (.branch
                      (.branch (.branch .empty (.branch .empty (.branch (.branch (.leaf16 66) .empty) (.branch (.leaf16 32) .empty)))) .empty)
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) (.branch .empty (.leaf16 48))) .empty)) .empty)))
                  .empty)
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) .empty) (.branch (.branch (.leaf16 80) .empty) .empty))) .empty)
                      (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch .empty (.branch (.leaf16 64) .empty)))) .empty))
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 64))) (.branch .empty (.branch (.leaf16 49) .empty)))))
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 80)) .empty) (.branch (.branch (.leaf16 68) .empty) .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 68) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty)) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 64)) .empty)) (.branch .empty (.branch (.branch (.leaf16 50) .empty) .empty))))))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 33) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 97)) .empty) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty) (.branch (.branch (.branch .empty (.leaf16 65)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 51) .empty)))) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 51)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 33) .empty))))) .empty)))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty))))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)) (.branch (.branch (.branch .empty (.leaf16 66)) .empty) .empty)) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch (.branch (.branch .empty (.leaf16 98)) .empty) .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty) (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 98))) .empty)) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 64)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 35))) .empty))) .empty)))
                .empty)))))))
  (.branch
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 32) (.leaf16 48)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 65) (.leaf16 97)) .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 33) (.leaf16 97)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 65) (.leaf16 48)) .empty)))))
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 16)) .empty) (.branch (.branch .empty (.leaf16 34)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 32)) .empty) (.branch (.branch .empty (.leaf16 33)) .empty))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 33)) .empty) (.branch (.branch .empty (.leaf16 35)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 34)) .empty) (.branch (.branch .empty (.leaf16 33)) .empty))) .empty))))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 40)) .empty) (.branch (.branch (.leaf16 48) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 65)) .empty) (.branch (.branch (.leaf16 97) .empty) .empty))))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 41)) .empty) (.branch (.branch (.leaf16 97) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 65)) .empty) (.branch (.branch (.leaf16 48) .empty) .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 97)) .empty)))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 97)) .empty)) (.branch .empty (.branch (.branch (.leaf16 35) .empty) .empty))))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 48)) .empty)))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 50)) .empty)) (.branch .empty (.branch (.branch (.leaf16 32) .empty) .empty))))))))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 32)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)) (.branch (.branch (.branch .empty (.leaf16 32)) .empty) .empty)))))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 40)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)) (.branch (.branch (.branch .empty (.leaf16 34)) .empty) .empty))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 33)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 97) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 97) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 65)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 33)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 50) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 50) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 65)) .empty) .empty)) .empty)))))
              .empty)))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 68) (.leaf16 100)))) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 65) (.leaf16 97)))))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 96) (.leaf16 80)))))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) (.leaf16 80)))) .empty)))
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 32)) .empty) (.branch .empty (.branch .empty (.leaf16 68)))) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 48) .empty) .empty) (.branch .empty (.branch (.leaf16 96) .empty)))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) (.branch .empty (.branch .empty (.leaf16 96)))) .empty)))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) .empty) (.branch .empty (.branch (.leaf16 68) .empty))))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 36)) .empty) (.branch .empty (.branch (.leaf16 100) .empty))) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 80)))))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) (.branch .empty (.branch (.leaf16 80) .empty))) .empty)))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 48) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 100))))) .empty) .empty))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 97) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))))
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 65)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 96))))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 68)))))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 100) .empty)))))
                      .empty)))
                .empty)
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 32)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 65)))))))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 65) .empty))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty)) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 96))))) .empty))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch (.branch (.leaf16 48) .empty) .empty) .empty))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 33)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 97) .empty))))))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 97)))) (.branch (.branch (.branch (.leaf16 48) .empty) .empty) .empty))) .empty))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty)))) .empty))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty)) .empty) .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 36) (.leaf16 100)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 96) (.leaf16 80)))))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 96) (.leaf16 48)) .empty)) .empty)
                        (.branch .empty (.branch .empty (.branch .empty (.branch (.leaf16 80) (.leaf16 66))))))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 36)) .empty) (.branch (.branch .empty (.leaf16 38)) .empty)) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch .empty (.branch .empty (.leaf16 66))))) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 48)) .empty) (.branch (.branch .empty (.leaf16 98)) .empty)) .empty) .empty) .empty)
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch .empty (.branch .empty (.leaf16 48))))) .empty) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 44)) .empty) (.branch (.branch (.leaf16 100) .empty) .empty)) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch .empty (.branch (.leaf16 80) .empty)))))))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) (.branch (.branch (.leaf16 48) .empty) .empty)) .empty) .empty) .empty)
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch .empty (.branch (.leaf16 68) .empty))))) .empty))))
              .empty))
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty)))))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 68)))))
                        (.branch (.branch .empty (.branch (.branch .empty (.leaf16 64)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 50) .empty)))))
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))))))
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 66))) .empty)))))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) .empty) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 98))) .empty))) .empty)))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))))))
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty)) .empty)))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 50)) .empty) .empty) (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty))))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty)) .empty) .empty)))))))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 68) (.leaf16 49)))) .empty)
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 96) (.leaf16 80)) .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch .empty (.branch .empty (.branch (.branch (.leaf16 80) (.leaf16 64)) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) (.leaf16 64)))) .empty))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 40)) .empty) (.branch .empty (.branch .empty (.leaf16 68)))) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 96) .empty)) (.branch (.branch (.leaf16 48) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) (.branch .empty (.branch .empty (.leaf16 80)))) .empty)) .empty)
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 80) .empty)) (.branch (.branch (.leaf16 100) .empty) .empty)))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 36)) .empty) (.branch .empty (.branch (.leaf16 48) .empty))) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 65) .empty)) (.branch (.branch .empty (.leaf16 97)) .empty)))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 48)) .empty) (.branch .empty (.branch (.leaf16 65) .empty))) .empty)) .empty)
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 97) .empty)) (.branch (.branch .empty (.leaf16 37)) .empty))) .empty)))))))
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch (.branch .empty (.leaf16 48)) .empty))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch .empty (.branch (.branch .empty (.leaf16 100)) .empty)))
                        (.branch (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty))) (.branch .empty (.branch (.branch (.leaf16 36) .empty) .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)))))
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch .empty (.branch (.leaf16 65) .empty)) .empty)) .empty) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 104)) .empty) .empty) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch (.branch .empty (.branch (.leaf16 97) .empty)) .empty))))))
                (.branch
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch (.branch (.branch .empty (.leaf16 72)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)))))
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))) .empty))
                  (.branch
                    (.branch (.branch (.branch (.branch (.branch (.branch .empty (.leaf16 48)) .empty) .empty) (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 64)))) (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty)) .empty)))))
              .empty)))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 97) .empty) (.branch .empty (.leaf16 65))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 68) .empty) (.branch .empty (.leaf16 100)))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 80) .empty) (.branch .empty (.leaf16 96))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) (.branch .empty (.leaf16 80)))) .empty) .empty))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 32))) (.branch .empty (.branch .empty (.leaf16 36)))) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 32))) (.branch .empty (.branch .empty (.leaf16 33))))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch .empty (.branch .empty (.leaf16 66))))) .empty))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch .empty (.branch .empty (.leaf16 66)))) .empty) .empty))))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68))) (.branch (.branch (.leaf16 100) .empty) .empty)) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 65) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 97)))))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) .empty) (.branch .empty (.branch .empty (.leaf16 80)))))) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch (.branch (.leaf16 80) .empty) .empty)) .empty) .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 48)))))) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 48)))) (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))))) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty))) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch (.branch (.leaf16 80) .empty) .empty) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 97))))) .empty)))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)) (.branch .empty (.branch .empty (.branch .empty (.leaf16 80))))) .empty))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 64))) .empty) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty))) .empty)))))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 80)))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 97) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 65))) .empty)) .empty)))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch (.branch (.branch (.leaf16 64) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty)) .empty))
                    .empty))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 80) .empty) (.branch .empty (.leaf16 96))) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 100)) (.branch (.leaf16 38) .empty))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) (.branch .empty (.leaf16 48))) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) (.branch (.leaf16 64) .empty))) .empty)))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68))) (.branch .empty (.branch (.leaf16 100) .empty))) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 65))) (.branch .empty (.branch (.leaf16 97) .empty)))))))
                  (.branch
                    (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch .empty (.branch (.leaf16 80) .empty)))) .empty))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) (.branch .empty (.branch (.leaf16 80) .empty))) .empty))))))
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 32))) (.branch (.branch .empty (.leaf16 68)) .empty)) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch (.leaf16 96) .empty) .empty) (.branch .empty (.branch (.leaf16 48) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch .empty (.branch (.branch (.branch (.leaf16 66) .empty) .empty) (.branch .empty (.branch (.leaf16 96) .empty))))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) (.branch (.branch .empty (.leaf16 96)) .empty)) .empty)))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 64))) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty)))) .empty) .empty))
                  (.branch
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch .empty (.branch .empty (.branch (.leaf16 80) .empty))))) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 66))) .empty) (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty)) .empty) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty) (.branch (.branch (.branch (.leaf16 97) .empty) .empty) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 97)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 35) .empty)))))))
                  (.branch
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty)))) .empty))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch (.branch (.leaf16 80) .empty) .empty) .empty)) .empty) .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch (.branch (.leaf16 65) .empty) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 32))) .empty)))))
                  (.branch
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 48) .empty))) (.branch (.branch (.branch (.leaf16 96) .empty) .empty) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)) (.branch (.branch .empty (.branch .empty (.leaf16 66))) .empty)) .empty))
                    .empty))
                .empty)))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) (.branch (.leaf16 80) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 68) .empty) (.branch .empty (.leaf16 49)))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) (.branch .empty (.leaf16 64)))) .empty) .empty)
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 80)) (.branch (.leaf16 65) .empty)) .empty))))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 34))) (.branch .empty (.branch .empty (.leaf16 34)))) .empty) .empty))
                    (.branch .empty (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 66)) .empty) (.branch (.branch .empty (.leaf16 66)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 98)) .empty) (.branch (.branch .empty (.leaf16 49)) .empty))) .empty) .empty)
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch .empty (.branch .empty (.leaf16 49)))) .empty) .empty) .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68))) (.branch (.branch (.leaf16 48) .empty) .empty)) .empty) .empty))
                    (.branch (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 96) .empty)) (.branch (.branch .empty (.leaf16 80)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 80) .empty)) (.branch (.branch .empty (.leaf16 64)) .empty)))))
                    (.branch (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch (.branch (.leaf16 65) .empty) .empty)) .empty) .empty) .empty))))))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))) .empty)
                    (.branch .empty (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 96) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty))) .empty)))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch .empty (.branch (.branch .empty (.leaf16 64)) .empty))) .empty) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch .empty (.branch (.leaf16 32) .empty)) .empty)))))))
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch (.branch .empty (.leaf16 65)) .empty) .empty))) .empty)
                    (.branch (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 64)))) (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)))) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)))))
                    (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty) (.branch (.branch (.branch .empty (.leaf16 97)) .empty) .empty))))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 96)))) (.branch (.branch .empty (.branch (.leaf16 48) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty)) .empty)))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)) (.branch (.branch (.branch .empty (.leaf16 80)) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch .empty (.leaf16 32)))) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty))))
                    .empty)))
              .empty)))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 65)) (.branch (.leaf16 97) .empty)) .empty)))
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 48)) (.branch (.leaf16 32) .empty))) .empty) .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) (.branch (.leaf16 51) .empty))) .empty))
                      (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 97)) (.branch (.leaf16 33) .empty)) .empty)) .empty))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 68))) (.branch .empty (.branch (.leaf16 49) .empty))) .empty) .empty))
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch (.branch .empty (.leaf16 96)) .empty) (.branch (.branch (.leaf16 80) .empty) .empty))))))
                  (.branch
                    (.branch (.branch (.branch .empty (.branch (.branch (.branch .empty (.leaf16 80)) .empty) (.branch (.branch (.leaf16 64) .empty) .empty))) .empty) .empty)
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) (.branch .empty (.branch (.leaf16 64) .empty))) .empty)) .empty))))
              (.branch
                (.branch
                  (.branch
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 34))) (.branch (.branch .empty (.leaf16 68)) .empty)) .empty) .empty))
                    (.branch (.branch (.branch .empty (.branch (.branch .empty (.branch (.leaf16 48) .empty)) (.branch (.branch (.leaf16 96) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.leaf16 98) .empty)) (.branch (.branch (.leaf16 80) .empty) .empty)))))
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) (.branch (.branch .empty (.leaf16 80)) .empty)) .empty)) .empty)))
                .empty)))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 96))) .empty) (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty))) .empty)
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch .empty (.branch (.branch (.leaf16 64) .empty) .empty))))))
                  (.branch
                    (.branch (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 65)) .empty)) (.branch .empty (.branch (.branch (.leaf16 51) .empty) .empty))) .empty) .empty)
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 80))) .empty) (.branch (.branch .empty (.branch (.leaf16 64) .empty)) .empty)) .empty)))))
              (.branch
                (.branch
                  (.branch
                    (.branch (.branch .empty (.branch (.branch (.branch .empty (.branch .empty (.leaf16 48))) .empty) (.branch (.branch (.branch .empty (.leaf16 96)) .empty) .empty))) .empty)
                    (.branch (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch .empty (.branch (.branch (.leaf16 80) .empty) .empty))) .empty) .empty))
                  (.branch
                    (.branch .empty (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 32) .empty))) (.branch .empty (.branch (.branch (.leaf16 65) .empty) .empty)))))
                    (.branch .empty (.branch (.branch (.branch (.branch .empty (.branch .empty (.leaf16 98))) .empty) (.branch (.branch (.branch .empty (.leaf16 80)) .empty) .empty)) .empty))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch (.branch (.branch .empty (.branch .empty (.branch (.leaf16 64) .empty))) (.branch (.branch .empty (.branch (.leaf16 96) .empty)) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch (.branch .empty (.leaf16 96)) .empty)) (.branch (.branch (.branch .empty (.leaf16 66)) .empty) .empty)))))
                  (.branch
                    (.branch
                      (.branch (.branch (.branch .empty (.branch (.branch .empty (.leaf16 80)) .empty)) (.branch (.branch (.branch .empty (.leaf16 98)) .empty) .empty)) .empty)
                      (.branch .empty (.branch (.branch .empty (.branch .empty (.branch (.leaf16 96) .empty))) (.branch (.branch .empty (.branch (.leaf16 80) .empty)) .empty))))
                    .empty))
                .empty)
              .empty)))))))

def sameShapeTrie : Trie16 → Trie16 → Bool
  | .empty, .empty => true
  | .leaf16 _, .leaf16 _ => true
  | .branch l1 r1, .branch l2 r2 => sameShapeTrie l1 l2 && sameShapeTrie r1 r2
  | _, _ => false

theorem sameShapeTrie_isSome :
    ∀ (t1 t2 : Trie16) (bs : List Bool),
      sameShapeTrie t1 t2 = true → (lookupTrie16 t1 bs).isSome = (lookupTrie16 t2 bs).isSome
  | .empty, .empty, _, _ => rfl
  | .empty, .leaf16 _, _, h => by simp [sameShapeTrie] at h
  | .empty, .branch _ _, _, h => by simp [sameShapeTrie] at h
  | .leaf16 _, .empty, _, h => by simp [sameShapeTrie] at h
  | .leaf16 _, .branch _ _, _, h => by simp [sameShapeTrie] at h
  | .branch _ _, .empty, _, h => by simp [sameShapeTrie] at h
  | .branch _ _, .leaf16 _, _, h => by simp [sameShapeTrie] at h
  | .leaf16 _, .leaf16 _, [], _ => rfl
  | .leaf16 _, .leaf16 _, _ :: _, _ => rfl
  | .branch _ _, .branch _ _, [], _ => rfl
  | .branch l1 r1, .branch l2 r2, b :: bs, h => by
    simp only [sameShapeTrie, Bool.and_eq_true] at h
    cases b with
    | false => exact sameShapeTrie_isSome l1 l2 bs h.1
    | true  => exact sameShapeTrie_isSome r1 r2 bs h.2

def checkCyclicLeaf (bs : List Bool) (code : Nat) : Bool :=
  let sg := sign4OfIdx (code % 16)
  let ord := code / 16
  match bits16AndSignsToTok4 bs sg.s0 sg.s1 sg.s2 sg.s3 with
  | none => false
  | some t =>
    let fc := tok4ToFastCl2 t
    ValidTok4 t &&
    decide (1 ≤ ord) &&
    decide (ord ≤ 6) &&
    (powFastCl2 fc ord == idFastCl2) &&
    (List.range (ord - 1)).all (fun j => fastSympRead (powFastCl2 fc (j + 1)) != fastSympRead idFastCl2)

def verifyCyclicTrie : Trie16 → List Bool → Bool
  | .empty, _ => true
  | .leaf16 code, revBits => checkCyclicLeaf revBits.reverse code
  | .branch l r, revBits =>
    verifyCyclicTrie l (false :: revBits) && verifyCyclicTrie r (true :: revBits)

theorem verifyCyclicTrie_sound :
    ∀ (node : Trie16) (revBits remBits : List Bool) (code : Nat),
      verifyCyclicTrie node revBits = true →
      lookupTrie16 node remBits = some code →
      checkCyclicLeaf (revBits.reverse ++ remBits) code = true
  | .empty, _, _, _, _, hlk => by simp [lookupTrie16] at hlk
  | .leaf16 vc, revBits, remBits, code, hv, hlk => by
    cases remBits with
    | cons _ _ => simp [lookupTrie16] at hlk
    | nil =>
      simp only [lookupTrie16, Option.some.injEq] at hlk
      subst hlk; simpa [verifyCyclicTrie] using hv
  | .branch l r, revBits, remBits, code, hv, hlk => by
    cases remBits with
    | nil => simp [lookupTrie16] at hlk
    | cons b bs =>
      simp only [verifyCyclicTrie, Bool.and_eq_true] at hv
      cases b with
      | false =>
        simp only [lookupTrie16] at hlk
        simpa [List.reverse_cons, List.append_assoc] using verifyCyclicTrie_sound l (false :: revBits) bs code hv.1 hlk
      | true =>
        simp only [lookupTrie16] at hlk
        simpa [List.reverse_cons, List.append_assoc] using verifyCyclicTrie_sound r (true :: revBits) bs code hv.2 hlk

private theorem cyclicWitnessTrie_sameShape :
    sameShapeTrie chTrie16 cyclicWitnessTrie = true := by decide

private theorem cyclicWitnessTrie_verified_L :
    verifyCyclicTrie (stepTrie16 cyclicWitnessTrie false) [false] = true := by decide

private theorem cyclicWitnessTrie_verified_R :
    verifyCyclicTrie (stepTrie16 cyclicWitnessTrie true) [true] = true := by decide

private theorem cyclicWitnessTrie_verified :
    verifyCyclicTrie cyclicWitnessTrie [] = true := by
  have hno : noEarlyLeaf 1 cyclicWitnessTrie = true := by decide
  cases htr : cyclicWitnessTrie with
  | empty => rfl
  | leaf16 _ => rw [htr] at hno; simp [noEarlyLeaf] at hno
  | branch l r =>
    have hL := cyclicWitnessTrie_verified_L
    have hR := cyclicWitnessTrie_verified_R
    rw [htr] at hL hR
    dsimp only [stepTrie16, verifyCyclicTrie] at hL hR ⊢
    rw [hL, hR]; rfl

theorem sympRead_tok4ToCl2_withSigns4 (c : Cl2) (hv : ValidCl2 c = true) (sg : Sign4) :
    sympRead (tok4ToCl2 (withSigns4 (cl2ToTok4 c) sg)) = sympRead c := by
  have hwn (w : Word 2) (s : Bool) : wordNibble (tokToWord {wordToTok w with sgn := s}) = wordNibble w := by
    rw [word2_eta w]
    exact (by decide : ∀ (a b c0 d s' : Bool) (p : Fin 4),
      wordNibble (tokToWord {wordToTok (mkW2 a b c0 d p) with sgn := s'}) = wordNibble (mkW2 a b c0 d p))
      (w.x 0) (w.x 1) (w.z 0) (w.z 1) s w.p
  have _ := hv
  dsimp only [sympRead, tok4ToCl2, withSigns4, cl2ToTok4]
  rw [hwn c.x0 sg.s0, hwn c.x1 sg.s1, hwn c.z0 sg.s2, hwn c.z1 sg.s3]

/-- **Universal 1-Generator Cyclic Splitting Theorem (`720 / 720` elements of `Sp_4(F_2)`)**:
    Every single symplectic transformation `sympRead c ∈ Sp_4(F_2)` admits a clean signed Clifford
    lift `c_split ∈ Cl_2 / U(1)` of the exact same cyclic order `ord ∈ {1, ..., 6}` (`c_split^ord = I`
    and no intermediate power `1 ≤ r < ord` lands in the logical Pauli fibre `π⁻¹(I)`). -/
theorem every_cyclic_sp4_splits_in_cl2 (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ (c_split : Cl2) (ord : Nat),
      ValidCl2 c_split = true ∧
      sympRead c_split = sympRead c ∧
      1 ≤ ord ∧ ord ≤ 6 ∧
      powCl2 c_split ord = idCl2 ∧
      (∀ r : Nat, 1 ≤ r → r < ord → sympRead (powCl2 c_split r) ≠ sympRead idCl2) := by
  rcases lookupTok4_complete (cl2ToTok4 c) (validTok4_cl2ToTok4 c hv) with ⟨_, _, hlk_ch⟩
  unfold lookupTok4 at hlk_ch
  have hsome_ch : (lookupTrie16 chTrie16 (tok4SympBits (cl2ToTok4 c))).isSome = true := by
    cases h : lookupTrie16 chTrie16 (tok4SympBits (cl2ToTok4 c)) with
    | none => rw [h] at hlk_ch; simp at hlk_ch
    | some _ => rfl
  have hsome_cyc : (lookupTrie16 cyclicWitnessTrie (tok4SympBits (cl2ToTok4 c))).isSome = true := by
    rw [← sameShapeTrie_isSome chTrie16 cyclicWitnessTrie _ cyclicWitnessTrie_sameShape]
    exact hsome_ch
  cases hlk : lookupTrie16 cyclicWitnessTrie (tok4SympBits (cl2ToTok4 c)) with
  | none => rw [hlk] at hsome_cyc; simp at hsome_cyc
  | some code =>
    have hchk := verifyCyclicTrie_sound cyclicWitnessTrie [] (tok4SympBits (cl2ToTok4 c)) code
      cyclicWitnessTrie_verified hlk
    simp only [List.nil_reverse, List.nil_append, checkCyclicLeaf] at hchk
    let sg := sign4OfIdx (code % 16)
    let ord := code / 16
    have hbt : bits16AndSignsToTok4 (tok4SympBits (cl2ToTok4 c)) sg.s0 sg.s1 sg.s2 sg.s3 =
        some (withSigns4 (cl2ToTok4 c) sg) := by
      rw [bits16AndSignsToTok4_eq_withSigns4]
      have h00 := bits16AndSignsToTok4_tok4SympBits (withSigns4 (cl2ToTok4 c) ⟨false, false, false, false⟩)
      have hbs : tok4SympBits (withSigns4 (cl2ToTok4 c) ⟨false, false, false, false⟩) = tok4SympBits (cl2ToTok4 c) := rfl
      rw [hbs] at h00
      change bits16AndSignsToTok4 (tok4SympBits (cl2ToTok4 c)) false false false false = some (withSigns4 (cl2ToTok4 c) ⟨false, false, false, false⟩) at h00
      rw [h00]
      rfl
    change (match bits16AndSignsToTok4 (tok4SympBits (cl2ToTok4 c)) sg.s0 sg.s1 sg.s2 sg.s3 with
      | none => false
      | some t =>
        let fc := tok4ToFastCl2 t
        ValidTok4 t && decide (1 ≤ ord) && decide (ord ≤ 6) && (powFastCl2 fc ord == idFastCl2) &&
          (List.range (ord - 1)).all (fun j => fastSympRead (powFastCl2 fc (j + 1)) != fastSympRead idFastCl2)) = true at hchk
    rw [hbt] at hchk
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, List.all_eq_true, List.mem_range, bne_iff_ne] at hchk
    rcases hchk with ⟨⟨⟨⟨hvt_s, h1ord⟩, hord6⟩, hpow_f⟩, hall_r⟩
    let t_s := withSigns4 (cl2ToTok4 c) sg
    have hvc : ValidCl2 (tok4ToCl2 t_s) = true := (validCl2_tok4ToCl2 t_s hvt_s).1
    have hpow : powCl2 (tok4ToCl2 t_s) ord = idCl2 := by
      rw [← fastCl2ToCl2_tok4 t_s, ← fastCl2ToCl2_pow, hpow_f, fastCl2ToCl2_id]
    refine ⟨tok4ToCl2 t_s, ord, hvc, sympRead_tok4ToCl2_withSigns4 c hv sg,
      h1ord, hord6, hpow, ?_⟩
    intro r hr1 hro
    have hlt : r - 1 < ord - 1 := by omega
    have hsub : (r - 1) + 1 = r := by omega
    have hfr := hall_r (r - 1) hlt
    rw [hsub, fastSympRead_eq, fastSympRead_eq, fastCl2ToCl2_pow, fastCl2ToCl2_tok4, fastCl2ToCl2_id] at hfr
    exact hfr

def allFin16 : List (Fin 16) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def nonIdPauliIndices : List (Fin 16) := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

theorem mem_allFin16 (m : Fin 16) : m ∈ allFin16 := by
  revert m; decide

theorem mem_nonIdPauliIndices (m : Fin 16) (hne : m ≠ 0) : m ∈ nonIdPauliIndices := by
  revert m hne; decide

def hubConj (m : Fin 16) : Cl2 := match m.val with
  | 0 => ⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false false true 0)⟩
  | 1 => ⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false false true false 0), (mkW2 false false false true 0)⟩
  | 2 => ⟨(mkW2 false true false false 0), (mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 false false true false 0)⟩
  | 3 => ⟨(mkW2 true false false false 0), (mkW2 true true false false 0), (mkW2 false false true true 0), (mkW2 false false false true 0)⟩
  | 4 => ⟨(mkW2 false false true false 0), (mkW2 false false false true 0), (mkW2 true false false false 0), (mkW2 false true false false 0)⟩
  | 5 => ⟨(mkW2 true false false false 0), (mkW2 false false false true 0), (mkW2 true false true false 1), (mkW2 false true false false 0)⟩
  | 6 => ⟨(mkW2 false false true true 0), (mkW2 true true true false 1), (mkW2 true false false true 0), (mkW2 false false false true 0)⟩
  | 7 => ⟨(mkW2 true false false false 0), (mkW2 true true false false 0), (mkW2 true false true true 1), (mkW2 false false false true 0)⟩
  | 8 => ⟨(mkW2 false false false true 0), (mkW2 false false true false 0), (mkW2 false true false false 0), (mkW2 true false false false 0)⟩
  | 9 => ⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 false true true false 0), (mkW2 true false false true 0)⟩
  | 10 => ⟨(mkW2 false false false true 0), (mkW2 true false true false 1), (mkW2 false true false true 1), (mkW2 true false false false 0)⟩
  | 11 => ⟨(mkW2 true false false false 0), (mkW2 true false false true 0), (mkW2 false true true true 1), (mkW2 true true false false 0)⟩
  | 12 => ⟨(mkW2 false false false true 0), (mkW2 false false true true 0), (mkW2 true true false false 0), (mkW2 true false false false 0)⟩
  | 13 => ⟨(mkW2 true false false false 0), (mkW2 false true false false 0), (mkW2 true true true false 1), (mkW2 true false false true 0)⟩
  | 14 => ⟨(mkW2 false false false true 0), (mkW2 true false true true 1), (mkW2 true true false true 1), (mkW2 true false false false 0)⟩
  | _ => ⟨(mkW2 true false false false 0), (mkW2 true false false true 0), (mkW2 true true true true 0), (mkW2 true true false false 0)⟩

set_option maxHeartbeats 1600000 in
theorem cz_ss_256_lifts_hit_nonid_pauli :
    allFin16.all (fun m1 =>
      allFin16.all (fun m2 =>
        let u := compCl2 (pauliCl2 m1) idealCZ
        let v := compCl2 (pauliCl2 m2) idealSS
        let w1 := compCl2 v v
        let w2 := compCl2 (compCl2 u u) (compCl2 v v)
        let w3 := compCl2 (compCl2 u v) (compCl2 u v)
        nonIdPauliIndices.any (fun p =>
          (pauliCl2 p == w1) || (pauliCl2 p == w2) || (pauliCl2 p == w3)))) = true := by
  decide

set_option maxHeartbeats 1600000 in
theorem hubConj_spec :
    nonIdPauliIndices.all (fun m =>
      ValidCl2 (hubConj m) &&
      allFin16.all (fun q =>
        let gq := compCl2 (pauliCl2 q) (hubConj m)
        let gq3 := compCl2 (compCl2 gq gq) gq
        (compCl2 (compCl2 gq3 (pauliCl2 1)) gq == pauliCl2 m) &&
        (compCl2 (compCl2 gq (pauliCl2 m)) gq3 == pauliCl2 1))) = true := by
  decide

/-- **2-Generator Frattini Non-Splitting Theorem (`P_2 / U(1) ≤ Φ(Cl_2 / U(1))`)**:
    Even though every 1-generator cyclic subgroup of `Sp_4(F_2)` splits cleanly (and even
    Carbon-Helix's order-`36` subgroup `<G_aut^CH, g_CZ>` splits cleanly), ANY subset
    `H : Cl2 → Prop` closed under multiplication `compCl2` that surjects onto `Sp_4(F_2)`
    necessarily contains all 16 logical Paulis (`∀ m : Fin 16, H (pauliCl2 m)`) and therefore
    equals the entire `11,520`-element signed Clifford group (`∀ c, ValidCl2 c = true → H c`). -/
theorem frattini_nonsplitting_cl2_over_sp4 (H : Cl2 → Prop)
    (hMul : ∀ x y : Cl2, H x → H y → H (compCl2 x y))
    (hSurj : ∀ c : Cl2, ValidCl2 c = true → ∃ h : Cl2, ValidCl2 h = true ∧ H h ∧ sympRead h = sympRead c) :
    (∀ m : Fin 16, H (pauliCl2 m)) ∧ (∀ c : Cl2, ValidCl2 c = true → H c) := by
  have hv_cz : ValidCl2 idealCZ = true := by decide
  have hv_ss : ValidCl2 idealSS = true := by decide
  rcases hSurj idealCZ hv_cz with ⟨u, hu_v, hu_H, hu_s⟩
  rcases hSurj idealSS hv_ss with ⟨v, hv_v, hv_H, hv_s⟩
  let m1 := xorFin16 (signRead idealCZ) (signRead u)
  let m2 := xorFin16 (signRead idealSS) (signRead v)
  have hu_eq : u = compCl2 (pauliCl2 m1) idealCZ := same_symp_eq_pauli_left idealCZ u hv_cz hu_v hu_s.symm
  have hv_eq : v = compCl2 (pauliCl2 m2) idealSS := same_symp_eq_pauli_left idealSS v hv_ss hv_v hv_s.symm
  rw [hu_eq] at hu_H
  rw [hv_eq] at hv_H
  have h256 := cz_ss_256_lifts_hit_nonid_pauli
  rw [List.all_eq_true] at h256
  have hm1 := h256 m1 (mem_allFin16 m1)
  rw [List.all_eq_true] at hm1
  have hm2 := hm1 m2 (mem_allFin16 m2)
  dsimp only at hm2
  rw [List.any_eq_true] at hm2
  rcases hm2 with ⟨p0, hp0_mem, hp0_hit⟩
  simp only [Bool.or_eq_true, beq_iff_eq] at hp0_hit
  have hp0_H : H (pauliCl2 p0) := by
    rcases hp0_hit with (h1 | h2) | h3
    · rw [h1]; exact hMul _ _ hv_H hv_H
    · rw [h2]; exact hMul _ _ (hMul _ _ hu_H hu_H) (hMul _ _ hv_H hv_H)
    · rw [h3]; exact hMul _ _ (hMul _ _ hu_H hv_H) (hMul _ _ hu_H hv_H)
  have hhub := hubConj_spec
  rw [List.all_eq_true] at hhub
  have hp0_spec := hhub p0 hp0_mem
  simp only [Bool.and_eq_true, List.all_eq_true] at hp0_spec
  rcases hSurj (hubConj p0) hp0_spec.1 with ⟨g0, hg0_v, hg0_H, hg0_s⟩
  let q0 := xorFin16 (signRead (hubConj p0)) (signRead g0)
  have hg0_eq : g0 = compCl2 (pauliCl2 q0) (hubConj p0) :=
    same_symp_eq_pauli_left (hubConj p0) g0 hp0_spec.1 hg0_v hg0_s.symm
  rw [hg0_eq] at hg0_H
  have hq0 := hp0_spec.2 q0 (mem_allFin16 q0)
  simp only [beq_iff_eq] at hq0
  have hP1 : H (pauliCl2 1) := by
    rw [← hq0.2]
    exact hMul _ _ (hMul _ _ hg0_H hp0_H) (hMul _ _ (hMul _ _ hg0_H hg0_H) hg0_H)
  have hAllP : ∀ m : Fin 16, H (pauliCl2 m) := by
    intro m
    by_cases hm0 : m = 0
    · subst hm0
      have hsq : pauliCl2 0 = compCl2 (pauliCl2 1) (pauliCl2 1) := by decide
      rw [hsq]; exact hMul _ _ hP1 hP1
    · have hm_spec := hhub m (mem_nonIdPauliIndices m hm0)
      simp only [Bool.and_eq_true, List.all_eq_true] at hm_spec
      rcases hSurj (hubConj m) hm_spec.1 with ⟨gm, hgm_v, hgm_H, hgm_s⟩
      let qm := xorFin16 (signRead (hubConj m)) (signRead gm)
      have hgm_eq : gm = compCl2 (pauliCl2 qm) (hubConj m) :=
        same_symp_eq_pauli_left (hubConj m) gm hm_spec.1 hgm_v hgm_s.symm
      rw [hgm_eq] at hgm_H
      have hqm := hm_spec.2 qm (mem_allFin16 qm)
      simp only [beq_iff_eq] at hqm
      rw [← hqm.1]
      exact hMul _ _ (hMul _ _ (hMul _ _ (hMul _ _ hgm_H hgm_H) hgm_H) hP1) hgm_H
  refine ⟨hAllP, ?_⟩
  intro c hc
  rcases hSurj c hc with ⟨h, hh_v, hh_H, hh_s⟩
  let q := xorFin16 (signRead c) (signRead h)
  have hh_eq : h = compCl2 (pauliCl2 q) c := same_symp_eq_pauli_left c h hc hh_v hh_s.symm
  rw [hh_eq] at hh_H
  rw [← compCl2_pauli_left_invol q c]
  exact hMul _ _ (hAllP q) hh_H

/-- **Corollary — Non-Existence of Any Homomorphic Section `Sp_4(F_2) → Cl_2 / U(1)`**:
    No right-inverse section `σ : Nat → Cl2` of `sympRead` can have a multiplicatively closed image
    (`[c] ≠ 0 ∈ H^2(Sp_4(F_2), F_2^4)`). -/
theorem no_homomorphic_section_sp4_to_cl2 (σ : Nat → Cl2)
    (hSec : ∀ c : Cl2, ValidCl2 c = true → ValidCl2 (σ (sympRead c)) = true ∧ sympRead (σ (sympRead c)) = sympRead c) :
    ¬ (∀ c1 c2 : Cl2, ValidCl2 c1 = true → ValidCl2 c2 = true →
        ∃ c3 : Cl2, ValidCl2 c3 = true ∧ compCl2 (σ (sympRead c1)) (σ (sympRead c2)) = σ (sympRead c3)) := by
  intro hClosed
  let H (x : Cl2) : Prop := ∃ c : Cl2, ValidCl2 c = true ∧ x = σ (sympRead c)
  have hMul : ∀ x y : Cl2, H x → H y → H (compCl2 x y) := by
    rintro x y ⟨c1, hc1, rfl⟩ ⟨c2, hc2, rfl⟩
    rcases hClosed c1 c2 hc1 hc2 with ⟨c3, hc3, heq⟩
    exact ⟨c3, hc3, heq⟩
  have hSurj : ∀ c : Cl2, ValidCl2 c = true → ∃ h : Cl2, ValidCl2 h = true ∧ H h ∧ sympRead h = sympRead c := by
    intro c hc
    exact ⟨σ (sympRead c), (hSec c hc).1, ⟨c, hc, rfl⟩, (hSec c hc).2⟩
  have hAll := (frattini_nonsplitting_cl2_over_sp4 H hMul hSurj).1
  rcases hAll 0 with ⟨c0, hc0, h0eq⟩
  rcases hAll 1 with ⟨c1, hc1, h1eq⟩
  have hs0 : sympRead c0 = sympRead idCl2 := by
    have hs := (hSec c0 hc0).2
    rw [← h0eq] at hs
    exact hs.symm.trans (pauli_fibre_16_distinct.1 0).2
  have hs1 : sympRead c1 = sympRead idCl2 := by
    have hs := (hSec c1 hc1).2
    rw [← h1eq] at hs
    exact hs.symm.trans (pauli_fibre_16_distinct.1 1).2
  have hp01 : pauliCl2 0 = pauliCl2 1 := by
    rw [h0eq, h1eq, hs0, hs1]
  exact (by decide : (0 : Fin 16) ≠ 1) (pauli_fibre_16_distinct.2 0 1 hp01)

/-! ### 9.2 Universal CSD-Helix Cost-Factorization Biconditional via `Obelisk.recovery_iff_constant_on_fibres` -/

theorem valid_idCl2 : ValidCl2 idCl2 = true := by decide

/-- **Universal CSD-Helix Cost-Factorization Equivalence Theorem**:
    For ANY QEC-cycle cost function `C : {x : Cl2 // ValidCl2 x = true} → Nat` satisfying `C(I) = 0`
    and left Pauli-frame subadditivity `C(P · U) ≤ C(P) + C(U)`, `C` factors through the unsigned
    symplectic projection `sympRead : Cl_2 / U(1) → Sp_4(F_2)` **if and only if** every logical Pauli
    operator has zero QEC cost (`∀ m : Fin 16, C(pauliCl2 m) = 0`).
    This unifies `[[20, 2, 6]]` `C_4`-Helix (`G_aut ⊇ P_2 / U(1) ⇒ 0` QEC cost penalty) and
    `[[60, 2, 12]]` Carbon-Helix (`G_aut ∩ P_2 / U(1) = {I} ⇒` mandatory QEC cost non-factorization). -/
theorem obelisk_universal_cost_factorization_iff
    (C : {x : Cl2 // ValidCl2 x = true} → Nat)
    (hId : C ⟨idCl2, valid_idCl2⟩ = 0)
    (hSub : ∀ (m : Fin 16) (u : {x : Cl2 // ValidCl2 x = true}),
      C ⟨compCl2 (pauliCl2 m) u.1, compCl2_pauli_left_valid m u.1 u.2⟩ ≤
        C ⟨pauliCl2 m, (pauli_fibre_16_distinct.1 m).1⟩ + C u) :
    (∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Nat,
      ∀ c : {x : Cl2 // ValidCl2 x = true}, costDecode ⟨sympRead c.1, c, rfl⟩ = C c) ↔
    (∀ m : Fin 16, C ⟨pauliCl2 m, (pauli_fibre_16_distinct.1 m).1⟩ = 0) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro hconst m
    have hs : sympRead (pauliCl2 m) = sympRead idCl2 := (pauli_fibre_16_distinct.1 m).2
    rw [hconst ⟨pauliCl2 m, (pauli_fibre_16_distinct.1 m).1⟩ ⟨idCl2, valid_idCl2⟩ hs, hId]
  · intro hzero u v hs
    let m_uv := xorFin16 (signRead u.1) (signRead v.1)
    have hv_eq : v = ⟨compCl2 (pauliCl2 m_uv) u.1, compCl2_pauli_left_valid m_uv u.1 u.2⟩ := by
      apply Subtype.ext
      exact same_symp_eq_pauli_left u.1 v.1 u.2 v.2 hs
    have hle1 : C v ≤ C u := by
      have h1 := hSub m_uv u
      rw [← hv_eq, hzero m_uv, Nat.zero_add] at h1
      exact h1
    let m_vu := xorFin16 (signRead v.1) (signRead u.1)
    have hu_eq : u = ⟨compCl2 (pauliCl2 m_vu) v.1, compCl2_pauli_left_valid m_vu v.1 v.2⟩ := by
      apply Subtype.ext
      exact same_symp_eq_pauli_left v.1 u.1 v.2 u.2 hs.symm
    have hle2 : C u ≤ C v := by
      have h2 := hSub m_vu v
      rw [← hu_eq, hzero m_vu, Nat.zero_add] at h2
      exact h2
    omega

/-! ### 9.3 Four-Level Information-Theoretic & Boolean-Sensitivity (`s = 4`) Irreducibility of Carbon-Helix QEC Cost -/

def ss4CostWitness (i : Fin 4) : Cl2 :=
  match i.val with
  | 0 => compCl2 (pauliCl2 0) chSS
  | 1 => compCl2 (pauliCl2 3) chSS
  | 2 => compCl2 (pauliCl2 1) chSS
  | _ => compCl2 (pauliCl2 6) chSS

theorem ss4CostWitness_spec :
    ∀ i : Fin 4,
      ValidCl2 (ss4CostWitness i) = true ∧
      sympRead (ss4CostWitness i) = sympRead chSS ∧
      (match lookupTok4 chTrie16 (cl2ToTok4 (ss4CostWitness i)) with | some (t, _) => t | none => 0) = i.val + 1 := by
  decide

/-- **Irreducibility Tier A — `< 2` Bits (`< 4` States) Strictly Insufficient for Carbon-Helix QEC Cost**:
    On the single symplectic fibre `π⁻¹(S_0 S_1)` (`sympRead chSS`), `optQecCostCH` takes all 4 distinct
    QEC-cycle values `{1, 2, 3, 4}`, so no supplement `tag` of fewer than `4` states (`< 2` bits) can
    recover `optQecCostCH` even when combined with full `sympRead`. -/
theorem obelisk_qec_cost_strictly_requires_4_states {k : Nat} (hk : k < 4)
    (tag : {x : Cl2 // ValidCl2 x = true} → Fin k) :
    ¬ ∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, tag c) = y} → Nat,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, costDecode ⟨(sympRead c.1, tag c), c, rfl⟩ = optQecCostCH c := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  let wElem (i : Fin 4) : {x : Cl2 // ValidCl2 x = true} := ⟨ss4CostWitness i, (ss4CostWitness_spec i).1⟩
  rcases fin_pigeonhole hk (fun i => tag (wElem i)) with ⟨i1, i2, hine, htag⟩
  have hsymp : sympRead (wElem i1).1 = sympRead (wElem i2).1 := by
    dsimp only [wElem]
    rw [(ss4CostWitness_spec i1).2.1, (ss4CostWitness_spec i2).2.1]
  have heq := hconst (wElem i1) (wElem i2) (Prod.ext hsymp htag)
  unfold optQecCostCH at heq
  dsimp only [wElem] at heq
  rw [(ss4CostWitness_spec i1).2.2, (ss4CostWitness_spec i2).2.2] at heq
  exact hine (Fin.ext (by omega))

def optUnsignedCostCH (c : {x : Cl2 // ValidCl2 x = true}) : Nat :=
  match lookupTrie16 chTrie16 (tok4SympBits (cl2ToTok4 c.1)) with
  | some packed => leafMinTier packed
  | none => 0

def optPenaltyCH (c : {x : Cl2 // ValidCl2 x = true}) : Nat :=
  optQecCostCH c - optUnsignedCostCH c

def foldDelta4Nat (d : Nat) : Nat :=
  if d == 4 then 1 else d % 4

def costRank2Bit (c : {x : Cl2 // ValidCl2 x = true}) : Fin 4 :=
  let d := optPenaltyCH c
  if d == 4 then 1 else ⟨d % 4, Nat.mod_lt d (by decide)⟩

theorem costRank2Bit_val (c : {x : Cl2 // ValidCl2 x = true}) :
    (costRank2Bit c).val = foldDelta4Nat (optPenaltyCH c) := by
  unfold costRank2Bit foldDelta4Nat
  dsimp only
  cases h : (optPenaltyCH c == 4) <;> simp [h]

def leaf2BitInjective (packed : Nat) : Bool :=
  let m := leafMinTier packed
  flat16Indices.all (fun s1 =>
    flat16Indices.all (fun s2 =>
      let t1 := (unpackEntry16 packed s1).1
      let t2 := (unpackEntry16 packed s2).1
      (foldDelta4Nat (t1 - m) != foldDelta4Nat (t2 - m)) || (t1 == t2)))

def trieAllLeaves2BitInjective : Trie16 → Bool
  | .empty => true
  | .leaf16 packed => leaf2BitInjective packed
  | .branch l r => trieAllLeaves2BitInjective l && trieAllLeaves2BitInjective r

theorem trieAllLeaves2BitInjective_lookup :
    ∀ (node : Trie16) (bs : List Bool) (packed : Nat),
      trieAllLeaves2BitInjective node = true →
      lookupTrie16 node bs = some packed →
      leaf2BitInjective packed = true
  | .empty, _, _, _, hlk => by simp [lookupTrie16] at hlk
  | .leaf16 vp, bs, packed, hv, hlk => by
    cases bs with
    | cons _ _ => simp [lookupTrie16] at hlk
    | nil =>
      simp only [lookupTrie16, Option.some.injEq] at hlk
      subst hlk; exact hv
  | .branch l r, bs, packed, hv, hlk => by
    cases bs with
    | nil => simp [lookupTrie16] at hlk
    | cons b rest =>
      simp only [trieAllLeaves2BitInjective, Bool.and_eq_true] at hv
      cases b with
      | false => exact trieAllLeaves2BitInjective_lookup l rest packed hv.1 hlk
      | true  => exact trieAllLeaves2BitInjective_lookup r rest packed hv.2 hlk

set_option maxHeartbeats 1600000 in
private theorem chTrie16_leaves_2bit_injective :
    trieAllLeaves2BitInjective chTrie16 = true := by
  decide

theorem mem_flat16Indices_signIdx4 (b0 b1 b2 b3 : Bool) :
    signIdx4 b0 b1 b2 b3 ∈ flat16Indices := by
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide

/-- **Irreducibility Tier B — Exact `2`-Bit (`Fin 4`) Nonlinear Summary Attains Full `11,520`-Element QEC-Cost Recovery**:
    Across all 720 symplectic fibres of `Cl_2 / U(1)`, `optQecCostCH` takes at most 4 distinct values
    per fibre (`3` values on 504 fibres, `4` values on 216 fibres), so the 2-bit (`Fin 4`) fibre-adaptive
    summary `costRank2Bit` attains exact QEC-cost recovery across all 11,520 signed Cliffords. -/
theorem obelisk_qec_cost_attained_by_2_bits :
    ∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, costRank2Bit c) = y} → Nat,
      ∀ c : {x : Cl2 // ValidCl2 x = true}, costDecode ⟨(sympRead c.1, costRank2Bit c), c, rfl⟩ = optQecCostCH c := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro c1 c2 hpair
  have hsymp : sympRead c1.1 = sympRead c2.1 := congrArg Prod.fst hpair
  have hrank : (costRank2Bit c1).val = (costRank2Bit c2).val := congrArg (fun x => x.2.val) hpair
  rw [costRank2Bit_val, costRank2Bit_val] at hrank
  have hbs : tok4SympBits (cl2ToTok4 c1.1) = tok4SympBits (cl2ToTok4 c2.1) :=
    tok4SympBits_eq_of_same_symp c1.1 c2.1 c1.2 c2.2 hsymp
  unfold optPenaltyCH at hrank
  unfold optQecCostCH lookupTok4 at hrank ⊢
  unfold optUnsignedCostCH at hrank
  rw [← hbs] at hrank ⊢
  cases hlk : lookupTrie16 chTrie16 (tok4SympBits (cl2ToTok4 c1.1)) with
  | none => rfl
  | some packed =>
    rw [hlk] at hrank
    try dsimp only at hrank ⊢
    have hinj := trieAllLeaves2BitInjective_lookup chTrie16 _ packed chTrie16_leaves_2bit_injective hlk
    unfold leaf2BitInjective at hinj
    rw [List.all_eq_true] at hinj
    let t1 := cl2ToTok4 c1.1
    let t2 := cl2ToTok4 c2.1
    let s1 := signIdx4 t1.t0.sgn t1.t1.sgn t1.t2.sgn t1.t3.sgn
    let s2 := signIdx4 t2.t0.sgn t2.t1.sgn t2.t2.sgn t2.t3.sgn
    have hs1 := hinj s1 (mem_flat16Indices_signIdx4 t1.t0.sgn t1.t1.sgn t1.t2.sgn t1.t3.sgn)
    rw [List.all_eq_true] at hs1
    have hs2 := hs1 s2 (mem_flat16Indices_signIdx4 t2.t0.sgn t2.t1.sgn t2.t2.sgn t2.t3.sgn)
    simp only [Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at hs2
    rcases hs2 with hne | heq
    · exact absurd hrank hne
    · exact heq

def penalty5Witness (i : Fin 5) : Cl2 :=
  match i.val with
  | 0 => idCl2
  | 1 => compCl2 (pauliCl2 3) chSS
  | 2 => pauliCl2 3
  | 3 => compCl2 (pauliCl2 6) chSS
  | _ => pauliCl2 5

theorem penalty5Witness_spec :
    ∀ i : Fin 5,
      ValidCl2 (penalty5Witness i) = true ∧
      ((match lookupTok4 chTrie16 (cl2ToTok4 (penalty5Witness i)) with | some (t, _) => t | none => 0) -
       (match lookupTrie16 chTrie16 (tok4SympBits (cl2ToTok4 (penalty5Witness i))) with | some p => leafMinTier p | none => 0)) = i.val := by
  decide

/-- **Irreducibility Tier C — Global Fibre-Independent QEC Penalty (`Δc = c - c*`) Strictly Requires `5` States (`> 2` Bits)**:
    Because `optPenaltyCH` takes all 5 integer values `{0, 1, 2, 3, 4}` across `Cl_2 / U(1)`, no 2-bit
    (`Fin 4`, or any `< 5`-state) summary can recover the QEC-cycle penalty without conditioning on `sympRead`. -/
theorem obelisk_fibre_independent_penalty_strictly_requires_5_states {k : Nat} (hk : k < 5)
    (tag : {x : Cl2 // ValidCl2 x = true} → Fin k) :
    ¬ ∃ penDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, tag c = y} → Nat,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, penDecode ⟨tag c, c, rfl⟩ = optPenaltyCH c := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  let pElem (i : Fin 5) : {x : Cl2 // ValidCl2 x = true} := ⟨penalty5Witness i, (penalty5Witness_spec i).1⟩
  rcases fin_pigeonhole hk (fun i => tag (pElem i)) with ⟨i1, i2, hine, htag⟩
  have heq := hconst (pElem i1) (pElem i2) htag
  unfold optPenaltyCH optQecCostCH optUnsignedCostCH at heq
  dsimp only [pElem] at heq
  rw [(penalty5Witness_spec i1).2, (penalty5Witness_spec i2).2] at heq
  exact hine (Fin.ext heq)

def dropSignBit (drop : Fin 4) (m : Fin 16) : Fin 8 :=
  let b0 := decide ((m.val &&& 1) ≠ 0)
  let b1 := decide ((m.val &&& 2) ≠ 0)
  let b2 := decide ((m.val &&& 4) ≠ 0)
  let b3 := decide ((m.val &&& 8) ≠ 0)
  let pack3 (x y z : Bool) : Fin 8 :=
    ⟨(if x then 1 else 0) + (if y then 2 else 0) + (if z then 4 else 0), by
      cases x <;> cases y <;> cases z <;> decide⟩
  match drop.val with
  | 0 => pack3 b1 b2 b3
  | 1 => pack3 b0 b2 b3
  | 2 => pack3 b0 b1 b3
  | _ => pack3 b0 b1 b2

def flipRawBitWitness (drop : Fin 4) : Cl2 :=
  match drop.val with
  | 0 => compCl2 (pauliCl2 1) chSS
  | 1 => compCl2 (pauliCl2 2) chSS
  | 2 => compCl2 (pauliCl2 4) chSS
  | _ => compCl2 (pauliCl2 8) chSS

theorem flipRawBitWitness_spec :
    ValidCl2 chSS = true ∧
    (match lookupTok4 chTrie16 (cl2ToTok4 chSS) with | some (t, _) => t | none => 0) = 1 ∧
    ∀ drop : Fin 4,
      ValidCl2 (flipRawBitWitness drop) = true ∧
      sympRead (flipRawBitWitness drop) = sympRead chSS ∧
      dropSignBit drop (signRead (flipRawBitWitness drop)) = dropSignBit drop (signRead chSS) ∧
      (match lookupTok4 chTrie16 (cl2ToTok4 (flipRawBitWitness drop)) with | some (t, _) => t | none => 0) = 3 := by
  decide

/-- **Irreducibility Tier D — Full Boolean Sensitivity (`s = 4`) & Indispensability of All 4 Raw Pauli-Frame Bits**:
    Even though a 2-bit *nonlinear* summary (`costRank2Bit`) suffices to recover `optQecCostCH`,
    dropping **any single one** (`drop : Fin 4`) of the 4 raw Pauli-frame sign bits `(b_0, b_1, a_0, a_1)`
    makes `optQecCostCH` unrecoverable even given full `sympRead` and the remaining 3 raw Pauli-frame
    bits (`Fin 8`), because flipping any single raw sign bit at `chSS` jumps optimal QEC cost from `1` to `3`!
    This proves an exact **2-bit gap (`4` raw probe bits vs. `2` compressed summary bits)**. -/
theorem obelisk_all_4_raw_pauli_bits_indispensable_for_qec_cost (drop : Fin 4) :
    ¬ ∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, dropSignBit drop (signRead c.1)) = y} → Nat,
        ∀ c : {x : Cl2 // ValidCl2 x = true},
          costDecode ⟨(sympRead c.1, dropSignBit drop (signRead c.1)), c, rfl⟩ = optQecCostCH c := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hs := flipRawBitWitness_spec
  let cBase : {x : Cl2 // ValidCl2 x = true} := ⟨chSS, hs.1⟩
  let cFlip : {x : Cl2 // ValidCl2 x = true} := ⟨flipRawBitWitness drop, (hs.2.2 drop).1⟩
  have hcoll : (sympRead cFlip.1, dropSignBit drop (signRead cFlip.1)) =
               (sympRead cBase.1, dropSignBit drop (signRead cBase.1)) :=
    Prod.ext (hs.2.2 drop).2.1 (hs.2.2 drop).2.2.1
  have heq := hconst cFlip cBase hcoll
  unfold optQecCostCH at heq
  dsimp only [cFlip, cBase] at heq
  rw [(hs.2.2 drop).2.2.2, hs.2.1] at heq
  omega

/-! ### 9.4 Live Multi-Gate Continuation Memory (`ObeliskSearch.independent_lower_bound` & Depth-1 Observability) -/

def pauliFrameBitPred (m : Fin 16) (i : Fin 4) : Prop :=
  decide ((m.val &&& (1 <<< i.val)) ≠ 0) = true

theorem pauliFrameBitPred_inj (m1 m2 : Fin 16)
    (h : ∀ i : Fin 4, pauliFrameBitPred m1 i ↔ pauliFrameBitPred m2 i) :
    m1 = m2 := by
  have hb (i : Fin 4) : decide ((m1.val &&& (1 <<< i.val)) ≠ 0) = decide ((m2.val &&& (1 <<< i.val)) ≠ 0) := by
    cases h1 : decide ((m1.val &&& (1 <<< i.val)) ≠ 0) <;>
    cases h2 : decide ((m2.val &&& (1 <<< i.val)) ≠ 0)
    · rfl
    · exfalso; have := (h i).mpr h2; unfold pauliFrameBitPred at this; rw [h1] at this; contradiction
    · exfalso; have := (h i).mp h1; unfold pauliFrameBitPred at this; rw [h2] at this; contradiction
    · rfl
  have h0 := hb 0; have h1 := hb 1; have h2 := hb 2; have h3 := hb 3
  clear h hb
  revert m1 m2 h0 h1 h2 h3; decide

/-- **Obelisk Continuation-Memory Lower Bound (`ObeliskSearch.independent_lower_bound`)**:
    Under live multi-gate continuation (`ObeliskSearch.SameFuture (ObeliskSearch.pairs (I := Fin 4))`),
    no finite-state controller of fewer than `16` states (`< 4` bits) can merge two distinct 4-bit
    logical Pauli frames without corrupting future continuation outcomes. -/
theorem obelisk_pauli_frame_no_sub16_continuation_record {k : Nat} (hk : k < 16)
    (record : (Fin 4 × Bool → Prop) → Fin k)
    (valid : ∀ s t, record s = record t → ObeliskSearch.SameFuture (ObeliskSearch.pairs (I := Fin 4)) s t) :
    False := by
  rcases fin_pigeonhole hk (fun m : Fin 16 => record (ObeliskSearch.select (pauliFrameBitPred m))) with
    ⟨m1, m2, hmne, heq⟩
  have hiff := ObeliskSearch.independent_lower_bound record valid
    (pauliFrameBitPred m1) (pauliFrameBitPred m2) heq
  exact hmne (pauliFrameBitPred_inj m1 m2 hiff)

def obs1StepX0Sign (c : Cl2) : Option CHGen → Bool
  | none   => wordSignBit c.x0
  | some g => wordSignBit (compCl2 (chGenCl2 g) c).x0

def all1StepProbes : List (Option CHGen) :=
  [none, some (.aut .swap), some (.aut .cxswap), some (.aut .hswap), some .cz, some .ss]

/-- **Depth-1 Dynamical Observability of All 16 Logical Pauli Frames (`class_counts_by_depth = [2, 16]`)**:
    Even when observing ONLY the 1-bit `X_0`-sign readout `wordSignBit c.x0`, at most **1 step** of
    Carbon-Helix native Clifford composition separates every pair `m1 ≠ m2 : Fin 16` of logical Pauli
    frames (proving minimal Moore-machine state complexity = `16` states / `4` bits at horizon `1`). -/
theorem carbon_helix_depth1_single_bit_separates_all_16_pauli_frames :
    ∀ m1 m2 : Fin 16, m1 ≠ m2 →
      ∃ probe ∈ all1StepProbes,
        obs1StepX0Sign (pauliCl2 m1) probe ≠ obs1StepX0Sign (pauliCl2 m2) probe := by
  decide


end CarbonHelixStudy

#print axioms CarbonHelixStudy.compiled_action_chain60
#print axioms CarbonHelixStudy.carbon_helix_exact_distance_12
#print axioms CarbonHelixStudy.appendixB_printed_87_typo_breaks_stabilizer
#print axioms CarbonHelixStudy.all_carbon_helix_gadgets_preserve_stab60
#print axioms CarbonHelixStudy.carbon_helix_physical_gadget_logical_actions
#print axioms CarbonHelixStudy.bridge_60q_to_2q
#print axioms CarbonHelixStudy.carbon_helix_no_unsigned_symplectic_decoder
#print axioms CarbonHelixStudy.obelisk_attaining_4bit_pauli_frame_decoder
#print axioms CarbonHelixStudy.obelisk_four_bits_strictly_necessary
#print axioms CarbonHelixStudy.carbon_helix_automorphism_group_exact_order_12
#print axioms CarbonHelixStudy.carbon_helix_aut_plus_cz_split_order_36
#print axioms CarbonHelixStudy.carbon_helix_exact_qec_histograms
#print axioms CarbonHelixStudy.carbon_helix_optimal_qec_lower_bound
#print axioms CarbonHelixStudy.carbon_helix_generates_all_11520_with_exact_qec_cost
#print axioms CarbonHelixStudy.obelisk_carbon_helix_qec_cost_not_recoverable_from_symplectic
#print axioms CarbonHelixStudy.every_cyclic_sp4_splits_in_cl2
#print axioms CarbonHelixStudy.frattini_nonsplitting_cl2_over_sp4
#print axioms CarbonHelixStudy.no_homomorphic_section_sp4_to_cl2
#print axioms CarbonHelixStudy.obelisk_universal_cost_factorization_iff
#print axioms CarbonHelixStudy.obelisk_qec_cost_strictly_requires_4_states
#print axioms CarbonHelixStudy.obelisk_qec_cost_attained_by_2_bits
#print axioms CarbonHelixStudy.obelisk_fibre_independent_penalty_strictly_requires_5_states
#print axioms CarbonHelixStudy.obelisk_all_4_raw_pauli_bits_indispensable_for_qec_cost
#print axioms CarbonHelixStudy.obelisk_pauli_frame_no_sub16_continuation_record
#print axioms CarbonHelixStudy.carbon_helix_depth1_single_bit_separates_all_16_pauli_frames
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms ObeliskSearch.independent_lower_bound
