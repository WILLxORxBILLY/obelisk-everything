    d100:	lea    edx,[rsi+rdi*8]
    d103:	lea    rax,[rip+0xff6]        # e100 <z.0>
    d10a:	mov    esi,esi
    d10c:	mov    r8,QWORD PTR [rax+rdx*8]
    d110:	movabs rax,0x5004070006000010
    d11a:	mov    rcx,r8
    d11d:	shr    rcx,0x30
    d121:	mov    rdx,r8
    d124:	shr    rdx,0x2f
    d128:	xor    edi,ecx
    d12a:	and    edx,0x1
    d12d:	xor    edx,edi
    d12f:	and    edx,0xf
    d132:	shl    edx,0x2
    d135:	shl    rcx,0x3
    d139:	shrx   rax,rax,rdx
    d13e:	and    eax,0x7
    d141:	and    ecx,0x1ff8
    d147:	xor    rax,rsi
    d14a:	or     rax,rcx
    d14d:	mov    rdx,rax
    d150:	mov    rax,r8
    d153:	ret

Disassembly of section .fini:
