    d1c0:	mov    edi,edi
    d1c2:	lea    rax,[rip+0x33df7]        # 40fc0 <id.5>
    d1c9:	mov    ecx,esi
    d1cb:	lea    rdx,[rip+0x3210e]        # 3f2e0 <movement.7>
    d1d2:	movzx  eax,BYTE PTR [rax+rdi*1]
    d1d6:	shl    rdi,0x30
    d1da:	lea    esi,[rcx+rax*8]
    d1dd:	mov    edx,DWORD PTR [rdx+rsi*4]
    d1e0:	lea    rsi,[rip+0x319b9]        # 3eba0 <base.2>
    d1e7:	xor    rdi,QWORD PTR [rsi+rax*8]
    d1eb:	mov    rax,rdx
    d1ee:	shl    rax,0x2f
    d1f2:	xor    rdi,rax
    d1f5:	shr    rdx,0x11
    d1f9:	mov    rax,rdi
    d1fc:	shr    rax,0x2d
    d200:	xor    rdx,rcx
    d203:	and    eax,0x1ff8
    d208:	or     rax,rdx
    d20b:	mov    rdx,rax
    d20e:	mov    rax,rdi
    d211:	ret

Disassembly of section .fini:
