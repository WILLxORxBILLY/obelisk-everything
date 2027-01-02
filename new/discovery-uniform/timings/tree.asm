    d6c0:	mov    eax,0x2e0
    d6c5:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x34e31]        # 42500 <__PRETTY_FUNCTION__.9+0x1140>
    d6cf:	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x34f27]        # 42600 <__PRETTY_FUNCTION__.9+0x1240>
    d6d9:	kmovb  k3,BYTE PTR [rip+0x3411b]        # 417fc <__PRETTY_FUNCTION__.9+0x43c>
    d6e1:	kmovb  k4,BYTE PTR [rip+0x34037]        # 41720 <__PRETTY_FUNCTION__.9+0x360>
    d6e9:	kmovb  k5,BYTE PTR [rip+0x3400f]        # 41700 <__PRETTY_FUNCTION__.9+0x340>
    d6f1:	pext   eax,edi,eax
    d6f6:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x35000]        # 42700 <__PRETTY_FUNCTION__.9+0x1340>
    d700:	vmovdqa64 zmm4,ZMMWORD PTR [rip+0x35176]        # 42880 <__PRETTY_FUNCTION__.9+0x14c0>
    d70a:	kmovb  k6,BYTE PTR [rip+0x340ce]        # 417e0 <__PRETTY_FUNCTION__.9+0x420>
    d712:	kmovb  k7,BYTE PTR [rip+0x33e5f]        # 41579 <__PRETTY_FUNCTION__.9+0x1b9>
    d71a:	mov    ecx,esi
    d71c:	vmovdqa64 zmm7,ZMMWORD PTR [rip+0x3525a]        # 42980 <__PRETTY_FUNCTION__.9+0x15c0>
    d726:	mov    r8,rdi
    d729:	shl    r8,0x30
    d72d:	vpbroadcastb zmm1,eax
    d733:	mov    eax,0x11f
    d738:	pext   eax,edi,eax
    d73d:	vpbroadcastb zmm0,eax
    d743:	vpermb zmm2,zmm0,ZMMWORD PTR [rip+0x34c33]        # 42380 <__PRETTY_FUNCTION__.9+0xfc0>
    d74d:	vpermb zmm0,zmm0,ZMMWORD PTR [rip+0x34c69]        # 423c0 <__PRETTY_FUNCTION__.9+0x1000>
    d757:	mov    eax,ecx
    d759:	and    eax,0x1
    d75c:	neg    eax
    d75e:	vpaddb zmm0,zmm1,zmm0
    d764:	vpcmpltud k2,zmm1,zmm2
    d76b:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x34c8b]        # 42400 <__PRETTY_FUNCTION__.9+0x1040>
    d775:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34d01]        # 42480 <__PRETTY_FUNCTION__.9+0x10c0>
    d77f:	vpmovd2m k1,zmm0
    d785:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x34db1]        # 42540 <__PRETTY_FUNCTION__.9+0x1180>
    d78f:	vpermt2b zmm3,zmm0,ZMMWORD PTR [rip+0x34ea7]        # 42640 <__PRETTY_FUNCTION__.9+0x1280>
    d799:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x34f9d]        # 42740 <__PRETTY_FUNCTION__.9+0x1380>
    d7a3:	vpermt2b zmm4,zmm0,ZMMWORD PTR [rip+0x35113]        # 428c0 <__PRETTY_FUNCTION__.9+0x1500>
    d7ad:	vpermt2b zmm7,zmm0,ZMMWORD PTR [rip+0x35209]        # 429c0 <__PRETTY_FUNCTION__.9+0x1600>
    d7b7:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34cff]        # 424c0 <__PRETTY_FUNCTION__.9+0x1100>
    d7c1:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x34c75]        # 42440 <__PRETTY_FUNCTION__.9+0x1080>
    d7cb:	vmovdqa32 zmm1{k1},zmm2
    d7d1:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34da5]        # 42580 <__PRETTY_FUNCTION__.9+0x11c0>
    d7db:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34ddb]        # 425c0 <__PRETTY_FUNCTION__.9+0x1200>
    d7e5:	vmovdqa32 zmm6{k1},zmm2
    d7eb:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34e8b]        # 42680 <__PRETTY_FUNCTION__.9+0x12c0>
    d7f5:	vmovdqa64 zmm1{k3},zmm6
    d7fb:	kmovb  k3,BYTE PTR [rip+0x33da1]        # 415a4 <__PRETTY_FUNCTION__.9+0x1e4>
    d803:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34eb3]        # 426c0 <__PRETTY_FUNCTION__.9+0x1300>
    d80d:	vmovdqa32 zmm3{k1},zmm2
    d813:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34f63]        # 42780 <__PRETTY_FUNCTION__.9+0x13c0>
    d81d:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34f99]        # 427c0 <__PRETTY_FUNCTION__.9+0x1400>
    d827:	vmovdqa32 zmm5{k1},zmm2
    d82d:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34fc9]        # 42800 <__PRETTY_FUNCTION__.9+0x1440>
    d837:	vmovdqa64 zmm3{k4},zmm5
    d83d:	vmovdqa64 zmm1{k6},zmm3
    d843:	vpxor  xmm3,xmm3,xmm3
    d847:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34fef]        # 42840 <__PRETTY_FUNCTION__.9+0x1480>
    d851:	vmovdqa32 zmm2{k1},zmm4
    d857:	vmovdqa64 zmm4,ZMMWORD PTR [rip+0x3509f]        # 42900 <__PRETTY_FUNCTION__.9+0x1540>
    d861:	vpermt2b zmm4,zmm0,ZMMWORD PTR [rip+0x350d5]        # 42940 <__PRETTY_FUNCTION__.9+0x1580>
    d86b:	vmovdqa32 zmm4{k1},zmm7
    d871:	vmovdqa64 zmm2{k5},zmm4
    d877:	vmovdqa64 zmm2{k7},zmm3
    d87d:	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x35179]        # 42a00 <__PRETTY_FUNCTION__.9+0x1640>
    d887:	vmovdqa64 zmm8,ZMMWORD PTR [rip+0x3526f]        # 42b00 <__PRETTY_FUNCTION__.9+0x1740>
    d891:	vmovdqa64 zmm7,ZMMWORD PTR [rip+0x35465]        # 42d00 <__PRETTY_FUNCTION__.9+0x1940>
    d89b:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x355db]        # 42e80 <__PRETTY_FUNCTION__.9+0x1ac0>
    d8a5:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x356d1]        # 42f80 <__PRETTY_FUNCTION__.9+0x1bc0>
    d8af:	vpblendmq zmm4{k3},zmm1,zmm2
    d8b5:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x351c1]        # 42a80 <__PRETTY_FUNCTION__.9+0x16c0>
    d8bf:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x35337]        # 42c00 <__PRETTY_FUNCTION__.9+0x1840>
    d8c9:	vpermt2b zmm3,zmm0,ZMMWORD PTR [rip+0x3516d]        # 42a40 <__PRETTY_FUNCTION__.9+0x1680>
    d8d3:	vpermt2b zmm8,zmm0,ZMMWORD PTR [rip+0x35263]        # 42b40 <__PRETTY_FUNCTION__.9+0x1780>
    d8dd:	vpermt2b zmm7,zmm0,ZMMWORD PTR [rip+0x35459]        # 42d40 <__PRETTY_FUNCTION__.9+0x1980>
    d8e7:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x355cf]        # 42ec0 <__PRETTY_FUNCTION__.9+0x1b00>
    d8f1:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x356c5]        # 42fc0 <__PRETTY_FUNCTION__.9+0x1c00>
    d8fb:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x351bb]        # 42ac0 <__PRETTY_FUNCTION__.9+0x1700>
    d905:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x35331]        # 42c40 <__PRETTY_FUNCTION__.9+0x1880>
    d90f:	vmovdqa32 zmm3{k1},zmm1
    d915:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x35261]        # 42b80 <__PRETTY_FUNCTION__.9+0x17c0>
    d91f:	vgf2p8affineqb zmm3,zmm3,ZMMWORD PTR [rip+0x34296],0x0        # 41bc0 <__PRETTY_FUNCTION__.9+0x800>
    d92a:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x3528c]        # 42bc0 <__PRETTY_FUNCTION__.9+0x1800>
    d934:	vmovdqa32 zmm8{k1},zmm1
    d93a:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x3533c]        # 42c80 <__PRETTY_FUNCTION__.9+0x18c0>
    d944:	vgf2p8affineqb zmm8,zmm8,ZMMWORD PTR [rip+0x343b1],0x0        # 41d00 <__PRETTY_FUNCTION__.9+0x940>
    d94f:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x35367]        # 42cc0 <__PRETTY_FUNCTION__.9+0x1900>
    d959:	vmovdqa32 zmm2{k1},zmm1
    d95f:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x35417]        # 42d80 <__PRETTY_FUNCTION__.9+0x19c0>
    d969:	vgf2p8affineqb zmm2,zmm2,ZMMWORD PTR [rip+0x344cc],0x0        # 41e40 <__PRETTY_FUNCTION__.9+0xa80>
    d974:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x35442]        # 42dc0 <__PRETTY_FUNCTION__.9+0x1a00>
    d97e:	vmovdqa32 zmm7{k1},zmm1
    d984:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x35472]        # 42e00 <__PRETTY_FUNCTION__.9+0x1a40>
    d98e:	vgf2p8affineqb zmm7,zmm7,ZMMWORD PTR [rip+0x345e7],0x0        # 41f80 <__PRETTY_FUNCTION__.9+0xbc0>
    d999:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x3549d]        # 42e40 <__PRETTY_FUNCTION__.9+0x1a80>
    d9a3:	vmovdqa32 zmm1{k1},zmm5
    d9a9:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x3554d]        # 42f00 <__PRETTY_FUNCTION__.9+0x1b40>
    d9b3:	vgf2p8affineqb zmm1,zmm1,ZMMWORD PTR [rip+0x34702],0x0        # 420c0 <__PRETTY_FUNCTION__.9+0xd00>
    d9be:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x35578]        # 42f40 <__PRETTY_FUNCTION__.9+0x1b80>
    d9c8:	vmovdqa32 zmm5{k1},zmm6
    d9ce:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x35628]        # 43000 <__PRETTY_FUNCTION__.9+0x1c40>
    d9d8:	vgf2p8affineqb zmm5,zmm5,ZMMWORD PTR [rip+0x3481d],0x0        # 42200 <__PRETTY_FUNCTION__.9+0xe40>
    d9e3:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x35653]        # 43040 <__PRETTY_FUNCTION__.9+0x1c80>
    d9ed:	vmovdqa64 zmm9,ZMMWORD PTR [rip+0x35689]        # 43080 <__PRETTY_FUNCTION__.9+0x1cc0>
    d9f7:	vpermi2b zmm0,zmm9,ZMMWORD PTR [rip+0x356bf]        # 430c0 <__PRETTY_FUNCTION__.9+0x1d00>
    da01:	vmovdqa32 zmm6{k1},zmm0
    da07:	kmovw  k1,eax
    da0b:	mov    eax,ecx
    da0d:	shr    eax,1
    da0f:	vmovdqa32 zmm0,zmm1
    da15:	vmovdqa32 zmm3{k1},zmm8
    da1b:	vgf2p8affineqb zmm6,zmm6,ZMMWORD PTR [rip+0x3491a],0x0        # 42340 <__PRETTY_FUNCTION__.9+0xf80>
    da26:	vmovdqa32 zmm2{k1},zmm7
    da2c:	vpxor  xmm1,xmm1,xmm1
    da30:	and    eax,0x1
    da33:	vpxord zmm0{k1},zmm6,zmm5
    da39:	neg    eax
    da3b:	kmovw  k1,eax
    da3f:	mov    eax,ecx
    da41:	shr    eax,0x2
    da44:	vpblendmd zmm2{k1},zmm3,zmm2
    da4a:	vmovdqa32 zmm0{k1},zmm1
    da50:	and    eax,0x1
    da53:	neg    eax
    da55:	kmovw  k4,eax
    da59:	vpblendmd zmm0{k4},zmm2,zmm0
    da5f:	vpxord zmm1{k2}{z},zmm0,zmm4
    da65:	vpmovqb xmm0,zmm1
    da6b:	vmovq  rax,xmm0
    da70:	xor    r8,rax
    da73:	movabs rax,0x5004070006000010
    da7d:	mov    rsi,r8
    da80:	shr    rsi,0x30
    da84:	mov    rdx,r8
    da87:	shr    rdx,0x2f
    da8b:	xor    edi,esi
    da8d:	and    edx,0x1
    da90:	xor    edx,edi
    da92:	and    edx,0xf
    da95:	shl    edx,0x2
    da98:	shl    rsi,0x3
    da9c:	shrx   rax,rax,rdx
    daa1:	and    eax,0x7
    daa4:	and    esi,0x1ff8
    daaa:	xor    rax,rcx
    daad:	or     rax,rsi
    dab0:	mov    rdx,rax
    dab3:	mov    rax,r8
    dab6:	vzeroupper
    dab9:	ret

Disassembly of section .fini:
