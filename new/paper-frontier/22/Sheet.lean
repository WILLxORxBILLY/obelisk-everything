import Std
set_option maxRecDepth 16384
set_option maxHeartbeats 10000000
namespace Sheet

-- d models the determinant of minus identity on the chosen kernel.
theorem balance {G : Type} (op : G → G → G)
    [Std.Associative op] [Std.Commutative op] (unit d : G)
    (left : ∀ x, op unit x = x) (right : ∀ x, op x unit = x)
    (two : op d d = unit)
    (f r : Nat → G) (cancel : ∀ i, op (f i) (r i) = unit)
    (h0 : (op (op (f 29) (r 30)) (op (f 34) (f 43))) = d)
    (h1 : (op (op (f 14) (r 15)) (op (f 21) (r 38))) = d)
    (h2 : (op (op (r 29) (f 33)) (op (r 37) (r 70))) = d)
    (h3 : (op (op (r 43) (f 48)) (op (r 50) (r 74))) = d)
    (h4 : (op (op (f 38) (r 39)) (op (f 42) (f 74))) = d)
    (h5 : (op (op (r 14) (f 19)) (op (r 22) (f 70))) = d)
    (h6 : (op (op (r 7) (f 8)) (op (r 10) (f 20))) = d)
    (h7 : (op (op (f 7) (r 9)) (op (f 12) (r 56))) = d)
    (h8 : (op (op (f 56) (r 57)) (op (f 58) (f 68))) = d)
    (h9 : (op (op (r 20) (f 22)) (op (r 25) (r 68))) = d)
    (h10 : (op (op (r 34) (f 36)) (op (r 44) (r 51))) = d)
    (h11 : (op (op (f 30) (r 33)) (op (f 50) (r 71))) = d)
    (h12 : (op (op (f 51) (r 53)) (op (f 57) (f 71))) = d)
    (h13 : (op (op (f 35) (r 36)) (op (r 40) (f 41))) = d)
    (h14 : (op (op (f 10) (r 11)) (op (f 24) (r 35))) = d)
    (h15 : (op (op (r 8) (f 9)) (op (r 21) (r 41))) = d)
    (h16 : (op (op (f 31) (r 32)) (op (r 45) (f 46))) = d)
    (h17 : (op (op (r 72) (f 73)) (op (f 75) (r 76))) = d)
    (h18 : (op (op (r 62) (f 63)) (op (r 67) (f 69))) = d)
    (h19 : (op (op (f 62) (r 65)) (op (f 66) (f 76))) = d)
    (h20 : (op (op (r 31) (f 33)) (op (r 55) (f 72))) = d)
    (h21 : (op (op (r 46) (f 49)) (op (r 58) (r 69))) = d)
    (h22 : (op (op (f 32) (r 33)) (op (f 59) (r 73))) = d)
    (h23 : (op (op (f 45) (r 48)) (op (f 55) (r 75))) = d)
    (h24 : (op (op (r 0) (f 1)) (op (r 26) (f 44))) = d)
    (h25 : (op (op (r 4) (f 5)) (op (r 17) (f 40))) = d)
    (h26 : (op (op (f 4) (r 6)) (op (f 18) (r 60))) = d)
    (h27 : (op (op (f 0) (r 2)) (op (f 27) (f 60))) = d)
    (h28 : (op (op (r 16) (f 17)) (op (f 23) (r 24))) = d)
    (h29 : (op (op (f 11) (r 13)) (op (f 37) (r 64))) = d)
    (h30 : (op (op (f 16) (r 19)) (op (f 54) (f 64))) = d)
    (h31 : (op (op (r 5) (f 6)) (op (r 42) (f 61))) = d)
    (h32 : (op (op (r 1) (f 3)) (op (r 47) (r 61))) = d)
    (h33 : (op (op (f 26) (r 28)) (op (f 52) (f 67))) = d)
    (h34 : (op (op (r 23) (f 25)) (op (r 54) (r 63))) = d)
    (h35 : (op (op (r 12) (f 13)) (op (r 59) (f 65))) = d)
    (h36 : (op (op (f 15) (r 18)) (op (f 39) (r 66))) = d)
    (h37 : (op (op (f 2) (r 3)) (op (r 52) (f 53))) = d)
    (h38 : (op (op (r 27) (f 28)) (op (f 47) (r 49))) = d)
    : d = unit := by
  have h : (op (op (op (op (op (op (op (f 29) (r 30)) (op (f 34) (f 43))) (op (op (f 14) (r 15)) (op (f 21) (r 38)))) (op (op (op (r 29) (f 33)) (op (r 37) (r 70))) (op (op (r 43) (f 48)) (op (r 50) (r 74))))) (op (op (op (op (f 38) (r 39)) (op (f 42) (f 74))) (op (op (r 14) (f 19)) (op (r 22) (f 70)))) (op (op (op (r 7) (f 8)) (op (r 10) (f 20))) (op (op (op (f 7) (r 9)) (op (f 12) (r 56))) (op (op (f 56) (r 57)) (op (f 58) (f 68))))))) (op (op (op (op (op (r 20) (f 22)) (op (r 25) (r 68))) (op (op (r 34) (f 36)) (op (r 44) (r 51)))) (op (op (op (f 30) (r 33)) (op (f 50) (r 71))) (op (op (op (f 51) (r 53)) (op (f 57) (f 71))) (op (op (f 35) (r 36)) (op (r 40) (f 41)))))) (op (op (op (op (f 10) (r 11)) (op (f 24) (r 35))) (op (op (r 8) (f 9)) (op (r 21) (r 41)))) (op (op (op (f 31) (r 32)) (op (r 45) (f 46))) (op (op (op (r 72) (f 73)) (op (f 75) (r 76))) (op (op (r 62) (f 63)) (op (r 67) (f 69)))))))) (op (op (op (op (op (op (f 62) (r 65)) (op (f 66) (f 76))) (op (op (r 31) (f 33)) (op (r 55) (f 72)))) (op (op (op (r 46) (f 49)) (op (r 58) (r 69))) (op (op (op (f 32) (r 33)) (op (f 59) (r 73))) (op (op (f 45) (r 48)) (op (f 55) (r 75)))))) (op (op (op (op (r 0) (f 1)) (op (r 26) (f 44))) (op (op (r 4) (f 5)) (op (r 17) (f 40)))) (op (op (op (f 4) (r 6)) (op (f 18) (r 60))) (op (op (op (f 0) (r 2)) (op (f 27) (f 60))) (op (op (r 16) (f 17)) (op (f 23) (r 24))))))) (op (op (op (op (op (f 11) (r 13)) (op (f 37) (r 64))) (op (op (f 16) (r 19)) (op (f 54) (f 64)))) (op (op (op (r 5) (f 6)) (op (r 42) (f 61))) (op (op (op (r 1) (f 3)) (op (r 47) (r 61))) (op (op (f 26) (r 28)) (op (f 52) (f 67)))))) (op (op (op (op (r 23) (f 25)) (op (r 54) (r 63))) (op (op (r 12) (f 13)) (op (r 59) (f 65)))) (op (op (op (f 15) (r 18)) (op (f 39) (r 66))) (op (op (op (f 2) (r 3)) (op (r 52) (f 53))) (op (op (r 27) (f 28)) (op (f 47) (r 49))))))))) =
      (op (op (op (op (op (op (op (f 29) (r 29)) (op (f 34) (r 34))) (op (op (f 43) (r 43)) (op (f 14) (r 14)))) (op (op (op (f 21) (r 21)) (op (f 33) (r 33))) (op (op (f 48) (r 48)) (op (op (f 38) (r 38)) (op (f 42) (r 42)))))) (op (op (op (op (f 74) (r 74)) (op (f 19) (r 19))) (op (op (f 70) (r 70)) (op (op (f 8) (r 8)) (op (f 20) (r 20))))) (op (op (op (f 7) (r 7)) (op (f 12) (r 12))) (op (op (f 56) (r 56)) (op (op (f 58) (r 58)) (op (f 68) (r 68))))))) (op (op (op (op (op (f 22) (r 22)) (op (f 36) (r 36))) (op (op (f 30) (r 30)) (op (op (f 50) (r 50)) (op (f 51) (r 51))))) (op (op (op (f 57) (r 57)) (op (f 71) (r 71))) (op (op (f 35) (r 35)) (op (op (f 41) (r 41)) (op (f 10) (r 10)))))) (op (op (op (op (f 24) (r 24)) (op (f 9) (r 9))) (op (op (f 31) (r 31)) (op (op (f 46) (r 46)) (op (f 73) (r 73))))) (op (op (op (f 75) (r 75)) (op (f 63) (r 63))) (op (op (f 69) (r 69)) (op (op (f 62) (r 62)) (op (f 66) (r 66)))))))) (op (op (op (op (op (op (f 76) (r 76)) (op (f 33) (r 33))) (op (op (f 72) (r 72)) (op (f 49) (r 49)))) (op (op (op (f 32) (r 32)) (op (f 59) (r 59))) (op (op (f 45) (r 45)) (op (op (f 55) (r 55)) (op (f 1) (r 1)))))) (op (op (op (op (f 44) (r 44)) (op (f 5) (r 5))) (op (op (f 40) (r 40)) (op (op (f 4) (r 4)) (op (f 18) (r 18))))) (op (op (op (f 0) (r 0)) (op (f 27) (r 27))) (op (op (f 60) (r 60)) (op (op (f 17) (r 17)) (op (f 23) (r 23))))))) (op (op (op (op (op (f 11) (r 11)) (op (f 37) (r 37))) (op (op (f 16) (r 16)) (op (op (f 54) (r 54)) (op (f 64) (r 64))))) (op (op (op (f 6) (r 6)) (op (f 61) (r 61))) (op (op (f 3) (r 3)) (op (op (f 26) (r 26)) (op (f 52) (r 52)))))) (op (op (op (op (f 67) (r 67)) (op (f 25) (r 25))) (op (op (f 13) (r 13)) (op (op (f 65) (r 65)) (op (f 15) (r 15))))) (op (op (op (f 39) (r 39)) (op (f 2) (r 2))) (op (op (f 53) (r 53)) (op (op (f 28) (r 28)) (op (f 47) (r 47))))))))) := by ac_rfl
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33, h34, h35, h36, h37, h38, cancel, two, left, right] at h
  exact h

theorem blocks (prev now after m : Nat)
    (p : 2 ∣ prev) (q : 2 ∣ after)
    (dif : 2 * now = prev + after + m) : 2 ∣ m := by omega

theorem small (d a b : Nat) (total : d = 2 * (a+b)) (dim : d = 4)
    (pa : 2 ∣ a) (pb : 2 ∣ b) (pos : a > 0) : a = 2 ∧ b = 0 := by omega

theorem noLongBlock (first total : Nat) (m : total = 2)
    (p : 0 < first) (q : first ≤ total) (h : 2 ∣ first) : first = total := by omega

#print axioms balance
#print axioms blocks
#print axioms small
#print axioms noLongBlock
end Sheet
