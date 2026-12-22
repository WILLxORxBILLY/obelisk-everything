import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 2500000
namespace Sfb9614918c18b1334a1607d8a43d5b1c0989bb4b85c12c0cefeeb5f2b4f96714
def v4_0 : Nat := 0
def v5_0 : Nat := 15
def v6_0 : Nat := 12
def v7_0 : Nat := 10
def v8_0 : Nat := v5_0
def v9_0 : Nat := (v5_0 ^^^ ((v6_0 ^^^ (v6_0 ^^^ v7_0)) ^^^ v7_0))
def v10_0 : Nat := 15
def v11_0 : Nat := (v9_0 ^^^ v10_0)
theorem j0 : (force 15 [v5_0] 1 v11_0 == 1) = true := by decide +kernel
theorem j1 : (force 15 [v8_0] 1 v9_0 == 2) = true := by decide +kernel
end Sfb9614918c18b1334a1607d8a43d5b1c0989bb4b85c12c0cefeeb5f2b4f96714
namespace S0cd953039107988aca73eb14cb8b9286538223af4bd59507b0384bda75c10590
def v4_0 : Nat := 0x4104107e04104107e04104107e04104107e04104107efbefbef81
def v4_1 : Nat := 0x100000000100000000100000000100000000104104107f
def v5_0 : Nat := 0x82082f42082082f42082082f42082082f42f7df7d0bd082082f42
def v5_1 : Nat := 0x80000000080000000080000000080082082fc2000000080
def v6_0 : Nat := 0x10413b10410413b10410413b104efbec4efb10413b10410413b104
def v6_1 : Nat := 0x400000000400000000400010413f104000004000000004000
def v7_0 : Nat := 0x208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208
def v7_1 : Nat := 0x200000000200000208fc8208000200000000200000000200000
def v8_0 : Nat := 0x42f410410bd0befbef42f41041042f41041042f41041042f410410
def v8_1 : Nat := 0x1000000043f410410010000000010000000010000000010000000
def v9_0 : Nat := 0x81f7df7df7e08208207e08208207e08208207e08208207e0820820
def v9_1 : Nat := 0xfe0820820800000000800000000800000000800000000800000000
def v10_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v10_1 : Nat := 0x38ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4e
def v10_2 : Nat := 0x8dc71c8e37238e371c7238e371c7238e371c8dc71c8e38dc71c8e3
def v10_3 : Nat := 0x6f691bda4da42769099096e425b6f691bda4da42769099096e425b
def v10_4 : Nat := 0xca53588989586a236235aca77676229cd68d88d75a9da6229cd68d
def v10_5 : Nat := 0x43c416180f3ff3941543c4161805b95aca101901a8a430150100d3
def v10_6 : Nat := 0x14d6f33ff34eff86ea6ffe94e31cf850b9243dbe24cf2feac64ca9
def v10_7 : Nat := 0xa909cbb4e4233896159ce7befe32c9f88a72b58fe926f3958f2bda
def v10_8 : Nat := 0x56403216391b72b59501c5da389cab686f531563bd6a48d525393c
def v10_9 : Nat := 0x5723af7a4cb2241cce389f688dabc1a239b47b38e6f1890e6b4600
def v10_10 : Nat := 0x3938e4e184ef75ad388dd55b93c91a6e4608e34918000638f08000
def v10_11 : Nat := 0xe34918000d241bc2009063bc60063cf18000008600000000000000
def v10_12 : Nat := 0x8600000218e00000638e00000000000000000000000000000000
def v11_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v11_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v11_2 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v11_3 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v11_4 : Nat := 0xff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v11_5 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000
def v11_6 : Nat := 0xffffff0000000000000000ffffffffffffffff0000000000000000
def v11_7 : Nat := 0xffffffffffffffffffffff00000000000000000000000000000000
theorem j0 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v4_0,v4_1,v5_0,v5_1,v6_0,v6_1,v7_0,v7_1,v8_0,v8_1,v9_0,v9_1] [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] = true := by decide +kernel
theorem j1 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v4_0,v4_1] = true := by decide +kernel
theorem j2 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v5_0,v5_1] = true := by decide +kernel
theorem j3 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v6_0,v6_1] = true := by decide +kernel
theorem j4 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v7_0,v7_1] = true := by decide +kernel
theorem j5 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v8_0,v8_1] = true := by decide +kernel
theorem j6 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v9_0,v9_1] = true := by decide +kernel
theorem j7 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12] [v11_0,v11_1,v11_2,v11_3,v11_4,v11_5,v11_6,v11_7] = false := by decide +kernel
end S0cd953039107988aca73eb14cb8b9286538223af4bd59507b0384bda75c10590
namespace S84b83a3d4956c587f4e837224341c93e4fdd832352c50bb6c5d8f174d554d5a5
def v4_0 : Nat := 0x4104107e04104107e04104107e04104107e04104107efbefbef8104104107e04104107e04104107e04104107e04104107efbefbef8104104107e04104107e04104107e04104107e04104107efbefbef8104104107e04104107e04104107e04104107e04104107efbefbef8104104107e04104107e04104107e04104107e04104107efbefbef81fbefbef81fbefbef81fbefbef81fbefbef81fbefbef8104104107e
def v4_1 : Nat := 0x100000000100000000100000000100000000104104107f00000000100000000100000000100000000100000000104104107f00000000100000000100000000100000000100000000104104107f00000000100000000100000000100000000100000000104104107f00000000100000000100000000100000000100000000104104107f04104107f04104107f04104107f04104107f04104107fffffffffe
def v4_2 : Nat := 1
def v5_0 : Nat := 0x82082f42082082f42082082f42082082f42f7df7d0bd082082f42082082f42082082f42082082f42082082f42f7df7d0bd082082f42082082f42082082f42082082f42082082f42f7df7d0bd082082f42082082f42082082f42082082f42082082f42f7df7d0bd082082f42f7df7d0bdf7df7d0bdf7df7d0bdf7df7d0bd082082f42f7df7d0bd082082f42082082f42082082f42082082f42f7df7d0bd082082f42
def v5_1 : Nat := 0x80000000080000000080000000080082082fc2000000080000000080000000080000000080000000080082082fc2000000080000000080000000080000000080000000080082082fc2000000080000000080000000080000000080000000080082082fc2000000080082082fc2082082fc2082082fc2082082fc2fffffff7f082082fc2000000080000000080000000080000000080082082fc2000000080
def v5_2 : Nat := 0x80000000000000000000000000000000000000000000000000000000000000000
def v6_0 : Nat := 0x10413b10410413b10410413b104efbec4efb10413b10410413b10410413b10410413b10410413b104efbec4efb10413b10410413b10410413b10410413b10410413b104efbec4efb10413b10410413b104efbec4efbefbec4efbefbec4efb10413b104efbec4efbefbec4efb10413b10410413b10410413b104efbec4efb10413b10410413b10410413b10410413b10410413b104efbec4efb10413b10410413b104
def v6_1 : Nat := 0x400000000400000000400010413f10400000400000000400000000400000000400000000400010413f10400000400000000400000000400000000400000000400010413f10400000400000000400010413f10410413f10410413f104fffffbfff10413f10410413f10400000400000000400000000400010413f10400000400000000400000000400000000400000000400010413f104000004000000004000
def v6_2 : Nat := 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v7_0 : Nat := 0x208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208df7237df7df7237df7208dc8208df7237df7df7237df7df7237df7208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208208dc8208208dc8208df7237df7208dc8208208dc8208208dc8208
def v7_1 : Nat := 0x200000000200000208fc8208000200000000200000000200000000200000000200000208fc8208000200000000200000000200000208fc8208208fc8208fffdfffff208fc8208208fc8208208fc8208000200000000200000208fc8208000200000000200000000200000000200000000200000208fc8208000200000000200000000200000000200000000200000208fc8208000200000000200000000200000
def v7_2 : Nat := 0x200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v8_0 : Nat := 0x42f410410bd0befbef42f41041042f41041042f41041042f410410bd0befbef42f410410bd0befbefbd0befbefbd0befbefbd0befbef42f410410bd0befbef42f41041042f41041042f41041042f41041042f410410bd0befbef42f41041042f41041042f41041042f41041042f410410bd0befbef42f41041042f41041042f41041042f41041042f410410bd0befbef42f41041042f41041042f41041042f410410
def v8_1 : Nat := 0x1000000043f41041001000000001000000001000000001000000043f410410fefffffff43f41041043f41041043f41041043f41041001000000043f41041001000000001000000001000000001000000001000000043f41041001000000001000000001000000001000000001000000043f41041001000000001000000001000000001000000001000000043f410410010000000010000000010000000010000000
def v8_2 : Nat := 0x10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v9_0 : Nat := 0x7e082082081f7df7df81f7df7df81f7df7df81f7df7df81f7df7df81f7df7df7e08208207e08208207e08208207e08208207e082082081f7df7df7e08208207e08208207e08208207e08208207e082082081f7df7df7e08208207e08208207e08208207e08208207e082082081f7df7df7e08208207e08208207e08208207e08208207e082082081f7df7df7e08208207e08208207e08208207e08208207e0820820
def v9_1 : Nat := 0x7fffffffffe0820820fe0820820fe0820820fe0820820fe0820820fe0820820800000000800000000800000000800000000800000000fe0820820800000000800000000800000000800000000800000000fe0820820800000000800000000800000000800000000800000000fe0820820800000000800000000800000000800000000800000000fe0820820800000000800000000800000000800000000800000000
def v9_2 : Nat := 0x800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v10_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v10_1 : Nat := 0x38ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4e38ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4ec7138e3b1c7138e3b138ec71c4e38ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4e38ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4e38ec71c4e38ec71c4ec7138e3b138ec71c4e38ec71c4ec7138e3b1c7138e3b1c7138e3b138ec71c4e
def v10_2 : Nat := 0x7238e371c8dc71c8e38dc71c8e38dc71c8e37238e371c7238e371c8dc71c8e37238e371c7238e371c7238e371c8dc71c8e38dc71c8e38dc71c8e37238e371c7238e371c7238e371c8dc71c8e38dc71c8e38dc71c8e37238e371c7238e371c7238e371c8dc71c8e38dc71c8e37238e371c8dc71c8e38dc71c8e38dc71c8e37238e371c7238e371c7238e371c8dc71c8e38dc71c8e38dc71c8e37238e371c7238e371c
def v10_3 : Nat := 0x25bd896f66f691bda4da427690925bd896f66f691bda4da42769096f691bda4da42769099096e425b6f691bda4da42769099096e425bda42769099096e425b25bd896f6da42769099096e425b25bd896f625bd896f66f691bda4da427690925bd896f66f691bda4da42769096f691bda4da42769099096e425b6f691bda4da42769099096e425bda42769099096e425b25bd896f6da42769099096e425b25bd896f6
def v10_4 : Nat := 0x88d75a9da35aca77677728a56256a795dc9d9dd6329726a795dc9d35aca77676a795dc9dca53588989dd6329727728a56259dd6329727728a5625ca535889888d75a9da9586a23626229cd68d9586a23626a795dc9d9dd6329729586a23627728a5625ca53588987728a56259dd6329727728a56256229cd68dca53588989586a2362ca53588986a795dc9d9dd6329729586a23627728a5625ca53588987728a5625
def v10_5 : Nat := 0x56c57c028b17b3f55656c57c028f3ff394150150100d3a16a154c6b17b3f5565e95eab39b17b3f556feafeff2c56c57c0285b95aca1056c57c028b17b3f55656c57c028f3ff394150150100d3a16a154c6f3ff39415feafeff2cf3ff39415e6fe575bc43c41618056c57c0280150100d356c57c0280150100d343c4161800c00c6bea4e84c0aa9a16a154c65b95aca10a16a154c656c57c0284e84c0aa91901a8a43
def v10_6 : Nat := 0x5743bf3a4d3d5bf394396ab2fc2fffcb0eb138effafcb9140b12c7d3d5bf394f7392a5b05a42f1a8cfeac64ca9396ab2fc2530329085396ab2fc25a42f1a8ca8bc40c5bcb1007915feac64ca908c6d5a4ffffcb0eb1feac64ca9cb1007915c241db30deb290cc00c6954d03d38effafcb396ab2fc2feac64ca9eb290cc00fffcb0eb12c2a40c6b9140b12c753032908508c6d5a4fc6954d03d2c2a40c6b1c53fdaff
def v10_7 : Nat := 0xc721ce729caa680e011da56cc6a380b2d847738c6100da41a87376caa680e01a89f0e9526bcddca8900e7184c2e25a9339505224256a1da56cc6a6bcddca895771ff73cb1cfff34ec6a70d425a89f0e952380b2d84700e7184c2b1cfff34eb58fe926f8533494ff1c23affe6738c6100de25a93395c6a70d4258533494ff00e41354735597f1fea41a8737605224256aa89f0e9521c23affe635597f1fedaa4a6f80
def v10_8 : Nat := 0xe2cd9c242b15a31015da85698ce731a661db2408c73ac09539bb14b15a310155653780faa0dfdb39dc786c02ea00338b71557a76a56ada85698cea0dfdb39d57f6f16ffa5bc404388ce6d0ea839dff8a19731a661dbc786c02eaa5bc404389800258851cb422d316eae05c672408c73ac00338b7158ce6d0ea81cb422d3139ceb4a80b15a3101509539bb1457a76a56a39dff8a196eae05c67b15a3101552a66754e
def v10_9 : Nat := 0xb56af676a5aa6e3fceadbc42db8da30a7fd677fdbf734a8ee16d015aa6e3fcea97bdbfde6effd8e398db600cb1fffe32db139ee71c4eadbc42db86effd8e39c7f59c63109870e900db8624842e39c40098da30a7fd68db600cb109870e9009c03a8aa1ff292ade35b10218d677fdbf734fffe32db1db8624842ff292ade373687754ed310a3395a8ee16d0139ee71c4ee39c400985b10218d6d310a339504e616563
def v10_10 : Nat := 0x99a6e5e4e6aaf09c476fce158a494956903de7188027238793dc956aaf09c47a9be83fd7f3afe96cf243a40438c7f6d06b81d73f8e386fce158a4f3afe96cfe3ff5b59c5696e337f89b58de1590f73f55694956903d243a404385696e337fa408c23a801034e189f78fe826be71880272c7f6d06b889b58de1501034e18925ae06563cb85498ce38793dc951d73f8e3890f73f556f78fe826bcb85498ce5785ab3a4
def v10_11 : Nat := 0x9d737cc385f10258f6340b6a1a9f25ab3395c2318e753e36a554ce5f10258f6c6954d03d0150140d394d53f1768c00c5a2ddbd4f6b5b340b6a1a90150140d3b40aa7324a949dbbce18332fd95a5390e573f25ab339594d53f176a949dbbcecff6d5e3d385bf8ada5763bd6a4c2318e7538c00c5a2d18332fd95385bf8ada768dab3a44ed55a938e36a554cedbd4f6b5ba5390e5735763bd6a44ed55a93839bce4e18
def v10_12 : Nat := 0x5bd4f2b5bf78fe826b4ff655c3dca85498ceb49c231b46ebf4ed38f78fe826be25a93395feac64ca9a1390e55324ec956e6ad5a539bc4ff655c3dfeac64ca9671a80272564032163c322454cef69ca33b4ca85498cea1390e55356403216324ec956e68d515b93c3938e6f18b49c231b424ec956e6c322454ce8d515b93c19b4e4e18d263bc6006ebf4ed38ad5a539bcf69ca33b43938e6f18d263bc600e3cd18000
def v10_13 : Nat := 0xad5a539bc5763bd6a4a4ec154e64fd55a93899a4e4e08f249b82005763bd6a4da85698ce3958f2bdaf69ca33b46a3bcef1890e6b4600a4ec154e63958f2bdac2338e7535723af7a44ef75ed3899a4e4e084fd55a938f69ca33b45723af7a46a3bcef1890e7bc600e3491800099a4e4e086a3bcef184ef75ed3890e7bc600e3cd18000218e00000f249b820090e6b460099a4e4e08e34918000218e00000000200000
def v10_14 : Nat := 0x90e6b46003938e6f186a3b4ed18d263bc60063cd180000186000003938e6f184fd55a9388d525393c99a4e4e08f24938000638f080006a3b4ed188d525393cb49e231b43938e4e18d241b820063cd18000d263bc60099a4e4e083938e4e18f24938000638e0000000860000063cd18000f24938000d241b8200638e00000000200000000000000018600000638f0800063cd18000008600000000000000000000000
def v10_15 : Nat := 0x638f08000e34918000f249b8200218e00000000200000000000000e34918000d263bc60090e6b460063cd18000018600000000000000f249b820090e6b460099a6e4e08e34918000218e00000000200000218e0000063cd18000e34918000018600000000000000000000000000200000018600000218e00000000000000000000000000000000000000000000000000000200000000000000000000000000000000
def v10_16 : Nat := 0x8600000018600000000000000000000000000000000008600000218e00000638f08000000200000000000000000000000018600000638f0800063cf18000008600000000000000000000000000000000000200000008600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v11_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v11_1 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v11_2 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v11_3 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v11_4 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v11_5 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v11_6 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v11_7 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v11_8 : Nat := 0xffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000
def v11_9 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def v11_10 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
theorem j0 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v4_0,v4_1,v4_2,v5_0,v5_1,v5_2,v6_0,v6_1,v6_2,v7_0,v7_1,v7_2,v8_0,v8_1,v8_2,v9_0,v9_1,v9_2] [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] = true := by decide +kernel
theorem j1 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j2 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v5_0,v5_1,v5_2] = true := by decide +kernel
theorem j3 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v6_0,v6_1,v6_2] = true := by decide +kernel
theorem j4 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v7_0,v7_1,v7_2] = true := by decide +kernel
theorem j5 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v8_0,v8_1,v8_2] = true := by decide +kernel
theorem j6 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v9_0,v9_1,v9_2] = true := by decide +kernel
theorem j7 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v10_0,v10_1,v10_2,v10_3,v10_4,v10_5,v10_6,v10_7,v10_8,v10_9,v10_10,v10_11,v10_12,v10_13,v10_14,v10_15,v10_16] [v11_0,v11_1,v11_2,v11_3,v11_4,v11_5,v11_6,v11_7,v11_8,v11_9,v11_10] = false := by decide +kernel
end S84b83a3d4956c587f4e837224341c93e4fdd832352c50bb6c5d8f174d554d5a5
namespace S0ab2f2f1b160b2de006a0fd8d808b281d3e516c74ea1c0174d17b0af8eb0db2c
def v4_0 : Nat := 0xf000f000f000f000f000f000f000f000
def v5_0 : Nat := 0x88888888888888888888888888888888
def v6_0 : Nat := 0xffffffffffffffffffffffffffffffff
def v7_0 : Nat := ((v6_0 ^^^ v4_0) &&& (v6_0 ^^^ v5_0))
def v8_0 : Nat := (v6_0 ^^^ v7_0)
theorem j0 : covers 0xffffffffffffffffffffffffffffffff [v4_0,v5_0] [v8_0] = true := by decide +kernel
theorem j1 : covers 0xffffffffffffffffffffffffffffffff [v4_0] [v8_0] = false := by decide +kernel
theorem j2 : covers 0xffffffffffffffffffffffffffffffff [v5_0] [v8_0] = false := by decide +kernel
end S0ab2f2f1b160b2de006a0fd8d808b281d3e516c74ea1c0174d17b0af8eb0db2c
namespace S976aacbe4d87a6957cc8f915c1ac5edbfa34e1c7d79d3ef9795c69dce16781ba
def v4_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v5_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000
def v6_0 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v7_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v8_0 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v9_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v10_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v11_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v12_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v13_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v14_0 : Nat := (v5_0 ^^^ v6_0)
def v15_0 : Nat := (v5_0 &&& v6_0)
def v16_0 : Nat := (v14_0 &&& (v4_0 ^^^ v7_0))
def v17_0 : Nat := (v7_0 ^^^ v16_0)
def v18_0 : Nat := (v14_0 &&& v7_0)
def v19_0 : Nat := (v8_0 ^^^ (v18_0 &&& (v4_0 ^^^ v8_0)))
def v20_0 : Nat := (v9_0 ^^^ (v15_0 &&& (v7_0 &&& (v4_0 ^^^ v8_0))))
def v21_0 : Nat := (v10_0 &&& v8_0)
def v22_0 : Nat := (v11_0 ^^^ (v10_0 ^^^ v21_0))
def v23_0 : Nat := (v12_0 ^^^ v21_0)
def v24_0 : Nat := (v13_0 ^^^ (v21_0 &&& v9_0))
theorem j0 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v14_0] [v15_0] = false := by decide +kernel
theorem j1 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v14_0] 1 v15_0 == 1) = true := by decide +kernel
theorem j2 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v21_0] 1 v8_0 == 2) = true := by decide +kernel
theorem j3 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v5_0,v6_0,v7_0,v8_0,v10_0,v11_0,v12_0,v13_0] [v24_0] = false := by decide +kernel
end S976aacbe4d87a6957cc8f915c1ac5edbfa34e1c7d79d3ef9795c69dce16781ba
namespace Sc11b6166793d218090a97b7aebac8a14a838089acbcc556015f90f21b55fe097
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := (v2_0 ^^^ v3_0)
def v5_0 : Nat := (v2_0 &&& v3_0)
theorem j0 : build2 v2_0 v3_0 [v4_0,v5_0] 1 = true := by decide +kernel
theorem j1 : build2 v2_0 v3_0 [v4_0,v5_0] 0 = false := by decide +kernel
end Sc11b6166793d218090a97b7aebac8a14a838089acbcc556015f90f21b55fe097
namespace S42b9c4e3871468cb65a6789897fd47feb5aae570f47a8d2552914a802979b80f
def v4_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
def v5_0 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000
def v6_0 : Nat := 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000
def v7_0 : Nat := 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
def v8_0 : Nat := 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
def v9_0 : Nat := 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
def v10_0 : Nat := 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
def v11_0 : Nat := 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
def v12_0 : Nat := 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
def v13_0 : Nat := 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
def v14_0 : Nat := (v5_0 ^^^ v6_0)
def v15_0 : Nat := (v5_0 &&& (v6_0 ^^^ v6_0))
def v16_0 : Nat := (v14_0 &&& (v4_0 ^^^ v7_0))
def v17_0 : Nat := (v7_0 ^^^ v16_0)
def v18_0 : Nat := (v14_0 &&& v7_0)
def v19_0 : Nat := (v8_0 ^^^ (v18_0 &&& (v4_0 ^^^ v8_0)))
def v20_0 : Nat := (v9_0 ^^^ (v15_0 &&& (v7_0 &&& (v4_0 ^^^ v8_0))))
def v21_0 : Nat := (v10_0 &&& v8_0)
def v22_0 : Nat := (v11_0 ^^^ (v10_0 ^^^ v21_0))
def v23_0 : Nat := (v12_0 ^^^ v21_0)
def v24_0 : Nat := (v13_0 ^^^ (v21_0 &&& v9_0))
theorem j0 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v14_0] [v15_0] = true := by decide +kernel
theorem j1 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v14_0] 1 v15_0 == 1) = true := by decide +kernel
theorem j2 : (force 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v21_0] 1 v8_0 == 2) = true := by decide +kernel
theorem j3 : covers 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff [v5_0,v6_0,v7_0,v8_0,v10_0,v11_0,v12_0,v13_0] [v24_0] = false := by decide +kernel
end S42b9c4e3871468cb65a6789897fd47feb5aae570f47a8d2552914a802979b80f
namespace Sc1058b8dedfa3c28151ef01305cdba5c62528d7b43490db40cbb179c30b9876e
def v4_0 : Nat := 3
def v5_0 : Nat := 2
def v6_0 : Nat := 3
def v7_0 : Nat := (v5_0 ^^^ v4_0)
def v8_0 : Nat := (v5_0 &&& v4_0)
def v9_0 : Nat := (v6_0 ^^^ v8_0)
def v10_0 : Nat := (v6_0 &&& v8_0)
def v11_0 : Nat := (((v4_0 ^^^ v4_0) ^^^ v8_0) ^^^ v10_0)
def v12_0 : Nat := 0
theorem j0 : (force 3 [v4_0] 1 (v11_0 ^^^ v12_0) == 1) = true := by decide +kernel
def v14_0 : Nat := 2
def v15_0 : Nat := 2
def v16_0 : Nat := 0
def v17_0 : Nat := (v4_0 ^^^ v4_0)
def v18_0 : Nat := (v4_0 ^^^ v5_0)
def v19_0 : Nat := (v4_0 ^^^ v6_0)
def v20_0 : Nat := (v4_0 ^^^ v17_0)
def v21_0 : Nat := (v4_0 &&& v18_0)
def v22_0 : Nat := (v4_0 &&& v5_0)
def v23_0 : Nat := (v21_0 &&& v19_0)
def v24_0 : Nat := (v22_0 &&& v19_0)
def v25_0 : Nat := (v21_0 &&& v6_0)
def v26_0 : Nat := (v22_0 &&& v6_0)
def v27_0 : Nat := (v23_0 &&& v20_0)
def v28_0 : Nat := (v24_0 &&& v20_0)
def v29_0 : Nat := (v25_0 &&& v20_0)
def v30_0 : Nat := (v26_0 &&& v20_0)
def v31_0 : Nat := (v23_0 &&& v17_0)
def v32_0 : Nat := (v24_0 &&& v17_0)
def v33_0 : Nat := (v25_0 &&& v17_0)
def v34_0 : Nat := (v26_0 &&& v17_0)
def v35_0 : Nat := (((v17_0 ^^^ v22_0) ^^^ v26_0) ^^^ v34_0)
def v36_0 : Nat := (((v17_0 ^^^ v21_0) ^^^ v25_0) ^^^ v33_0)
def v37_0 : Nat := (((v17_0 ^^^ v22_0) ^^^ v24_0) ^^^ v32_0)
theorem j1 : covers 3 [v35_0,v36_0] [v14_0] = false := by decide +kernel
theorem j2 : covers 3 [v35_0,v36_0,v37_0] [v14_0] = true := by decide +kernel
theorem j3 : covers 3 [v5_0] [v14_0] = true := by decide +kernel
theorem j4 : covers 3 [v5_0] [v15_0] = true := by decide +kernel
theorem j5 : covers 3 [v4_0] [v16_0] = true := by decide +kernel
theorem j6 : covers 3 [v4_0] [v14_0] = false := by decide +kernel
end Sc1058b8dedfa3c28151ef01305cdba5c62528d7b43490db40cbb179c30b9876e
namespace S32e07887f5195680faee5ce95bc3b7f38cdf6d51f46439b2ba3953b5a625e554
def v4_0 : Nat := 15
def v5_0 : Nat := 10
def v6_0 : Nat := 12
def v7_0 : Nat := 15
def v8_0 : Nat := (v5_0 ^^^ v4_0)
def v9_0 : Nat := (v5_0 &&& v4_0)
def v10_0 : Nat := (v6_0 ^^^ v9_0)
def v11_0 : Nat := (v6_0 &&& v9_0)
def v12_0 : Nat := (v7_0 ^^^ v11_0)
def v13_0 : Nat := (v7_0 &&& v11_0)
def v14_0 : Nat := ((((v4_0 ^^^ v4_0) ^^^ v9_0) ^^^ v11_0) ^^^ v13_0)
def v15_0 : Nat := 10
theorem j0 : (force 15 [v4_0] 1 (v14_0 ^^^ v15_0) == 1) = true := by decide +kernel
def v17_0 : Nat := 10
def v17_1 : Nat := 12
def v18_0 : Nat := 10
def v19_0 : Nat := 0
def v20_0 : Nat := (v4_0 ^^^ v4_0)
def v21_0 : Nat := (v4_0 ^^^ v5_0)
def v22_0 : Nat := (v4_0 ^^^ v6_0)
def v23_0 : Nat := (v4_0 ^^^ v7_0)
def v24_0 : Nat := (v4_0 ^^^ v20_0)
def v25_0 : Nat := (v4_0 &&& v21_0)
def v26_0 : Nat := (v4_0 &&& v5_0)
def v27_0 : Nat := (v25_0 &&& v22_0)
def v28_0 : Nat := (v26_0 &&& v22_0)
def v29_0 : Nat := (v25_0 &&& v6_0)
def v30_0 : Nat := (v26_0 &&& v6_0)
def v31_0 : Nat := (v27_0 &&& v23_0)
def v32_0 : Nat := (v28_0 &&& v23_0)
def v33_0 : Nat := (v29_0 &&& v23_0)
def v34_0 : Nat := (v30_0 &&& v23_0)
def v35_0 : Nat := (v27_0 &&& v7_0)
def v36_0 : Nat := (v28_0 &&& v7_0)
def v37_0 : Nat := (v29_0 &&& v7_0)
def v38_0 : Nat := (v30_0 &&& v7_0)
def v39_0 : Nat := (v31_0 &&& v24_0)
def v40_0 : Nat := (v32_0 &&& v24_0)
def v41_0 : Nat := (v33_0 &&& v24_0)
def v42_0 : Nat := (v34_0 &&& v24_0)
def v43_0 : Nat := (v35_0 &&& v24_0)
def v44_0 : Nat := (v36_0 &&& v24_0)
def v45_0 : Nat := (v37_0 &&& v24_0)
def v46_0 : Nat := (v38_0 &&& v24_0)
def v47_0 : Nat := (v31_0 &&& v20_0)
def v48_0 : Nat := (v32_0 &&& v20_0)
def v49_0 : Nat := (v33_0 &&& v20_0)
def v50_0 : Nat := (v34_0 &&& v20_0)
def v51_0 : Nat := (v35_0 &&& v20_0)
def v52_0 : Nat := (v36_0 &&& v20_0)
def v53_0 : Nat := (v37_0 &&& v20_0)
def v54_0 : Nat := (v38_0 &&& v20_0)
def v55_0 : Nat := ((((v20_0 ^^^ v26_0) ^^^ v30_0) ^^^ v38_0) ^^^ v54_0)
def v56_0 : Nat := ((((v20_0 ^^^ v25_0) ^^^ v29_0) ^^^ v37_0) ^^^ v53_0)
def v57_0 : Nat := ((((v20_0 ^^^ v26_0) ^^^ v28_0) ^^^ v36_0) ^^^ v52_0)
def v58_0 : Nat := ((((v20_0 ^^^ v25_0) ^^^ v27_0) ^^^ v35_0) ^^^ v51_0)
def v59_0 : Nat := ((((v20_0 ^^^ v26_0) ^^^ v30_0) ^^^ v34_0) ^^^ v50_0)
def v60_0 : Nat := ((((v20_0 ^^^ v25_0) ^^^ v29_0) ^^^ v33_0) ^^^ v49_0)
theorem j1 : covers 15 [v55_0,v56_0,v57_0,v58_0,v59_0] [v17_0,v17_1] = false := by decide +kernel
theorem j2 : covers 15 [v55_0,v56_0,v57_0,v58_0,v59_0,v60_0] [v17_0,v17_1] = true := by decide +kernel
theorem j3 : covers 15 [v5_0,v6_0] [v17_0,v17_1] = true := by decide +kernel
theorem j4 : covers 15 [v5_0] [v18_0] = true := by decide +kernel
theorem j5 : covers 15 [v4_0] [v19_0] = true := by decide +kernel
theorem j6 : covers 15 [v6_0] [v17_0,v17_1] = false := by decide +kernel
theorem j7 : covers 15 [v5_0] [v17_0,v17_1] = false := by decide +kernel
end S32e07887f5195680faee5ce95bc3b7f38cdf6d51f46439b2ba3953b5a625e554
namespace Se3371018f72975088cc6fc8d6ffe7ec27736049d9d9adcaf27a50f06d61f0cf0
def v4_0 : Nat := 255
def v5_0 : Nat := 170
def v6_0 : Nat := 204
def v7_0 : Nat := 240
def v8_0 : Nat := 255
def v9_0 : Nat := (v5_0 ^^^ v4_0)
def v10_0 : Nat := (v5_0 &&& v4_0)
def v11_0 : Nat := (v6_0 ^^^ v10_0)
def v12_0 : Nat := (v6_0 &&& v10_0)
def v13_0 : Nat := (v7_0 ^^^ v12_0)
def v14_0 : Nat := (v7_0 &&& v12_0)
def v15_0 : Nat := (v8_0 ^^^ v14_0)
def v16_0 : Nat := (v8_0 &&& v14_0)
def v17_0 : Nat := (((((v4_0 ^^^ v4_0) ^^^ v10_0) ^^^ v12_0) ^^^ v14_0) ^^^ v16_0)
def v18_0 : Nat := 34
theorem j0 : (force 255 [v4_0] 1 (v17_0 ^^^ v18_0) == 1) = true := by decide +kernel
def v20_0 : Nat := 170
def v20_1 : Nat := 204
def v20_2 : Nat := 240
def v21_0 : Nat := 170
def v22_0 : Nat := 0
def v23_0 : Nat := (v4_0 ^^^ v4_0)
def v24_0 : Nat := (v4_0 ^^^ v5_0)
def v25_0 : Nat := (v4_0 ^^^ v6_0)
def v26_0 : Nat := (v4_0 ^^^ v7_0)
def v27_0 : Nat := (v4_0 ^^^ v8_0)
def v28_0 : Nat := (v4_0 ^^^ v23_0)
def v29_0 : Nat := (v4_0 &&& v24_0)
def v30_0 : Nat := (v4_0 &&& v5_0)
def v31_0 : Nat := (v29_0 &&& v25_0)
def v32_0 : Nat := (v30_0 &&& v25_0)
def v33_0 : Nat := (v29_0 &&& v6_0)
def v34_0 : Nat := (v30_0 &&& v6_0)
def v35_0 : Nat := (v31_0 &&& v26_0)
def v36_0 : Nat := (v32_0 &&& v26_0)
def v37_0 : Nat := (v33_0 &&& v26_0)
def v38_0 : Nat := (v34_0 &&& v26_0)
def v39_0 : Nat := (v31_0 &&& v7_0)
def v40_0 : Nat := (v32_0 &&& v7_0)
def v41_0 : Nat := (v33_0 &&& v7_0)
def v42_0 : Nat := (v34_0 &&& v7_0)
def v43_0 : Nat := (v35_0 &&& v27_0)
def v44_0 : Nat := (v36_0 &&& v27_0)
def v45_0 : Nat := (v37_0 &&& v27_0)
def v46_0 : Nat := (v38_0 &&& v27_0)
def v47_0 : Nat := (v39_0 &&& v27_0)
def v48_0 : Nat := (v40_0 &&& v27_0)
def v49_0 : Nat := (v41_0 &&& v27_0)
def v50_0 : Nat := (v42_0 &&& v27_0)
def v51_0 : Nat := (v35_0 &&& v8_0)
def v52_0 : Nat := (v36_0 &&& v8_0)
def v53_0 : Nat := (v37_0 &&& v8_0)
def v54_0 : Nat := (v38_0 &&& v8_0)
def v55_0 : Nat := (v39_0 &&& v8_0)
def v56_0 : Nat := (v40_0 &&& v8_0)
def v57_0 : Nat := (v41_0 &&& v8_0)
def v58_0 : Nat := (v42_0 &&& v8_0)
def v59_0 : Nat := (v43_0 &&& v28_0)
def v60_0 : Nat := (v44_0 &&& v28_0)
def v61_0 : Nat := (v45_0 &&& v28_0)
def v62_0 : Nat := (v46_0 &&& v28_0)
def v63_0 : Nat := (v47_0 &&& v28_0)
def v64_0 : Nat := (v48_0 &&& v28_0)
def v65_0 : Nat := (v49_0 &&& v28_0)
def v66_0 : Nat := (v50_0 &&& v28_0)
def v67_0 : Nat := (v51_0 &&& v28_0)
def v68_0 : Nat := (v52_0 &&& v28_0)
def v69_0 : Nat := (v53_0 &&& v28_0)
def v70_0 : Nat := (v54_0 &&& v28_0)
def v71_0 : Nat := (v55_0 &&& v28_0)
def v72_0 : Nat := (v56_0 &&& v28_0)
def v73_0 : Nat := (v57_0 &&& v28_0)
def v74_0 : Nat := (v58_0 &&& v28_0)
def v75_0 : Nat := (v43_0 &&& v23_0)
def v76_0 : Nat := (v44_0 &&& v23_0)
def v77_0 : Nat := (v45_0 &&& v23_0)
def v78_0 : Nat := (v46_0 &&& v23_0)
def v79_0 : Nat := (v47_0 &&& v23_0)
def v80_0 : Nat := (v48_0 &&& v23_0)
def v81_0 : Nat := (v49_0 &&& v23_0)
def v82_0 : Nat := (v50_0 &&& v23_0)
def v83_0 : Nat := (v51_0 &&& v23_0)
def v84_0 : Nat := (v52_0 &&& v23_0)
def v85_0 : Nat := (v53_0 &&& v23_0)
def v86_0 : Nat := (v54_0 &&& v23_0)
def v87_0 : Nat := (v55_0 &&& v23_0)
def v88_0 : Nat := (v56_0 &&& v23_0)
def v89_0 : Nat := (v57_0 &&& v23_0)
def v90_0 : Nat := (v58_0 &&& v23_0)
def v91_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v34_0) ^^^ v42_0) ^^^ v58_0) ^^^ v90_0)
def v92_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v33_0) ^^^ v41_0) ^^^ v57_0) ^^^ v89_0)
def v93_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v32_0) ^^^ v40_0) ^^^ v56_0) ^^^ v88_0)
def v94_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v31_0) ^^^ v39_0) ^^^ v55_0) ^^^ v87_0)
def v95_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v34_0) ^^^ v38_0) ^^^ v54_0) ^^^ v86_0)
def v96_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v33_0) ^^^ v37_0) ^^^ v53_0) ^^^ v85_0)
def v97_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v32_0) ^^^ v36_0) ^^^ v52_0) ^^^ v84_0)
def v98_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v31_0) ^^^ v35_0) ^^^ v51_0) ^^^ v83_0)
def v99_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v34_0) ^^^ v42_0) ^^^ v50_0) ^^^ v82_0)
def v100_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v33_0) ^^^ v41_0) ^^^ v49_0) ^^^ v81_0)
def v101_0 : Nat := (((((v23_0 ^^^ v30_0) ^^^ v32_0) ^^^ v40_0) ^^^ v48_0) ^^^ v80_0)
def v102_0 : Nat := (((((v23_0 ^^^ v29_0) ^^^ v31_0) ^^^ v39_0) ^^^ v47_0) ^^^ v79_0)
theorem j1 : covers 255 [v91_0,v92_0,v93_0,v94_0,v95_0,v96_0,v97_0,v98_0,v99_0,v100_0,v101_0] [v20_0,v20_1,v20_2] = false := by decide +kernel
theorem j2 : covers 255 [v91_0,v92_0,v93_0,v94_0,v95_0,v96_0,v97_0,v98_0,v99_0,v100_0,v101_0,v102_0] [v20_0,v20_1,v20_2] = true := by decide +kernel
theorem j3 : covers 255 [v5_0,v6_0,v7_0] [v20_0,v20_1,v20_2] = true := by decide +kernel
theorem j4 : covers 255 [v5_0] [v21_0] = true := by decide +kernel
theorem j5 : covers 255 [v4_0] [v22_0] = true := by decide +kernel
theorem j6 : covers 255 [v6_0,v7_0] [v20_0,v20_1,v20_2] = false := by decide +kernel
theorem j7 : covers 255 [v5_0,v7_0] [v20_0,v20_1,v20_2] = false := by decide +kernel
theorem j8 : covers 255 [v5_0,v6_0] [v20_0,v20_1,v20_2] = false := by decide +kernel
end Se3371018f72975088cc6fc8d6ffe7ec27736049d9d9adcaf27a50f06d61f0cf0
