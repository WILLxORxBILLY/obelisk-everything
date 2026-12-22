import Receiver
namespace Receiver
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 28000
set_option synthInstance.maxSize 4000
def number (r : Rule) := r.e.val+4*(r.o.val+4*(r.s.val+4*(r.E.val+4*(r.O.val+4*r.S.val))))
-- A proposed closed set of reachable points for each surviving rival.
def barrier (r : Rule) : Nat := match number r with
  | 44 => 38551
  | 60 => 38551
  | 128 => 21845
  | 179 => 26985
  | 183 => 26985
  | 187 => 26985
  | 191 => 26985
  | 192 => 21845
  | 243 => 26985
  | 247 => 26985
  | 251 => 26985
  | 255 => 26985
  | 300 => 38551
  | 316 => 38551
  | 384 => 21845
  | 448 => 21845
  | 526 => 55231
  | 556 => 38551
  | 572 => 38551
  | 640 => 21845
  | 661 => 39321
  | 704 => 21845
  | 782 => 38583
  | 783 => 38591
  | 798 => 38583
  | 799 => 38591
  | 812 => 38551
  | 813 => 38559
  | 828 => 38551
  | 829 => 38559
  | 896 => 21845
  | 960 => 21845
  | 1152 => 21845
  | 1203 => 26985
  | 1207 => 26985
  | 1211 => 26985
  | 1215 => 26985
  | 1216 => 21845
  | 1267 => 26985
  | 1271 => 26985
  | 1275 => 26985
  | 1279 => 26985
  | 1408 => 21845
  | 1472 => 21845
  | 1664 => 21845
  | 1685 => 39321
  | 1728 => 21845
  | 1920 => 21845
  | 1984 => 21845
  | 2048 => 21845
  | 2099 => 26985
  | 2103 => 26985
  | 2107 => 26985
  | 2111 => 26985
  | 2112 => 21845
  | 2163 => 26985
  | 2167 => 26985
  | 2171 => 26985
  | 2175 => 26985
  | 2304 => 21845
  | 2368 => 21845
  | 2410 => 42405
  | 2560 => 21845
  | 2624 => 21845
  | 2816 => 21845
  | 2880 => 21845
  | 3072 => 21845
  | 3123 => 26985
  | 3127 => 26985
  | 3131 => 26985
  | 3135 => 26985
  | 3136 => 21845
  | 3187 => 26985
  | 3191 => 26985
  | 3195 => 26985
  | 3199 => 26985
  | 3328 => 21845
  | 3392 => 21845
  | 3434 => 42405
  | 3584 => 21845
  | 3648 => 21845
  | 3840 => 21845
  | 3904 => 21845
  | 4035 => 43691
  | 4039 => 43691
  | 4043 => 43691
  | 4046 => 43695
  | 4047 => 43691
  | 4051 => 43691
  | 4055 => 43691
  | 4059 => 43691
  | 4062 => 43695
  | 4063 => 43691
  | 4076 => 43711
  | 4077 => 43707
  | 4089 => 60351
  | 4092 => 43711
  | 4093 => 43707
  | _ => 0

theorem sieve : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    (sensitive r false || sensitive r true)=true → tests r=true →
    Class r ∨ Safe r (barrier r) := by
  unfold Safe Class
  decide +kernel

theorem rigidity (r : Rule) (h : tests r=true) (a : Active r) : Class r := by
  have j : (sensitive r false || sensitive r true)=true := by
    obtain ⟨b,_,_,e⟩ := a
    have k : sensitive r b=true := bne_iff_ne.mpr e
    cases b <;> simp [k]
  exact (sieve r.e r.o r.s r.E r.O r.S j h).resolve_right (fun s => guard s a)

end Receiver
