    d2c0:	vpbroadcastb zmm2,edi
    d2c6:	vpermb zmm0,zmm2,ZMMWORD PTR [rip+0x34130]        # 41400 <__PRETTY_FUNCTION__.9+0x40>
    d2d0:	vpermb zmm2,zmm2,ZMMWORD PTR [rip+0x341a6]        # 41480 <__PRETTY_FUNCTION__.9+0xc0>
    d2da:	mov    edx,edi
    d2dc:	shr    edx,0x4
    d2df:	kmovb  k4,BYTE PTR [rip+0x34439]        # 41720 <__PRETTY_FUNCTION__.9+0x360>
    d2e7:	kmovb  k3,BYTE PTR [rip+0x3450d]        # 417fc <__PRETTY_FUNCTION__.9+0x43c>
    d2ef:	kmovb  k5,BYTE PTR [rip+0x34409]        # 41700 <__PRETTY_FUNCTION__.9+0x340>
    d2f7:	kmovb  k6,BYTE PTR [rip+0x344e1]        # 417e0 <__PRETTY_FUNCTION__.9+0x420>
    d2ff:	kmovb  k7,BYTE PTR [rip+0x34272]        # 41579 <__PRETTY_FUNCTION__.9+0x1b9>
    d307:	vpbroadcastb zmm1,edx
    d30d:	vpermb zmm3,zmm1,ZMMWORD PTR [rip+0x34129]        # 41440 <__PRETTY_FUNCTION__.9+0x80>
    d317:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x3429f]        # 415c0 <__PRETTY_FUNCTION__.9+0x200>
    d321:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x34495]        # 417c0 <__PRETTY_FUNCTION__.9+0x400>
    d32b:	vmovdqa64 zmm4,ZMMWORD PTR [rip+0x3460b]        # 41940 <__PRETTY_FUNCTION__.9+0x580>
    d335:	vmovdqa64 zmm7,ZMMWORD PTR [rip+0x34701]        # 41a40 <__PRETTY_FUNCTION__.9+0x680>
    d33f:	mov    ecx,esi
    d341:	mov    eax,edi
    d343:	mov    edx,ecx
    d345:	and    edx,0x1
    d348:	mov    rsi,rax
    d34b:	shl    rsi,0x30
    d34f:	vpcmpltud k2,zmm1,zmm2
    d356:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x34160]        # 414c0 <__PRETTY_FUNCTION__.9+0x100>
    d360:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x341d6]        # 41540 <__PRETTY_FUNCTION__.9+0x180>
    d36a:	neg    edx
    d36c:	vpxord zmm0,zmm0,zmm3
    d372:	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x34344]        # 416c0 <__PRETTY_FUNCTION__.9+0x300>
    d37c:	vpmovd2m k1,zmm0
    d382:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x34274]        # 41600 <__PRETTY_FUNCTION__.9+0x240>
    d38c:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x3446a]        # 41800 <__PRETTY_FUNCTION__.9+0x440>
    d396:	vpermt2b zmm4,zmm0,ZMMWORD PTR [rip+0x345e0]        # 41980 <__PRETTY_FUNCTION__.9+0x5c0>
    d3a0:	vpermt2b zmm7,zmm0,ZMMWORD PTR [rip+0x346d6]        # 41a80 <__PRETTY_FUNCTION__.9+0x6c0>
    d3aa:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x341cc]        # 41580 <__PRETTY_FUNCTION__.9+0x1c0>
    d3b4:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x34142]        # 41500 <__PRETTY_FUNCTION__.9+0x140>
    d3be:	vmovdqa32 zmm1{k1},zmm2
    d3c4:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34272]        # 41640 <__PRETTY_FUNCTION__.9+0x280>
    d3ce:	vpermt2b zmm3,zmm0,ZMMWORD PTR [rip+0x34328]        # 41700 <__PRETTY_FUNCTION__.9+0x340>
    d3d8:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x3429e]        # 41680 <__PRETTY_FUNCTION__.9+0x2c0>
    d3e2:	vmovdqa32 zmm6{k1},zmm2
    d3e8:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x3434e]        # 41740 <__PRETTY_FUNCTION__.9+0x380>
    d3f2:	vmovdqa64 zmm1{k3},zmm6
    d3f8:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x3437e]        # 41780 <__PRETTY_FUNCTION__.9+0x3c0>
    d402:	vmovdqa32 zmm3{k1},zmm2
    d408:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x3442e]        # 41840 <__PRETTY_FUNCTION__.9+0x480>
    d412:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34464]        # 41880 <__PRETTY_FUNCTION__.9+0x4c0>
    d41c:	vmovdqa32 zmm5{k1},zmm2
    d422:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34494]        # 418c0 <__PRETTY_FUNCTION__.9+0x500>
    d42c:	vmovdqa64 zmm3{k4},zmm5
    d432:	vmovdqa64 zmm1{k6},zmm3
    d438:	vpxor  xmm3,xmm3,xmm3
    d43c:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x344ba]        # 41900 <__PRETTY_FUNCTION__.9+0x540>
    d446:	vmovdqa32 zmm2{k1},zmm4
    d44c:	vmovdqa64 zmm4,ZMMWORD PTR [rip+0x3456a]        # 419c0 <__PRETTY_FUNCTION__.9+0x600>
    d456:	vpermt2b zmm4,zmm0,ZMMWORD PTR [rip+0x345a0]        # 41a00 <__PRETTY_FUNCTION__.9+0x640>
    d460:	kmovb  k3,BYTE PTR [rip+0x3413c]        # 415a4 <__PRETTY_FUNCTION__.9+0x1e4>
    d468:	vmovdqa64 zmm8,ZMMWORD PTR [rip+0x3478e]        # 41c00 <__PRETTY_FUNCTION__.9+0x840>
    d472:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x34bc4]        # 42040 <__PRETTY_FUNCTION__.9+0xc80>
    d47c:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x34cfa]        # 42180 <__PRETTY_FUNCTION__.9+0xdc0>
    d486:	vmovdqa32 zmm4{k1},zmm7
    d48c:	vmovdqa64 zmm7,ZMMWORD PTR [rip+0x349ea]        # 41e80 <__PRETTY_FUNCTION__.9+0xac0>
    d496:	vmovdqa64 zmm2{k5},zmm4
    d49c:	vmovdqa64 zmm2{k7},zmm3
    d4a2:	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x34614]        # 41ac0 <__PRETTY_FUNCTION__.9+0x700>
    d4ac:	vpblendmq zmm4{k3},zmm1,zmm2
    d4b2:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x34684]        # 41b40 <__PRETTY_FUNCTION__.9+0x780>
    d4bc:	vpermt2b zmm8,zmm0,ZMMWORD PTR [rip+0x3477a]        # 41c40 <__PRETTY_FUNCTION__.9+0x880>
    d4c6:	vmovdqa64 zmm2,ZMMWORD PTR [rip+0x34870]        # 41d40 <__PRETTY_FUNCTION__.9+0x980>
    d4d0:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x34ba6]        # 42080 <__PRETTY_FUNCTION__.9+0xcc0>
    d4da:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x34cdc]        # 421c0 <__PRETTY_FUNCTION__.9+0xe00>
    d4e4:	vpermt2b zmm7,zmm0,ZMMWORD PTR [rip+0x349d2]        # 41ec0 <__PRETTY_FUNCTION__.9+0xb00>
    d4ee:	vpermt2b zmm3,zmm0,ZMMWORD PTR [rip+0x34608]        # 41b00 <__PRETTY_FUNCTION__.9+0x740>
    d4f8:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x3467e]        # 41b80 <__PRETTY_FUNCTION__.9+0x7c0>
    d502:	vpermt2b zmm2,zmm0,ZMMWORD PTR [rip+0x34874]        # 41d80 <__PRETTY_FUNCTION__.9+0x9c0>
    d50c:	vmovdqa32 zmm3{k1},zmm1
    d512:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x34764]        # 41c80 <__PRETTY_FUNCTION__.9+0x8c0>
    d51c:	vgf2p8affineqb zmm3,zmm3,ZMMWORD PTR [rip+0x34699],0x0        # 41bc0 <__PRETTY_FUNCTION__.9+0x800>
    d527:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x3478f]        # 41cc0 <__PRETTY_FUNCTION__.9+0x900>
    d531:	vmovdqa32 zmm8{k1},zmm1
    d537:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x3487f]        # 41dc0 <__PRETTY_FUNCTION__.9+0xa00>
    d541:	vgf2p8affineqb zmm8,zmm8,ZMMWORD PTR [rip+0x347b4],0x0        # 41d00 <__PRETTY_FUNCTION__.9+0x940>
    d54c:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x348aa]        # 41e00 <__PRETTY_FUNCTION__.9+0xa40>
    d556:	vmovdqa32 zmm2{k1},zmm1
    d55c:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x3499a]        # 41f00 <__PRETTY_FUNCTION__.9+0xb40>
    d566:	vgf2p8affineqb zmm2,zmm2,ZMMWORD PTR [rip+0x348cf],0x0        # 41e40 <__PRETTY_FUNCTION__.9+0xa80>
    d571:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x349c5]        # 41f40 <__PRETTY_FUNCTION__.9+0xb80>
    d57b:	vmovdqa32 zmm7{k1},zmm1
    d581:	vmovdqa64 zmm1,ZMMWORD PTR [rip+0x34a35]        # 41fc0 <__PRETTY_FUNCTION__.9+0xc00>
    d58b:	vgf2p8affineqb zmm7,zmm7,ZMMWORD PTR [rip+0x349ea],0x0        # 41f80 <__PRETTY_FUNCTION__.9+0xbc0>
    d596:	vpermt2b zmm1,zmm0,ZMMWORD PTR [rip+0x34a60]        # 42000 <__PRETTY_FUNCTION__.9+0xc40>
    d5a0:	vmovdqa32 zmm1{k1},zmm5
    d5a6:	vmovdqa64 zmm5,ZMMWORD PTR [rip+0x34b50]        # 42100 <__PRETTY_FUNCTION__.9+0xd40>
    d5b0:	vgf2p8affineqb zmm1,zmm1,ZMMWORD PTR [rip+0x34b05],0x0        # 420c0 <__PRETTY_FUNCTION__.9+0xd00>
    d5bb:	vpermt2b zmm5,zmm0,ZMMWORD PTR [rip+0x34b7b]        # 42140 <__PRETTY_FUNCTION__.9+0xd80>
    d5c5:	vmovdqa32 zmm5{k1},zmm6
    d5cb:	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x34c6b]        # 42240 <__PRETTY_FUNCTION__.9+0xe80>
    d5d5:	vgf2p8affineqb zmm5,zmm5,ZMMWORD PTR [rip+0x34c20],0x0        # 42200 <__PRETTY_FUNCTION__.9+0xe40>
    d5e0:	vpermt2b zmm6,zmm0,ZMMWORD PTR [rip+0x34c96]        # 42280 <__PRETTY_FUNCTION__.9+0xec0>
    d5ea:	vmovdqa64 zmm9,ZMMWORD PTR [rip+0x34ccc]        # 422c0 <__PRETTY_FUNCTION__.9+0xf00>
    d5f4:	vpermi2b zmm0,zmm9,ZMMWORD PTR [rip+0x34d02]        # 42300 <__PRETTY_FUNCTION__.9+0xf40>
    d5fe:	vmovdqa32 zmm6{k1},zmm0
    d604:	kmovw  k1,edx
    d608:	mov    edx,ecx
    d60a:	shr    edx,1
    d60c:	vmovdqa32 zmm0,zmm1
    d612:	vmovdqa32 zmm3{k1},zmm8
    d618:	vgf2p8affineqb zmm6,zmm6,ZMMWORD PTR [rip+0x34d1d],0x0        # 42340 <__PRETTY_FUNCTION__.9+0xf80>
    d623:	vmovdqa32 zmm2{k1},zmm7
    d629:	vpxor  xmm1,xmm1,xmm1
    d62d:	and    edx,0x1
    d630:	vpxord zmm0{k1},zmm6,zmm5
    d636:	neg    edx
    d638:	kmovw  k1,edx
    d63c:	mov    edx,ecx
    d63e:	shr    edx,0x2
    d641:	vpblendmd zmm2{k1},zmm3,zmm2
    d647:	vmovdqa32 zmm0{k1},zmm1
    d64d:	and    edx,0x1
    d650:	neg    edx
    d652:	kmovw  k4,edx
    d656:	vpblendmd zmm0{k4},zmm2,zmm0
    d65c:	vpxord zmm1{k2}{z},zmm0,zmm4
    d662:	vpmovqb xmm0,zmm1
    d668:	vmovq  rdx,xmm0
    d66d:	xor    rsi,rdx
    d670:	mov    rdi,rsi
    d673:	shr    rdi,0x30
    d677:	mov    rdx,rsi
    d67a:	shr    rdx,0x2f
    d67e:	xor    eax,edi
    d680:	and    edx,0x1
    d683:	xor    edx,eax
    d685:	movabs rax,0x5004070006000010
    d68f:	and    edx,0xf
    d692:	shl    edx,0x2
    d695:	shrx   rax,rax,rdx
    d69a:	lea    rdx,[rdi*8+0x0]
    d6a2:	and    eax,0x7
    d6a5:	and    edx,0x1ff8
    d6ab:	xor    rax,rcx
    d6ae:	or     rax,rdx
    d6b1:	mov    rdx,rax
    d6b4:	mov    rax,rsi
    d6b7:	vzeroupper
    d6ba:	ret

Disassembly of section .fini:
