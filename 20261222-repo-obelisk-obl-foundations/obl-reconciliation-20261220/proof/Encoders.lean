import Kernel
open OblStudy
set_option maxRecDepth 8000
namespace Sbe1204d174a7bc28863620a7f658b84cf896b2736666c13117e14303b68d04e6
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end Sbe1204d174a7bc28863620a7f658b84cf896b2736666c13117e14303b68d04e6
namespace S59dac8c1d48070a9cd1b36965dcb2ae70b91938b4b51faeb9cfd90ac20b88007
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 240
def v6_0 : Nat := 160
def v7_0 : Nat := 204
def v8_0 : Nat := v6_0
def v9_0 : Nat := (v3_0 ^^^ (v7_0 &&& (v3_0 ^^^ v4_0)))
def v10_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v3_0)))
def v11_0 : Nat := (v9_0 ^^^ (v5_0 &&& (v9_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v8_0 ^^^ 160)
theorem j0 : (force 255 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 72)
theorem j1 : (force 255 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
end S59dac8c1d48070a9cd1b36965dcb2ae70b91938b4b51faeb9cfd90ac20b88007
namespace S74ccf6bd140e5836b237fbdc2b0491b258cda8543349ce030b1365c51e0fd0b9
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 4
def v5_0 : Nat := 6
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S74ccf6bd140e5836b237fbdc2b0491b258cda8543349ce030b1365c51e0fd0b9
namespace Sbbcdbcbaa2496cf70feffe6a0693b2c62eb04e29a52ecb10d787841be77bb288
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 16
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v4_0
def v9_0 : Nat := (v7_0 ^^^ 16)
theorem j0 : (force 31 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
def v11_0 : Nat := (v8_0 ^^^ 8)
theorem j1 : (force 31 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
end Sbbcdbcbaa2496cf70feffe6a0693b2c62eb04e29a52ecb10d787841be77bb288
namespace Seca7bb6ac4c12e9c21d63b70837319443e00e751f3d82e82affa71081cfe5f08
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 96
def v5_0 : Nat := 124
def v6_0 : Nat := 112
def v7_0 : Nat := 42
def v8_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := (v5_0 ^^^ (v6_0 &&& (v5_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v11_0 ^^^ 76)
theorem j0 : (force 127 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Seca7bb6ac4c12e9c21d63b70837319443e00e751f3d82e82affa71081cfe5f08
namespace S3e853f7daf2590578ddae2f492217c39ab29f9f58a5af58f068fca9eea73d348
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 16
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 16)
theorem j0 : (force 63 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end S3e853f7daf2590578ddae2f492217c39ab29f9f58a5af58f068fca9eea73d348
namespace Se52813bdbf5f906d2f1ddf5e58ef03e589a3eea259037eb268ac8cbb3ab79aba
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xa18
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 0xa18)
theorem j0 : (force 0xffff [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end Se52813bdbf5f906d2f1ddf5e58ef03e589a3eea259037eb268ac8cbb3ab79aba
namespace S5b48f2135142ac04ac4e54e6e0c883d980c56fbd206dafba18e7338652b66994
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end S5b48f2135142ac04ac4e54e6e0c883d980c56fbd206dafba18e7338652b66994
namespace Scc903c711a9df35e119802927552a0733a42fa03a8f0d5254784eb70f7b7cdb6
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0x33cc
def v5_0 : Nat := 0x5a5a
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 0x7bde)
theorem j0 : (force 0xffff [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end Scc903c711a9df35e119802927552a0733a42fa03a8f0d5254784eb70f7b7cdb6
namespace Sfb87ddb049e4f5097ccf9f219c05802b33c3cd29c8595cb6fba0e660f0bdd730
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 16
def v5_0 : Nat := 122
def v6_0 : Nat := 124
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v4_0
def v10_0 : Nat := (v8_0 ^^^ 120)
theorem j0 : (force 255 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 16)
theorem j1 : (force 255 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Sfb87ddb049e4f5097ccf9f219c05802b33c3cd29c8595cb6fba0e660f0bdd730
namespace S387f59ea94296351f48addddf9a5cb2997babf6c320628d78a1d4afba4331af2
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end S387f59ea94296351f48addddf9a5cb2997babf6c320628d78a1d4afba4331af2
namespace S3c375b309ebaf13df52cf84db241ccfce54060bc8c7a1bd20bc67f777cba3339
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := v4_0
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v6_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 6)
theorem j1 : (force 15 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end S3c375b309ebaf13df52cf84db241ccfce54060bc8c7a1bd20bc67f777cba3339
namespace Se158d563ba4586283259d4e4cfc07739d99229347acc9de09939932cf3d19dde
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end Se158d563ba4586283259d4e4cfc07739d99229347acc9de09939932cf3d19dde
namespace Sd6a8457334501c9f8e4f3e7ee8ac44d666bb1baeb5fcac11ba961ff7f56a5d18
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end Sd6a8457334501c9f8e4f3e7ee8ac44d666bb1baeb5fcac11ba961ff7f56a5d18
namespace Sa5002bb1cac900b525c824da0e366790d05822321ef072c6d138cd644e800338
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 8
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 14)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end Sa5002bb1cac900b525c824da0e366790d05822321ef072c6d138cd644e800338
namespace S40e62c6a207528e952ba494a4426d469ac535f017e04eeccb1ee3f4766bb9b61
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 32
def v5_0 : Nat := 2
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 2)
theorem j0 : (force 127 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 32)
theorem j1 : (force 127 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S40e62c6a207528e952ba494a4426d469ac535f017e04eeccb1ee3f4766bb9b61
namespace Scb46ee0f66757931f0bebb24abea36091545a95ac10a0c3343091055380ce4d5
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 2
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v2_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end Scb46ee0f66757931f0bebb24abea36091545a95ac10a0c3343091055380ce4d5
namespace Sce3c211f00656ccc0093dc339abb02f966e6fbde72c8a056011da31557e51f41
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end Sce3c211f00656ccc0093dc339abb02f966e6fbde72c8a056011da31557e51f41
namespace S67dd399e9db09b776d9eafe8934201a10da6ea8fc1382080f277a62d7745e1e1
def v2_0 : Nat := 127
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 90
def v5_0 : Nat := 108
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v7_0 ^^^ 36)
theorem j0 : (force 127 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
def v11_0 : Nat := (v8_0 ^^^ 108)
theorem j1 : (force 127 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
end S67dd399e9db09b776d9eafe8934201a10da6ea8fc1382080f277a62d7745e1e1
namespace S66b0288c46885f7034e4ec0bb1ddbb7e344851221c2570b9cfb3a205a8d2de3e
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end S66b0288c46885f7034e4ec0bb1ddbb7e344851221c2570b9cfb3a205a8d2de3e
namespace S0ee3e7c94ec8d07a1b148c4a55d98af8dd6443dc96d8c4d4035d87e8bf5b0275
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S0ee3e7c94ec8d07a1b148c4a55d98af8dd6443dc96d8c4d4035d87e8bf5b0275
namespace S468c3cc2902c62651f61adf49dce0b9cca7b83edc9c0258d257f4584b9ee0e2f
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 6
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S468c3cc2902c62651f61adf49dce0b9cca7b83edc9c0258d257f4584b9ee0e2f
namespace Sf1f2837d57a2cab78fe5997eb66354e988412227f912abb18958acf1acf7d6b1
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xc33c
def v5_0 : Nat := 0x9966
def v6_0 : Nat := 0xa55a
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v6_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v11_0 ^^^ 0xff00)
theorem j0 : (force 0xffff [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Sf1f2837d57a2cab78fe5997eb66354e988412227f912abb18958acf1acf7d6b1
namespace S8ac72120a1a7e7e3a0e8088e0d27d57f401eefa65ad052f8f467b77cb96b0329
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 2
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v7_0 ^^^ 2)
theorem j0 : (force 7 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v10_0 ^^^ 4)
theorem j1 : (force 7 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end S8ac72120a1a7e7e3a0e8088e0d27d57f401eefa65ad052f8f467b77cb96b0329
namespace S19243a4c7d580af53e9d20364cd3c419a4d5d8324f8c25d2c09e2764241d537b
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end S19243a4c7d580af53e9d20364cd3c419a4d5d8324f8c25d2c09e2764241d537b
namespace Se0b12e61e69ee6fca6b2fa1366f387382df32c7c6db22e4a0805b677e5802917
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xff00
def v5_0 : Nat := 0xaaaa
def v6_0 : Nat := 0xcccc
def v7_0 : Nat := 0xf0f0
def v8_0 : Nat := v5_0
def v9_0 : Nat := v6_0
def v10_0 : Nat := v7_0
def v11_0 : Nat := v4_0
def v12_0 : Nat := (v8_0 ^^^ 0xaaaa)
theorem j0 : (force 0xffff [v2_0] 1 v12_0 == 1) = true := by decide +kernel
def v14_0 : Nat := (v9_0 ^^^ 0xcccc)
theorem j1 : (force 0xffff [v2_0] 1 v14_0 == 1) = true := by decide +kernel
def v16_0 : Nat := (v10_0 ^^^ 0xf0f0)
theorem j2 : (force 0xffff [v2_0] 1 v16_0 == 1) = true := by decide +kernel
def v18_0 : Nat := (v11_0 ^^^ 0xff00)
theorem j3 : (force 0xffff [v2_0] 1 v18_0 == 1) = true := by decide +kernel
end Se0b12e61e69ee6fca6b2fa1366f387382df32c7c6db22e4a0805b677e5802917
namespace Scf8156b187e061738b361398d8421dbafa169dc8069cb1f422b23075cc7aaf56
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 56
def v5_0 : Nat := 54
def v6_0 : Nat := 18
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v6_0)))
def v11_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v9_0 ^^^ 36)
theorem j0 : (force 63 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 24)
theorem j1 : (force 63 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
end Scf8156b187e061738b361398d8421dbafa169dc8069cb1f422b23075cc7aaf56
namespace Saf898023435a24facba0a9563ca7f2724e25103930c8377f38e5985db9adf324
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := 252
def v6_0 : Nat := 250
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v7_0 ^^^ 240)
theorem j0 : (force 255 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 248)
theorem j1 : (force 255 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Saf898023435a24facba0a9563ca7f2724e25103930c8377f38e5985db9adf324
namespace S0b9ad4a82aed07062367c41d300ce1478648150d40bfd0324f5cd4412736d8ad
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 4
def v5_0 : Nat := 6
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 6)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S0b9ad4a82aed07062367c41d300ce1478648150d40bfd0324f5cd4412736d8ad
namespace S1222fd95c6df5a34402069609811e43c273cfe752fba513174fcbc2cda3b9991
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xff00
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 0xff00)
theorem j0 : (force 0xffff [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end S1222fd95c6df5a34402069609811e43c273cfe752fba513174fcbc2cda3b9991
namespace S40f9bf9595b5c705c64cf595b1fe73d9df0c5f5ae88f1cc0d70bee809a22984b
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 12
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 12)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S40f9bf9595b5c705c64cf595b1fe73d9df0c5f5ae88f1cc0d70bee809a22984b
namespace S9ca79761155ab1be80851face4f7fc0f0666dfb62da612ba4f655e7da8b5ed23
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 28
def v6_0 : Nat := 12
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v10_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v8_0 ^^^ 15)
theorem j0 : (force 31 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
def v16_0 : Nat := (v11_0 ^^^ 2)
theorem j1 : (force 31 [v2_0] 1 v16_0 == 1) = true := by decide +kernel
def v18_0 : Nat := (v13_0 ^^^ 8)
theorem j2 : (force 31 [v2_0] 1 v18_0 == 1) = true := by decide +kernel
end S9ca79761155ab1be80851face4f7fc0f0666dfb62da612ba4f655e7da8b5ed23
namespace S76793dcc51f8d622d6b048d320a0c8e3c6380ed71875b44bd0a7728236aa957a
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end S76793dcc51f8d622d6b048d320a0c8e3c6380ed71875b44bd0a7728236aa957a
namespace S6bb5de4b1e7de1b4da094997a2d5ecd73780821403f2b8b18ea958ba45b94828
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 22
def v5_0 : Nat := 24
def v6_0 : Nat := 4
def v7_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v3_0)))
def v8_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v9_0 ^^^ 13)
theorem j0 : (force 31 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S6bb5de4b1e7de1b4da094997a2d5ecd73780821403f2b8b18ea958ba45b94828
namespace S9f9bb41c36d85b677250f7f3172f3445c49955f0c56263da14c6e2babdbed9b6
def v2_0 : Nat := 0xffffffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0xffff00
def v5_0 : Nat := 0xaa5555aa
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 0xaaaaaaaa)
theorem j0 : (force 0xffffffff [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S9f9bb41c36d85b677250f7f3172f3445c49955f0c56263da14c6e2babdbed9b6
namespace S2840cd74be3be4a1316978658c7054b40efef42b0292b1d77fe56460d854778e
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 20
def v6_0 : Nat := 24
def v7_0 : Nat := 32
def v8_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v2_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := v4_0
def v12_0 : Nat := (v10_0 ^^^ 60)
theorem j0 : (force 63 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
def v14_0 : Nat := (v11_0 ^^^ 2)
theorem j1 : (force 63 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
end S2840cd74be3be4a1316978658c7054b40efef42b0292b1d77fe56460d854778e
namespace S30b9374ef79d562fbaeffd8575a8294803230bebda868e01d24d531c4b4b8337
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 170
def v5_0 : Nat := 48
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 48)
theorem j0 : (force 255 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 170)
theorem j1 : (force 255 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S30b9374ef79d562fbaeffd8575a8294803230bebda868e01d24d531c4b4b8337
namespace Seddef37f16b62aac30051b89893cd6178f864117419baa9ebfa5d5de7b12ced4
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 32
def v5_0 : Nat := 48
def v6_0 : Nat := 62
def v7_0 : Nat := v6_0
def v8_0 : Nat := v5_0
def v9_0 : Nat := v4_0
def v10_0 : Nat := (v7_0 ^^^ 62)
theorem j0 : (force 63 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v8_0 ^^^ 48)
theorem j1 : (force 63 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
def v14_0 : Nat := (v9_0 ^^^ 32)
theorem j2 : (force 63 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
end Seddef37f16b62aac30051b89893cd6178f864117419baa9ebfa5d5de7b12ced4
namespace Se95a95ea9932bba85736f6af01a7d89b2012be276ce7a1fadaf3c55db0081d4a
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 10
def v6_0 : Nat := v5_0
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v6_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 8)
theorem j1 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end Se95a95ea9932bba85736f6af01a7d89b2012be276ce7a1fadaf3c55db0081d4a
namespace S7eca4eb2edeefb699a7bac8162bfe522556cdfe09bbef2a05fc5c281eef17ca3
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := v4_0
def v9_0 : Nat := (v7_0 ^^^ 2)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
def v11_0 : Nat := (v8_0 ^^^ 12)
theorem j1 : (force 15 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
end S7eca4eb2edeefb699a7bac8162bfe522556cdfe09bbef2a05fc5c281eef17ca3
namespace Sb7d294383d7f5be269f1cb67ca571cd39984d2eb5b0e9146d4f510172f9c0166
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 240
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 240)
theorem j0 : (force 255 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end Sb7d294383d7f5be269f1cb67ca571cd39984d2eb5b0e9146d4f510172f9c0166
namespace Sa81ed332b266b89da08d02e841cda8eaa93f09f5c60bbff4ab3408f3546d5cca
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 238
def v5_0 : Nat := 254
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v6_0 ^^^ (v4_0 &&& (v6_0 ^^^ v2_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 239)
theorem j0 : (force 255 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end Sa81ed332b266b89da08d02e841cda8eaa93f09f5c60bbff4ab3408f3546d5cca
namespace S49cc1ef8ede29de77de69a3814030c16cc4c5631ac5d7a449c5225efdff16e84
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 204
def v5_0 : Nat := 170
def v6_0 : Nat := 150
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v7_0)))
def v9_0 : Nat := (v7_0 ^^^ (v5_0 &&& (v7_0 ^^^ v6_0)))
def v10_0 : Nat := (v8_0 ^^^ (v4_0 &&& (v8_0 ^^^ v9_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v13_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v12_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v11_0 ^^^ 240)
theorem j0 : (force 255 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := (v14_0 ^^^ 128)
theorem j1 : (force 255 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
end S49cc1ef8ede29de77de69a3814030c16cc4c5631ac5d7a449c5225efdff16e84
namespace S1237f2d6a498415c0e2360d7d38a141139d49bdebf9a4b95c64c7a32b9748ae8
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 6
def v5_0 : Nat := 42
def v6_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v4_0 ^^^ (v5_0 &&& (v4_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 44)
theorem j0 : (force 63 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S1237f2d6a498415c0e2360d7d38a141139d49bdebf9a4b95c64c7a32b9748ae8
namespace S49e2a0ed8ae3cb1fea457a21da7fa8b0ae57b3e770bec4501f2ab57aa4da2aa3
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 24
def v5_0 : Nat := 28
def v6_0 : Nat := 12
def v7_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v10_0 ^^^ (v4_0 &&& (v10_0 ^^^ v2_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v9_0 ^^^ 16)
theorem j0 : (force 31 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 27)
theorem j1 : (force 31 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
end S49e2a0ed8ae3cb1fea457a21da7fa8b0ae57b3e770bec4501f2ab57aa4da2aa3
namespace S146c99b8401a848665594a27d39eb54c6b2e209f5283b9c4316a0c6c48a660c1
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 40
def v5_0 : Nat := 240
def v6_0 : Nat := 204
def v7_0 : Nat := v4_0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v7_0 ^^^ 40)
theorem j0 : (force 255 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v10_0 ^^^ 60)
theorem j1 : (force 255 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end S146c99b8401a848665594a27d39eb54c6b2e209f5283b9c4316a0c6c48a660c1
namespace S39aad8389adeb28b4adb93dd34027ac8f91e4a1086bc1792e7498ba767852a0d
def v2_0 : Nat := 0xffff
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 0x6ca0
def v5_0 : Nat := 0xcccc
def v6_0 : Nat := 0xaaaa
def v7_0 : Nat := (v3_0 ^^^ (v5_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v4_0
def v10_0 : Nat := (v8_0 ^^^ 0x8888)
theorem j0 : (force 0xffff [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 0x6ca0)
theorem j1 : (force 0xffff [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end S39aad8389adeb28b4adb93dd34027ac8f91e4a1086bc1792e7498ba767852a0d
namespace S53b5d162d07c03c50e8bbe56fd4b570e59a7d084041a01b6c82be9367be7a185
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 150
def v5_0 : Nat := 170
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 60)
theorem j0 : (force 255 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S53b5d162d07c03c50e8bbe56fd4b570e59a7d084041a01b6c82be9367be7a185
namespace S7bca999eb6bfdf129c434b222ddd9d22db1e0c1a2be3b7985910812783aeefd7
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 4
def v6_0 : Nat := 6
def v7_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 7)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end S7bca999eb6bfdf129c434b222ddd9d22db1e0c1a2be3b7985910812783aeefd7
namespace Sceea25f2e9c345bfac05e924562e571f8ce2fe57614c420841156cd6f08d829b
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := v4_0
def v6_0 : Nat := (v5_0 ^^^ 10)
theorem j0 : (force 63 [v2_0] 1 v6_0 == 1) = true := by decide +kernel
end Sceea25f2e9c345bfac05e924562e571f8ce2fe57614c420841156cd6f08d829b
namespace Sf6f9db2e7f878c374c42a860d81ba0473506122c377ad70af5968afb820ae8f8
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 8
def v5_0 : Nat := 4
def v6_0 : Nat := 2
def v7_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v2_0)))
def v8_0 : Nat := (v7_0 ^^^ (v4_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v9_0 ^^^ 14)
theorem j0 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end Sf6f9db2e7f878c374c42a860d81ba0473506122c377ad70af5968afb820ae8f8
namespace S0af5362a7ca71cc90d5a4b7a775d69b60cb915ab4c84c6411e72d39f3f07fd12
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 16
def v5_0 : Nat := 8
def v6_0 : Nat := 4
def v7_0 : Nat := 2
def v8_0 : Nat := (v7_0 ^^^ (v6_0 &&& (v7_0 ^^^ v2_0)))
def v9_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v2_0)))
def v10_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v2_0)))
def v11_0 : Nat := v10_0
def v12_0 : Nat := (v11_0 ^^^ 30)
theorem j0 : (force 31 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end S0af5362a7ca71cc90d5a4b7a775d69b60cb915ab4c84c6411e72d39f3f07fd12
namespace Sf0bdc16fef0d8fb0147d0342357c2ef7aa704f6df7e8d46549c465c5f709eb56
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 46
def v5_0 : Nat := 48
def v6_0 : Nat := 4
def v7_0 : Nat := (v2_0 ^^^ (v4_0 &&& (v2_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := v5_0
def v10_0 : Nat := (v8_0 ^^^ 21)
theorem j0 : (force 63 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 48)
theorem j1 : (force 63 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Sf0bdc16fef0d8fb0147d0342357c2ef7aa704f6df7e8d46549c465c5f709eb56
namespace Sf7d3c04fabadbc79e937e2b91294d9eb601bacc60f402fd57afd3c441d30c030
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v7_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v6_0)))
def v8_0 : Nat := v7_0
def v9_0 : Nat := (v8_0 ^^^ 4)
theorem j0 : (force 15 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
end Sf7d3c04fabadbc79e937e2b91294d9eb601bacc60f402fd57afd3c441d30c030
namespace Sad810aa3559cfc02abdfb5a1a9389785a57206d4beadccb021f9aaef932118ba
def v2_0 : Nat := 31
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 4
def v5_0 : Nat := 6
def v6_0 : Nat := 24
def v7_0 : Nat := v5_0
def v8_0 : Nat := v4_0
def v9_0 : Nat := (v7_0 ^^^ 6)
theorem j0 : (force 31 [v2_0] 1 v9_0 == 1) = true := by decide +kernel
def v11_0 : Nat := (v8_0 ^^^ 4)
theorem j1 : (force 31 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
end Sad810aa3559cfc02abdfb5a1a9389785a57206d4beadccb021f9aaef932118ba
namespace Sca7e1c3d7ea41f5e49ab9cea849886b06b26e0616a01e84d7d31c177f9da55b2
def v2_0 : Nat := 255
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 170
def v5_0 : Nat := 204
def v6_0 : Nat := 240
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v6_0 ^^^ (v5_0 &&& (v6_0 ^^^ v8_0)))
def v10_0 : Nat := (v8_0 ^^^ (v5_0 &&& (v8_0 ^^^ v6_0)))
def v11_0 : Nat := (v9_0 ^^^ (v4_0 &&& (v9_0 ^^^ v10_0)))
def v12_0 : Nat := v11_0
def v13_0 : Nat := (v7_0 ^^^ 240)
theorem j0 : (force 255 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
def v15_0 : Nat := (v12_0 ^^^ 150)
theorem j1 : (force 255 [v2_0] 1 v15_0 == 1) = true := by decide +kernel
end Sca7e1c3d7ea41f5e49ab9cea849886b06b26e0616a01e84d7d31c177f9da55b2
namespace S0ac64d5584a6b54ac5fa8a2d114cc4d2d0d0d39a15f5341425bc6d4834e438c3
def v2_0 : Nat := 511
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 292
def v5_0 : Nat := 146
def v6_0 : Nat := 166
def v7_0 : Nat := 232
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v4_0 ^^^ (v7_0 &&& (v4_0 ^^^ v2_0)))
def v10_0 : Nat := (v2_0 ^^^ (v7_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v10_0 ^^^ (v4_0 &&& (v10_0 ^^^ v7_0)))
def v12_0 : Nat := (v9_0 ^^^ (v6_0 &&& (v9_0 ^^^ v11_0)))
def v13_0 : Nat := v12_0
def v14_0 : Nat := (v8_0 ^^^ 146)
theorem j0 : (force 511 [v2_0] 1 v14_0 == 1) = true := by decide +kernel
def v16_0 : Nat := (v13_0 ^^^ 362)
theorem j1 : (force 511 [v2_0] 1 v16_0 == 1) = true := by decide +kernel
end S0ac64d5584a6b54ac5fa8a2d114cc4d2d0d0d39a15f5341425bc6d4834e438c3
namespace Sabb25074b30cadb39b9a3fdba6c18f4579e1d07bb9e519e9a6916de724fb1787
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 10
def v6_0 : Nat := v5_0
def v7_0 : Nat := (v2_0 ^^^ (v5_0 &&& (v2_0 ^^^ v3_0)))
def v8_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v7_0)))
def v9_0 : Nat := v8_0
def v10_0 : Nat := (v6_0 ^^^ 10)
theorem j0 : (force 15 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
def v12_0 : Nat := (v9_0 ^^^ 4)
theorem j1 : (force 15 [v2_0] 1 v12_0 == 1) = true := by decide +kernel
end Sabb25074b30cadb39b9a3fdba6c18f4579e1d07bb9e519e9a6916de724fb1787
namespace S33f8f733e6a7320bf82b1b2c2520dd890250ded93814089be24da34de4270264
def v2_0 : Nat := 7
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 2
def v5_0 : Nat := 6
def v6_0 : Nat := v4_0
def v7_0 : Nat := v5_0
def v8_0 : Nat := (v6_0 ^^^ 2)
theorem j0 : (force 7 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
def v10_0 : Nat := (v7_0 ^^^ 6)
theorem j1 : (force 7 [v2_0] 1 v10_0 == 1) = true := by decide +kernel
end S33f8f733e6a7320bf82b1b2c2520dd890250ded93814089be24da34de4270264
namespace Sb6eef3cde6b4df0a55a4671dafdd418a24c2c35dc9f1ceaeefd739c411dd48ba
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 10
def v5_0 : Nat := 12
def v6_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v5_0)))
def v7_0 : Nat := v6_0
def v8_0 : Nat := (v7_0 ^^^ 8)
theorem j0 : (force 15 [v2_0] 1 v8_0 == 1) = true := by decide +kernel
end Sb6eef3cde6b4df0a55a4671dafdd418a24c2c35dc9f1ceaeefd739c411dd48ba
namespace S80a5d4e43a5ac2fb1d1a457af6bccca3c7ac004192fdf785c9cf87a0696bd1f1
def v2_0 : Nat := 15
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 14
def v5_0 : Nat := 12
def v6_0 : Nat := 4
def v7_0 : Nat := v5_0
def v8_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v9_0 : Nat := (v3_0 ^^^ (v4_0 &&& (v3_0 ^^^ v8_0)))
def v10_0 : Nat := v9_0
def v11_0 : Nat := (v7_0 ^^^ 12)
theorem j0 : (force 15 [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := (v10_0 ^^^ 10)
theorem j1 : (force 15 [v2_0] 1 v13_0 == 1) = true := by decide +kernel
end S80a5d4e43a5ac2fb1d1a457af6bccca3c7ac004192fdf785c9cf87a0696bd1f1
namespace Sa0a04373c67e3cfe3f72f12b68f186024dbb95c05ce097eaecf55f02b412f102
def v2_0 : Nat := 63
def v3_0 : Nat := (v2_0 ^^^ v2_0)
def v4_0 : Nat := 12
def v5_0 : Nat := 48
def v6_0 : Nat := 58
def v7_0 : Nat := 4
def v8_0 : Nat := 20
def v9_0 : Nat := 40
def v10_0 : Nat := (v2_0 ^^^ (v6_0 &&& (v2_0 ^^^ v3_0)))
def v11_0 : Nat := (v2_0 ^^^ (v8_0 &&& (v2_0 ^^^ v3_0)))
def v12_0 : Nat := (v10_0 ^^^ (v5_0 &&& (v10_0 ^^^ v11_0)))
def v13_0 : Nat := (v12_0 ^^^ (v4_0 &&& (v12_0 ^^^ v6_0)))
def v14_0 : Nat := v13_0
def v15_0 : Nat := (v5_0 ^^^ (v4_0 &&& (v5_0 ^^^ v3_0)))
def v16_0 : Nat := v15_0
def v17_0 : Nat := (v14_0 ^^^ 41)
theorem j0 : (force 63 [v2_0] 1 v17_0 == 1) = true := by decide +kernel
def v19_0 : Nat := (v16_0 ^^^ 48)
theorem j1 : (force 63 [v2_0] 1 v19_0 == 1) = true := by decide +kernel
end Sa0a04373c67e3cfe3f72f12b68f186024dbb95c05ce097eaecf55f02b412f102
