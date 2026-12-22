import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sece830c195d153f05467d3d7889dc5a339aed58956f35a6ed0a033615decb4fa
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v8_0 : Nat := v5_0
theorem j1 : (force 3 [v5_0] 0 (v8_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j2 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v12_0 : Nat := v5_0
theorem j4 : (force 3 [v5_0] 0 (v12_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j5 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end Sece830c195d153f05467d3d7889dc5a339aed58956f35a6ed0a033615decb4fa
namespace Seddff04d757bff68b578833c5ae40ab9d67555c6a02b984c168c9e007a20ba13
def v3_0 : Nat := 10
def v4_0 : Nat := 12
def v5_0 : Nat := 6
def v6_0 : Nat := (v3_0 ^^^ v3_0)
def v7_0 : Nat := 15
theorem j0 : covers 15 [v6_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j3 : covers 15 [v4_0,v5_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := (v4_0 ^^^ v5_0)
theorem j4 : (force 15 [v6_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j5 : covers 15 [v6_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j8 : covers 15 [v3_0,v5_0] [v4_0] = true := by decide +kernel
def v18_0 : Nat := (v3_0 ^^^ v5_0)
theorem j9 : (force 15 [v6_0] 0 (v18_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j10 : covers 15 [v6_0] [v5_0] = false := by decide +kernel
theorem j11 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j12 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
theorem j13 : covers 15 [v3_0,v4_0] [v5_0] = true := by decide +kernel
def v24_0 : Nat := (v3_0 ^^^ v4_0)
theorem j14 : (force 15 [v6_0] 0 (v24_0 ^^^ v5_0) == 1) = true := by decide +kernel
end Seddff04d757bff68b578833c5ae40ab9d67555c6a02b984c168c9e007a20ba13
namespace Sedf78c54f8ee7a43f7b7dd62c963da2e401c200de65bd5d015718932f83d49fa
def v3_0 : Nat := 5
def v4_0 : Nat := 6
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end Sedf78c54f8ee7a43f7b7dd62c963da2e401c200de65bd5d015718932f83d49fa
namespace See00e7c4a08f21121c210316789c0a9b08177a71e9b4f5cbbdecdc20ca7f1344
def v3_0 : Nat := 1
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 3 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
end See00e7c4a08f21121c210316789c0a9b08177a71e9b4f5cbbdecdc20ca7f1344
namespace See94a109a7261243c5bb1469d15eca26b3a7d7cd32f9c048accd9f98acaab3ff
def v3_0 : Nat := 8
def v4_0 : Nat := 12
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end See94a109a7261243c5bb1469d15eca26b3a7d7cd32f9c048accd9f98acaab3ff
namespace See9d42f83e6019f2dc217f3f8f5a89df1a4197c952d323afd09ccfd9a9962f10
def v3_0 : Nat := 2
def v4_0 : Nat := 2
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 3
theorem j0 : covers 3 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := v4_0
theorem j2 : (force 3 [v5_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := v3_0
theorem j5 : (force 3 [v5_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
end See9d42f83e6019f2dc217f3f8f5a89df1a4197c952d323afd09ccfd9a9962f10
namespace Sf4075d05e2b3c483faa2c22f4b2dc6ba2619fa448eefd2e0b9d35dbb65afd0a6
def v3_0 : Nat := 2
def v4_0 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 1
def v7_0 : Nat := (v3_0 ^^^ v3_0)
def v8_0 : Nat := 3
theorem j0 : covers 3 [v7_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 3 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 3 [v5_0] [v3_0] = true := by decide +kernel
def v12_0 : Nat := v5_0
theorem j3 : (force 3 [v7_0] 0 (v12_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j4 : covers 3 [v6_0] [v3_0] = true := by decide +kernel
def v15_0 : Nat := (v8_0 ^^^ v6_0)
theorem j5 : (force 3 [v7_0] 0 (v15_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j6 : covers 3 [v4_0,v5_0,v6_0] [v3_0] = true := by decide +kernel
theorem j7 : covers 3 [v7_0] [v4_0] = true := by decide +kernel
def v19_0 : Nat := v8_0
theorem j8 : (force 3 [v7_0] 0 (v19_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j9 : covers 3 [v3_0] [v4_0] = true := by decide +kernel
theorem j10 : covers 3 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 3 [v6_0] [v4_0] = true := by decide +kernel
theorem j12 : covers 3 [v3_0,v5_0,v6_0] [v4_0] = true := by decide +kernel
theorem j13 : covers 3 [v7_0] [v5_0] = false := by decide +kernel
theorem j14 : covers 3 [v3_0] [v5_0] = true := by decide +kernel
def v27_0 : Nat := v3_0
theorem j15 : (force 3 [v7_0] 0 (v27_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j16 : covers 3 [v4_0] [v5_0] = false := by decide +kernel
theorem j17 : covers 3 [v6_0] [v5_0] = true := by decide +kernel
def v31_0 : Nat := (v8_0 ^^^ v6_0)
theorem j18 : (force 3 [v7_0] 0 (v31_0 ^^^ v5_0) == 1) = true := by decide +kernel
theorem j19 : covers 3 [v3_0,v4_0,v6_0] [v5_0] = true := by decide +kernel
theorem j20 : covers 3 [v7_0] [v6_0] = false := by decide +kernel
theorem j21 : covers 3 [v3_0] [v6_0] = true := by decide +kernel
def v36_0 : Nat := (v8_0 ^^^ v3_0)
theorem j22 : (force 3 [v7_0] 0 (v36_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j23 : covers 3 [v4_0] [v6_0] = false := by decide +kernel
theorem j24 : covers 3 [v5_0] [v6_0] = true := by decide +kernel
def v40_0 : Nat := (v8_0 ^^^ v5_0)
theorem j25 : (force 3 [v7_0] 0 (v40_0 ^^^ v6_0) == 1) = true := by decide +kernel
theorem j26 : covers 3 [v3_0,v4_0,v5_0] [v6_0] = true := by decide +kernel
end Sf4075d05e2b3c483faa2c22f4b2dc6ba2619fa448eefd2e0b9d35dbb65afd0a6
namespace Sf433410b128befda221d958b44f40360738b760467531f8b838a84d79cb728c1
def v3_0 : Nat := 12
def v4_0 : Nat := 3
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
def v9_0 : Nat := (v6_0 ^^^ v4_0)
theorem j2 : (force 15 [v5_0] 0 (v9_0 ^^^ v3_0) == 1) = true := by decide +kernel
theorem j3 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
def v13_0 : Nat := (v6_0 ^^^ v3_0)
theorem j5 : (force 15 [v5_0] 0 (v13_0 ^^^ v4_0) == 1) = true := by decide +kernel
end Sf433410b128befda221d958b44f40360738b760467531f8b838a84d79cb728c1
namespace Sf6aeac58b843d949ca084784c32952781267827b480d148a05e2fcec6bd91476
def v3_0 : Nat := 1
def v4_0 : Nat := 4
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 7
theorem j0 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v5_0] [v4_0] = false := by decide +kernel
theorem j3 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
end Sf6aeac58b843d949ca084784c32952781267827b480d148a05e2fcec6bd91476
namespace Sf6f5f573395a90b425f3cf7aa4c5db442782a89a539b5fae90bc399817e11906
def v3_0 : Nat := 3
def v4_0 : Nat := 15
def v5_0 : Nat := (v3_0 ^^^ v3_0)
def v6_0 : Nat := 15
theorem j0 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j1 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
def v10_0 : Nat := v6_0
theorem j3 : (force 15 [v5_0] 0 (v10_0 ^^^ v4_0) == 1) = true := by decide +kernel
theorem j4 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end Sf6f5f573395a90b425f3cf7aa4c5db442782a89a539b5fae90bc399817e11906
