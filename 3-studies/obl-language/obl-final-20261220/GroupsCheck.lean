import Kernel
open OblStudy
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
namespace U1Sd2c9ef36e95a0a03b8829848b9bf87850f752f98d6089bc645df843b4e695ec3
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 6
def v5_0 : Nat := 6
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
end U1Sd2c9ef36e95a0a03b8829848b9bf87850f752f98d6089bc645df843b4e695ec3
namespace U2S77b42d8c81cb84b11dbcbcbd2563d1aaa0c23aa023d4f18e7f44953172c5af95
def v2_0 : Nat := 160
def v3_0 : Nat := 72
def v4_0 : Nat := 72
theorem j0 : covers 255 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 255 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v3_0] [v4_0] = true := by decide +kernel
end U2S77b42d8c81cb84b11dbcbcbd2563d1aaa0c23aa023d4f18e7f44953172c5af95
namespace U3Sd63e4cfdf2ca348e67ffb199851200ec88e55aceb9e58c4d0c3b62ec6c31c350
def v2_0 : Nat := 6
def v3_0 : Nat := 2
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
end U3Sd63e4cfdf2ca348e67ffb199851200ec88e55aceb9e58c4d0c3b62ec6c31c350
namespace U4S1202cf9c1aff611f2277c8d009391fa3dc94f69acac53ad94678d40a71696d50
def v2_0 : Nat := 16
def v3_0 : Nat := 8
theorem j0 : covers 31 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 31 [v2_0] [v3_0] = false := by decide +kernel
end U4S1202cf9c1aff611f2277c8d009391fa3dc94f69acac53ad94678d40a71696d50
namespace U5S076c5345dc4759f94959b76418021a061103adec054e93700e0aeedc272a1d85
def v2_0 : Nat := 42
def v3_0 : Nat := 76
def v4_0 : Nat := 76
theorem j0 : covers 127 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 127 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 127 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 127 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 127 [v3_0] [v4_0] = true := by decide +kernel
end U5S076c5345dc4759f94959b76418021a061103adec054e93700e0aeedc272a1d85
namespace U6Sb8581403e209d8ed7a547600232a3847095618585d7623531980d09fd0b78398
def v2_0 : Nat := 12
def v3_0 : Nat := 8
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
end U6Sb8581403e209d8ed7a547600232a3847095618585d7623531980d09fd0b78398
namespace U7S14cc432e97756aeb93fe7fae469a7bd0e4041ff5d8b4c966d958b471ffc6b101
def v2_0 : Nat := 0x3ae4
def v2_1 : Nat := 0xc078
def v2_2 : Nat := 0x500
theorem j0 : covers 0xffff [v2_0,v2_1,v2_2] [v2_0,v2_1,v2_2] = true := by decide +kernel
end U7S14cc432e97756aeb93fe7fae469a7bd0e4041ff5d8b4c966d958b471ffc6b101
namespace U8S2e4d81a0c1673cabb2158c2ca1fee9e6a667441f3bad8b2b7dcd82abb5501c84
def v2_0 : Nat := 8
def v3_0 : Nat := 8
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
end U8S2e4d81a0c1673cabb2158c2ca1fee9e6a667441f3bad8b2b7dcd82abb5501c84
namespace U9S82c3f3d879af8ce823314bf4c6190043e7b780ffbf9c22db96cbf5b0a0e3d1f5
def v2_0 : Nat := 0x7bde
def v3_0 : Nat := 0x7bde
def v4_0 : Nat := 0x7bde
def v5_0 : Nat := 0x7bde
theorem j0 : covers 0xffff [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 0xffff [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 0xffff [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 0xffff [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 0xffff [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 0xffff [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 0xffff [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 0xffff [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 0xffff [v4_0] [v5_0] = true := by decide +kernel
end U9S82c3f3d879af8ce823314bf4c6190043e7b780ffbf9c22db96cbf5b0a0e3d1f5
namespace U10Sf1096f2f786378171c0e70f50d7de2f2d1147a2f649eaa11de015cdaa2d9e992
def v2_0 : Nat := 122
def v2_1 : Nat := 124
def v3_0 : Nat := 110
theorem j0 : covers 255 [v3_0] [v2_0,v2_1] = false := by decide +kernel
theorem j1 : covers 255 [v2_0,v2_1] [v3_0] = false := by decide +kernel
end U10Sf1096f2f786378171c0e70f50d7de2f2d1147a2f649eaa11de015cdaa2d9e992
namespace U11S06c9dde5920af441ca91bc745aa0d624da9b55e02df5aba618a47f7f9ea263de
def v2_0 : Nat := 14
theorem j0 : covers 15 [v2_0] [v2_0] = true := by decide +kernel
end U11S06c9dde5920af441ca91bc745aa0d624da9b55e02df5aba618a47f7f9ea263de
namespace U12S3a0a1c49c34ee8b7ca65858cf0a6b5b8372573868e4c3a33832da6e3a30f576d
def v2_0 : Nat := 10
def v3_0 : Nat := 6
def v4_0 : Nat := 6
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U12S3a0a1c49c34ee8b7ca65858cf0a6b5b8372573868e4c3a33832da6e3a30f576d
namespace U13S857f22b91a2933c0b91f4dde8f86adcb6d97c4ef2221953f797f5568b0b91342
def v2_0 : Nat := 6
def v3_0 : Nat := 6
def v4_0 : Nat := 6
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U13S857f22b91a2933c0b91f4dde8f86adcb6d97c4ef2221953f797f5568b0b91342
namespace U14Sfbe14dae7b2f1e7a53e651917b0fd72f32472cde47f37fe23ea843b7e9c0cb99
def v2_0 : Nat := 14
def v3_0 : Nat := 12
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
end U14Sfbe14dae7b2f1e7a53e651917b0fd72f32472cde47f37fe23ea843b7e9c0cb99
namespace U15S66c711da64922c5cd6069b3ba65fa41dd359970386dc6e8a80126fb641e56781
def v2_0 : Nat := 14
def v3_0 : Nat := 14
def v4_0 : Nat := 14
def v5_0 : Nat := 14
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 15 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
end U15S66c711da64922c5cd6069b3ba65fa41dd359970386dc6e8a80126fb641e56781
namespace U16Sa1e0e7acca0cf3333b80ed3c28cf5376eb3ce50d0c7dd724e965283be75ba006
def v2_0 : Nat := 2
def v3_0 : Nat := 32
theorem j0 : covers 127 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 127 [v2_0] [v3_0] = false := by decide +kernel
end U16Sa1e0e7acca0cf3333b80ed3c28cf5376eb3ce50d0c7dd724e965283be75ba006
namespace U17Sc5c17f0e0c3ab2a1f8f04d128aeace8b9f64bf42a52580d7686edcfb65bca997
def v2_0 : Nat := 10
def v3_0 : Nat := 10
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
end U17Sc5c17f0e0c3ab2a1f8f04d128aeace8b9f64bf42a52580d7686edcfb65bca997
namespace U18S6fc1a3086f73fc9297f6329f608e008956115bd787de5ce1cb240f6ead852498
def v2_0 : Nat := 2
def v3_0 : Nat := 2
def v4_0 : Nat := 2
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U18S6fc1a3086f73fc9297f6329f608e008956115bd787de5ce1cb240f6ead852498
namespace U19S4c66716e7aeb6ffcf5feb4729ac1cc5ba5923ccf35fa3b6d35b043ca7a3bae04
def v2_0 : Nat := 90
def v3_0 : Nat := 108
def v4_0 : Nat := 108
def v5_0 : Nat := 90
theorem j0 : covers 127 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 127 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 127 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 127 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 127 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 127 [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 127 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 127 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 127 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 127 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 127 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 127 [v4_0] [v5_0] = false := by decide +kernel
end U19S4c66716e7aeb6ffcf5feb4729ac1cc5ba5923ccf35fa3b6d35b043ca7a3bae04
namespace U20S2e4d81a0c1673cabb2158c2ca1fee9e6a667441f3bad8b2b7dcd82abb5501c84
def v2_0 : Nat := 8
def v3_0 : Nat := 8
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
end U20S2e4d81a0c1673cabb2158c2ca1fee9e6a667441f3bad8b2b7dcd82abb5501c84
namespace U21S14c907a142643aab956ae05e87b540532adf5f03b84f4c3beb611d0cab952588
def v2_0 : Nat := 6
def v3_0 : Nat := 6
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
end U21S14c907a142643aab956ae05e87b540532adf5f03b84f4c3beb611d0cab952588
namespace U22S86783944d14eca136c23e00c7a257d3fda5e4a7f345166cc5b77faeaf6ff95ce
def v2_0 : Nat := 10
def v3_0 : Nat := 6
def v4_0 : Nat := 10
def v5_0 : Nat := 12
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 15 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
end U22S86783944d14eca136c23e00c7a257d3fda5e4a7f345166cc5b77faeaf6ff95ce
namespace U23Sa36e2de7af22628430caa8e55ea4fe0cf196d5f906a56086894f45396f8a7607
def v2_0 : Nat := 0xc33c
def v3_0 : Nat := 0xff00
theorem j0 : covers 0xffff [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v2_0] [v3_0] = false := by decide +kernel
end U23Sa36e2de7af22628430caa8e55ea4fe0cf196d5f906a56086894f45396f8a7607
namespace U24Sb72598d7ada0dcc6e12c294976b52f94f0fd2e11c2ce7726031f1c18312462ad
def v2_0 : Nat := 2
def v2_1 : Nat := 4
def v3_0 : Nat := 2
def v3_1 : Nat := 4
def v4_0 : Nat := 2
def v4_1 : Nat := 4
theorem j0 : covers 7 [v3_0,v3_1] [v2_0,v2_1] = true := by decide +kernel
theorem j1 : covers 7 [v2_0,v2_1] [v3_0,v3_1] = true := by decide +kernel
theorem j2 : covers 7 [v4_0,v4_1] [v2_0,v2_1] = true := by decide +kernel
theorem j3 : covers 7 [v2_0,v2_1] [v4_0,v4_1] = true := by decide +kernel
theorem j4 : covers 7 [v4_0,v4_1] [v3_0,v3_1] = true := by decide +kernel
theorem j5 : covers 7 [v3_0,v3_1] [v4_0,v4_1] = true := by decide +kernel
end U24Sb72598d7ada0dcc6e12c294976b52f94f0fd2e11c2ce7726031f1c18312462ad
namespace U25S8618fc544081d36d9d6b9ffc5868743d828ba6fed1f471440bb1692747a54699
def v2_0 : Nat := 8
def v3_0 : Nat := 8
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U25S8618fc544081d36d9d6b9ffc5868743d828ba6fed1f471440bb1692747a54699
namespace U26S53806ce9f0d10c663aaf055b7f6622fc2fbdd3031f913ed4c86ff79ffb6c3f92
def v2_0 : Nat := 0xaaaa
def v2_1 : Nat := 0xcccc
def v2_2 : Nat := 0xf0f0
def v2_3 : Nat := 0xff00
def v3_0 : Nat := 0xaaaa
def v3_1 : Nat := 0xcccc
def v3_2 : Nat := 0xf0f0
def v3_3 : Nat := 0xff00
def v4_0 : Nat := 0xaaaa
def v4_1 : Nat := 0xcccc
def v4_2 : Nat := 0xf0f0
def v4_3 : Nat := 0xff00
def v5_0 : Nat := 0xaaaa
def v5_1 : Nat := 0xcccc
def v5_2 : Nat := 0xf0f0
def v5_3 : Nat := 0xff00
def v6_0 : Nat := 0xaaaa
def v6_1 : Nat := 0xcccc
def v6_2 : Nat := 0xf0f0
def v6_3 : Nat := 0xff00
theorem j0 : covers 0xffff [v3_0,v3_1,v3_2,v3_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
theorem j1 : covers 0xffff [v2_0,v2_1,v2_2,v2_3] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j2 : covers 0xffff [v4_0,v4_1,v4_2,v4_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
theorem j3 : covers 0xffff [v2_0,v2_1,v2_2,v2_3] [v4_0,v4_1,v4_2,v4_3] = true := by decide +kernel
theorem j4 : covers 0xffff [v4_0,v4_1,v4_2,v4_3] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j5 : covers 0xffff [v3_0,v3_1,v3_2,v3_3] [v4_0,v4_1,v4_2,v4_3] = true := by decide +kernel
theorem j6 : covers 0xffff [v5_0,v5_1,v5_2,v5_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
theorem j7 : covers 0xffff [v2_0,v2_1,v2_2,v2_3] [v5_0,v5_1,v5_2,v5_3] = true := by decide +kernel
theorem j8 : covers 0xffff [v5_0,v5_1,v5_2,v5_3] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j9 : covers 0xffff [v3_0,v3_1,v3_2,v3_3] [v5_0,v5_1,v5_2,v5_3] = true := by decide +kernel
theorem j10 : covers 0xffff [v5_0,v5_1,v5_2,v5_3] [v4_0,v4_1,v4_2,v4_3] = true := by decide +kernel
theorem j11 : covers 0xffff [v4_0,v4_1,v4_2,v4_3] [v5_0,v5_1,v5_2,v5_3] = true := by decide +kernel
theorem j12 : covers 0xffff [v6_0,v6_1,v6_2,v6_3] [v2_0,v2_1,v2_2,v2_3] = true := by decide +kernel
theorem j13 : covers 0xffff [v2_0,v2_1,v2_2,v2_3] [v6_0,v6_1,v6_2,v6_3] = true := by decide +kernel
theorem j14 : covers 0xffff [v6_0,v6_1,v6_2,v6_3] [v3_0,v3_1,v3_2,v3_3] = true := by decide +kernel
theorem j15 : covers 0xffff [v3_0,v3_1,v3_2,v3_3] [v6_0,v6_1,v6_2,v6_3] = true := by decide +kernel
theorem j16 : covers 0xffff [v6_0,v6_1,v6_2,v6_3] [v4_0,v4_1,v4_2,v4_3] = true := by decide +kernel
theorem j17 : covers 0xffff [v4_0,v4_1,v4_2,v4_3] [v6_0,v6_1,v6_2,v6_3] = true := by decide +kernel
theorem j18 : covers 0xffff [v6_0,v6_1,v6_2,v6_3] [v5_0,v5_1,v5_2,v5_3] = true := by decide +kernel
theorem j19 : covers 0xffff [v5_0,v5_1,v5_2,v5_3] [v6_0,v6_1,v6_2,v6_3] = true := by decide +kernel
end U26S53806ce9f0d10c663aaf055b7f6622fc2fbdd3031f913ed4c86ff79ffb6c3f92
namespace U27S2fabbd0e226dbbb4b438c582c2813371efe91af170b280914e776eb4c03548a5
def v2_0 : Nat := 36
def v3_0 : Nat := 24
def v4_0 : Nat := 24
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 63 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 63 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 63 [v3_0] [v4_0] = true := by decide +kernel
end U27S2fabbd0e226dbbb4b438c582c2813371efe91af170b280914e776eb4c03548a5
namespace U28Sd29030e0df0703d69a46e943fb118dd67b0ec0a1e86047af416716f4782e549e
def v2_0 : Nat := 240
def v3_0 : Nat := 248
def v4_0 : Nat := 248
theorem j0 : covers 255 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 255 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v3_0] [v4_0] = true := by decide +kernel
end U28Sd29030e0df0703d69a46e943fb118dd67b0ec0a1e86047af416716f4782e549e
namespace U29Se05c330af455a687137d75714f4a955aed823e166f7b5700f235f774e93f6bc2
def v2_0 : Nat := 6
def v3_0 : Nat := 12
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
end U29Se05c330af455a687137d75714f4a955aed823e166f7b5700f235f774e93f6bc2
namespace U30S801196e55cfcb9f1c30eb18c17311597a3be412744d7641367bc6bbbcea6cb6a
def v2_0 : Nat := 0xff00
def v3_0 : Nat := 0xff00
def v4_0 : Nat := 0xff00
theorem j0 : covers 0xffff [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 0xffff [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 0xffff [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 0xffff [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 0xffff [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 0xffff [v3_0] [v4_0] = true := by decide +kernel
end U30S801196e55cfcb9f1c30eb18c17311597a3be412744d7641367bc6bbbcea6cb6a
namespace U31See1c271f60027504046d8af7a6c4826bcf54ddd8e160ecfbf7f5c2a0cc688d9f
def v2_0 : Nat := 12
def v3_0 : Nat := 10
def v4_0 : Nat := 10
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U31See1c271f60027504046d8af7a6c4826bcf54ddd8e160ecfbf7f5c2a0cc688d9f
namespace U32S0b7fe3db07a31d8b57a552379928e4f13d3eacef8039b149fb8df8a5308fa338
def v2_0 : Nat := 16
def v3_0 : Nat := 16
def v4_0 : Nat := 30
def v5_0 : Nat := 8
theorem j0 : covers 31 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 31 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 31 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 31 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 31 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 31 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 31 [v4_0] [v5_0] = false := by decide +kernel
end U32S0b7fe3db07a31d8b57a552379928e4f13d3eacef8039b149fb8df8a5308fa338
namespace U33S0228be5c6d858056ca3d86dc4bb0d9e45e0180005a85ea0513db2d7d6751d33e
def v2_0 : Nat := 4
theorem j0 : covers 15 [v2_0] [v2_0] = true := by decide +kernel
end U33S0228be5c6d858056ca3d86dc4bb0d9e45e0180005a85ea0513db2d7d6751d33e
namespace U34S33cf1ca89987fd4bccb3a1bd74b0af220bbe303d7435b6c56f493ccd86f46b4a
def v2_0 : Nat := 22
def v3_0 : Nat := 4
theorem j0 : covers 31 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 31 [v2_0] [v3_0] = false := by decide +kernel
end U34S33cf1ca89987fd4bccb3a1bd74b0af220bbe303d7435b6c56f493ccd86f46b4a
namespace U35Scd90e14780af6c87091cccbfc3d0b5585bef4d00317645cd3ad9c9d19e82cb7c
def v2_0 : Nat := 0xaaaaaaaa
def v3_0 : Nat := 0xaaaaaaaa
def v4_0 : Nat := 0xaaaaaaaa
theorem j0 : covers 0xffffffff [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 0xffffffff [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 0xffffffff [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 0xffffffff [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 0xffffffff [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 0xffffffff [v3_0] [v4_0] = true := by decide +kernel
end U35Scd90e14780af6c87091cccbfc3d0b5585bef4d00317645cd3ad9c9d19e82cb7c
namespace U36Sbd6b41a37783256b37a6af495d9360a59df835efafef6b47942330acdc4a2e40
def v2_0 : Nat := 60
def v3_0 : Nat := 2
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
end U36Sbd6b41a37783256b37a6af495d9360a59df835efafef6b47942330acdc4a2e40
namespace U37S75e4108fddc597075ab968f6249ba686a53209694457c9e17b979b281bb3868e
def v2_0 : Nat := 60
def v3_0 : Nat := 170
theorem j0 : covers 255 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = false := by decide +kernel
end U37S75e4108fddc597075ab968f6249ba686a53209694457c9e17b979b281bb3868e
namespace U38Sa2ae6801d88184f386482f5afd7bd2b91a0f47bde5c84ad36409d425a028e6f2
def v2_0 : Nat := 62
def v3_0 : Nat := 48
def v4_0 : Nat := 16
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 63 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 63 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
end U38Sa2ae6801d88184f386482f5afd7bd2b91a0f47bde5c84ad36409d425a028e6f2
namespace U39S262c4c5a79b81b3103c4dbf4e805b18904dcdc43465ffe0f459b45d3ae177b80
def v2_0 : Nat := 10
def v3_0 : Nat := 10
def v4_0 : Nat := 2
def v4_1 : Nat := 8
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0,v4_1] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0,v4_1] = false := by decide +kernel
theorem j4 : covers 15 [v4_0,v4_1] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0,v4_1] = false := by decide +kernel
end U39S262c4c5a79b81b3103c4dbf4e805b18904dcdc43465ffe0f459b45d3ae177b80
namespace U40S1343478592a7a8448e5ac22fe658a742574014f8dd8f33b8772c97cc430a2e44
def v2_0 : Nat := 12
def v3_0 : Nat := 14
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
end U40S1343478592a7a8448e5ac22fe658a742574014f8dd8f33b8772c97cc430a2e44
namespace U41Sdd6567ea11830410820c746ca80c8179fefc76a0fb515f9270777f28a991399a
def v2_0 : Nat := 240
def v3_0 : Nat := 240
theorem j0 : covers 255 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = true := by decide +kernel
end U41Sdd6567ea11830410820c746ca80c8179fefc76a0fb515f9270777f28a991399a
namespace U42Safe5f6adcc8fa3766e0759578eee2965161528c63e7905c35c6130dc80941cc8
def v2_0 : Nat := 254
def v3_0 : Nat := 16
def v4_0 : Nat := 16
theorem j0 : covers 255 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 255 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 255 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v3_0] [v4_0] = true := by decide +kernel
end U42Safe5f6adcc8fa3766e0759578eee2965161528c63e7905c35c6130dc80941cc8
namespace U43S80c3d5d4cb5579f06290fe261ba327eab1a003e687d88ff274aa59e727423abc
def v2_0 : Nat := 240
def v3_0 : Nat := 240
def v4_0 : Nat := 240
def v5_0 : Nat := 128
theorem j0 : covers 255 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 255 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 255 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 255 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 255 [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 255 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 255 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 255 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 255 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 255 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 255 [v4_0] [v5_0] = false := by decide +kernel
end U43S80c3d5d4cb5579f06290fe261ba327eab1a003e687d88ff274aa59e727423abc
namespace U44Scd3adff1f6586d523c08f82c21fa570e5d4de59b7a894db0a260f4024b00271f
def v2_0 : Nat := 6
def v3_0 : Nat := 42
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
end U44Scd3adff1f6586d523c08f82c21fa570e5d4de59b7a894db0a260f4024b00271f
namespace U45S26a821e6d04eaa477bc300eb5efca01b3f8e87cedf24c068e0ba3f0457396a3b
def v2_0 : Nat := 28
def v3_0 : Nat := 28
def v4_0 : Nat := 4
def v5_0 : Nat := 4
theorem j0 : covers 31 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 31 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 31 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 31 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 31 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 31 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 31 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 31 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 31 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 31 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 31 [v4_0] [v5_0] = true := by decide +kernel
end U45S26a821e6d04eaa477bc300eb5efca01b3f8e87cedf24c068e0ba3f0457396a3b
namespace U46S82359910cebbd9ca1b92ff322c87e603041a7b0f13683088360d20849d2820d2
def v2_0 : Nat := 24
def v3_0 : Nat := 60
theorem j0 : covers 255 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = false := by decide +kernel
end U46S82359910cebbd9ca1b92ff322c87e603041a7b0f13683088360d20849d2820d2
namespace U47S5f1f0f68afee80c2bb22bfa51f90157dd6b088817719f1828f48a5010f890ccc
def v2_0 : Nat := 0x8888
def v3_0 : Nat := 0xe428
theorem j0 : covers 0xffff [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 0xffff [v2_0] [v3_0] = false := by decide +kernel
end U47S5f1f0f68afee80c2bb22bfa51f90157dd6b088817719f1828f48a5010f890ccc
namespace U48S8d9e0c989b934de1e0dc8b477d1451ea4ac892d739fb4f83dd86c1706420aeaa
def v2_0 : Nat := 60
def v3_0 : Nat := 60
theorem j0 : covers 255 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0] = true := by decide +kernel
end U48S8d9e0c989b934de1e0dc8b477d1451ea4ac892d739fb4f83dd86c1706420aeaa
namespace U49S9f3993fa6e85bc5df87713e0dab13f60404532c28b6e440a4695973dbfd7d5fe
def v2_0 : Nat := 8
def v3_0 : Nat := 8
def v4_0 : Nat := 12
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
end U49S9f3993fa6e85bc5df87713e0dab13f60404532c28b6e440a4695973dbfd7d5fe
namespace U50S8d256e0d7b77dfa50a528ca571f211803f8c9cc1b119dbf2fe920731bc75fdd0
def v2_0 : Nat := 10
def v3_0 : Nat := 6
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
end U50S8d256e0d7b77dfa50a528ca571f211803f8c9cc1b119dbf2fe920731bc75fdd0
namespace U51S66c711da64922c5cd6069b3ba65fa41dd359970386dc6e8a80126fb641e56781
def v2_0 : Nat := 14
def v3_0 : Nat := 14
def v4_0 : Nat := 14
def v5_0 : Nat := 14
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 15 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 15 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = true := by decide +kernel
end U51S66c711da64922c5cd6069b3ba65fa41dd359970386dc6e8a80126fb641e56781
namespace U52S44159037c9f5da6f7600a3331a1f74827a682e461f0c789977a0efcee2f16714
def v2_0 : Nat := 30
def v3_0 : Nat := 30
def v4_0 : Nat := 30
def v5_0 : Nat := 30
def v6_0 : Nat := 30
theorem j0 : covers 31 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 31 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 31 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 31 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 31 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 31 [v3_0] [v4_0] = true := by decide +kernel
theorem j6 : covers 31 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 31 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 31 [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 31 [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 31 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 31 [v4_0] [v5_0] = true := by decide +kernel
theorem j12 : covers 31 [v6_0] [v2_0] = true := by decide +kernel
theorem j13 : covers 31 [v2_0] [v6_0] = true := by decide +kernel
theorem j14 : covers 31 [v6_0] [v3_0] = true := by decide +kernel
theorem j15 : covers 31 [v3_0] [v6_0] = true := by decide +kernel
theorem j16 : covers 31 [v6_0] [v4_0] = true := by decide +kernel
theorem j17 : covers 31 [v4_0] [v6_0] = true := by decide +kernel
theorem j18 : covers 31 [v6_0] [v5_0] = true := by decide +kernel
theorem j19 : covers 31 [v5_0] [v6_0] = true := by decide +kernel
end U52S44159037c9f5da6f7600a3331a1f74827a682e461f0c789977a0efcee2f16714
namespace U53Sf7fc6258d8624ea04719cb3699f612621bbc2478207af44f95fd6a681a0d0541
def v2_0 : Nat := 42
def v3_0 : Nat := 60
def v4_0 : Nat := 42
def v5_0 : Nat := 42
theorem j0 : covers 63 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 63 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 63 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 63 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 63 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 63 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 63 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 63 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 63 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 63 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 63 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 63 [v4_0] [v5_0] = true := by decide +kernel
end U53Sf7fc6258d8624ea04719cb3699f612621bbc2478207af44f95fd6a681a0d0541
namespace U54S0d759d12412c690aeec20e04661e7e3ea96d7701876ea8e27c32f5f31a6e8cc8
def v2_0 : Nat := 4
def v3_0 : Nat := 4
def v4_0 : Nat := 4
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U54S0d759d12412c690aeec20e04661e7e3ea96d7701876ea8e27c32f5f31a6e8cc8
namespace U55Sd31ececa502921986ce97e59a3e1a92944f8bbf39fc42b2d1c16b2345db72862
def v2_0 : Nat := 6
def v2_1 : Nat := 24
def v3_0 : Nat := 10
def v3_1 : Nat := 12
def v3_2 : Nat := 16
theorem j0 : covers 31 [v3_0,v3_1,v3_2] [v2_0,v2_1] = true := by decide +kernel
theorem j1 : covers 31 [v2_0,v2_1] [v3_0,v3_1,v3_2] = false := by decide +kernel
end U55Sd31ececa502921986ce97e59a3e1a92944f8bbf39fc42b2d1c16b2345db72862
namespace U56S12c07a9858191b4d74cf41fcef5aaad4f15efff208846de9ff18c1d90ea00922
def v2_0 : Nat := 240
def v3_0 : Nat := 170
def v3_1 : Nat := 204
def v3_2 : Nat := 240
def v4_0 : Nat := 170
def v4_1 : Nat := 204
def v4_2 : Nat := 240
def v5_0 : Nat := 170
def v5_1 : Nat := 204
def v5_2 : Nat := 240
theorem j0 : covers 255 [v3_0,v3_1,v3_2] [v2_0] = true := by decide +kernel
theorem j1 : covers 255 [v2_0] [v3_0,v3_1,v3_2] = false := by decide +kernel
theorem j2 : covers 255 [v4_0,v4_1,v4_2] [v2_0] = true := by decide +kernel
theorem j3 : covers 255 [v2_0] [v4_0,v4_1,v4_2] = false := by decide +kernel
theorem j4 : covers 255 [v4_0,v4_1,v4_2] [v3_0,v3_1,v3_2] = true := by decide +kernel
theorem j5 : covers 255 [v3_0,v3_1,v3_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j6 : covers 255 [v5_0,v5_1,v5_2] [v2_0] = true := by decide +kernel
theorem j7 : covers 255 [v2_0] [v5_0,v5_1,v5_2] = false := by decide +kernel
theorem j8 : covers 255 [v5_0,v5_1,v5_2] [v3_0,v3_1,v3_2] = true := by decide +kernel
theorem j9 : covers 255 [v3_0,v3_1,v3_2] [v5_0,v5_1,v5_2] = true := by decide +kernel
theorem j10 : covers 255 [v5_0,v5_1,v5_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
theorem j11 : covers 255 [v4_0,v4_1,v4_2] [v5_0,v5_1,v5_2] = true := by decide +kernel
end U56S12c07a9858191b4d74cf41fcef5aaad4f15efff208846de9ff18c1d90ea00922
namespace U57Sb7224901255aa8af43f750602893a180b7689b6a71b896590b537b35742bedc8
def v2_0 : Nat := 146
def v3_0 : Nat := 146
def v4_0 : Nat := 504
def v5_0 : Nat := 146
theorem j0 : covers 511 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 511 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 511 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 511 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 511 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 511 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 511 [v5_0] [v2_0] = true := by decide +kernel
theorem j7 : covers 511 [v2_0] [v5_0] = true := by decide +kernel
theorem j8 : covers 511 [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 511 [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 511 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 511 [v4_0] [v5_0] = false := by decide +kernel
end U57Sb7224901255aa8af43f750602893a180b7689b6a71b896590b537b35742bedc8
namespace U58S833a9b4f2fc8ea4bc6bfc4fe09514239e1bde041f752f3d2198fb5f32a567c42
def v2_0 : Nat := 10
def v3_0 : Nat := 4
def v4_0 : Nat := 4
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U58S833a9b4f2fc8ea4bc6bfc4fe09514239e1bde041f752f3d2198fb5f32a567c42
namespace U59S790de9fc648ee268c86aafce3f11cf1a1e18bc23a463d818462b3a9707ebd86d
def v2_0 : Nat := 2
def v3_0 : Nat := 6
def v4_0 : Nat := 4
def v5_0 : Nat := 4
theorem j0 : covers 7 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 7 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 7 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 7 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 7 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 7 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 7 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 7 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 7 [v5_0] [v3_0] = false := by decide +kernel
theorem j9 : covers 7 [v3_0] [v5_0] = false := by decide +kernel
theorem j10 : covers 7 [v5_0] [v4_0] = true := by decide +kernel
theorem j11 : covers 7 [v4_0] [v5_0] = true := by decide +kernel
end U59S790de9fc648ee268c86aafce3f11cf1a1e18bc23a463d818462b3a9707ebd86d
namespace U60S8618fc544081d36d9d6b9ffc5868743d828ba6fed1f471440bb1692747a54699
def v2_0 : Nat := 8
def v3_0 : Nat := 8
def v4_0 : Nat := 8
theorem j0 : covers 15 [v3_0] [v2_0] = true := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = true := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = true := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = true := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = true := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = true := by decide +kernel
end U60S8618fc544081d36d9d6b9ffc5868743d828ba6fed1f471440bb1692747a54699
namespace U61S3c2113395fa2147ab084c002cedeb7b951ed5d7241892d133104c0d89386950a
def v2_0 : Nat := 12
def v3_0 : Nat := 4
def v4_0 : Nat := 14
def v5_0 : Nat := 4
theorem j0 : covers 15 [v3_0] [v2_0] = false := by decide +kernel
theorem j1 : covers 15 [v2_0] [v3_0] = false := by decide +kernel
theorem j2 : covers 15 [v4_0] [v2_0] = false := by decide +kernel
theorem j3 : covers 15 [v2_0] [v4_0] = false := by decide +kernel
theorem j4 : covers 15 [v4_0] [v3_0] = false := by decide +kernel
theorem j5 : covers 15 [v3_0] [v4_0] = false := by decide +kernel
theorem j6 : covers 15 [v5_0] [v2_0] = false := by decide +kernel
theorem j7 : covers 15 [v2_0] [v5_0] = false := by decide +kernel
theorem j8 : covers 15 [v5_0] [v3_0] = true := by decide +kernel
theorem j9 : covers 15 [v3_0] [v5_0] = true := by decide +kernel
theorem j10 : covers 15 [v5_0] [v4_0] = false := by decide +kernel
theorem j11 : covers 15 [v4_0] [v5_0] = false := by decide +kernel
end U61S3c2113395fa2147ab084c002cedeb7b951ed5d7241892d133104c0d89386950a
namespace U62S219215a756ff2d4cce738592c87ede4f594e19b330ec29832e35f01fbffdb021
def v2_0 : Nat := 58
def v2_1 : Nat := 4
def v3_0 : Nat := 42
def v3_1 : Nat := 12
def v3_2 : Nat := 48
def v4_0 : Nat := 42
def v4_1 : Nat := 12
def v4_2 : Nat := 48
theorem j0 : covers 63 [v3_0,v3_1,v3_2] [v2_0,v2_1] = true := by decide +kernel
theorem j1 : covers 63 [v2_0,v2_1] [v3_0,v3_1,v3_2] = false := by decide +kernel
theorem j2 : covers 63 [v4_0,v4_1,v4_2] [v2_0,v2_1] = true := by decide +kernel
theorem j3 : covers 63 [v2_0,v2_1] [v4_0,v4_1,v4_2] = false := by decide +kernel
theorem j4 : covers 63 [v4_0,v4_1,v4_2] [v3_0,v3_1,v3_2] = true := by decide +kernel
theorem j5 : covers 63 [v3_0,v3_1,v3_2] [v4_0,v4_1,v4_2] = true := by decide +kernel
end U62S219215a756ff2d4cce738592c87ede4f594e19b330ec29832e35f01fbffdb021
