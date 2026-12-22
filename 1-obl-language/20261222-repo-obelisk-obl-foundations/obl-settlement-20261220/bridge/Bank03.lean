import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace S1df441e2fe59e70ca54d3e770fa0d67abcc211c6ba593bf8194a067463cc2bbe
def v2_0 : Nat := 3
def v3_0 : Nat := 0
def v4_0 : Nat := 1
def v4_1 : Nat := 0
def v4_2 : Nat := 1
def v4_3 : Nat := 3
def v4_4 : Nat := 2
def v4_5 : Nat := 2
def v4_6 : Nat := 0
def v4_7 : Nat := 2
def v5_0 : Nat := 1
def v6_0 : Nat := 0
def v7_0 : Nat := 3
def v8_0 : Nat := 2
def v8_1 : Nat := 0
def v8_2 : Nat := 2
def v8_3 : Nat := 3
def v8_4 : Nat := 1
def v8_5 : Nat := 1
def v8_6 : Nat := 0
def v8_7 : Nat := 1
def v9_0 : Nat := 0
def v10_0 : Nat := 2
theorem j0 : covers 3 [v6_0] [v7_0] = true := by decide +kernel
theorem j1 : covers 3 [v6_0] [v9_0] = true := by decide +kernel
theorem j2 : covers 3 [v6_0] [v5_0] = false := by decide +kernel
theorem j3 : covers 3 [v4_0,v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7] [v8_0,v8_1,v8_2,v8_3,v8_4,v8_5,v8_6,v8_7] = true := by decide +kernel
theorem j4 : covers 3 [v5_0] [v10_0] = true := by decide +kernel
end S1df441e2fe59e70ca54d3e770fa0d67abcc211c6ba593bf8194a067463cc2bbe
namespace Scce6cc73549f389df4a1c741b4bbbce159191fe0682615b261473bc23a41c06e
def v2_0 : Nat := 0xffff
def v3_0 : Nat := 0
def v4_0 : Nat := 0
def v5_0 : Nat := 0xff00
def v6_0 : Nat := 0xff00
def v7_0 : Nat := (v6_0 ^^^ v5_0)
theorem j0 : (force 0xffff [v2_0] 1 v7_0 == 1) = true := by decide +kernel
def v9_0 : Nat := 0xf0f0
def v10_0 : Nat := 0xf0f0
def v11_0 : Nat := (v10_0 ^^^ v9_0)
theorem j1 : (force 0xffff [v2_0] 1 v11_0 == 1) = true := by decide +kernel
def v13_0 : Nat := 0xcccc
def v14_0 : Nat := 0xcccc
def v15_0 : Nat := (v14_0 ^^^ v13_0)
theorem j2 : (force 0xffff [v2_0] 1 v15_0 == 1) = true := by decide +kernel
def v17_0 : Nat := 0xaaaa
def v18_0 : Nat := 0xaaaa
def v19_0 : Nat := (v18_0 ^^^ v17_0)
theorem j3 : (force 0xffff [v2_0] 1 v19_0 == 1) = true := by decide +kernel
theorem j4 : covers 0xffff [v6_0,v10_0,v14_0,v18_0] [v5_0,v9_0,v13_0,v17_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v4_0] [v5_0,v9_0,v13_0,v17_0] = false := by decide +kernel
theorem j6 : covers 0xffff [v10_0,v14_0,v18_0] [v5_0,v9_0,v13_0,v17_0] = false := by decide +kernel
theorem j7 : covers 0xffff [v6_0,v14_0,v18_0] [v5_0,v9_0,v13_0,v17_0] = false := by decide +kernel
theorem j8 : covers 0xffff [v6_0,v10_0,v18_0] [v5_0,v9_0,v13_0,v17_0] = false := by decide +kernel
theorem j9 : covers 0xffff [v6_0,v10_0,v14_0] [v5_0,v9_0,v13_0,v17_0] = false := by decide +kernel
end Scce6cc73549f389df4a1c741b4bbbce159191fe0682615b261473bc23a41c06e
namespace S8a02fff7714ac67b851bc069861c3247ad918fb57250ef6ddab7e53af79eb9fb
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := ((v6_0 ^^^ v7_0) ^^^ v5_0)
def v10_0 : Nat := 9
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
end S8a02fff7714ac67b851bc069861c3247ad918fb57250ef6ddab7e53af79eb9fb
namespace Sf5ad1b6609d9be9daf3b887e2dbfa2ac1116318f54f93a205a03b6d59c511914
def v4_0 : Nat := 0
def v5_0 : Nat := 255
def v6_0 : Nat := 240
def v7_0 : Nat := 204
def v8_0 : Nat := 170
def v9_0 : Nat := (v5_0 ^^^ (v8_0 ^^^ (v6_0 ^^^ v7_0)))
def v10_0 : Nat := (v5_0 ^^^ (v6_0 ^^^ (v7_0 ^^^ v8_0)))
def v11_0 : Nat := 105
def v12_0 : Nat := (v10_0 ^^^ v11_0)
theorem j0 : (force 255 [v5_0] 1 v12_0 == 1) = true := by decide +kernel
theorem j1 : (force 255 [v9_0] 1 v10_0 == 2) = true := by decide +kernel
end Sf5ad1b6609d9be9daf3b887e2dbfa2ac1116318f54f93a205a03b6d59c511914
namespace Sf6f8c34fc880cb02203a6d741fa68132d175eead86f35e3bfca5853f079e6213
def v4_0 : Nat := 0
def v5_0 : Nat := 255
def v6_0 : Nat := 240
def v7_0 : Nat := 204
def v8_0 : Nat := 170
def v9_0 : Nat := (v5_0 ^^^ (v8_0 ^^^ (v6_0 ^^^ v7_0)))
def v10_0 : Nat := (v5_0 ^^^ (v7_0 ^^^ (v6_0 ^^^ v8_0)))
def v11_0 : Nat := 105
def v12_0 : Nat := (v10_0 ^^^ v11_0)
theorem j0 : (force 255 [v5_0] 1 v12_0 == 1) = true := by decide +kernel
theorem j1 : (force 255 [v9_0] 1 v10_0 == 2) = true := by decide +kernel
end Sf6f8c34fc880cb02203a6d741fa68132d175eead86f35e3bfca5853f079e6213
namespace S2bc920c3224cb5810867ee185f8962558633e9b27d0ec440d50f46ee33afdd3c
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v6_0 ^^^ v7_0)
def v10_0 : Nat := 6
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
end S2bc920c3224cb5810867ee185f8962558633e9b27d0ec440d50f46ee33afdd3c
namespace Se77aad1bd15ac4f0dc582050aefc72427310b2f737511cb3aac8afaac4cddaef
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := ((v6_0 ^^^ v7_0) ^^^ (v6_0 &&& v7_0))
def v10_0 : Nat := 14
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
end Se77aad1bd15ac4f0dc582050aefc72427310b2f737511cb3aac8afaac4cddaef
namespace Sab12f13567510ae57cbe42e69b2c73d9cffbb74a540342c514a9e2d2b3d00cc3
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v6_0 ^^^ v7_0)
def v10_0 : Nat := 6
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
end Sab12f13567510ae57cbe42e69b2c73d9cffbb74a540342c514a9e2d2b3d00cc3
namespace Sef5488afb71e9a5910686ba59b91a319bb15002bd3c103b72fda2a80498bf995
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v5_0 ^^^ (((v6_0 ^^^ v5_0) ^^^ (v7_0 ^^^ v5_0)) ^^^ (v6_0 ^^^ v7_0)))
def v10_0 : Nat := 15
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
theorem j1 : (force 15 [v8_0] 1 v9_0 == 2) = true := by decide +kernel
end Sef5488afb71e9a5910686ba59b91a319bb15002bd3c103b72fda2a80498bf995
namespace S17ae9ceab4dae39ef065ee04f7e7faf79b2800891e8f16c3df75911d28b32532
def v4_0 : Nat := 0
def v5_0 : Nat := 255
def v6_0 : Nat := 240
def v7_0 : Nat := 204
def v8_0 : Nat := 170
def v9_0 : Nat := v5_0
def v10_0 : Nat := (v5_0 ^^^ ((v6_0 ^^^ v8_0) ^^^ v7_0))
def v11_0 : Nat := 105
def v12_0 : Nat := (v10_0 ^^^ v11_0)
theorem j0 : (force 255 [v5_0] 1 v12_0 == 1) = true := by decide +kernel
end S17ae9ceab4dae39ef065ee04f7e7faf79b2800891e8f16c3df75911d28b32532
